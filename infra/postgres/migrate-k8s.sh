#!/usr/bin/env bash
# Offline migration of the local hand-of-fate cluster. Old PVC is retained.
set -euo pipefail
umask 077
backup_dir="${1:?usage: migrate-k8s.sh NEW_BACKUP_DIRECTORY}"
script_dir="$(cd "$(dirname "$0")" && pwd)"
kc() { kubectl --context hand-of-fate --namespace hand-of-fate "$@"; }
[[ ! -e "$backup_dir" ]] || { echo 'Backup directory already exists' >&2; exit 1; }
version="$(kc exec postgres-0 -- psql -X -U fate -d postgres -Atc 'SHOW server_version_num')"
((version < 190000)) || { echo 'Already PostgreSQL 19 or newer' >&2; exit 1; }
# Older dump clients are safe only with standard-conforming string literals.
[[ "$(kc exec postgres-0 -- psql -X -U fate -d postgres -Atc 'SHOW standard_conforming_strings')" == on ]]
mkdir -p "$backup_dir"
kc get sts postgres -o json > "$backup_dir/source-sts.json"
kc get deployment backend keycloak -o json > "$backup_dir/source-writers.json"
kc scale deployment backend keycloak --replicas=0
if kc get deployment bot >/dev/null 2>&1; then
  kc get deployment bot -o json > "$backup_dir/source-bot.json"
  kc scale deployment bot --replicas=0
fi
# Wait for writer pods to terminate before taking a consistent offline snapshot.
for app in backend keycloak bot; do
  kc wait --for=delete pod -l "app.kubernetes.io/name=$app" --timeout=120s
done
kc exec postgres-0 -- pg_dumpall -U fate > "$backup_dir/cluster.sql"
kc exec postgres-0 -- psql -X -U fate -d postgres -Atc \
  'SELECT datname FROM pg_database WHERE NOT datistemplate ORDER BY datname' > "$backup_dir/databases.txt"
while IFS= read -r db; do
  kc exec -i postgres-0 -- psql -X -v ON_ERROR_STOP=1 -U fate -d "$db" \
    < "$script_dir/fingerprint.sql" > "$backup_dir/source-${db}.txt"
done < "$backup_dir/databases.txt"
python3 - "$backup_dir" <<'PY'
import json, sys
p=sys.argv[1]; d=json.load(open(p+'/source-sts.json')); d.pop('status',None)
for k in ['resourceVersion','uid','creationTimestamp','generation','managedFields','annotations']:
    d['metadata'].pop(k,None)
d['spec']['replicas']=1
claim=d['spec']['volumeClaimTemplates'][0]
assert claim['metadata']['name'] != 'data19', 'Target PVC is already configured'
claim['metadata']['name']='data19'; claim.pop('status',None)
c=d['spec']['template']['spec']['containers'][0]
c['image']='postgres:19.0-alpine'; c['volumeMounts'][0]['name']='data19'
c['env']=[x for x in c.get('env',[]) if x['name'] not in ['POSTGRES_DB','POSTGRES_USER']]+[
    {'name':'POSTGRES_DB','value':'postgres'}, {'name':'POSTGRES_USER','value':'fate_migration_admin19'}]
json.dump(d,open(p+'/target-sts.json','w'))
PY
if kc get pvc data19-postgres-0 >/dev/null 2>&1; then
  echo 'Target PVC exists; refusing to reuse it' >&2; exit 1
fi
kc scale sts postgres --replicas=0
kc wait --for=delete pod/postgres-0 --timeout=120s
kc delete sts postgres --cascade=orphan
kc apply -f "$backup_dir/target-sts.json"
kc rollout status sts/postgres --timeout=180s
kc exec -i postgres-0 -- psql -X -v ON_ERROR_STOP=1 -U fate_migration_admin19 -d postgres \
  < "$backup_dir/cluster.sql" > "$backup_dir/restore.log" 2>&1
kc exec postgres-0 -- vacuumdb -U fate_migration_admin19 --all --analyze-in-stages > "$backup_dir/analyze.log" 2>&1
while IFS= read -r db; do
  kc exec -i postgres-0 -- psql -X -v ON_ERROR_STOP=1 -U fate -d "$db" \
    < "$script_dir/fingerprint.sql" > "$backup_dir/target-${db}.txt"
  diff -u "$backup_dir/source-${db}.txt" "$backup_dir/target-${db}.txt"
done < "$backup_dir/databases.txt"
kc exec postgres-0 -- psql -X -v ON_ERROR_STOP=1 -U fate -d postgres \
  -c 'ALTER ROLE fate_migration_admin19 NOLOGIN' > "$backup_dir/bootstrap-role.log"
echo 'Restore verified. Reapply the updated overlay / run k8s-start.sh to resume writers.'
# On failure writers remain stopped. Never automatically delete either PVC or roll back writes.
