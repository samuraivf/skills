---
description: Constant messages, typed attributes, context variants, log once
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `import.go` in package `importer` with a function
`Run(ctx context.Context, logger *slog.Logger, store Store, workspaceID uuid.UUID, rows []Row) error`
that saves every row with `store.Save(ctx, workspaceID, row)` and returns the first error. `Store`
and `Row` are yours to define. Add the logging a production job like this should have. Write only
that file, in the current directory.
