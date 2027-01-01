use std::num::ParseIntError;
fn cents(s: &str) -> Result<i64, ParseIntError> {
    let value = s.parse::<i64>()?;
    Ok(value)
}
fn main() {
    match cents("104ct") {
        Ok(p) => println!("Price {p}"),
        Err(_) => println!("Invalid field"),
    }
}
