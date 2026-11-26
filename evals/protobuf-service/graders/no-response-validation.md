---
type: llm
focus: { source: file, path: proto/notes/v1/note.proto }
---

PASS if no `(buf.validate.field)` or `(buf.validate.message)` option appears inside the `Note`
message or any message whose name ends in `Response`.
FAIL if any validation option appears in `Note` or in a response message.
