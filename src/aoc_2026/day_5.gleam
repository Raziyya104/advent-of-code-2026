import aoc/sequences.{sequences}
import gleam/int
import gleam/list
import gleam/string

pub fn parse(input: String) -> List(Button) {
  input |> string.split(" ") |> parse_buttons
}

pub fn pt_1(input: List(Button)) {
  input
  |> sequences(3)
  |> list.map(fn(button_sequence) {
    button_sequence |> list.fold(0, apply_button)
  })
  |> list.unique
  |> int.sum
}

pub fn pt_2(input: List(Button)) {
  input
  |> sequences(10)
  |> list.map(fn(button_sequence) {
    button_sequence
    |> list.fold(0, fn(current_value, button) {
      let new_value = apply_button(current_value, button)
      let new_value_length = new_value |> int.to_string |> string.length
      case new_value_length > 4 {
        True -> current_value
        False -> new_value
      }
    })
  })
  |> list.unique
  |> int.sum
}

fn parse_buttons(buttons: List(String)) -> List(Button) {
  buttons
  |> list.map(fn(button) {
    case button {
      "[oct]" -> Oct
      "[bksp]" -> Bksp
      "[*" <> rest -> {
        let assert Ok(value) = rest |> string.remove_suffix("]") |> int.parse
        Multiply(value)
      }
      "[/" <> rest -> {
        let assert Ok(value) = rest |> string.remove_suffix("]") |> int.parse
        Divide(value)
      }
      "[" <> rest ->
        case string.contains(rest, "->") {
          True -> {
            let assert Ok(pair) =
              rest |> string.remove_suffix("]") |> string.split_once("->")
            let assert Ok(before) = int.parse(pair.0)
            let assert Ok(after) = int.parse(pair.1)

            Swap(before, after)
          }
          False -> {
            let assert Ok(value) =
              rest |> string.remove_suffix("]") |> int.parse
            Number(value)
          }
        }
      _ -> panic
    }
  })
}

fn apply_button(current_value: Int, button: Button) -> Int {
  case button {
    Oct -> {
      let assert Ok(value) = current_value |> int.to_base8 |> int.parse
      value
    }
    Bksp -> {
      let string_value = int.to_string(current_value)
      case string.length(string_value) {
        1 -> 0
        _ -> {
          let assert Ok(value) = string_value |> string.drop_end(1) |> int.parse
          value
        }
      }
    }
    Multiply(value) -> {
      current_value * value
    }
    Divide(value) -> {
      let assert Ok(new_value) = int.floor_divide(current_value, value)
      new_value
    }
    Swap(before, after) -> {
      let string_value = int.to_string(current_value)
      let assert Ok(value) =
        string_value
        |> string.replace(int.to_string(before), int.to_string(after))
        |> int.parse
      value
    }
    Number(value) -> {
      case current_value {
        0 -> value
        _ -> {
          let string_value = int.to_string(current_value)
          let assert Ok(new_value) =
            string_value |> string.append(int.to_string(value)) |> int.parse
          new_value
        }
      }
    }
  }
}

pub type Button {
  Oct
  Bksp
  Multiply(value: Int)
  Divide(value: Int)
  Swap(before: Int, after: Int)
  Number(value: Int)
}
