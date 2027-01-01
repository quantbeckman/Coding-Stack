fn pay(cash: &mut i64, cost: i64) {
    *cash -= cost;
}
fn main() {
    let mut balance = 500;
    pay(&mut balance, 120);
    pay(&mut balance, 30);
    println!("{balance}");
}
