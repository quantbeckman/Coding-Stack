fn main() {
    let p = [101, 0, 105];
    for (i, x) in p.into_iter().enumerate() {
        if x > 0 { println!("{i} {x}"); }
    }
}
