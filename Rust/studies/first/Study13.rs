fn main() {
    let (cost, units) = (51, 3);
    let eligible = units > 0 && cost / units < 20;
    println!("{eligible}");
}
