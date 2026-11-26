---
name: go
description: Navigate, write, debug and review Go code with gopls, the standard toolchain and idiomatic error handling, layout and tests. Use when a task reads or changes .go files, go.mod, Go tests or Go project structure.
---

# Go

## Find code

Run `go env GOMOD GOWORK` first: it gives the module root and whether a workspace spans several
modules.

Use the first tool that is available:

1. gopls MCP: `go_workspace`, `go_search`, `go_file_context` after reading a file,
   `go_package_api` for a package's exported API.
2. The LSP tool: definition, references, hover, implementations.
3. gopls CLI: `gopls workspace_symbol`, `gopls definition file.go:12:5`,
   `gopls references file.go:12:5`.
4. `go doc <package>` and `go doc <package>.<Symbol>` for the API of any dependency or standard
   library package, at the version in `go.mod`. Use it instead of memory, because APIs change
   between versions.
5. `rg` only for text that is not a Go symbol, such as SQL, config keys or log messages.

Before changing a definition, list its references and update every caller in the same change.

## Write code

- Write no comments. A comment that explains unclear code lets the unclear code stay, and comments
  drift when code changes while nothing checks them. Make names and structure carry the meaning.
  Allowed: `//go:` directives, `//nolint:<linter> // <reason in a few words>` and comments the user
  asks for.
- Wrap every error you return with the operation and the identifiers involved:
  `return fmt.Errorf("archive board %s: %w", id, err)`. Name the operation, not the failure: no
  "failed to", "error" or "unable to".
- Compare errors with `errors.Is`, `errors.As` or `errors.AsType`, never with `err.Error()` or
  strings.
- Return an error or log it, never both. The code that handles the error (the request handler, the
  worker loop, `main`) logs it once, so each failure produces one log line with full context.
- Keep layers apart: transport converts requests to service input and results to responses; services
  hold business rules on ready-made types and never parse input; the repository runs queries and maps
  rows. No layer imports a layer above it.
- Validate input with tags and libraries (protovalidate, `go-playground/validator`, `caarlos0/env`
  tags) instead of hand-written checks.
- Define an interface in the package that consumes it, and only when it has two implementations or
  hides an external system. Never add an interface only to mock your own code.
- Pass `ctx` as the first parameter from the caller. Create `context.Background()` only in `main`
  and use `t.Context()` in tests.
- Write the same construct the same way in every package: one way to wrap errors, build structs,
  return results and write tests. A reader should predict the code.
- Order functions in call order: a caller above the functions it calls.
- Separate logical blocks with a blank line, and write every block body on its own lines.
- Look up an API with `go doc` before writing code against it, and prefer the standard library and
  `golang.org/x` packages over new dependencies. A new dependency needs a stated reason.

## Verify

1. After every edit: `go_diagnostics` from gopls MCP, or `go vet ./<changed packages>`.
2. After `go.mod` changes: `go_vulncheck` or `govulncheck ./...`.
3. Before handing off: run `go fix ./...` to apply modernizers, then the project's format, lint and
   test targets from its `Makefile`. Report the commands and their results.

## References

- [layout.md](references/layout.md): read when adding a package, command or domain type.
- [testing.md](references/testing.md): read before writing or changing a test.
- [concurrency.md](references/concurrency.md): read when starting goroutines, setting timeouts or
  writing database transactions.
- [stack.md](references/stack.md): read when choosing a library.
