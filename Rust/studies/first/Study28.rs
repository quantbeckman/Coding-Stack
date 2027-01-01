fn shorter<'a>(x: &'a str, y: &'a str) -> &'a str {
    if x.len() <= y.len() { x } else { y }
}
fn main() {
    let first = String::from("XNAS");
    let second = String::from("LSE");
    println!("{}", shorter(&first, &second));
}
