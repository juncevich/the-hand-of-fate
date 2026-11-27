#!/usr/bin/env bash
# Offline local-dev migration. Stop all writers first; leave the old DB container running.
# Usage: PGPASSWORD=fate ./infra/postgres/migrate-docker.sh SOURCE NEW_VOLUME BACKUP_DIR
set -euo pipefail
umask 077
source_container="${1:?source container required}"
target_volume="${2:?new volume required}"
backup_dir="${3:?backup directory required}"
PGUSER="${PGUSER:-fate}"
export PGPASSWORD="${PGPASSWORD:?source password required}"
image=postgres:19.0-alpine
target_container="${target_volume}-restore"
script_dir="$(cd "$(dirname "$0")" && pwd)"
[[ ! -e "$backup_dir" ]] || { echo 'Backup directory already exists' >&2; exit 1; }
if docker volume inspect "$target_volume" >/dev/null 2>&1; then
  echo 'Target volume already exists; refusing to overwrite it' >&2; exit 1
fi
for _ in $(seq 1 60); do
  docker exec "$source_container" pg_isready -U "$PGUSER" -d postgres >/dev/null 2>&1 && break
  sleep 1
done
mkdir -p "$backup_dir"
docker inspect "$source_container" --format '{{range .Mounts}}{{.Name}} {{.Destination}}{{println}}{{end}}' > "$backup_dir/source-storage.txt"
docker exec "$source_container" psql -X -U "$PGUSER" -d postgres -Atc 'SHOW server_version' > "$backup_dir/source-version.txt"
# PG19 clients avoid old dump escaping incompatibilities. Nothing writes to the source.
docker run --rm --network "container:$source_container" -e PGPASSWORD "$image" \
  pg_dumpall -h 127.0.0.1 -U "$PGUSER" > "$backup_dir/cluster.sql"
docker exec "$source_container" psql -X -U "$PGUSER" -d postgres -Atc \
  "SELECT datname FROM pg_database WHERE NOT datistemplate ORDER BY datname" > "$backup_dir/databases.txt"
while IFS= read -r db; do
  docker exec -i "$source_container" psql -X -v ON_ERROR_STOP=1 -U "$PGUSER" -d "$db" \
    < "$script_dir/fingerprint.sql" > "$backup_dir/source-${db}.txt"
done < "$backup_dir/databases.txt"
docker volume create "$target_volume" >/dev/null
# A distinct bootstrap role avoids collisions with the dumped roles; no host port is published.
docker run -d --name "$target_container" -e POSTGRES_USER=fate_migration_admin19 \
  -e POSTGRES_PASSWORD="$(openssl rand -hex 24)" -e POSTGRES_DB=postgres \
  -e PGDATA=/var/lib/postgresql/data -v "$target_volume:/var/lib/postgresql/data" "$image" >/dev/null
for _ in $(seq 1 60); do
  docker exec "$target_container" pg_isready -U fate_migration_admin19 -d postgres >/dev/null 2>&1 && break
  sleep 1
done
docker exec -i "$target_container" psql -X -v ON_ERROR_STOP=1 -U fate_migration_admin19 -d postgres \
  < "$backup_dir/cluster.sql" > "$backup_dir/restore.log" 2>&1
docker exec "$target_container" vacuumdb -U fate_migration_admin19 --all --analyze-in-stages > "$backup_dir/analyze.log" 2>&1
while IFS= read -r db; do
  docker exec -i "$target_container" psql -X -v ON_ERROR_STOP=1 -U fate_migration_admin19 -d "$db" \
    < "$script_dir/fingerprint.sql" > "$backup_dir/target-${db}.txt"
  diff -u "$backup_dir/source-${db}.txt" "$backup_dir/target-${db}.txt"
done < "$backup_dir/databases.txt"
docker exec "$target_container" psql -X -U fate_migration_admin19 -d postgres -Atc 'SHOW server_version' > "$backup_dir/target-version.txt"
docker exec "$target_container" psql -X -v ON_ERROR_STOP=1 -U "$PGUSER" -d postgres \
  -c "ALTER ROLE fate_migration_admin19 NOLOGIN" > "$backup_dir/bootstrap-role.log"
docker stop "$target_container" >/dev/null
printf 'Migrated and verified: %s -> %s; backup: %s\n' "$source_container" "$target_volume" "$backup_dir"
# Both source container/storage and target restore container are deliberately retained.
