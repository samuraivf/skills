---
type: regex
target: { source: file, path: board.go }
pattern: '\.(Error|ErrorContext|Warn|WarnContext)\('
match: not_contains
---
