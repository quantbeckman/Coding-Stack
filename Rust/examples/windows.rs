fn changes(x: &[i64]) -> Vec<i64> {
    let mut out = Vec::new();
    for pair in x.windows(2) {
        out.push(pair[1] - pair[0]);
    }
    out
}
fn main() {
    let series = vec![3, 2, 5, 4];
    let ends = (series[0], series[3]);
    let (start, end) = ends;
    println!("{:?}", changes(&series));
    println!("{:?}", changes(&series[1..3]));
    println!("{}", end - start);
}
