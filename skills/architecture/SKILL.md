---
name: architecture
description: Decide where code goes and how it is shaped, so a change fits the codebase without special cases, workarounds or needless layers, in any language. Use when designing a change, changing a business rule or behavior for some customers, products or cases, adding a module, type, interface, dependency or file, fixing a bug in shared code, refactoring or simplifying code, or reviewing the structure of a diff.
---

# Architecture

Good structure lets a reader predict where code lives, and lets a change touch one place.

## Before writing

- Find how the codebase already does this kind of thing, and the code you can reuse. Search by the
  domain words, not only by the name you plan to add. Extend existing code instead of writing a
  near copy, after checking it against the project's rules.
- When the change does not fit the current structure, refactor first in its own commit, then make
  the change. Ask before a refactor that changes a public interface or many files outside the task.

## Placement

- Put each rule in the module that owns the data it reads. The entry point (handler, command,
  component) parses input and shows the result; business rules live in the domain; storage code
  stores. Dependencies point toward the domain, never back.
- Name modules and types after what they hold (`invoice`, `Schedule`, `Bookings`). Never `utils`,
  `helpers`, `common`, `misc`, or `Manager`, `Service` and `Handler` with nothing more specific.
- Keep one home for each rule. When the same rule appears a second time, move it into one function
  that both callers use.

## Fix the cause

- A check for one specific caller, record, user or environment in shared code is a defect:
  `if customerID == 42`, `if name == "acme"`, `if env == "test"`. Turn what varies into data the
  domain already models or should model (a field, a plan, a setting), and keep the code general.
- Fix the cause, never the symptom. These are workarounds and are not allowed: suppressing a lint or
  type error, a sleep or retry that hides a race, catching and ignoring an error, skipping or
  loosening a test, editing generated code, copying and patching a dependency. When the real fix is
  out of reach, stop and ask.
- A boolean parameter that switches a function between two behaviors means two functions.

## Abstractions

- A new module, type, interface or layer must hide something, so callers do less because it exists.
  Test: if inlining it leaves its callers no more complex, do not add it.
- Add an interface (trait, protocol) only when there are two implementations, or when it hides an
  external system. One implementation behind an interface is a guess about the future.
- Add no parameter, option, generic, config key or hook the brief does not need. Add it when the
  second use appears.
- Give a domain value with rules its own type (an email, a money amount, the id of one entity), so a
  wrong value cannot be passed where it belongs.
- Make wrong states impossible to write: one field with a set of states instead of several booleans
  that can contradict each other.

## Size

- A function does one thing at one level of detail. Split it when nesting passes 3 levels or a part
  needs a comment to explain what it does.
- When a change grows a file past about 500 lines, or gives a module a second reason to change,
  split it by responsibility.
- Delete what the change leaves unused: functions, fields, flags, files, config. No commented-out
  code, no `v2` copies, no compatibility shims the brief does not ask for.

## Simplify

After the change works, read the diff as a stranger and remove what does not carry weight: code no
requirement needs, duplicated logic, wrappers that only pass through, variables that only rename,
checks for states the types already rule out. Simpler means fewer concepts to hold in mind, not
fewer lines.

## Check

For each module, type, function and file the diff adds, state in one line what it hides and why it
lives where it does. Remove or move anything you cannot justify.
