fn main() {
    let (bid, ask) = (0, 0);
    let state = if bid <= 0 || ask <= 0 {
        "missing"
    } else if bid == ask {
        "locked"
    } else {
        "unequal"
    };
    println!("{state}");
}
