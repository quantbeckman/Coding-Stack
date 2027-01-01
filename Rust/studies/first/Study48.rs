use std::collections::BinaryHeap;
fn main() {
    let mut levels = BinaryHeap::from([100, 98, 102]);
    println!("{:?}", levels.pop());
}
