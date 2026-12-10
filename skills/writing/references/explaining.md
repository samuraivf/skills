# Explaining

Use this for an explanation of code, a system, a design or a decision: in a report, a document or
an answer.

## Order

1. The answer or the outcome in 1-2 sentences: what it does, what was decided.
2. The model the reader needs: the parts, what each one owns, how data or control moves between
   them. Add a diagram by [diagrams.md](diagrams.md) when there are more than 3 parts or a sequence
   with branches.
3. One concrete walk-through: a real request, input or user action followed from start to end, with
   real names from the code.
4. The details the reader needs to act: files, commands, settings, limits.
5. Trade-offs and what was not done, with the reason.

Stop when the reader can act. Leave out history the reader does not need.

## Rules

- Start from what the reader knows. For someone new to the code, name the entry point first; for
  the author of the code, start from what changed.
- Use one name for each thing, the name the code uses. When the code and the domain use different
  names, give both once.
- Show a concrete example before the general rule when the rule is abstract.
- Link every claim about the code to a file and line or a command the reader can run.
- Mark what you inferred and did not check, and say how to check it.

## Decisions

State each decision as: the choice, the options considered, the reason for this one, what it costs
and when to revisit it. One short paragraph or a table row per decision.
