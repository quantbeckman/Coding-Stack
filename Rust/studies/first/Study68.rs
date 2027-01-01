mod market {
    pub struct Price(i64);
    impl Price {
        pub fn new(p: i64) -> Option<Self> {
            (p > 0).then_some(Self(p))
        }
        pub fn cents(&self) -> i64 { self.0 }
    }
}
fn main() {
    let p = market::Price::new(102);
    println!("{:?}", p.map(|x| x.cents()));
}
