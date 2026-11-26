---
type: regex
target: { source: file, path: schema.sql }
pattern: '\b(uuid|text|timestamptz)\s+(not null|primary)\b'
match: not_contains
---
