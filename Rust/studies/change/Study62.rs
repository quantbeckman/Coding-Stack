use std::ops::Sub;
fn change<T>(first: T, last: T) -> T
where T: Sub<Output = T> {
    last - first
}
fn main() {
    println!("{}", change(100, 103));
    println!("{}", change(0.75, 0.5));
}
