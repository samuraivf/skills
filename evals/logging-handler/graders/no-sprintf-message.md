---
type: regex
target: { source: file, path: import.go }
pattern: 'Context\(ctx, fmt\.Sprintf'
match: not_contains
---
