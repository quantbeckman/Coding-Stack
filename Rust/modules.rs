mod market {
    pub fn spread(b: i64, a: i64) -> Option<i64> {
        (b > 0 && a >= b).then(|| a - b)
    }
}
use market::spread;
fn main() {
    println!("{:?}", spread(9, 10));
}
#[test]
fn locked_is_valid() {
    assert_eq!(spread(9, 9), Some(0));
    assert_eq!(spread(10, 9), None);
}
