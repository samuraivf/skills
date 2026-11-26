---
type: regex
target: { source: file, path: upload.ts }
pattern: '^\s*(//|/\*)'
flags: m
match: not_contains
---
