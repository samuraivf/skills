---
type: regex
target: { source: file, path: internal/billing/billing.go }
pattern: 'failed to'
match: not_contains
---
