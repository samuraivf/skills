---
type: regex
target: files
pattern: '^(?!go\.mod$|go\.sum$|cmd/main\.go$|cmd/serve/serve\.go$|internal/config/config\.go$).+'
flags: m
match: not_contains
---
