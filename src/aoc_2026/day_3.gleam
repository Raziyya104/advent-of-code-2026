import aoc/grid.{type Grid}
import aoc/pos.{Pos}
import aoc/to_grid.{to_grid}
import gleam/dict
import gleam/int
import gleam/result

pub fn parse(input: String) -> grid.Grid {
  input |> to_grid
}

pub fn pt_1(grid: Grid) {
  int.range(0, grid.height - 1, 0, fn(acc_y, y) {
    acc_y
    + int.range(0, grid.width - 1, 0, fn(acc_x, x) {
      case is_tree(grid, x, y) {
        True -> acc_x + count_squares(grid, x, y)
        False -> acc_x
      }
    })
  })
}

pub fn pt_2(grid: grid.Grid) {
  int.range(0, grid.height - 1, 0, fn(acc_y, y) {
    acc_y
    + int.range(0, grid.width - 1, 0, fn(acc_x, x) {
      case is_tree(grid, x, y) {
        True -> acc_x + count_rotated_squares(grid, x, y)
        False -> acc_x
      }
    })
  })
}

fn is_tree(grid: Grid, x: Int, y: Int) -> Bool {
  grid.cells |> dict.get(Pos(x, y)) |> result.unwrap(".") == "#"
}

fn count_squares(grid: Grid, x: Int, y: Int) {
  int.range(x + 1, grid.width, 0, fn(acc, x1) {
    case
      is_tree(grid, x1, y)
      && is_tree(grid, x, y + x1 - x)
      && is_tree(grid, x1, y + x1 - x)
    {
      True -> acc + 1
      False -> acc
    }
  })
}

fn count_rotated_squares(grid: Grid, x: Int, y: Int) {
  int.range(y, grid.height, 0, fn(acc_y, y1) {
    acc_y
    + int.range(x + 1, grid.width, 0, fn(acc_x, x1) {
      case
        is_tree(grid, x1, y1)
        && is_tree(grid, x1 - { y1 - y }, y1 + x1 - x)
        && is_tree(grid, x - { y1 - y }, y + x1 - x)
      {
        True -> {
          acc_x + 1
        }
        False -> acc_x
      }
    })
  })
}
