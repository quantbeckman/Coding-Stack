use std::collections::HashMap;
fn main() {
    let mut book = HashMap::new();
    for (s, q) in [("A", 4), ("B", 2), ("A", -1)] {
        *book.entry(s).or_insert(5) += q;
    }
    println!("{} {}", book["A"], book["B"]);
}
