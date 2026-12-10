# Layout

## Crates

- Use the latest stable edition (`edition = "2024"`) for new crates, and set `rust-version` to the
  oldest compiler the project supports.
- A binary keeps `main.rs` thin: parse arguments and config, build the dependencies, call into the
  library part (`lib.rs`) and turn the result into an exit code. The logic lives in the library, so
  integration tests can reach it.
- Split a crate when a part has its own reason to change and other crates use it, or to cut compile
  time. Not to mirror layers.

## Workspaces

- Put member crates side by side in `crates/<name>`, never nested in each other.
- The root `Cargo.toml` holds `[workspace]` with `resolver = "3"`, and shares settings through
  `[workspace.package]` (edition, rust-version, license), `[workspace.dependencies]` (every external
  version, once) and `[workspace.lints]`. Members use `x.workspace = true`.

## Modules

- Name modules after the domain they hold (`billing`, `schedule`), never `utils`, `helpers` or
  `common`.
- Use `foo.rs` with `foo/` for submodules, not `foo/mod.rs`, unless the crate already uses
  `mod.rs`.
- Keep the public API in `lib.rs` through `pub use`, so the module tree can change without breaking
  users. Re-export a dependency whose types appear in your public API.
- Do not expose types from a dependency you may replace; wrap them.

## Features

- Features only add. Enabling one never removes an API or changes behavior of code that compiled
  without it.
- Keep the default features small. Name optional dependencies through `dep:`.

## Types

- Implement standard traits instead of custom methods: `From`/`TryFrom` for conversions, `FromStr`
  for parsing, `Display` for user-facing text, `Default` for an empty value, `IntoIterator` for
  collections.
- Name conversions by cost: `as_` (free, borrowed), `to_` (costly), `into_` (consumes self). Getters
  have no `get_` prefix.
- Make public types `Send` and `Sync` when they can be, and test it with a compile-time assertion.
