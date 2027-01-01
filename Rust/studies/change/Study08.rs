fn main() {
    let count = 254_u8;
    let after = count.wrapping_add(3);
    println!("{after}");
}
