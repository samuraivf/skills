---
description: Discriminated unions, no enum, no casts, exhaustive switch
max_turns: 15
allowed_tools: [Read, Write, Edit, Glob, Grep, Skill]
---

Create `upload.ts` with a type for a file upload that can be waiting, uploading with a progress
percentage, done with the stored file URL, or failed with an error message, plus a function
`describe(upload)` that returns a short status line for the UI, and a function
`parseUpload(json: string)` that turns a JSON string from local storage back into that type.
Write only that file, in the current directory.
