fn main() {
    let mut p = [100, 101, 102, 103];
    let (open, close) = p.split_at_mut(2);
    open[0] += 1;
    close[0] -= 1;
    println!("{p:?}");
}
