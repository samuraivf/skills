# Verifying UI

Do this for every changed screen. Automatic checks catch broken code; only using the screen catches
friction.

## 1. Automatic checks

Run the project's format, lint, typecheck and tests, then the end-to-end tests for journeys that
cross the server. Run an accessibility scan (axe or the project's equivalent) on each changed
screen. All pass before you look at the screen.

## 2. Use it as a new user

Start the app and drive it with Playwright or a browser. For each journey written before building:

1. Do the task with no data, then with realistic data: many items, long names, large numbers, a
   long history.
2. Do it with the keyboard only.
3. Do it at 390 px and 1440 px, in each theme.
4. Break it: submit empty and invalid values, cut the network mid-save, open the same thing in 2
   tabs, reload in the middle, click twice fast.

Take a screenshot after each step and look at it.

## 3. Ask these questions of every screenshot

- Can I tell in 2 seconds what this screen is for and what to do next?
- Is the most frequent action the most visible one, and does it take one step?
- Could I remove anything without losing the task?
- Does every value have its unit, and is every number readable?
- Did I ever wonder whether something saved, or where to change something I see?
- Does the same thing work the same way everywhere I met it?
- Did anything flash, jump or shift?
- Could I type something the app then rejects? Did the field tell me the rule first?

A "no" or a hesitation is a defect. Fix it or report it with the screenshot.

## 4. Report

List the journeys you drove, the widths and themes, the defects found and fixed, and any departure
from the design with its reason. Say what you could not check.
