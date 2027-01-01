trait Fee { fn cents(&self) -> i64; }
struct Flat;
struct Variable(i64);
impl Fee for Flat { fn cents(&self) -> i64 { 5 } }
impl Fee for Variable {
    fn cents(&self) -> i64 { self.0 * 2 }
}
fn main() {
    let rules: [&dyn Fee; 2] = [&Flat, &Variable(6)];
    for rule in rules {
        println!("{}", rule.cents());
    }
}
