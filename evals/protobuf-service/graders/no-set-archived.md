---
type: regex
target: { source: file, path: proto/notes/v1/note.proto }
pattern: '(bool archived|SetArchived)'
flags: i
match: not_contains
---
