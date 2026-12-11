# Commits

A commit history is read by someone asking "why is this line here?" a year later. Each commit
answers that for its change.

## What goes in one commit

- One logical change: a feature slice, a fix, a refactor, a dependency update. A refactor the change
  needs goes in its own commit before it, so each diff shows one kind of change.
- Each commit builds and passes the project's checks, so `git bisect` can stop on any of them.
- Formatting of untouched code, generated files from another change and unrelated cleanups go in
  separate commits.

## Subject

- Imperative mood, under 72 characters, no trailing period: "Archive boards instead of deleting
  them", not "Archived boards" or "Board archiving changes".
- Name the behavior or the reason, not the files: "Reject durations above 24 hours", not "Update
  parse.rs".
- Follow the repository's convention. Use a Conventional Commits prefix (`feat:`, `fix:`,
  `refactor:`) only when the log already uses it.

## Body

Write a body unless the subject says everything. Wrap at 72 characters. Answer:

- Why: the problem or requirement, the symptom for a bug, and the cause.
- What it affects: behavior users see, data, APIs, migrations, configuration.
- What was considered: an approach you rejected and why, when a reader would ask.
- How it was verified, when that is not the tests in the diff.

Do not repeat the diff line by line. Name the brief or issue when there is one
(`Brief: docs/briefs/note-sharing.md`).

## Example

```text
Wait for the totals reader before returning

Totals returned after the senders finished, while the goroutine that
sums the channel could still be adding the last events. Callers then
read a map that was still being written: TestTotals failed about 1 in
40 runs in CI, and the race detector reported the write.

Sum in the calling goroutine instead of a second one, so the result is
complete when Totals returns. go test -race -count=500 passes.
```
