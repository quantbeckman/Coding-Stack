fn main() {
    let log = [(1,101i64),(3,102),(3,106)];
    let cut = 3;
    let quote = log.iter().rev()
        .find(|r| r.0 <= cut);
    match quote {
        Some(&(_,p)) => {
            let extra = 6 * (104 - p);
            println!("{p} {extra}");
        }
        None => println!("no reference"),
    }
}
