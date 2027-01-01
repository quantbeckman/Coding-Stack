fn main() {
    let mut pending = vec![3, 0, 5];
    let mut done = 0;
    while let Some(n) = pending.pop() {
        if n == 0 { continue; }
        done += n;
    }
    println!("{done} {}", pending.len());
}
