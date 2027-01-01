fn main() {
    let p = [100, 103, 99, 101, 106];
    let window = &p[1..4];
    println!("{window:?}");
    println!("{}", window[2] - window[0]);
}
