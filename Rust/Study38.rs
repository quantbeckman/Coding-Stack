fn price(row: &str) -> &str {
    let Some((_, p)) = row.split_once(',') else {
        return "missing";
    };
    p
}
fn main() {
    println!("{}", price("XYZ,104"));
}
