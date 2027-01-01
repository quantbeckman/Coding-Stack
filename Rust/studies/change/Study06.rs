fn main() {
    let shares = 125;
    let block = 25;
    println!("{} blocks", shares / block);
    println!("{} left", shares % block);
}
