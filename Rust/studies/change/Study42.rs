fn main() {
    let mut ids = vec![10, 20, 30, 40];
    let removed = ids.swap_remove(1);
    println!("{removed} {ids:?}");
}
