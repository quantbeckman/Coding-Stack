fn main() {
    let q = vec![3_i64, 5, 7];
    let sum: i64 = q.iter().sum();
    println!("{sum} {q:?}");
}
