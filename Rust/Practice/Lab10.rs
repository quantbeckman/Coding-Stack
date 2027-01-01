use std::cell::RefCell;
fn main() {
    let failed = RefCell::new(vec![41]);
    let view = failed.borrow();
    let attempt = failed.try_borrow_mut();
    println!("available {}", attempt.is_ok());
    drop(attempt);
    println!("{:?}", *view);
    drop(view);
    failed.borrow_mut().push(43);
    println!("{:?}", *failed.borrow());
}
