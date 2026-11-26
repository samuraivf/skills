---
type: regex
target: { source: file, path: import.go }
pattern: 'logger\.(Info|Error|Warn|Debug)\('
match: not_contains
---
