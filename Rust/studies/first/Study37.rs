fn main() {
    let last: Option<i64> = Some(103);
    let adjusted = last.map(|p| p - 1);
    println!("{}", adjusted.unwrap_or(99));
}
