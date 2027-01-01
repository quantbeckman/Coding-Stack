fn main() {
    let shares: u8 = 250;
    let revised = shares.checked_add(6);
    println!("{revised:?}");
}
