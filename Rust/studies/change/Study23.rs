fn width(s: &str) -> usize {
    s.len()
}
fn main() {
    let symbol = String::from(" XYZ ");
    let n = width(symbol.trim());
    println!("[{symbol}] {n}");
}
