import gleam/list

pub fn sequences(items: List(a), length: Int) -> List(List(a)) {
  case length {
    0 -> [[]]
    _ -> {
      let shorter = sequences(items, length - 1)
      use item <- list.flat_map(items)
      use rest <- list.map(shorter)
      [item, ..rest]
    }
  }
}
