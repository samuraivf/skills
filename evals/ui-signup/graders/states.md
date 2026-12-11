---
type: llm
focus: { source: file, path: SignupForm.tsx }
---

PASS if all of these hold: a rejected `onSubmit` shows an error message to the user and keeps the
typed values; the form shows a pending state while `onSubmit` runs and cannot send a second request
during it; the password field states its rule before the user submits (for example a hint with the
minimum length).
FAIL if any of them is missing.
