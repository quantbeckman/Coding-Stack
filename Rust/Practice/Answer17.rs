use std::slice;
fn first(xs: &[u32], n: usize) -> Option<&[u32]> {
    if n > xs.len() { return None; }
    let p = xs.as_ptr();
    // Same allocation, shared borrow, n in range.
    let part = unsafe {
        slice::from_raw_parts(p, n)
    };
    Some(part)
}
fn main() {
    let prices = [101,104,103];
    println!("{:?}", prices.get(..4));
    println!("{:?}", first(&prices,4));
}
