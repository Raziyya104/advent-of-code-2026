import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/pair
import gleam/result
import gleam/string

pub fn parse(input: String) -> Dict(String, Instruction) {
  let lines =
    input
    |> string.split("\n")

  let entries = {
    use line <- list.map(lines)
    line
    |> string.split_once(" ")
    |> result.lazy_unwrap(fn() { panic as "No ' ' in this line" })
    |> pair.map_second(fn(second) {
      case second {
        "is at " <> rest -> {
          let assert Ok(#(x_string, y_string)) = string.split_once(rest, ",")
          let assert Ok(x) = int.parse(x_string)
          let assert Ok(y) = int.parse(y_string)
          Coordinate(x, y)
        }

        "is between " <> rest -> {
          let assert Ok(#(start, end)) = string.split_once(rest, " and ")
          Between(start, end)
        }

        "is " <> rest -> {
          let assert Ok(#(offset, from)) = string.split_once(rest, " from ")
          let assert Ok(#(x_string, y_string)) = string.split_once(offset, ",")
          let assert Ok(x) = int.parse(x_string)
          let assert Ok(y) = int.parse(y_string)
          OffSet(from, x, y)
        }

        _ -> panic
      }
    })
  }

  dict.from_list(entries)
}

pub fn pt_1(input: Dict(String, Instruction)) {
  let #(x, y) = get_coordinate(input, "SHOVEL")
  int.to_string(x) <> "," <> int.to_string(y)
}

pub fn pt_2(input: Dict(String, Instruction)) {
  let reversed =
    input
    |> dict.to_list
    |> list.group(pair.second)
    |> dict.map_values(fn(_, pairs) { list.map(pairs, pair.first) })

  let #(x, y) = get_coordinate_reversed(input, reversed, Coordinate(0, 0), "CD")
  int.to_string(x) <> "," <> int.to_string(y)
}

fn get_coordinate(
  instructions: Dict(String, Instruction),
  current: String,
) -> #(Int, Int) {
  let next_instruction = dict.get(instructions, current)
  case next_instruction {
    Ok(Coordinate(x, y)) -> #(x, y)
    Ok(OffSet(from, x, y)) -> {
      let #(x0, y0) = get_coordinate(instructions, from)
      #(x0 + x, y0 + y)
    }
    Ok(Between(start, end)) -> {
      let #(x0, y0) = get_coordinate(instructions, start)
      let #(x1, y1) = get_coordinate(instructions, end)
      #({ x0 + x1 } / 2, { y0 + y1 } / 2)
    }
    Error(_) -> {
      io.print_error(current)
      panic as current
    }
  }
}

fn get_coordinate_reversed(
  instructions: Dict(String, Instruction),
  reversed: Dict(Instruction, List(String)),
  prev: Instruction,
  current: String,
) -> #(Int, Int) {
  let next_instruction = dict.get(instructions, current)
  case next_instruction {
    Ok(Coordinate(x, y)) -> #(x, y)
    Ok(OffSet(from, x, y)) -> {
      let #(x0, y0) =
        get_coordinate_reversed(
          instructions,
          reversed,
          OffSet(from, x, y),
          from,
        )
      #(x0 + x, y0 + y)
    }
    Ok(Between(start, end)) -> {
      let #(x0, y0) =
        get_coordinate_reversed(
          instructions,
          reversed,
          Between(start, end),
          start,
        )
      let #(x1, y1) =
        get_coordinate_reversed(
          instructions,
          reversed,
          Between(start, end),
          end,
        )
      #({ x0 + x1 } / 2, { y0 + y1 } / 2)
    }
    Error(_) -> {
      let next = dict.get(reversed, prev)
      case next {
        Ok(list) -> {
          let assert Ok(x) = list |> list.find(fn(y) { y != current })
          get_coordinate_reversed(instructions, reversed, prev, x)
        }
        _ -> panic
      }
    }
  }
}

pub type Instruction {
  Coordinate(x: Int, y: Int)
  OffSet(from: String, x: Int, y: Int)
  Between(start: String, end: String)
}
