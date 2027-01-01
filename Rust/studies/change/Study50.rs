fn main() {
    let file = "prices.csv.gz";
    let raw = file.strip_suffix(".csv").unwrap_or(file);
    println!("{raw}");
}
