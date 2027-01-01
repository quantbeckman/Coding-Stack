fn main() {
    let (bid, ask) = (100, 100);
    let state = if bid <= 0 || ask <= 0 {
        "missing"
    } else if bid == ask {
        "locked"
    } else {
        "unequal"
    };
    println!("{state}");
}
