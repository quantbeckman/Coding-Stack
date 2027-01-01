use std::thread;
fn main() {
    let q = [2_i64, 3, 7, 5];
    let (left, right) = q.split_at(2);
    thread::scope(|s| {
        let x = s.spawn(|| left.iter().sum::<i64>());
        let y = right.iter().sum::<i64>();
        println!("{} {y}", x.join().unwrap());
    });
}
