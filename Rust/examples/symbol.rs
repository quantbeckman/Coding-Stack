fn show(s: &str) {
    println!("Instrument {s}");
}
fn main() {
    let original = String::from("XYZ");
    let mut record = original;
    show(&record);
    let backup = record.clone();
    record.push_str(".A");
    println!("{backup} {record}");
    let price = 1005_i64;
    let copy = price;
    println!("{price} {copy}");
}
