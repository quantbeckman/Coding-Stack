fn correct(x: &mut i64) {
    *x -= 1;
}
fn larger<'a>(a: &'a i64, b: &'a i64) -> &'a i64 {
    if a >= b { a } else { b }
}
fn main() {
    let mut series = [4, 3];
    let before = larger(&series[0], &series[1]);
    println!("{before}");
    correct(&mut series[0]);
    println!("{:?}", series);
}
