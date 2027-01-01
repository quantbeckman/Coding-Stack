fn main() {
    let fills = [240_u8, 16, 3];
    let sum = fills.into_iter()
        .try_fold(0_u8, |n, q| n.checked_add(q));
    println!("{sum:?}");
}
