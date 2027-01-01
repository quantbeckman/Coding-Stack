struct Quote { bid: i64, ask: i64 }
fn main() {
    let old = Quote { bid: 100, ask: 104 };
    let new = Quote { bid: 102, ..old };
    println!("{} {}", old.ask - old.bid,
             new.ask - new.bid);
}
