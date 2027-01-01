fn cap<T: Ord>(x: T, limit: T) -> T {
    if x > limit { limit } else { x }
}
fn main() {
    let shares = cap(120_u32, 150);
    let inventory = cap(-12_i64, 10);
    println!("{shares} {inventory}");
}
