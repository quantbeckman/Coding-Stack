fn main() {
    let sides = (true, false);
    let status = match sides {
        (true, true) => "two sides",
        (true, _) => "bid",
        (_, true) => "ask",
        _ => "empty",
    };
    println!("{status}");
}
