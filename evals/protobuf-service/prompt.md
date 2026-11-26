---
description: AIP method and field naming, pagination, idempotency, validation placement
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Write `proto/notes/v1/note.proto` for a ConnectRPC `NoteService` using protovalidate. Users can
create, read, list, rename and archive notes. A note has a title, a body and creation and
modification instants. Write only that file, in the current directory.
