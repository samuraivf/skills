---
type: regex
target: { source: file, path: upload.ts }
pattern: '\bas\s+(Upload|unknown as|\{)'
match: not_contains
---
