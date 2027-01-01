fn main() {
    let mut ids = vec![10, 20, 30, 40];
    let removed = ids.remove(1);
    println!("{removed} {ids:?}");
}
