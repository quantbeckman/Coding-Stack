fn main() {
    let count = 254_u8;
    let after = count.saturating_add(3);
    println!("{after}");
}
