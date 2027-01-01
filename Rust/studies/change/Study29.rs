fn add(q: &mut i32) { *q += 1; }
fn main() {
    let mut filled = 7;
    let handle = &mut filled;
    add(handle);
    *handle += 4;
    println!("{handle}");
}
