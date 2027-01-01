fn main() {
    let quantity = 65_536_u32;
    match u16::try_from(quantity) {
        Ok(q) => println!("Encoded {q}"),
        Err(_) => println!("Too large"),
    }
}
