macro_rules! valid {
    ($p:expr) => { ($p) > 0 };
}
fn main() {
    let bid = 102;
    let fee = 102;
    println!("{}", valid!(bid - fee));
}
