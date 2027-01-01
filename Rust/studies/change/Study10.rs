fn main() {
    let venue = "Par\u{ed}s";
    println!("{} bytes", venue.len());
    println!("{} chars", venue.chars().count());
}
