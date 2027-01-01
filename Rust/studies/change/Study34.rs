struct Bar { start: i64, end: i64 }
impl Bar {
    fn new(start: i64, end: i64) -> Self {
        Self { start, end }
    }
    fn change(&self) -> i64 { self.end - self.start }
}
fn main() {
    let bar = Bar::new(101, 105);
    println!("{}", bar.change());
}
