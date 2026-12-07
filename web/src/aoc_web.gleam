//// Browser visualiser shell (Lustre). Generic plumbing only.
////
//// Per-day visualisers are yours: add them as `src/aoc_web/day_N.gleam`,
//// importing your solver with e.g. `import aoc_2026/day_8`, and wire them
//// into `view` below. Run with `make web` from the repo root.

import lustre
import lustre/element.{type Element}
import lustre/element/html

pub fn main() -> Nil {
  let app = lustre.simple(init, update, view)
  let assert Ok(_) = lustre.start(app, "#app", Nil)
  Nil
}

type Model {
  Model
}

type Msg

fn init(_flags: Nil) -> Model {
  Model
}

fn update(model: Model, _msg: Msg) -> Model {
  model
}

fn view(_model: Model) -> Element(Msg) {
  html.main([], [
    html.h1([], [html.text("Advent of Code 2026 — visualisers")]),
    html.p([], [html.text("No visualisers yet.")]),
  ])
}
