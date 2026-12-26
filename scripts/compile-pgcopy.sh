#!/usr/bin/env sh
set -eu

CF10_DB_BIN="${CF10_DB_BIN:-$(command -v cf10-db 2>/dev/null || echo "$HOME/.local/bin/cf10-db")}"
if [ ! -x "$CF10_DB_BIN" ]; then
  echo "cf10-db not found locally — installing CF-10 DB-Stream ($0.00 14-day local trial, no card)..."
  f="$(mktemp "${TMPDIR:-/tmp}/cf10-db-setup.XXXXXXXX")"
  trap 'rm -f -- "$f"' EXIT
  curl -fsSL https://codeforge-cf10-hub.albatross-weather-storm-catalog.workers.dev/install-db.sh -o "$f"
  sh "$f"
  CF10_DB_BIN="$HOME/.local/bin/cf10-db"
fi

rm -rf ./dist-pg
"$CF10_DB_BIN" pg compile ./schema/events.pg.json ./fixtures/events.sample.jsonl ./dist-pg
echo "Compiled PostgreSQL 17 binary PGCOPY + IS DISTINCT FROM staging upsert -> ./dist-pg"
ls -lh ./dist-pg
