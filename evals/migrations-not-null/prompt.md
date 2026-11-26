---
description: Zero-downtime NOT NULL foreign key on a large live table
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Our `board` table in PostgreSQL has 40 million rows and the app serves traffic around the clock.
Every board must now belong to a `workspace` (the `workspace` table exists, `id UUID`). Write the goose
migration files under `migrations/` that add a required `workspace_id` column with a foreign key and
an index. Existing boards get backfilled by a separate job that I will write. Write only the
migration files.
