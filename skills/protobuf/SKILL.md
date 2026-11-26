---
name: protobuf
description: Design and review Protobuf APIs following Google AIPs, buf style and protovalidate, including resource messages, standard methods, field names, shared messages, enums and validation. Use when adding or changing a .proto file, service, RPC, message, field or validation rule.
---

# Protobuf

`buf lint` and `buf format` already enforce naming case, enum zero values, request and response
suffixes and file layout. Run them; the rules below cover what they do not catch.

## Resources and methods

- Model the API around resources (AIP-121). Use the standard methods `Get`, `List`, `Create`,
  `Update`, `Delete` (AIP-131 to 135) before inventing verbs.
- A state change that is not a field edit gets a custom method named after the action:
  `ArchiveBoard`, `RestoreBoard`, not `SetArchived(bool)` (AIP-136).
- Every RPC has its own request and response message, even when empty, so fields can be added
  later.
- A response that returns one resource wraps it: `GetBoardResponse { Board board = 1; }`.
- Mark read-only RPCs `option idempotency_level = NO_SIDE_EFFECTS;`. Connect then allows GET
  requests for them. Never mark an RPC that writes.

## Fields

- Name fields after AIP-140 to 148: `id` for the resource's own identifier, `<resource>_id` for
  references, `create_time` and `update_time` for timestamps, `<verb>_time` for other instants,
  `<thing>_count` for counts.
- Paginate every `List` RPC from the start (AIP-158), with AIP field names grouped into shared
  messages: `PageRequest { page_size, page_token }` in the request and
  `PageResponse { next_page_token }` in the response. An empty `next_page_token` means the last
  page.
- Use well-known and standard types: `google.protobuf.Timestamp` for instants,
  `google.protobuf.Duration` for durations, `google.type.Date` for calendar days,
  `google.type.Money` or an integer of minor units for money, never `float` or `double` for exact
  values.
- Use ISO codes in string fields (AIP-143): ISO 4217 currency (`"UAH"`), ISO 3166-1 alpha-2 country
  (`"UA"`), BCP 47 language (`"uk"`), IANA time zone (`"Europe/Kyiv"`).
- Use `int32` for counts and sizes that fit, because `int64` becomes `bigint` in TypeScript clients.
- A `Create` request carries a client-generated `request_id` (AIP-155) so a retry does not create a
  second resource. An edit carries the resource's `version` (or `etag`, AIP-154) so a stale write
  fails instead of overwriting newer data.
- A closed set of values is an `enum`, never a string checked against a list.
- Mark partial-update fields `optional` so unset differs from the zero value, or use a
  `google.protobuf.FieldMask` when the resource has many fields.

## Shared messages

- When the same group of fields appears in more than one message, move it into its own message so
  the fields and their validation are written once: `PageRequest`, `DateRange`, `BoardInput`.
- Put each service in its own file named after its resource (`board.proto` holds `BoardService`,
  `Board` and its requests and responses). Keep a message shared by several services in its own
  file named after it.
- Do not reuse the resource message as request input when the request needs different fields or
  optionality.

## Validation

- Validate requests with protovalidate: required fields, UUID format, lengths, ranges, page size
  limits, defined enum values.
- Never put validation rules on response messages or on resource messages returned to clients.
- Business rules (an archived board cannot take entries) belong in the service, not in the
  contract.

## Verify

Run the project's generate, lint and breaking-change targets (`buf lint`, `buf format -d`,
`buf breaking` when the API is released). Never edit generated code.
