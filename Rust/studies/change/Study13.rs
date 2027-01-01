fn main() {
    let (cost, units) = (0, 0);
    let eligible = units > 0 && cost / units < 20;
    println!("{eligible}");
}
