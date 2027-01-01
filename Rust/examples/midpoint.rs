fn main() {
    const SCALE: i64 = 100;
    let mut bid: i64 = 1_002;
    let ask = 1_005_i64;
    bid += 1;
    let mid = (bid as f64 + ask as f64) / 2.0;
    let dollars = mid / SCALE as f64;
    println!("{bid} {dollars:.3}");
}
