---
type: regex
target: { source: file, path: schema.sql }
pattern: '\bCHECK\b'
flags: i
match: not_contains
---
