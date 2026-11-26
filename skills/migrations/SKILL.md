---
name: migrations
description: Write and review PostgreSQL schema and data migrations that are safe to run against a live database with the application running, and test them on a real database. Use when a change adds, alters or drops a table, column, index or constraint, or rewrites stored data.
---

# Migrations

Schema design (names, types, constraints) follows the `database-schema` skill. This skill covers
changing a schema that already holds data.

## Rules

- Never edit a migration that has run anywhere outside a developer machine. Add a new one.
- Every migration runs while the previous application version still serves traffic. Change in
  steps (expand, then contract) so each version works with the schema before and after it:
  1. Add the new column or table, nullable or unused.
  2. Deploy code that writes both and reads the new one. Backfill.
  3. Add `NOT NULL` or the constraint. Deploy code that no longer uses the old column.
  4. Drop the old column in a later migration.
- Rename a column or table only through these steps, never with a single `RENAME` that breaks the
  running version.
- Set `lock_timeout` (for example `SET lock_timeout = '5s';`) at the start of migrations that take
  `ACCESS EXCLUSIVE` locks, so a blocked migration fails instead of stalling all traffic.
- Create indexes on existing tables with `CREATE INDEX CONCURRENTLY` in a migration of its own
  without a transaction (goose: `-- +goose NO TRANSACTION`).
- Add a foreign key or `CHECK` to a large table as `NOT VALID`, then `VALIDATE CONSTRAINT` in a
  separate migration. Make a column `NOT NULL` through a validated `CHECK (column IS NOT NULL)`
  first.
- Backfill large tables in batches by primary key range, outside the schema migration, so no
  transaction holds locks for minutes.
- Write the down migration so it restores the previous schema, and say in the change description
  when it cannot restore data (a dropped column comes back empty).

## Verify

Run the migrations up, down and up again against a real PostgreSQL in a container, with rows in
the affected tables, and check the rows survive. Then regenerate query code and run the tests.
Report what was run and what it showed.
