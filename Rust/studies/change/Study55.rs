fn main() {
    let raw = ["4", "NA", "7"];
    let q: Vec<_> = raw.iter()
        .map(|s| s.parse::<i32>().unwrap_or(0))
        .collect();
    println!("{q:?}");
}
