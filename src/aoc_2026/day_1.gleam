import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/order
import gleam/string

pub fn parse(input: String) -> List(String) {
  string.split(input, on: "\n")
}

pub fn pt_1(input: List(String)) {
  input
  |> get_counts
  |> list.sort(by: fn(a, b) {
    case b.1 > a.1 {
      True -> order.Gt
      False -> order.Lt
    }
  })
  |> product_of_first_3
}

pub fn pt_2(input: List(String)) {
  input
  |> get_counts
  |> list.sort(by: fn(a, b) {
    case b.1 > a.1 {
      True -> order.Lt
      False -> order.Gt
    }
  })
  |> product_of_first_3
}

fn get_counts(input: List(String)) {
  let counts =
    input
    |> list.fold(from: dict.new(), with: fn(counts, item) {
      counts
      |> dict.upsert(item, fn(existing) {
        case existing {
          Some(count) -> count + 1
          None -> 1
        }
      })
    })

  counts
  |> dict.to_list
}

fn product_of_first_3(input: List(#(String, Int))) {
  input
  |> list.take(3)
  |> list.map(fn(x) { x.0 })
  |> list.fold(1, fn(product, item) {
    case int.parse(item) {
      Ok(item) -> product * item
      Error(_) -> panic
    }
  })
}
