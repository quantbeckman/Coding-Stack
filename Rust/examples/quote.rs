#[derive(Debug)]
struct Quote {
    bid: i64,
    ask: i64,
}
impl Quote {
    fn new(bid: i64, ask: i64) -> Option<Self> {
        if bid <= 0 || ask < bid { return None; }
        Some(Self { bid, ask })
    }
    fn spread(&self) -> i64 {
        self.ask - self.bid
    }
}
fn main() {
    if let Some(q) = Quote::new(1002, 1005) {
        println!("{q:?} {}", q.spread());
    }
}
