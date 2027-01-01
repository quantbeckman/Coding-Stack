fn main() {
    let bid = 1007_i64;
    let ask = 1005_i64;
    let valid: bool = bid > 0 && ask > 0;
    let state = if !valid {
        "invalid"
    } else if bid > ask {
        "crossed"
    } else if bid == ask {
        "locked"
    } else {
        "open"
    };
    println!("{state}");
}
