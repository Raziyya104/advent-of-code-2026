import aoc/grid.{type Grid}
import aoc/pos.{type Pos, Pos}
import gleam/dict
import gleam/list

pub fn get_neighbours(grid: Grid, pos: Pos) -> List(#(Pos, String)) {
  list.fold(
    [Pos(-1, 0), Pos(0, 1), Pos(1, 0), Pos(0, -1)],
    [],
    fn(neighbours, offset) {
      let pos_to_try = Pos(pos.x + offset.x, pos.y + offset.y)
      case dict.get(grid.cells, pos_to_try) {
        Ok(value) -> list.prepend(neighbours, #(pos_to_try, value))
        Error(_) -> neighbours
      }
    },
  )
}

pub fn get_valid_neighbor_positions(grid: Grid, pos: Pos) -> List(Pos) {
  list.fold(
    [Pos(-1, 0), Pos(0, 1), Pos(1, 0), Pos(0, -1)],
    [],
    fn(valid_positions, offset) {
      let pos_to_try = Pos(pos.x + offset.x, pos.y + offset.y)
      case dict.get(grid.cells, pos_to_try) {
        Ok(value) -> list.prepend(valid_positions, pos_to_try)
        Error(_) -> valid_positions
      }
    },
  )
}

pub fn get_neighbor_values(grid: Grid, pos: Pos) -> List(String) {
  list.fold(
    [Pos(-1, 0), Pos(0, 1), Pos(1, 0), Pos(0, -1)],
    [],
    fn(neighbor_values, offset) {
      let pos_to_try = Pos(pos.x + offset.x, pos.y + offset.y)
      case dict.get(grid.cells, pos_to_try) {
        Ok(value) -> list.prepend(neighbor_values, value)
        Error(_) -> list.prepend(neighbor_values, "#")
      }
    },
  )
}
