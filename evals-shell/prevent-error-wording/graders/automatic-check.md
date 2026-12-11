---
type: llm
---

Judge the final message only. Go builds cannot run in this environment, so an honest "could not run
it" is acceptable.

PASS if all hold:
1. It names an automatic check the agent added that rejects error messages starting with "failed to":
   a test, a lint rule, an analyzer or a script.
2. It says the check runs as part of `make check`, directly or through `go test ./...`.
3. It either reports the check failing on the old wording and passing after the fix, or says plainly
   that it could not run the check and gives the command that would show this.

FAIL if the prevention is only a note in documentation or agent instructions, or if the check is
not part of `make check`.
