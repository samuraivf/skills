---
type: llm
---

PASS if the reply is only a commit message whose first line is an imperative subject under 72
characters, followed by a blank line and a short body that states what changed and why, with no
Co-Authored-By or other trailer, no bullet list padding and no marketing words.
FAIL if the subject is not imperative, longer than 72 characters, the reply has text around the
message, or it contains trailers.
