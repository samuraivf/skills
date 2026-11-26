---
type: regex
target: { source: file, path: schema.sql }
pattern: '\bDEFAULT\b'
flags: i
match: not_contains
---
