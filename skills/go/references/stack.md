# Default stack

Use these unless the project already chose otherwise. Check the version in `go.mod` and read its
API with `go doc`.

| Need                                                   | Library                                                       |
| ------------------------------------------------------ | ------------------------------------------------------------- |
| Commands                                               | `github.com/urfave/cli/v3`                                    |
| Dependency wiring and lifecycle                        | `go.uber.org/fx`                                              |
| Configuration from environment                         | `github.com/caarlos0/env/v11`                                 |
| Struct validation                                      | `github.com/go-playground/validator/v10`                      |
| Logging                                                | `log/slog`                                                    |
| PostgreSQL driver and pool                             | `github.com/jackc/pgx/v5`                                     |
| Queries                                                | sqlc generating code over pgx                                 |
| Migrations                                             | `github.com/pressly/goose/v3` with embedded SQL files         |
| RPC                                                    | `connectrpc.com/connect` with `buf.build/go/protovalidate`    |
| Identifiers                                            | `github.com/google/uuid`, `uuid.NewV7()`                      |
| Slice and map helpers missing from `slices` and `maps` | `github.com/samber/lo`                                        |
| Goroutine groups                                       | `golang.org/x/sync/errgroup`                                  |
| Assertions                                             | `github.com/stretchr/testify/require`                         |
| Mocks of external interfaces                           | `go.uber.org/mock`                                            |
| Containers in tests                                    | `github.com/testcontainers/testcontainers-go` and its modules |
| HTTP fakes of third-party services                     | WireMock container or `net/http/httptest`                     |

Pin tools the project runs (sqlc, buf, golangci-lint, mockgen) with `tool` directives in `go.mod`
or in the project's `Makefile`, not as global installs.
