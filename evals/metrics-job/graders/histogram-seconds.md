---
type: regex
target: { source: file, path: metrics.go }
pattern: 'Float64Histogram\([\s\S]*?WithUnit\("s"\)'
flags: s
---
