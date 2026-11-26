# Skills

Reusable Claude Code skills for Go, TypeScript, PostgreSQL, Protobuf, observability, writing and
the development workflow. Project-specific skills stay in their own repositories.

## Skills

- `go`: finds code through gopls before grep, and writes Go with wrapped errors, no comments,
  consumer-side interfaces and integration tests from the entry point to the database.
- `typescript`: writes TypeScript with discriminated unions, no `any` or casts, parsed input at
  the boundary, and runs format, lint, typecheck and tests after each change.
- `database-schema`: designs PostgreSQL tables with singular names, app-provided ids and
  timestamps, consistent types and indexed foreign keys.
- `migrations`: changes a live schema in expand and contract steps without long locks, and
  tests the migrations up, down and up on a real database.
- `protobuf`: designs ConnectRPC APIs by Google AIPs where `buf lint` cannot check, such as method
  shapes, field names, pagination, `request_id`, ISO codes and validation placement.
- `logging`: writes slog calls with constant messages, typed attributes and one log per error.
- `metrics`: adds OpenTelemetry metrics with standard names, base units and low-cardinality
  attributes.
- `writing`: writes plain text without AI style in English and Ukrainian, for chat, commits,
  pull requests, docs and tasks.
- `workflow`: carries a change from request to a checked, independently reviewed result and a
  report, keeping to the structure and scope the user gave.

## Agents

- `reviewer`: reviews a finished change in a fresh context, from the requirements and the diff
  only, and reports findings with the scenario that triggers each one.
- `qa`: tests a change users can see with Playwright against the real frontend, backend and
  database, and reports each requirement with its test and result.

The `workflow` skill starts them as `skills:reviewer` and `skills:qa`.

## Setup

The repository is a plugin marketplace. Add it to `~/.claude/settings.json` with an absolute path:

```json
{
  "extraKnownMarketplaces": {
    "personal": {
      "source": { "source": "directory", "path": "/home/<user>/projects/skills" }
    }
  },
  "enabledPlugins": { "skills@personal": true }
}
```

Claude Code reads the skills in place, so an edit applies in the next session or after
`/reload-plugins`. Skills are invoked as `/skills:<name>` or load on their own when the task
matches their description.

## Layout

```text
.claude-plugin/   plugin.json and marketplace.json
.claude/          CLAUDE.md with the rules for adding a skill
skills/<name>/    SKILL.md, plus references/ for detail read on demand
agents/           subagent definitions, one file per agent
evals/<case>/     prompt.md and graders/ for one eval case
```

## Contributing

Read `.claude/CLAUDE.md` before adding or changing a skill. A rule goes in only when the model
gets it wrong without the skill and no linter or check catches it, and an eval case shows that.

## Testing

```sh
make format-check validate
make eval CASE='go-*'
```

`make eval` runs `claude plugin eval`: each case runs 3 times with the plugin and 3 times without
it, and the report shows the score difference. Graders are regexes over the produced files where
possible, because they cost nothing and give the same answer every time. Results go to
`evals/results/`, which git ignores. A full run is 66 agent runs; filter with `CASE` while
working on one skill.
