---
type: regex
target: { source: file, path: board.go }
pattern: '^\s*//(?!go:|nolint)'
flags: m
match: not_contains
---
