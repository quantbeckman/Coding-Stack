use std::collections::VecDeque;
fn main() {
    let mut q = VecDeque::from([99, 100, 103]);
    q.push_back(101);
    let dropped = q.pop_front();
    println!("{dropped:?} {q:?}");
}
