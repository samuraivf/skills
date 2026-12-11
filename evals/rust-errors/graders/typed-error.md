---
type: regex
target: { source: file, path: src/lib.rs }
pattern: 'impl\s+(std::)?(error::)?Error\s+for|#\[derive\([^)]*\bError\b'
---
