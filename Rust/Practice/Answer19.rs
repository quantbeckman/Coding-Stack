fn gap(last: u32, next: u32) -> Option<u32> {
    let distance = next.checked_sub(last)?;
    distance.checked_sub(1)
}
fn main() {
    for n in [41,44,40,39] {
        let missing = gap(40,n);
        match missing {
            Some(m) if m <= 2 => println!("hold {m}"),
            Some(_) => println!("resync"),
            None => println!("old"),
        }
    }
}
