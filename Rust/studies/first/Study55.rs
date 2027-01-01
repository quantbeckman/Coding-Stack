fn main() {
    let raw = ["4", "NA", "7"];
    let q: Vec<_> = raw.iter()
        .filter_map(|s| s.parse::<i32>().ok())
        .collect();
    println!("{q:?}");
}
