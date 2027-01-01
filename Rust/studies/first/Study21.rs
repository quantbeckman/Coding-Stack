fn main() {
    let mut live = 101_i64;
    let close = live;
    live += 3;
    println!("{close} {live}");
}
