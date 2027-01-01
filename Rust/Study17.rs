fn main() {
    let mut size = 1;
    let first = loop {
        if size >= 5 { break size; }
        size += 2;
    };
    println!("{first}");
}
