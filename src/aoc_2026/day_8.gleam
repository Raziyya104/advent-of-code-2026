import gleam/int
import gleam/io
import gleam/string

pub fn parse(input: String) -> #(String, Int, Int) {
  let assert [first, second, third] = input |> string.split("\n")
  let seed = first |> string.remove_prefix("Seed: ")
  let assert Ok(start) =
    second |> string.remove_prefix("Password start: ") |> int.parse
  let assert Ok(length) =
    third |> string.remove_prefix("Password length: ") |> int.parse
  #(seed, start, length)
}

pub fn pt_1(input: #(String, Int, Int)) {
  let #(seed, start, length) = input
  step(seed, string.length(seed), 1, start, length)
}

pub fn pt_2(input: #(String, Int, Int)) {
  let #(seed, start, length) = input
}

fn step(
  prev: String,
  prev_length: Int,
  n: Int,
  start: Int,
  length: Int,
) -> String {
  io.println(prev)
  case prev_length >= start - 1 + length {
    True -> string.slice(prev, start - 1, length)
    False -> {
      let next = pop_to_end(prev, n, n)
      step(next, prev_length + n, n + 1, start, length)
    }
  }
}

fn pop_to_end(prev: String, n: Int, i: Int) -> String {
  case i == 0 {
    True -> prev
    False -> {
      let char = string.slice(prev, n + i - 2, 1)
      pop_to_end(prev <> char, n, i - 1)
    }
  }
}
