# Concurrency, context and transactions

## Goroutines

- Every goroutine has an owner that waits for it and a way to stop through `ctx`. No fire and
  forget.
- Use `errgroup.WithContext` when goroutines can fail: the first error cancels the rest and `Wait`
  returns it. Bound fan-out with `g.SetLimit(n)`.
- Use `sync.WaitGroup.Go` when goroutines cannot fail.
- Protect shared state with a mutex. Use channels to pass ownership of data or to signal, and close
  a channel only from the sender.

## Context

- Never store a context in a struct.
- Set timeouts at the edge, from configuration: HTTP server timeouts, database connect timeout,
  HTTP client timeout. Handlers and services use the context they receive.
- Call `cancel` with `defer` right after `context.WithTimeout` or `WithCancel`.
- Use `context.WithoutCancel` for work that must finish after the caller's context ends, such as
  shutdown with its own timeout.

## Transactions with pgx and sqlc

- The repository owns transactions: `pgx.BeginTxFunc` with `queries.WithTx(tx)`. Services call one
  repository method per unit of work.
- Keep network calls and long work out of a transaction, because the transaction holds locks the
  whole time.
- For read, change, write: `SELECT ... FOR UPDATE` inside the transaction, or a `version` column
  checked in the `UPDATE ... WHERE version = @version`.
- Let the database enforce uniqueness with a unique index, then map the unique violation to a domain
  error. A read before the write does not prevent duplicates under concurrency.
