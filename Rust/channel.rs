use std::sync::mpsc;
use std::thread;
fn main() {
    let (tx, rx) = mpsc::channel();
    let worker = thread::spawn(move || {
        for width in [3_i64, 2, 4] {
            if tx.send(width).is_err() { return; }
        }
    });
    let mut total = 0_i64;
    for width in rx {
        total += width;
    }
    worker.join().expect("Reader failed");
    println!("{total}");
}
