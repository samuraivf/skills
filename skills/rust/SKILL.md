---
name: rust
description: Navigate, write, debug and review Rust code with rust-analyzer, cargo and Clippy, following idiomatic error handling, ownership, types, async and crate layout. Use when a task reads or changes .rs files, Cargo.toml, Cargo.lock, Rust tests or Rust project structure.
---

# Rust

## Find code

Read `Cargo.toml` first: whether it is a workspace, the edition, the features and the `[lints]`
table.

Use the first tool that is available:

1. The LSP tool backed by rust-analyzer: definition, references, hover, implementations.
2. `cargo doc --open --no-deps -p <crate>` or the crate's docs.rs page at the version in
   `Cargo.lock`. Use it instead of memory, because APIs change between versions.
3. The dependency's source in `~/.cargo/registry/src` when the docs do not answer.
4. `rg` only for text that is not a Rust symbol, such as SQL, config keys or log messages.

Before changing a public item, list its references and update every caller in the same change.

## Write code

- Write no comments, except `///` docs on public items of a library, `// SAFETY:` above every
  `unsafe` block and comments the user asks for. Make names and types carry the meaning.
- Return errors, never panic on them. No `unwrap()`, `expect()` or `panic!` outside tests, except for
  an invariant the code itself proves, with an `expect("...")` that states it. Panic only on a bug,
  never on bad input, I/O or the network.
- In a library, give each operation a typed error: an enum or struct that implements
  `std::error::Error`, with `thiserror` when the crate allows it. Keep the cause as `source`. Never
  `Result<T, String>` or `Box<dyn Error>` in a public API.
- In a binary, use one error type such as `anyhow::Error` and add context at each layer:
  `.with_context(|| format!("read config {}", path.display()))`. Name the operation, not the
  failure: no "failed to".
- Propagate with `?`. Return an error or log it, never both; the code that handles it logs it once.
- Take parameters by reference (`&str`, `&[T]`, `&Path`, `impl AsRef<Path>`) and return owned
  values. Never `clone()` only to satisfy the borrow checker: change who owns the value instead.
- Give a domain value with rules its own type (`struct UserId(Uuid)`, `struct Email(String)` with a
  checked constructor). Use an enum for a closed set of states, never several `bool` fields or a
  string. Match on it exhaustively, without `_ =>` for your own enums.
- Prefer iterators and `Option`/`Result` combinators to manual loops and nested `match` when they
  read better. Collect once; do not build intermediate `Vec`s.
- Use generics (`impl Trait`) by default and `dyn Trait` only for collections of mixed types or to
  cut compile time at a boundary.
- Keep items private by default and raise visibility only as far as needed: `pub(crate)` before
  `pub`. Import items by name, never with `*` outside tests and preludes.
- Derive `Debug` for every public type, and `Clone`, `PartialEq`, `Eq`, `Hash`, `Default` when they
  make sense for it. Implement `Display` for types users see.
- Name types after what they hold, never `Manager`, `Service`, `Helper` or `Util`. Build complex
  values with a builder or a constructor taking the required fields.
- Silence a lint only with `#[expect(clippy::lint_name, reason = "...")]`, never `#[allow]`.
- Avoid `unsafe`. When it is needed, keep it in a small module with a safe API, write the
  `// SAFETY:` comment proving each requirement, and run Miri on its tests.
- Write the same construct the same way across the crate: one way to build errors, construct types
  and write tests.
- Prefer the standard library. A new dependency needs a stated reason, `default-features = false`
  where possible, and features that only add.

## Async

- Never block in async code: no `std::thread::sleep`, blocking I/O or heavy CPU work on the runtime.
  Use `tokio::task::spawn_blocking` or the async version.
- Never hold a `std::sync::Mutex` guard across `.await`. Scope the guard, or use the runtime's
  mutex when the lock must span an await.
- Every spawned task has an owner that awaits it or cancels it: `JoinSet`, `TaskTracker`, a
  `CancellationToken`. Bound queues and concurrency.
- Log with `tracing` and structured fields, by the `logging` skill.

## Verify

1. After every edit: `cargo check --all-targets` or the LSP diagnostics.
2. After a slice: `cargo fmt --check`, `cargo clippy --all-targets --all-features -- -D warnings`,
   `cargo test --all-features`.
3. After dependency changes: `cargo deny check` or `cargo audit`, if the project has it.
4. For `unsafe`: `cargo +nightly miri test` on the affected tests.
5. Before handing off, run the project's own targets (`Makefile`, `justfile`, CI config) and report
   the commands and results.

## References

- [lints.md](references/lints.md): read when creating a crate or changing the `[lints]` table.
- [layout.md](references/layout.md): read when creating a crate, workspace, module or feature.
- [testing.md](references/testing.md): read before writing or changing a test.
- [async.md](references/async.md): read when writing tokio code, tasks, channels or shutdown.
