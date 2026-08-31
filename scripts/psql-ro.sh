#!/usr/bin/env bash
# Read-only queries against a production database.
#
# This is the piece that matters. The session is forced into
# default_transaction_read_only=on, so any INSERT, UPDATE, DELETE or DDL fails
# at the database — even if the credentials in use would have allowed it.
#
# The rule is not "the agent has been told not to write". The rule is that
# writing is not reachable from here. That difference is what survives an
# audit, a new team member, and a model that is having a bad day.
#
# Usage: scripts/psql-ro.sh <env> <database> <sql>
set -euo pipefail

env="${1:?usage: psql-ro.sh <env> <database> <sql>}"
db="${2:?missing database}"
sql="${3:?missing query}"

host_var="POSTGRES_$(echo "$env" | tr '[:lower:]' '[:upper:]')_HOST"
host="${!host_var:?$host_var is not set}"

PGOPTIONS="-c default_transaction_read_only=on" \
  psql -h "$host" -d "$db" -v ON_ERROR_STOP=1 -c "$sql"
