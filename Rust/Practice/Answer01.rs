struct Quote<'a> {
    name: &'a str,
    price: u32,
}
fn parse(s: &str) -> Option<Quote<'_>> {
    let (name, raw) = s.split_once(',')?;
    let price = raw.parse().ok()?;
    Some(Quote { name, price })
}
fn main() {
    let mut line = String::from("ALFA,103");
    let q = parse(&line).unwrap();
    println!("{} {}", q.name, q.price);
    let price = q.price;
    let saved = q.name.to_owned();
    line.clear();
    println!("{} {}", saved, price);
}
