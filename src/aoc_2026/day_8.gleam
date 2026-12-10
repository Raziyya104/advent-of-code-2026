import gleam/float
import gleam/int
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
  let new_start = start + 100_000_000_000_000
  int.range(new_start, new_start + length, "", fn(passcode, n) {
    passcode <> get_passcode_char_at(seed, n)
  })
}

fn step(
  prev: String,
  prev_length: Int,
  n: Int,
  start: Int,
  length: Int,
) -> String {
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

fn get_passcode_char_at(seed: String, n: Int) {
  let seed_length = string.length(seed)

  let i = n - seed_length

  let triangle_step_below = get_triangle_number_step_below(i - 1)

  let triangle_number_below = get_triangle_number(triangle_step_below)

  let triangle_step = triangle_step_below + 1

  let next_n = triangle_step + triangle_step - { i - triangle_number_below }

  case next_n <= seed_length {
    True -> {
      let assert Ok(char) = seed |> string.slice(next_n - 1, 1) |> string.first
      char
    }
    False -> get_passcode_char_at(seed, next_n)
  }
}

fn get_triangle_number_step_below(n: Int) {
  let assert Ok(root) = float.square_root(1.0 +. 8.0 *. int.to_float(n))
  let approximate = { -1.0 +. root } /. 2.0
  float.truncate(approximate)
}

fn get_triangle_number(n: Int) {
  n * { n + 1 } / 2
}
