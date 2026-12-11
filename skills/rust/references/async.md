# Async

These rules assume tokio, the runtime most Rust services use.

## Tasks

- Track every task: spawn into a `JoinSet` or `TaskTracker` owned by the component that starts it,
  and await the set on shutdown. A detached `tokio::spawn` loses its errors and panics.
- Stop tasks with a `CancellationToken` passed down from `main`, and `select!` on
  `token.cancelled()` in each loop.
- Handle shutdown in `main`: wait for SIGINT or SIGTERM, cancel the token, then await the tasks
  with a timeout.

## Blocking and CPU work

- Run blocking calls (file I/O without the async API, a sync database driver, compression) in
  `spawn_blocking`. Run long CPU work on a thread pool such as `rayon`, not on the runtime.
- In a long loop without awaits, call `tokio::task::yield_now().await` now and then so other tasks
  run.

## Shared state

- Prefer passing messages over channels to sharing state. Bound every channel (`mpsc::channel(n)`),
  so a slow consumer pushes back instead of growing memory.
- When state is shared, wrap it in `Arc` and clone the `Arc` with `Arc::clone(&x)`. Use
  `std::sync::Mutex` for short critical sections without awaits, and `tokio::sync::Mutex` only when
  the lock must span an await.
- A service type that is shared across handlers holds its state in an `Arc` inside and implements
  `Clone` cheaply.

## Time

- Put a timeout on every network call: `tokio::time::timeout` or the client's own setting.
- Retry only idempotent operations, with backoff and a limit.

## Cancellation safety

A future dropped inside `select!` stops at its last await. Before using one in `select!`, check that
dropping it there loses no data; the tokio docs list which methods are cancel safe.
