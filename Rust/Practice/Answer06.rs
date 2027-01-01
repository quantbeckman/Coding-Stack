fn main() {
    let price = 257u32;
    let bytes = price.to_be_bytes();
    println!("{bytes:?}");
    let right = u32::from_be_bytes(bytes);
    let other = u32::from_le_bytes(bytes);
    println!("{right} {other}");
    assert_eq!(price, right);
}
