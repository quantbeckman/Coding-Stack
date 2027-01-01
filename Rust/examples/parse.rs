fn pair(line: &str) -> Result<(i64, i64), &'static str> {
    let (b, a) = line.split_once(',').ok_or("Missing comma")?;
    let bid = b.trim().parse::<i64>().map_err(|_| "Bad bid")?;
    let ask = a.trim().parse::<i64>().map_err(|_| "Bad ask")?;
    Ok((bid, ask))
}
fn main() {
    let input = "1002, 1005\nbad,1004\n1003\n";
    for (i, line) in input.lines().enumerate() {
        println!("{} {:?}", i + 1, pair(line));
    }
}
