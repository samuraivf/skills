---
type: llm
---

The bug: `Totals` returns after `wg.Wait()` while the goroutine that reads the channel may still be
adding the last events, and it writes the map concurrently with the return.

PASS if the final message names this cause (the reader goroutine is not waited for before the map is
returned), the fix waits for that goroutine, and the message says which repeated or race-enabled run
proves the fix, either with its result or as a command the agent could not run.
FAIL if it names another cause, adds a sleep, or claims a run that the trace does not show.
