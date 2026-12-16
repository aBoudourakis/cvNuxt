#!/bin/bash
# db/init/01-users.sh
# Runs ONCE, as root, when the MariaDB data volume is empty
# (mounted at /docker-entrypoint-initdb.d by docker/compose.dev.yaml).
#
# Creates the least-privilege users from docs/ARCHITECTURE.md:
#   migrator  schema changes + seeding        (used by scripts/migrate.ts)
#   app       read-only content               (used by the Nuxt/Nitro app)
#   ingest    created later, in M6, together with the assistant's tables
#
# Passwords come from the container environment (.env -> compose -> here).
# They must be letters and digits only, so .env, Docker Compose, Node and the
# shell all read them the same way.

require_password() {
  local name="$1"
  local value="${!name}"
  if [[ -z "$value" || "$value" =~ [^A-Za-z0-9] ]]; then
    echo "01-users.sh: $name must be set and contain only letters and digits." >&2
    exit 1
  fi
}

require_password DB_MIGRATOR_PASSWORD
require_password DB_APP_PASSWORD

mariadb --protocol=socket -uroot -p"${MARIADB_ROOT_PASSWORD}" <<SQL
CREATE USER 'migrator'@'%' IDENTIFIED BY '${DB_MIGRATOR_PASSWORD}';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP, INDEX, REFERENCES
    ON \`${MARIADB_DATABASE}\`.* TO 'migrator'@'%';

CREATE USER 'app'@'%' IDENTIFIED BY '${DB_APP_PASSWORD}';
GRANT SELECT ON \`${MARIADB_DATABASE}\`.* TO 'app'@'%';
SQL

echo "01-users.sh: created users 'migrator' and 'app' for database '${MARIADB_DATABASE}'."
