use std::sync::{Arc, Mutex};
use std::thread;
fn main() {
    let total = Arc::new(Mutex::new(0));
    thread::scope(|s| {
        for n in [-3, 7] {
            let copy = Arc::clone(&total);
            s.spawn(move || {
                *copy.lock().unwrap() += n;
            });
        }
    });
    println!("{}", *total.lock().unwrap());
}
