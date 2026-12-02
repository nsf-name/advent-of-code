import gleam/int
import gleam/dict
import gleam/string
import gleam/list
import gleam/order
import simplifile
import pprint

pub fn day1() -> Nil {
  let assert Ok(contents) = simplifile.read(from: "day1/input.txt")
  let lines = string.split(contents, on: "\n")
  
  let counts =
    list.fold(lines, dict.new(), fn(acc, x) {
      case dict.get(acc, x) {
        Ok(value) -> dict.insert(acc, x, value + 1)
        Error(_) -> dict.insert(acc, x, 1)
      }
    })
  
  pprint.debug(list.sort(dict.to_list(counts), by: compare))
  Nil
}

fn compare(a: #(String, Int), b: #(String, Int)) -> order.Order {
  int.compare(a.1, b.1)
}
