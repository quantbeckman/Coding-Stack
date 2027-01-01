fn amount(p: i64, q: i64) -> Option<i64> {
    if p <= 0 || q <= 0 {
        return None;
    }
    p.checked_mul(q)
}
fn main() {
    println!("{:?}", amount(1005, 3));
    println!("{:?}", amount(1005, 0));
    println!("{:?}", amount(i64::MAX, 2));
}
