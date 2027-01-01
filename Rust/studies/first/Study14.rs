fn main() {
    let size = 10;
    let band = match size {
        0 => "empty",
        1..=10 => "small",
        11..=50 => "medium",
        _ => "other",
    };
    println!("{band}");
}
