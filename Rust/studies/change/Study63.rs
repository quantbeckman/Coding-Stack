fn samples<const N: usize>(_: &[i64; N]) -> usize {
    N
}
fn main() {
    let p = [99, 101, 103, 100];
    println!("{}", samples(&p));
}
