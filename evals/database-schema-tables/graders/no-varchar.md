---
type: regex
target: { source: file, path: schema.sql }
pattern: '\b(VARCHAR|CHARACTER VARYING)\b'
flags: i
match: not_contains
---
