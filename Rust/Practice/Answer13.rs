use std::sync::{Arc,RwLock};
use std::thread;
fn main() {
    let quote = Arc::new(RwLock::new((101,12)));
    let before = *quote.read().unwrap();
    let feed = Arc::clone(&quote);
    let job = thread::spawn(move || {
        *feed.write().unwrap() = (104,5);
    });
    job.join().unwrap();
    let after = *quote.read().unwrap();
    let mixed = (before.0, after.1);
    println!("{mixed:?} {after:?}");
}
