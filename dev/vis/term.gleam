//// Generic terminal frame renderer for visualisers in `dev/vis/`.
//// Nothing puzzle-specific lives here. Your visualisers go in
//// `dev/vis/day_N.gleam` with a `pub fn main()`, run via `make vis DAY=N`.

import gleam/erlang/process
import gleam/int
import gleam/io
import gleam/list
import gleam/string

pub type Colour {
  Red
  Green
  Yellow
  Blue
  Magenta
  Cyan
  White
  Grey
}

/// Wrap text in an ANSI colour code.
pub fn colour(text: String, colour: Colour) -> String {
  let code = case colour {
    Red -> 31
    Green -> 32
    Yellow -> 33
    Blue -> 34
    Magenta -> 35
    Cyan -> 36
    White -> 37
    Grey -> 90
  }
  "\u{1b}[" <> int.to_string(code) <> "m" <> text <> "\u{1b}[0m"
}

/// Build the lines of a `width` x `height` grid by calling `cell(x, y)`
/// for every position, top-left being (0, 0).
pub fn grid(
  width: Int,
  height: Int,
  cell: fn(Int, Int) -> String,
) -> List(String) {
  list.repeat(Nil, height)
  |> list.index_map(fn(_, y) {
    list.repeat(Nil, width)
    |> list.index_map(fn(_, x) { cell(x, y) })
    |> string.concat
  })
}

/// Clear the screen and draw a single frame.
pub fn draw(lines: List(String)) -> Nil {
  io.print("\u{1b}[H\u{1b}[2J" <> string.join(lines, "\n") <> "\n")
}

/// Draw each frame in turn, pausing `delay_ms` between them.
pub fn animate(frames: List(List(String)), delay_ms: Int) -> Nil {
  io.print("\u{1b}[?25l")
  list.each(frames, fn(frame) {
    draw(frame)
    process.sleep(delay_ms)
  })
  io.print("\u{1b}[?25h")
}
