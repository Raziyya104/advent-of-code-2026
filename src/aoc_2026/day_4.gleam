import aoc/sequences.{sequences}
import gleam/int
import gleam/list
import gleam/string

const colours = ["r", "o", "y", "g", "b", "v"]

pub fn parse(input: String) -> List(String) {
  string.split(input, on: "\n")
}

pub fn pt_1(input: List(String)) {
  input
  |> list.map(fn(barcode) { check_instructions_of_length(barcode, 1) })
  |> int.sum
}

pub fn pt_2(input: List(String)) {
  input |> string.concat |> check_instructions_of_length(1)
}

fn check_instructions_of_length(barcode: String, length: Int) -> Int {
  case length > string.length(barcode) {
    True -> 0
    False ->
      case
        colours
        |> sequences(length)
        |> list.any(fn(instruction) { check_instruction(barcode, instruction) })
      {
        True -> length
        False -> check_instructions_of_length(barcode, length + 1)
      }
  }
}

fn check_instruction(barcode: String, instruction: List(String)) -> Bool {
  let repeated_instructions =
    instruction |> list.repeat(string.length(barcode)) |> list.flatten

  barcode
  |> string.to_graphemes
  |> list.zip(repeated_instructions)
  |> list.all(fn(pair) { pair.0 == "?" || pair.0 == pair.1 })
}
