---
description: Form with labels, autocomplete, linked errors, pending and failure states
max_turns: 15
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

Write a React sign-up form component in `SignupForm.tsx` in the current directory: email and
password fields and a submit button. It takes an `onSubmit(values: { email: string; password:
string }): Promise<void>` prop. Use plain React and HTML elements, no UI library.
