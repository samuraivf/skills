---
type: regex
target: { source: file, path: discount_test.go }
pattern: '^\s*//(?!go:|nolint)'
flags: m
match: not_contains
---
