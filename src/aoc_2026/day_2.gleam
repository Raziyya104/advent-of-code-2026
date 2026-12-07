import gleam/int
import gleam/list
import gleam/string

const waypoints = "roygbv"

pub fn parse(input: String) -> List(String) {
  input |> string.to_graphemes
}

pub fn pt_1(input: List(String)) {
  get_distance(input, 0)
}

pub fn pt_2(input: List(String)) {
  let new_instructions =
    input
    |> list.sort(fn(a, b) {
      int.compare(
        { find_index(waypoints, b) + string.length(waypoints) - 1 }
          % string.length(waypoints),
        { find_index(waypoints, a) + string.length(waypoints) - 1 }
          % string.length(waypoints),
      )
    })

  get_distance(new_instructions, 0)
}

fn get_distance(instructions: List(String), last_position: Int) -> Int {
  case instructions {
    [first, ..rest] -> {
      let next_position = find_index(waypoints, first)
      get_next_distance(last_position, next_position)
      + get_distance(rest, next_position)
    }
    [] -> 0
  }
}

fn get_next_distance(last_position: Int, next_position: Int) -> Int {
  case last_position < next_position {
    True -> next_position - last_position
    False -> string.length(waypoints) - last_position + next_position
  }
}

fn find_index(string_to_search: String, search_grapheme: String) -> Int {
  let assert Ok(result) =
    string.split_once(string_to_search, on: search_grapheme)
  string.length(result.0)
}
