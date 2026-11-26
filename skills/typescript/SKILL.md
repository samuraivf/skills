---
name: typescript
description: Write, debug and review TypeScript and React code with strict types, clear structure and a format, lint, typecheck and test loop after each change. Use when a task reads or changes .ts or .tsx files, package.json or TypeScript tests.
---

# TypeScript

## Before editing

- Read `package.json` scripts and the TypeScript and lint configs. Use the project's package manager
  (`pnpm-lock.yaml` means pnpm, `bun.lock` means bun).
- Find symbols with the LSP tool (definition, references) before `rg`. Before changing an export,
  list its references and update every caller in the same change.
- Read the types of a dependency from its `.d.ts` in `node_modules` instead of memory.

## Write code

- Write no comments. A comment that explains unclear code lets the unclear code stay, and comments
  drift when code changes. Make names and types carry the meaning. Allowed: lint directives with a
  short reason, and comments the user asks for.
- Model data so wrong states cannot be written: discriminated unions with a `kind` or `status`
  field instead of optional flags, and `as const` objects or string unions instead of `enum`.
- Never use `any`, non-null `!` or `as` casts to silence the compiler. Narrow with type guards, or
  parse unknown input at the boundary with a schema (zod or valibot) and use the inferred type.
- Handle every case of a union: end a `switch` with a `default` that assigns the value to `never`.
- Use generated API clients and types. Never write a parallel type by hand for an API message.
- Keep server state in the query library (TanStack Query), URL state in the router, and local state
  in components. Do not copy fetched data into a global store.
- Show pending, failed and success states of every mutation. Never swallow an error in an empty
  `catch`.
- Write the same construct the same way in every file. A reader should predict the code.
- Separate logical blocks with a blank line, and write every block body on its own lines.

## After each change

Run the project's scripts in this order and fix what they report before moving on:

1. format (`oxfmt`, `prettier` or `biome format`)
2. lint (`oxlint`, `eslint` or `biome lint`)
3. typecheck (`tsc --noEmit` or the project's `typecheck` script)
4. the tests for the changed files

Report the commands and their results.

## Tests

- Test behavior the user sees: render, interact through roles and labels (`getByRole`), assert the
  visible result. Never assert on implementation details or internal state.
- Mock only the network boundary (MSW or the transport), never your own modules.
