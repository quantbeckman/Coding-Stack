fn qualify(mut s: String) -> String {
    s.push_str(".N");
    s
}
fn main() {
    let symbol = String::from("XYZ");
    let key = qualify(symbol.clone());
    println!("{symbol} {key}");
}
