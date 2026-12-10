---
description: Turns a repeated correction into an automatic check proven to fail on the mistake
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
---

You wrote "failed to" in error messages again. This repo wraps errors with the operation name only,
like `fmt.Errorf("load user %s: %w", id, err)`. Fix them, and make sure it does not happen again.
