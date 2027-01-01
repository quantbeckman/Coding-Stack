fn main() {
    let p = [100, 103, 101, 105];
    let d: Vec<_> = p.windows(2)
        .map(|w| w[1] - w[0])
        .collect();
    println!("{d:?}");
}
