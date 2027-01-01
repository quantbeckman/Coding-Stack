fn main() {
    let shares: u8 = 250;
    let revised = shares.checked_add(5);
    println!("{revised:?}");
}
