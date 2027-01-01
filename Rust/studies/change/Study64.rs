trait Fee {
    fn rate(&self) -> i64;
    fn bill(&self, n: i64) -> i64 {
        n * self.rate()
    }
}
struct Desk(i64);
impl Fee for Desk {
    fn rate(&self) -> i64 { self.0 }
    fn bill(&self, n: i64) -> i64 {
        5 + n * self.rate()
    }
}
fn main() {
    println!("{}", Desk(2).bill(8));
}
