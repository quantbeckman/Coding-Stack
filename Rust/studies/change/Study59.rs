fn main() {
    let p = [97, 99, 101, 104];
    let sample: Vec<_> = p.into_iter()
        .rev().take(2).collect();
    println!("{sample:?}");
}
