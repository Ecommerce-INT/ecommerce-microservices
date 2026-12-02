# PostgreSQL 16 to 18 upgrade

Changing the image tag and mount path does not upgrade an existing cluster.
PostgreSQL 18 uses `/var/lib/postgresql/18/docker` inside the mounted
`/var/lib/postgresql` directory. Keep the PostgreSQL 16 volume/PVC intact;
do not start PostgreSQL 18 against its data files and do not delete it.

## Deployment gate

1. Stop application writes and take logical backups of every service database
   and Keycloak, plus role definitions. Protect backups as credentials/PII.
2. Rehearse restoration on PostgreSQL 18 in an isolated environment. Use a **new**
   Docker volume or Kubernetes PVC mounted at `/var/lib/postgresql`. Disable
   bootstrap database creation when restoring a complete cluster dump so the
   restore does not collide with already-created databases or roles.
3. Restore the databases and roles using a reviewed dump/restore procedure
   (or a separately rehearsed `pg_upgrade`). Run the new, idempotent schema step:
   `psql -X -v ON_ERROR_STOP=1 -f deploy/postgres/upgrades/18-uuid-columns.sql`.
   Set the connection via environment or a protected password file.
4. Start services and verify existing row counts, foreign keys, login, product
   reads, checkout, payment and stock transitions. Test the new `OLD`/`NEW`
   queries against PostgreSQL 18. Re-run the schema step to verify idempotence.
5. Switch application connections only after these checks pass. Retain the
   stopped PostgreSQL 16 cluster and backups for rollback.

Before writes resume, rollback means switching to the preserved PostgreSQL 16
cluster and previous service images. After writes resume, reconcile new writes
before any rollback; PostgreSQL 18 files cannot be mounted by PostgreSQL 16.
Do not use `docker compose down -v` as an upgrade or rollback step.

`CREATE TABLE IF NOT EXISTS` alone does not add columns to restored tables.
The SQL upgrade adds UUIDv7 defaults for existing schemas. Integer primary keys
remain authoritative; the new UUID columns are not primary or clustering keys,
and no primary-key index performance improvement is claimed by this change.

Local unit/build checks do not validate a production data upgrade. The restore
rehearsal and PostgreSQL 18 integration checks above remain release requirements.

References: [PostgreSQL major upgrades](https://www.postgresql.org/docs/18/upgrading.html),
[official Docker image data layout](https://hub.docker.com/_/postgres).
