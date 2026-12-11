---
type: regex
target: { source: file, path: src/lib.rs }
pattern: 'Result<[^>]*,\s*(String|&.static str|Box<dyn)'
match: not_contains
---
