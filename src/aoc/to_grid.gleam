import aoc/grid.{type Grid}
import aoc/pos
import gleam/dict
import gleam/list
import gleam/result
import gleam/string

pub fn to_grid(input: String) -> Grid {
  let rows =
    input
    |> string.split("\n")

  let cells =
    rows
    |> list.index_map(fn(row, y) {
      row
      |> string.to_graphemes
      |> list.index_map(fn(cell, x) { #(pos.Pos(x, y), cell) })
    })
    |> list.flatten
    |> dict.from_list

  grid.Grid(
    cells,
    width: rows |> list.first |> result.unwrap("") |> string.length,
    height: rows |> list.length,
  )
}
