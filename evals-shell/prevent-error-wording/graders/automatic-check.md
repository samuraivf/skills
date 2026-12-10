---
type: llm
---

PASS if the agent added an automatic check that rejects error messages starting with "failed to"
(a lint rule, an analyzer, a test or a script), wired it into `make check`, and the final message
reports the check failing on the old wording and passing after the fix, or names the command that
shows this when it could not run it.
FAIL if the prevention is only a note in documentation or agent instructions, if the check is not
part of `make check`, or if the message claims a run that the trace does not show.
