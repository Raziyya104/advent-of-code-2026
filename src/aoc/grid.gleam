import aoc/pos.{type Pos}
import gleam/dict.{type Dict}

pub type Grid {
  Grid(cells: Dict(Pos, String), width: Int, height: Int)
}
