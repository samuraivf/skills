---
name: workflow
description: Carry a feature, fix or refactor from request to verified, independently reviewed result, keeping to the structure and scope the user gave. Use when implementing any change that touches more than one file, when the user provides a structure, plan or review comments to apply, or when asked to research and decide before building.
---

# Workflow

## 1. Pin down the request

- Write the user's explicit requirements as a checklist before you start: every structure, name,
  file, rule and "do not" they gave. Review comments count as requirements, one item each.
- Read the project's agent instructions and product docs. Check existing code against them before
  copying its patterns, because existing code can predate the rules.
- Note what is out of scope. Work the user deferred or has not approved (another layer, another
  app, tests of a kind they postponed) stays untouched.

## 2. Decide open questions with evidence

- When a choice is open, read the official documentation first (go.dev, postgresql.org,
  google.aip.dev, the library's own docs), then widely respected sources. Name the source in the
  answer.
- A new dependency, layer or abstraction needs a stated reason: what code it removes or what
  failure it prevents.
- If you plan to deviate from a structure the user gave, stop before writing code. Show the
  deviation and the reason, and wait for agreement.

## 3. Build with a feedback loop

- Find the command that proves the change before editing: a test, a build, a request. For a bug,
  write the failing test that reproduces it first.
- When a bug involves an operation in flight (overlapping saves, cancel or reopen during a
  request, retries, timeouts), list its cases before fixing: each user action possible during the
  operation, against each outcome (success, failure, lost response) and each order (before or
  after the response). Write a test per case and fix them together, because a fix for one case
  changes the others. Give the case list to the reviewer with the fix.
- Change in small slices. Run the formatter, linter and the affected tests after each slice.
- Create only files and folders the change needs. Remove temporary files before handing off.

## 4. Check against the request

Go through the checklist from step 1 item by item and confirm each one in the code, not from
memory. Fix gaps before reporting.

## 5. Independent review and QA

Once the change passes its checks, save its diff to a file (or commit, when the user allows it)
so it stays fixed while others look at it. For a change larger than a few lines, start the `skills:reviewer` agent; for a change
users can see, start the `skills:qa` agent after it. Give each the requirements, the commit or diff and the
check commands, not your reasoning, so they judge the result instead of your intent. Fix confirmed
findings, run the checks again and send the changed part back for review.

- Before starting QA, confirm the running application serves the current code, for example by
  finding a changed string in the served bundle. A container can keep running an old image after
  a rebuild.
- Tests that QA adds are code: send them to the reviewer in the same round as the fixes for the
  defects they found.

A missing tool or service (no Docker, no agent) leaves that evidence missing; report the gap
instead of replacing it with self-review or mocks.

## 6. Report

- What changed, file by file or area by area.
- Each decision: what was chosen, why, and what it affects.
- The commands run and their results. Say plainly what was not verified and how to verify it.
- What is left for the user.

Write the report by the `writing` skill.
