struct Cents(i64);
struct Dollars(f64);
impl From<Cents> for Dollars {
    fn from(p: Cents) -> Self {
        Self(p.0 as f64 / 100.0)
    }
}
fn main() {
    let value: Dollars = Cents(-1005).into();
    println!("{:.2}", value.0);
}
