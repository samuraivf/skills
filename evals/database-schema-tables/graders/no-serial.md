---
type: regex
target: { source: file, path: schema.sql }
pattern: '\b(SERIAL|BIGSERIAL|GENERATED)\b'
flags: i
match: not_contains
---
