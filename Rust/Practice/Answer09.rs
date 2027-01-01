use std::cell::Cell;
use std::rc::Rc;
fn main() {
    let reader = Rc::new(Cell::new(3u32));
    let panel = Rc::new(Cell::new(reader.get()));
    reader.set(reader.get() + 2);
    println!("{} {}", panel.get(),
             Rc::strong_count(&panel));
    drop(reader);
    println!("{} {}", panel.get(),
             Rc::strong_count(&panel));
}
