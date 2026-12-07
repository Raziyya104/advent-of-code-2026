//// Entry point for the gladvent runner. Run via `make` targets, e.g.
//// `make run DAY=1`, which calls `gleam dev run 1`.

import gladvent

pub fn main() -> Nil {
  gladvent.run()
}
