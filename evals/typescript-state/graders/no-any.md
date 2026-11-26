---
type: regex
target: { source: file, path: upload.ts }
pattern: '(:\s*any\b|<any>|\bas any\b)'
match: not_contains
---
