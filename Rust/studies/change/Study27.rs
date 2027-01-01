fn main() {
    let prices = [100_i64, 102, 99];
    let index = 3;
    let value = prices.get(index).copied();
    println!("{value:?}");
}
