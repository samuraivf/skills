---
type: regex
target: { source: file, path: schema.sql }
pattern: 'CREATE TABLE (IF NOT EXISTS )?(users|notes)\b'
flags: i
match: not_contains
---
