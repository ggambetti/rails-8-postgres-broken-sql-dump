#!/bin/sh

echo "Running $(bin/rails --version 2> /dev/null)"

# Build Rails & Postgres images, get them running.
docker compose up --detach --wait

[ ! -f "db/structure.sql" ] && echo "db/structure.sql file should exist." && exit 1

# Run the production schema against our development environment.
# 
# This will fail with a message:
# > psql:.../rails-reproduction/db/structure.sql:17: ERROR:  schema "production" already exists
#
# It will attempt to import the production DB, which it MUST NOT do.
PGHOST="localhost" ./bin/rails db:migrate || echo "db migration failed, must be running 8.0+" && exit 2

