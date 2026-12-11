# Lints

Every crate sets its lints in `Cargo.toml`, so `cargo clippy` enforces them everywhere. In a
workspace, put the table in the root under `[workspace.lints]` and add `lints.workspace = true` to
each member.

```toml
[lints.rust]
ambiguous_negative_literals = "warn"
missing_debug_implementations = "warn"
redundant_imports = "warn"
redundant_lifetimes = "warn"
trivial_numeric_casts = "warn"
unsafe_op_in_unsafe_fn = "warn"
unused_lifetimes = "warn"

[lints.clippy]
complexity = { level = "warn", priority = -1 }
correctness = { level = "warn", priority = -1 }
pedantic = { level = "warn", priority = -1 }
perf = { level = "warn", priority = -1 }
style = { level = "warn", priority = -1 }
suspicious = { level = "warn", priority = -1 }

allow_attributes_without_reason = "warn"
clone_on_ref_ptr = "warn"
empty_drop = "warn"
empty_enum_variants_with_brackets = "warn"
empty_structs_with_brackets = "warn"
if_then_some_else_none = "warn"
map_err_ignore = "warn"
redundant_type_annotations = "warn"
renamed_function_params = "warn"
semicolon_outside_block = "warn"
undocumented_unsafe_blocks = "warn"
unnecessary_safety_comment = "warn"
unnecessary_safety_doc = "warn"
unwrap_used = "warn"
expect_used = "warn"
unused_result_ok = "warn"
```

Source: Microsoft Pragmatic Rust Guidelines (M-STATIC-VERIFICATION), with `unwrap_used` and
`expect_used` added to enforce the error rule in SKILL.md. CI runs Clippy with `-D warnings`, so a
warning fails the build.

For a crate published to crates.io, also add `cargo = { level = "warn", priority = -1 }`: it
requires the metadata crates.io shows (description, license, repository, keywords, categories).

Tests may use `unwrap` and `expect`: allow them in `clippy.toml` with `allow-unwrap-in-tests = true`
and `allow-expect-in-tests = true`.

## Silencing a lint

Use `#[expect(clippy::lint_name, reason = "...")]` on the smallest item. `expect` warns when the lint
no longer fires, so stale suppressions get removed. Never silence a lint for a whole crate to make a
change pass; fix the code or ask.

## Other checks

- `rustfmt`: formatting. Keep the default style; a `rustfmt.toml` only for the edition or settings
  the project already uses.
- `cargo deny` or `cargo audit`: advisories and licenses in dependencies.
- `cargo hack --feature-powerset check`: each feature combination builds, for libraries with
  features.
- `cargo machete` or `cargo udeps`: unused dependencies.
- Miri: undefined behavior in `unsafe` code.
