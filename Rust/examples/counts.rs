use std::collections::HashMap;
fn main() {
    let mut counts: HashMap<&str, usize> = HashMap::new();
    for symbol in ["XYZ", "ABC", "XYZ"] {
        let n = counts.entry(symbol).or_insert(0);
        *n += 1;
    }
    for symbol in ["ABC", "XYZ", "DEF"] {
        match counts.get(symbol) {
            Some(n) => println!("{symbol} {n}"),
            None => println!("{symbol} missing"),
        }
    }
}
