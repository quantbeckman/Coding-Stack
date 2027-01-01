fn main() {
    let raw = ["4", "bad", "7"];
    let q: Result<Vec<_>, _> = raw.iter()
        .map(|s| s.parse::<i32>())
        .collect();
    match q {
        Ok(xs) => println!("{xs:?}"),
        Err(_) => println!("Batch rejected"),
    }
}
