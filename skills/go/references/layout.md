# Layout

Follows [Organizing a Go module](https://go.dev/doc/modules/layout): commands under `cmd/`,
everything else under `internal/` so no other module imports it.

```text
cmd/
  main.go                   root command, signal context, log.Fatal on error
  <command>/
    <command>.go            New() *cli.Command, its action and its Fx options
    <command>_test.go
    config/config.go        the configuration sections this command needs
internal/
  config/                   every configuration section, with env and validate tags
  logger/ database/ ...     one package per module, each exposing an fx.Module
  domain/<concept>/         types shared by every layer: entities, value types, the error type
  services/<domain>/        business logic, one package per domain
  transport/                handlers
  transport/converters/     protobuf <-> service types, one file per domain
  database/
    migrations/  queries/  storage/ (sqlc output)  repository/
  testutils/                test setup only, one file per container or fake
```

## Rules

- Name packages after what they provide: `board`, `amount`, `logger`. Never `util`, `common`,
  `helpers`, `models` or `types`.
- Group shared domain packages under `internal/domain/` instead of placing them beside the modules,
  so the top level of `internal/` lists the application's parts.
- Keep configuration in `internal/config` and load it in the command action, before the
  application starts. No package reads environment variables on its own.
- Keep `main.go` small: it builds the command tree and reports the fatal error.
- Add a package when code has its own reason to change, not to reach a file count.
