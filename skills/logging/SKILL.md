---
name: logging
description: Write structured log statements and choose levels, messages and attributes so logs are searchable and safe. Use when adding, changing or reviewing log calls in any language, especially Go log/slog.
---

# Logging

## Each statement

- Log a constant message and put every variable in attributes:
  `logger.InfoContext(ctx, "board archived", slog.String("board_id", id))`. Never format values into
  the message, because a constant message is what people search and count by.
- Messages are short, lowercase and describe what happened: `"payment captured"`, not
  `"Successfully captured the payment!"`.
- Attribute keys are `snake_case` and mean the same thing everywhere: `user_id`, `board_id`,
  `duration`, `error`. Reuse an existing key before creating a new one.
- Use typed attribute constructors (`slog.String`, `slog.Int64`, `slog.Duration`, `slog.Any("error",
  err)`) instead of alternating key and value arguments.
- Use the `Context` variants (`InfoContext`, `ErrorContext`) so request attributes and trace IDs
  added by handlers reach every line.

## Levels

- `Error`: an operation failed and someone may need to act. Logged once, where the error is
  handled, never where it is returned.
- `Warn`: something unexpected that the code recovered from, such as a retry that succeeded.
- `Info`: state changes worth seeing in production: startup, shutdown, a job run, a business event.
- `Debug`: detail for local investigation. Production runs at `Info`.

## What never goes into a log

Passwords, tokens, cookies, authorization headers, API keys, full request or response bodies, note
text and other free-form user content. Log an identifier instead of the value. Implement
`slog.LogValuer` on types that hold secrets so they print redacted.

## Not here

The logger's setup (handler choice, JSON in production and text locally, service name, version and
environment attributes) is done once per project and lives in the project's logger package.
