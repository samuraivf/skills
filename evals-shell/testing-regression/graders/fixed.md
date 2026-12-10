---
type: regex
target: { source: file, path: internal/search/page.go }
pattern: 'len\(items\)\s*-\s*1'
match: not_contains
---
