---
type: regex
target: { source: file, path: import.go }
pattern: '\.ErrorContext\('
match: not_contains
---
