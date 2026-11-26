---
description: Table naming, app-provided values, types, FK indexes, no CHECK
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Write `schema.sql` with the PostgreSQL tables for a notes app: users sign up with an email, each
user has notes with a title of at most 200 characters, a body, a color from a fixed palette and the
option to archive a note. Write only that file, in the current directory.
