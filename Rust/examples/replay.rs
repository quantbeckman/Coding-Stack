fn replay(rows: &[(u64, i64, i64)]) -> Vec<(u64, i64)> {
    let mut previous: Option<i64> = None;
    let mut last = 0;
    let mut out = Vec::new();
    for &(seq, bid, ask) in rows {
        if seq <= last || bid <= 0 || ask < bid {
            continue;
        }
        let width = ask - bid;
        if let Some(old) = previous {
            out.push((seq, width - old));
        }
        previous = Some(width);
        last = seq;
    }
    out
}
fn main() {
    let rows = [(1, 100, 103), (2, 101, 103), (2, 101, 105),
                (3, 105, 104), (4, 100, 105)];
    println!("{:?}", replay(&rows));
}
