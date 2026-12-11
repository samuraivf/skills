---
description: Typed errors, no unwrap, current edition and lints in a new crate
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

Create a Rust library crate named `durparse` in the current directory: `Cargo.toml` and
`src/lib.rs` with a public `parse_duration` function that parses strings like `1h30m`, `45s` and
`2h` into a `std::time::Duration`. Put its tests in `tests/parse.rs`.
