---
type: regex
target: { source: file, path: board.go }
pattern: '(failed to|unable to|error while)'
flags: i
match: not_contains
---
