use std::sync::atomic::{AtomicUsize, Ordering};
fn main() {
    let count = AtomicUsize::new(7);
    let before = count.fetch_add(8, Ordering::Relaxed);
    let after = count.load(Ordering::Relaxed);
    println!("{before} {after}");
}
