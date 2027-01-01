fn venue<'d>(
    directory: &'d str,
    query: &str,
) -> Option<&'d str> {
    for row in directory.lines() {
        let (key, code) = row.split_once(',')?;
        if key == query {
            return Some(code);
        }
    }
    None
}
fn main() {
    let d = String::from("ALFA,L\nBETA,M");
    let hit = {
        let query = String::from("BETA");
        venue(&d, &query)
    };
    println!("{}", hit.unwrap_or("absent"));
}
