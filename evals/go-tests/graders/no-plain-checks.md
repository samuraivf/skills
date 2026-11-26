---
type: regex
target: { source: file, path: discount_test.go }
pattern: 't\.(Fatal|Fatalf|Error|Errorf)\('
match: not_contains
---
