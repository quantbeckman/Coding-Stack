use std::collections::HashSet;
fn main() {
    let mut seen = HashSet::new();
    let mut total = 0;
    for (id, q) in [(7, 5), (8, 3), (9, 5)] {
        if seen.insert(id) { total += q; }
    }
    println!("{total}");
}
