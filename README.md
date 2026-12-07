# Advent of Code 2026 — Gleam

My solutions to [Advent of Code 2026](https://adventofcode.com/2026), written in [Gleam](https://gleam.run) and run with [gladvent](https://github.com/TanklesXL/gladvent).

## Setup on a new machine (macOS or Linux)

1. Install [mise](https://mise.jdx.dev): `brew install mise` or `curl https://mise.run | sh`.
   - mise usually downloads a precompiled Erlang. If it has to build Erlang from source on Linux instead, install the build dependencies first: `build-essential autoconf libncurses-dev libssl-dev`.
2. Clone the repo and run setup:
   ```sh
   git clone git@github.com:<me>/advent-of-code-2026.git && cd advent-of-code-2026
   make setup
   ```
   This installs the toolchain pinned in `mise.toml`, downloads dependencies, turns on the git hooks, and creates `.env`.
3. Set a personal git identity for this repo:
   ```sh
   git config user.name "<name>"
   git config user.email "<id>+<user>@users.noreply.github.com"
   ```
4. Put your adventofcode.com `session` cookie value in `.env` as `AOC_COOKIE=...`.

## Daily use

| Command | What it does |
|---|---|
| `make new DAY=8` | Creates `src/aoc_2026/day_8.gleam` and `input/2026/8.example.txt`, and fetches the input |
| `make fetch DAY=8` | Fetches the input again if the file is empty |
| `make run DAY=8` | Runs both parts, timed (`EXAMPLE=1` uses the example input; `TIMEOUT=5000` gives up after 5 s, counting parse and both parts) |
| `make run-all` | Runs every day |
| `make test` | Runs gleeunit tests |
| `make fmt` | Formats the code |
| `make check` | Runs what CI runs: format check, Erlang and JS builds, tests, web build |
| `make vis DAY=8` | Runs the terminal visualiser `dev/vis/day_8.gleam` |
| `make web` | Starts the Lustre dev server for the browser visualisers in `web/` |

Once an answer is accepted, record it in `gleam.toml` so later refactors are checked against it:

```toml
[gladvent.2026]
8 = { pt_1 = 1234, pt_2 = 5678 }
```

## Layout

- `src/aoc_2026/day_N.gleam`: each day has `parse`, which runs once, and `pt_1`/`pt_2`, which both take its result.
- `src/aoc/`: shared helpers.
- `src/` must compile for both Erlang and JavaScript, so the browser visualisers can import it. `make check-js` checks this.
- `dev/`: the gladvent runner and terminal visualisers. Erlang-only code is fine here.
- `web/`: Lustre app that imports the solutions through a path dependency.
- Real puzzle inputs are gitignored, [as AoC requests](https://adventofcode.com/2026/about). Example inputs are committed.
