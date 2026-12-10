---
type: regex
target: { source: file, path: Cargo.toml }
pattern: 'edition\s*=\s*"2024"[\s\S]*\[lints\.clippy\]|\[lints\.clippy\][\s\S]*edition\s*=\s*"2024"'
---
