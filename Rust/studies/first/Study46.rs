use std::collections::BTreeMap;
fn main() {
    let ask = BTreeMap::from([(103, 4), (100, 9)]);
    let level = ask.range(100..).next();
    println!("{level:?}");
}
