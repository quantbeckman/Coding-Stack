struct Quote { bid: i64, ask: i64 }
fn main() {
    let old = Quote { bid: 100, ask: 104 };
    let new = Quote { ask: 105, ..old };
    println!("{} {}", old.ask - old.bid,
             new.ask - new.bid);
}
