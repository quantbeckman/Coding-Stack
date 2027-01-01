use std::collections::BinaryHeap;
fn main() {
    let p = [100, 98, 102].map(std::cmp::Reverse);
    let mut levels = BinaryHeap::from(p);
    println!("{:?}", levels.pop());
}
