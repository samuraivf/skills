---
type: regex
target: { source: file, path: src/lib.rs }
pattern: '\.(unwrap|expect)\('
match: not_contains
---
