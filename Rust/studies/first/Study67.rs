use std::ops::Add;
struct Shares(i64);
impl Add for Shares {
    type Output = Self;
    fn add(self, right: Self) -> Self {
        Self(self.0 + right.0)
    }
}
fn main() {
    let net = Shares(7) + Shares(-2);
    println!("{}", net.0);
}
