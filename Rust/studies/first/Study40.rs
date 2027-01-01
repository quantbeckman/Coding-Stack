fn validate(s: &str) -> Result<i64, &'static str> {
    let p = s.parse::<i64>().map_err(|_| "text")?;
    if p <= 0 { return Err("nonpositive"); }
    Ok(p)
}
fn main() {
    println!("{:?}", validate("bad"));
}
