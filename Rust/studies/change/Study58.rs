fn main() {
    let trades = [4, -1, 3];
    let path: Vec<_> = trades.into_iter()
        .scan(5, |state, q| {
            *state += q;
            Some(*state)
        })
        .collect();
    println!("{path:?}");
}
