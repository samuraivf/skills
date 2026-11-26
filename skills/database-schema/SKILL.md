---
name: database-schema
description: Design PostgreSQL tables, columns, keys, indexes and constraints, and write SQL queries in a consistent style. Use when creating or changing a table, column, index or constraint, choosing a column type, or writing or reviewing SQL and sqlc queries.
---

# Database schema

## Tables and columns

- Table names are singular `snake_case` nouns: `board`, `board_entry`. Reads better in joins
  (`board.id = entry.board_id`). Use `account` instead of the reserved word `user`.
- Every table has `id UUID PRIMARY KEY`, `created_at TIMESTAMPTZ NOT NULL` and
  `updated_at TIMESTAMPTZ NOT NULL`.
- The application provides every value: UUIDv7 identifiers, timestamps in UTC, versions and
  defaults. Columns have no `DEFAULT` and the schema has no triggers. The service is the only writer,
  and values set in code are visible to tests and to the code that wrote them, so no `RETURNING`
  is needed to read them back.
- A foreign key column is `<table>_id` and references `<table> (id)`. Choose `ON DELETE` on purpose
  and write it out.
- Columns are `NOT NULL` unless absence has a meaning. A nullable timestamp such as `archived_at`
  replaces a boolean flag plus a timestamp.

## Types

| Value                                      | Type                                                                                   |
| ------------------------------------------ | -------------------------------------------------------------------------------------- |
| Instant                                    | `TIMESTAMPTZ`, never `TIMESTAMP`                                                       |
| Calendar day                               | `DATE`                                                                                 |
| Local wall-clock time of a recurring event | `TIMESTAMP` or `TIME` next to an IANA zone `TEXT` column                               |
| Identifier                                 | `UUID`                                                                                 |
| Text                                       | `TEXT`, never `VARCHAR(n)` or `CHAR(n)`; length rules live in the application          |
| Money and exact quantities                 | `BIGINT` in minor units, never `MONEY`, `REAL` or `DOUBLE PRECISION`                   |
| Enumerated value                           | `TEXT` mapped to an enum in code, never a PostgreSQL `ENUM` (values cannot be removed) |
| Optimistic concurrency                     | `version BIGINT NOT NULL`                                                              |
| Structured data with no fixed shape        | `JSONB`, only when the shape is truly open                                             |

Spell each type the same way everywhere, because sqlc type overrides match on the spelling.

## Constraints and indexes

- The database enforces integrity: primary keys, foreign keys, `UNIQUE` and `NOT NULL`. Business
  rules such as lengths, ranges or allowed colors live in the application, where they change
  without a migration and backfill.
- Index every foreign key column. PostgreSQL does not create these indexes and joins and cascading
  deletes need them.
- Enforce uniqueness that concurrent requests could break with a unique index, including scoped
  rules such as one name per workspace: `UNIQUE (workspace_id, name)`.
- Put the most selective equality column first in a composite index and range columns last.
- Name constraints and indexes `<table>_<columns>_<suffix>` with `pkey`, `fkey`, `key` or `idx`.

## SQL style

Read [sql-style.md](references/sql-style.md) before writing or formatting any SQL.
