fn main() {
    let sides = (true, true);
    let status = match sides {
        (true, true) => "two sides",
        (true, _) => "bid",
        (_, true) => "ask",
        _ => "empty",
    };
    println!("{status}");
}
