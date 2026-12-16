import aoc/get_neighbours.{get_valid_neighbor_positions}
import aoc/grid.{type Grid}
import aoc/pos.{type Pos}
import aoc/to_grid.{to_grid}
import gleam/deque.{type Deque}
import gleam/dict.{type Dict}
import gleam/list
import gleam/option.{None, Some}
import gleam/string

pub fn parse(input: String) -> List(Grid) {
  input |> string.split("\n\n") |> list.map(to_grid)
}

pub fn pt_1(regions: List(Grid)) {
  list.fold(regions, 1, fn(product, region) {
    let region_sum =
      region
      |> get_starts
      |> list.fold(0, fn(sum, start) {
        sum + { region |> bfs(start) |> list.length }
      })

    echo region_sum

    product * region_sum
  })
}

pub fn pt_2(regions: List(Grid)) {
  todo as "part 2 not implemented"
}

fn get_starts(grid: Grid) {
  dict.fold(grid.cells, [], fn(starts, pos, value) {
    case value {
      "@" -> [pos, ..starts]
      _ -> starts
    }
  })
}

fn bfs(grid: Grid, start: Pos) {
  let assert #(came_from, Some(goal)) =
    process_queue(
      grid,
      deque.from_list([start]),
      dict.from_list([#(start, start)]),
    )
  create_path(came_from, goal, start, [])
}

fn process_queue(grid: Grid, queue: Deque(Pos), came_from: Dict(Pos, Pos)) {
  case deque.pop_front(queue) {
    Error(Nil) -> #(came_from, None)

    Ok(#(current, rest)) -> {
      case dict.get(grid.cells, current) {
        Ok("S") -> #(came_from, Some(current))
        _ -> {
          let valid_neighbours =
            grid
            |> get_valid_neighbor_positions(current)
            |> list.filter(fn(n) { dict.get(grid.cells, n) != Ok("#") })
            |> list.filter(fn(n) { !dict.has_key(came_from, n) })

          let new_came_from =
            list.fold(valid_neighbours, came_from, fn(next_came_from, n) {
              dict.insert(next_came_from, n, current)
            })

          let new_queue =
            list.fold(valid_neighbours, rest, fn(next_queue, n) {
              deque.push_back(next_queue, n)
            })

          process_queue(grid, new_queue, new_came_from)
        }
      }
    }
  }
}

fn create_path(
  came_from: Dict(Pos, Pos),
  current: Pos,
  start: Pos,
  path: List(Pos),
) {
  case current == start {
    True -> path
    False -> {
      let assert Ok(next) = dict.get(came_from, current)
      create_path(came_from, next, start, list.prepend(path, current))
    }
  }
}
