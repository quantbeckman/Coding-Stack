use std::thread;
fn main() {
    let batch = vec![2_i64, 3, 5];
    let job = thread::spawn(move || {
        batch.into_iter().product::<i64>()
    });
    let total = job.join().expect("Worker failed");
    println!("{total}");
}
