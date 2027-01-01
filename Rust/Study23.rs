fn width(s: &str) -> usize {
    s.len()
}
fn main() {
    let symbol = String::from(" XYZ ");
    let n = width(&symbol);
    println!("[{symbol}] {n}");
}
