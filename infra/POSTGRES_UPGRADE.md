# PostgreSQL 17 / 18 → 19

Compose, Kubernetes, CI and Testcontainers use `postgres:19.0-alpine`.
A major image update cannot convert an old data directory. Use an offline logical
backup and restore into **new storage**, retaining the source for rollback.
Both `fate` and `keycloak`, their roles, ownership, sequences and Flyway history move.
See [PostgreSQL 19 migration notes](https://www.postgresql.org/docs/19/release-19.html#RELEASE-19-MIGRATION).

## Compose

Stop backend, bot and Keycloak writers. Start only the existing PostgreSQL container
with its original image. Never start PostgreSQL 19 against the original volume.

```bash
PGPASSWORD=fate ./infra/postgres/migrate-docker.sh \
  hand-of-fate-postgres-1 hand-of-fate-postgres19 .local-backups/compose-pg19
# Native-app infrastructure uses a separate source and destination:
PGPASSWORD=fate ./infra/postgres/migrate-docker.sh \
  hand-of-fate-infra-postgres-1 hand-of-fate-infra-postgres19 .local-backups/compose-infra-pg19
```

The script uses PG19 dump clients, restores with `ON_ERROR_STOP`, runs ANALYZE,
and compares row counts and sorted row hashes for every user table in every
non-template database. It refuses existing destination volumes and backup directories.
Dumps contain credentials and application data; `.local-backups/` is ignored by Git
and restricted to the owner. Do not commit or publish its contents.

After success stop the old container and run `docker compose up -d postgres`
(or `docker compose -f docker-compose.infra.yml up -d postgres`), then resume writers.
The default destination volume names match those above; `POSTGRES_VOLUME` can override
them. The original `*_postgres_data` volumes remain untouched. `PGDATA` retains its
explicit path `/var/lib/postgresql/data`.

Rollback before accepting new writes: stop the PG19 stack, restore the old image
and volume selection in a local Compose override, then resume writers. After new
writes, first reconcile/export those writes; returning to the old volume loses them.

## Kubernetes (local minikube only)

Resume the existing cluster without deploying new manifests:

```bash
./k8s-start.sh --cluster-only
./infra/postgres/migrate-k8s.sh .local-backups/k8s-pg19
K8S_OVERLAY=e2e ./k8s-start.sh
make k8s-e2e
cd e2e && npm run typecheck && npx playwright test --shuffle
```

The migration stops writers, dumps all databases and roles, switches the StatefulSet
from `data` to `data19` and restores into `data19-postgres-0`. This requires recreating
the StatefulSet because claim templates are immutable. **`data-postgres-0` is retained**.
The target initializes under a distinct bootstrap role, avoiding collisions with
restored roles/databases. The final overlay restores normal startup environment.
For old dump clients, the script requires `standard_conforming_strings=on`, as PG19
always enables that mode. Backup files include original StatefulSet/writer specs,
restore logs, and before/after table fingerprints. On error writers stay stopped.

Rollback before new writes: stop writers, scale PostgreSQL to zero, delete only the
StatefulSet (never the PVC), recreate it from `source-sts.json`, and restore the saved
writer replica counts. Keep both PVCs and dumps until application checks pass.
Do not run `k8s-stop.sh --delete` during migration: it destroys the cluster storage.

## Verified local migration (2026-11-28)

- Both Compose volumes migrated from 17.4 to separate PostgreSQL 19 volumes.
- Minikube migrated from 18.6 to `data19-postgres-0`, including existing `fate`
  and `keycloak` databases. Every table's count and data hash matched before/after.
- Existing Flyway migrations are preserved. Fresh and migrated PostgreSQL 19 are
  validated with backend integration tests and end-to-end tests; see dependency logs
  for their final results.

The manual server-setup workflow installs PostgreSQL 19 only on a fresh VPS.
Existing external servers require a separately coordinated backup and migration;
no remote or production server is changed by these local scripts.
