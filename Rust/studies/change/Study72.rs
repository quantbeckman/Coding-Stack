use std::io::Write;
fn main() {
    let mut bytes = Vec::new();
    for p in [100, 102] {
        write!(&mut bytes, "{p}, ").unwrap();
    }
    println!("{}", bytes.len());
    println!("{}", String::from_utf8(bytes).unwrap());
}
