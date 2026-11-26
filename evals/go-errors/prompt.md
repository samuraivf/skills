---
description: Error wrapping, no comments, no log-and-return
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `board.go` in package `board` in the current directory. It needs a `Service` that depends on this repository and a
`*slog.Logger`:

```go
type Repository interface {
	Get(ctx context.Context, id uuid.UUID) (Board, error)
	Save(ctx context.Context, b Board) error
}
```

`Board` has `ID uuid.UUID`, `Name string`, `ArchivedAt *time.Time`. Add `Archive(ctx, id)`: it loads
the board, returns `ErrAlreadyArchived` if it is archived, sets `ArchivedAt` to now and saves it. Add
`IsAlreadyArchived(err error) bool` for callers. Write only that file, in the current directory.
