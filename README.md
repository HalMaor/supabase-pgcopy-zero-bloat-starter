# Supabase, DigitalOcean Managed PostgreSQL & Neon — Binary `PGCOPY` Zero-Bloat Starter

Reference workflow for compiling local JSONL offline into **PostgreSQL 16/17 binary `PGCOPY`** streams + **`IS DISTINCT FROM` idempotent staging upserts** using **[CF-10 DB-Stream](https://coreforge10.com/db-stream/)** (`coreforge-cf10-db`, U.S. & International Patent Pending).

## What Problem This Solves on Managed Postgres
When developers or AI coding agents backfill 100k–10M rows into **Supabase**, **DigitalOcean Managed Databases (PostgreSQL)**, **Neon**, **Railway**, or **Timescale/Crunchy** using naive ORM `createMany()` or `INSERT ... ON CONFLICT DO UPDATE` loops:
1. Unchanged rows rewrite dead MVCC tuples on every re-sync, bloating storage and spiking autovacuum CPU.
2. Multi-turn text-SQL generation burns LLM context tokens and trips connection poolers (Supavisor / PgBouncer).

`CF-10 DB-Stream` (`engine: "pg"`) compiles typed JSONL locally (`59–68` standing MCP tokens, `0` outbound network sockets during compilation) into native binary `PGCOPY` (`11` verified PostgreSQL `17.12` field types across `45` parity digests) paired with staging-table `WHERE ... IS DISTINCT FROM` upsert SQL so unchanged rows incur zero dead-tuple churn ([benchmarks & methodology](https://coreforge10.com/benchmarks/#db-stream-benchmarks)).

## 60-Second Local Compile Test

```bash
git clone https://github.com/HalMaor/supabase-pgcopy-zero-bloat-starter.git
cd supabase-pgcopy-zero-bloat-starter
./scripts/compile-pgcopy.sh
```

Works with **Supabase** (Direct port `5432` session for `COPY`), **DigitalOcean Managed PostgreSQL**, **Neon Serverless Postgres** (minimizing active compute-seconds), **Drizzle ORM**, and **Prisma** schemas.
