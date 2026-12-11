# Testing

Follow the `testing` skill. Rust specifics:

- Put tests of the public API in `tests/` as integration tests: they compile against the crate as a
  user does. Unit tests in a `#[cfg(test)] mod tests` block next to the code cover private logic
  such as parsing and calculations.
- Name each test after the behavior: `fn rejects_minutes_above_59()`.
- Use `assert_eq!` and `assert!(matches!(result, Err(ParseError::Unit { .. })))` with exact
  expected values. Compare errors by variant, never by their `Display` text, unless the text is the
  behavior under test.
- Tests may use `unwrap()` and `expect()`. A test that returns `Result<(), Box<dyn Error>>` can use
  `?` instead.
- Table tests: an array of `(input, expected)` tuples in a loop, with the input in the failure
  message.
- Write a doc test (`/// # Examples`) for each public function of a library; `cargo test` runs it,
  so the example stays correct.
- Async tests use `#[tokio::test]`. Control time with `tokio::time::pause()` instead of sleeping.
- Use `proptest` for parsers and conversions where a round trip or an invariant holds for every
  input.
- Test against real services in containers (`testcontainers`), and give each test its own data so
  tests run in parallel.
- Run `cargo test --all-features`, and `cargo nextest run` when the project uses it.
