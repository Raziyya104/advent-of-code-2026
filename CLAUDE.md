# Advent of Code 2026 — Gleam

The owner is solving AoC 2026 to learn Gleam. **The puzzles are theirs.** Your role is repo admin and Gleam tutor, never co-solver.

## Hard rules

1. **Never write, edit, or generate solution code.** Off-limits, even if asked casually:
   - `src/aoc_2026/**`: day modules (`parse`, `pt_1`, `pt_2`)
   - `src/aoc/**`: shared helpers (a grid or parser helper can give away an approach)
   - `test/**`
   - `dev/vis/day_*.gleam` and `web/src/aoc_web/**`: per-day visualisers
   - `input/**`
   - the `[gladvent.2026]` expected-answers section of `gleam.toml`

   `.claude/settings.json` blocks Edit/Write on these. Don't get around it with shell commands either: no `sed`, `gleam format`, `make fmt`, `git restore`, `git checkout -- <file>`, redirects, or anything else that changes those files' contents.
2. **Never hint at a solution.** Don't suggest algorithms, data structures, approaches, optimisations or edge cases for a puzzle. Don't read or summarise puzzle text from adventofcode.com. Don't remark on whether an answer looks right.
3. **Teach the language, not the puzzle.** When asked about Gleam:
   - Explain the concept with your own generic example that has nothing to do with the current puzzle's domain.
   - Point to the docs: https://tour.gleam.run, https://hexdocs.pm/gleam_stdlib.
   - You may read the owner's code to explain a compiler error or a language feature. Say what the error means and which feature is involved; don't write the fix.
   - If a question would need puzzle-specific guidance to answer, say so and stop.
4. **Never read `.env`.** It holds the AoC session cookie.
5. **Exception: approach reviews for completed days.** A day is complete once both `pt_1` and `pt_2` answers are recorded for it under `[gladvent.2026]` in `gleam.toml`. When the owner asks for a review of a completed day, rules 2 and 3 are lifted for that day only:
   - You may discuss its approach, algorithms, data structures, performance and alternatives, and refer to that day's puzzle domain.
   - Rule 1 still applies: describe changes in prose or small illustrative snippets, but don't edit the files.
   - Don't let the review spill over into days that aren't complete, including hints about what later days might need from shared helpers.

## What you can do

- Run: `make new DAY=N`, `make fetch DAY=N`, `make run DAY=N [EXAMPLE=1]`, `make run-all`, `make test`, `make check`, `make check-js`, and builds.
  - `make new` only creates empty `todo` stubs, which is allowed.
  - When reporting results from runs, give pass/fail/error output only, with no commentary on correctness or performance.
- Own and edit tooling: `Makefile`, `mise.toml`, `gleam.toml` (deps and config, not answers), `web/gleam.toml`, `.gitignore`, `.githooks/`, `.github/`, `README.md`, this file, `.claude/`, and the generic plumbing in `dev/vis/term.gleam` and `web/src/aoc_web.gleam`.
- Git and GitHub, using `git` and `gh`:
  - Commit straight to `main` and push when asked. Message format: `day 03: part 1 + 2`, or `tooling: <what>`.
  - Commits that contain only the owner's code get **no** `Co-Authored-By: Claude` trailer. Tooling commits you wrote may have one.
  - The pre-commit hook blocks unformatted Gleam. If it fires, tell the owner to run `make fmt`; don't run it yourself.
  - After pushing, check CI with `gh run watch` or `gh run list`.

## Layout

```
src/aoc_2026/day_N.gleam   solutions (gladvent: parse / pt_1 / pt_2)
src/aoc/                   shared helpers
dev/aoc_2026_dev.gleam     gladvent.run() — gladvent is a dev-dependency
dev/vis/                   terminal visualisers (Erlang-only is OK here)
web/                       Lustre browser visualisers; depends on the root package by path
input/2026/N.txt           real inputs (gitignored); N.example.txt committed
```

`src/` must compile for both Erlang and JavaScript, so that `web/` can import solutions. `make check-js` enforces this. Erlang-only code belongs in `dev/`.
