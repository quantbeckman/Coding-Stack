enum Issue {
    NonPositive,
    Crossed(i64),
}
fn width(bid: i64, ask: i64) -> Result<i64, Issue> {
    if bid <= 0 || ask <= 0 { return Err(Issue::NonPositive); }
    if bid > ask { return Err(Issue::Crossed(bid - ask)); }
    Ok(ask - bid)
}
fn main() {
    for (b, a) in [(7, 9), (0, 9), (11, 9)] {
        match width(b, a) {
            Ok(0) => println!("Locked"),
            Ok(n) => println!("Width {n}"),
            Err(Issue::NonPositive) => println!("Bad price"),
            Err(Issue::Crossed(n)) => println!("Crossed by {n}"),
        }
    }
}
