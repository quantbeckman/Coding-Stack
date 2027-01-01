use std::sync::mpsc;
use std::thread;
fn main() {
    let (tx, rx) = mpsc::sync_channel(1);
    let job = thread::spawn(move || {
        for q in [4, 6, 8, 10] { tx.send(q).unwrap(); }
    });
    let data: Vec<_> = rx.into_iter().collect();
    job.join().unwrap();
    println!("{data:?}");
}
