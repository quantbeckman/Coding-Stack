fn main() {
    let p = [101, 0, 105];
    let valid = p.into_iter().filter(|&x| x > 0);
    for (i, x) in valid.enumerate() {
        println!("{i} {x}");
    }
}
