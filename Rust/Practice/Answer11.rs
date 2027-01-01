use std::thread;
fn count<T: Send + 'static>(
    rows: Vec<T>,
) -> thread::JoinHandle<usize> {
    thread::spawn(move || rows.len())
}
fn main() {
    let mut failed = vec![41,43,43];
    failed.sort_unstable();
    failed.dedup();
    let job = count(failed);
    let n = job.join().unwrap();
    println!("reports {n}");
}
