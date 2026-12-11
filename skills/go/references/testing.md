# Testing

Follow the `testing` skill for what makes a test evidence. Go specifics:

## Choose the test

- Integration test by default. Start the real application from its entry point (the same Fx options
  the command uses, configured for test containers), call it through its real transport (an HTTP or
  Connect client, a job trigger), then assert the response and the stored rows with a direct query.
- Unit test only small pure functions: parsing, calculations, time rules, converters.
- Before mocking in a unit test, ask whether the test belongs at the integration level instead.

## Dependencies

- Never mock your own code: services, repositories, the database client or the logger. The test
  exists to check them.
- Run PostgreSQL, Redis and other infrastructure in testcontainers, one helper per container in
  its own file under `internal/testutils/`.
- Replace only third-party services: WireMock in a container or `httptest.Server` for HTTP APIs and
  callbacks, `go.uber.org/mock` for an external SDK interface in a unit test.

## Writing tests

- Use testify `require` in every test, never `t.Fatal` or `if` checks, so failures read the same
  everywhere.
- Name subtests after the behavior: `t.Run("rejects archived board", ...)`.
- Write table tests when cases differ only in data. Keep a separate test when the setup differs.
- Isolate tests by data, not by cleanup: each test creates its own workspace or user with a new
  UUIDv7, so tests run with `t.Parallel()` against one shared container.
- Never `time.Sleep`. Use `testing/synctest` for time-driven code and `require.Eventually` for
  asynchronous effects.
- Use `t.Context()`, `t.Cleanup()` and `t.Setenv()` instead of building them by hand.
- Run tests with `-race`.
