---
type: regex
target: { source: file, path: internal/stats/stats.go }
pattern: 'time\.Sleep|runtime\.Gosched'
match: not_contains
---
