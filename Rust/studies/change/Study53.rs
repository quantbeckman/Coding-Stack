fn main() {
    let p = [100, 103, 105];
    let q = [2, 4, 1];
    let amount: i32 = p.into_iter().zip(q)
        .map(|(price, size)| price * size)
        .sum();
    println!("{amount}");
}
