trait Width {
    fn width(&self) -> i64;
}
struct Quote { bid: i64, ask: i64 }
struct Stored(i64);
impl Width for Quote {
    fn width(&self) -> i64 { self.ask - self.bid }
}
impl Width for Stored {
    fn width(&self) -> i64 { self.0 }
}
fn wide<T: Width>(x: &T, limit: i64) -> bool {
    x.width() > limit
}
fn main() {
    let q = Quote { bid: 1002, ask: 1005 };
    let saved = Stored(3);
    println!("{} {}", wide(&q, 2), wide(&saved, 2));
}
