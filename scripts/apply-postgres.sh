#!/usr/bin/env sh
set -eu

if [ -z "${DATABASE_URL:-}" ]; then
  echo "Set DATABASE_URL to your Supabase Direct (port 5432), DigitalOcean Managed PostgreSQL, or Neon connection URI." >&2
  exit 1
fi

if [ ! -f "./dist-pg/load.sql" ]; then
  ./scripts/compile-pgcopy.sh
fi

cd ./dist-pg
exec psql "$DATABASE_URL" -f load.sql
