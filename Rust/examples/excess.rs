fn main() {
    let widths = vec![3_i64, 2, 5, 0, 1, 4];
    let limit = 2;
    let excess: Vec<_> = widths.iter()
        .copied()
        .filter(|&x| x > limit)
        .map(|x| x - limit)
        .collect();
    let sum: i64 = excess.iter().sum();
    println!("{excess:?} {sum}");
    println!("{} of {}", excess.len(), widths.len());
}
