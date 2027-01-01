fn main() {
    let rows = [(100, 2), (103, 4)];
    let (cost, size) = rows.into_iter()
        .fold((97, 1), |(c, n), (p, q)| {
            (c + p * q, n + q)
        });
    println!("{cost} {size}");
}
