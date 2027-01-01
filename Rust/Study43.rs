fn main() {
    let mut q = vec![4, 0, -1, 7];
    q.retain(|&x| x >= 0);
    println!("{q:?}");
}
