fn main() {
    let file = "prices.csv.gz";
    let raw = file.strip_suffix(".gz").unwrap_or(file);
    println!("{raw}");
}
