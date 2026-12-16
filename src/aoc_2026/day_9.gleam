import aoc/get_neighbours.{get_neighbours, get_valid_neighbor_positions}
import aoc/grid.{type Grid, Grid}
import aoc/pos.{type Pos, Pos}
import aoc/to_grid
import gleam/dict
import gleam/int
import gleam/list

pub fn parse(input: String) -> Grid {
  to_grid.to_grid(input)
}

pub fn pt_1(grid: Grid) {
  let fixed_grid =
    int.range(0, grid.height, grid, fn(grid_y, y) {
      int.range(0, grid_y.width, grid_y, fn(grid_x, x) {
        fix_traces(grid_x, Pos(x, y))
      })
    })

  calculate_print_time(fixed_grid)
}

pub fn pt_2(grid: Grid) {
  todo as "part 2 not implemented"
}

fn fix_traces(grid: Grid, pos: Pos) -> Grid {
  case dict.get(grid.cells, pos) {
    Ok(".") -> {
      let new_value = fix_trace(grid, pos)

      case new_value {
        "." -> grid
        _ -> {
          let new_grid =
            Grid(
              ..grid,
              cells: dict.upsert(grid.cells, pos, fn(_) { fix_trace(grid, pos) }),
            )

          list.fold(
            get_valid_neighbor_positions(new_grid, pos),
            new_grid,
            fn(old_grid, pos) { fix_traces(old_grid, pos) },
          )
        }
      }
    }
    _ -> grid
  }
}

fn fix_trace(grid: Grid, pos: Pos) {
  case get_neighbours.get_neighbor_values(grid, pos) {
    [n, e, s, w] -> {
      case north_kind(n), east_kind(e), south_kind(s), west_kind(w) {
        Closed, _, Closed, _ -> "-"
        _, Open, _, Open -> "-"
        _, Closed, _, Closed -> "|"
        Open, _, Open, _ -> "|"
        Closed, _, _, Closed -> "F"
        _, Open, Open, _ -> "F"
        Closed, Closed, _, _ -> "7"
        _, _, Open, Open -> "7"
        _, Closed, Closed, _ -> "J"
        Open, _, _, Open -> "J"
        _, _, Closed, Closed -> "L"
        Open, Open, _, _ -> "L"
        _, _, _, _ -> "."
      }
    }
    x -> {
      echo x
      panic as "Unknown neighbour configuration"
    }
  }
}

fn north_kind(value: String) -> Kind {
  case value {
    "." -> Unknown
    "#" | "-" | "L" | "J" -> Closed
    _ -> Open
  }
}

fn east_kind(value: String) -> Kind {
  case value {
    "." -> Unknown
    "#" | "|" | "L" | "F" -> Closed
    _ -> Open
  }
}

fn south_kind(value: String) -> Kind {
  case value {
    "." -> Unknown
    "#" | "-" | "7" | "F" -> Closed
    _ -> Open
  }
}

fn west_kind(value: String) -> Kind {
  case value {
    "." -> Unknown
    "#" | "|" | "7" | "J" -> Closed
    _ -> Open
  }
}

pub type Kind {
  Open
  Closed
  Unknown
}

fn calculate_print_time(grid: Grid) {
  dict.fold(grid.cells, 0, fn(sum, pos, value) {
    sum
    + { 1 + pos.y + 1000 * pos.x }
    * case value {
      "|" -> 2
      "-" -> 3
      "F" -> 5
      "7" -> 7
      "L" -> 11
      "J" -> 13
      _ -> 0
    }
  })
}
