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
#[test]
fn empty_and_single() {
    assert!(replay(&[]).is_empty());
    assert!(replay(&[(1, 10, 12)]).is_empty());
}
#[test]
fn duplicate_and_gap() {
    let x = [(1, 10, 12), (1, 10, 19), (3, 11, 12)];
    assert_eq!(replay(&x), vec![(3, -1)]);
}
#[test]
fn rejected_row_preserves_baseline() {
    let x = [(1, 10, 12), (2, 12, 11), (3, 11, 11)];
    assert_eq!(replay(&x), vec![(3, -2)]);
}