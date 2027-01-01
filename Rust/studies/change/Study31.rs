struct Quote { bid: i64, ask: i64 }
fn main() {
    let bid = 100;
    let ask = 104;
    let q = Quote { bid: bid + 1, ask };
    println!("{}", q.ask - q.bid);
}
