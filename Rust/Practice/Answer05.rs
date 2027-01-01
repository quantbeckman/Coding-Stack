fn prices(rows: &[&str]) -> Result<Vec<u32>, usize> {
    rows.iter()
        .enumerate()
        .map(|(i, s)| {
            s.parse::<u32>().map_err(|_| i + 1)
        })
        .collect()
}
fn main() {
    let rows = ["103", "104", "105"];
    match prices(&rows) {
        Ok(v) => println!("{v:?}"),
        Err(n) => println!("row {n}"),
    }
}
