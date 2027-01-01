fn cost(rows: &[(i64, i64)]) -> Option<i64> {
    rows.iter().try_fold(0_i64, |total, &(q, p)| {
        if q <= 0 || p <= 0 { return None; }
        let diff = p.checked_sub(2502)?;
        let extra = q.checked_mul(diff)?.checked_add(10)?;
        total.checked_add(extra)
    })
}
fn main() {
    let rows = [(40, 2500), (60, 2505)];
    println!("{:?}", cost(&rows));
    assert_eq!(cost(&rows), Some(120));
    assert_eq!(cost(&[(i64::MAX, 2505)]), None);
}
