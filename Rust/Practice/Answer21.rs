use std::collections::BTreeMap;
fn main() {
    let mut held = BTreeMap::new();
    let mut next = 40;
    for (n,price) in [(40,101),(42,106),(43,108)] {
        held.insert(n,price);
        let mut out = Vec::new();
        while let Some(p) = held.remove(&next) {
            out.push(p);
            next += 1;
        }
        println!("{n} {out:?}");
    }
    println!("pending {}", held.len());
}
