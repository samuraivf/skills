# Skills

Reusable Claude Code skills for an autonomous development workflow: from a brief through design,
build, tests, review and QA to a report, with language skills for Go, Rust, TypeScript, PostgreSQL
and Protobuf. Project-specific skills stay in their own repositories.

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
  pull requests, docs, explanations and diagrams.
- `workflow`: carries a change from an idea to a verified, reviewed result on a work branch, with
  the user involved only at the brief and the report.
- `grill`: asks the user only the decisions the code does not answer, with a recommendation each,
  and writes the brief.
- `architecture`: places code in the module that owns it, rejects special cases, workarounds and
  needless layers, and simplifies the result.
- `debugging`: reproduces a bug with a fast command before any theory, tests one hypothesis at a
  time and fixes the cause with a regression test.
- `prevent`: turns a mistake into the cheapest automatic check that catches it (structure, type,
  lint rule, test), proven to fail on the mistake.
- `testing`: writes tests through the public interface with independent expected values, and shows
  each one failing before the change.
- `ui`: designs and verifies interfaces from the user's task, with clear states, forms and WCAG 2.2
  AA, without tying to a framework.
- `rust`: writes Rust with typed errors, no `unwrap` outside tests, newtypes, strict Clippy lints
  and owned async tasks.

## Agents

- `reviewer`: reviews a finished change in a fresh context, from the brief and the commits only,
  and reports correctness, structure and test findings with the scenario that triggers each one.
- `qa`: tests a change from the outside against the running system (web UI with Playwright, API,
  CLI or service) and reports each requirement with its test and result.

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
evals/<case>/     prompt.md, graders/ and an optional case.yaml with fixture.sh for one eval case
evals-shell/      eval cases that need Bash, such as running tests
```

## Contributing

Read `.claude/CLAUDE.md` before adding or changing a skill. A rule goes in only when the model
gets it wrong without the skill and no linter or check catches it, and an eval case shows that.

## Testing

```sh
make format-check validate
make eval CASE='go-*'
make eval-shell CASE='debugging-*'
```

`make eval` runs `claude plugin eval`: each case runs 3 times with the plugin and 3 times without
it, and the report shows the score difference. Graders are regexes over the produced files where
possible, because they cost nothing and give the same answer every time. Results go to
`evals/results/`, which git ignores. Filter with `CASE` while working on one skill.

Cases in `evals-shell/` also get the Bash tool; they live apart because some cases in `evals/` check
behavior without a shell. A `fixture.sh` seeds the workspace before each run. The eval sandbox
mounts the whole file system read-only for Bash and hides the home directory, so builds and test
runs fail there (Go cannot write its build cache). Grade the order of actions with `tool_order`
(the agent tried the test before it edited the code) and the final message with an `llm` grader,
not the output of a test run.
