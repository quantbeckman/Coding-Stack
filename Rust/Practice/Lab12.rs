use std::thread;
fn checks<T: Sync + Eq>(
    dir: &[T], a: &T, b: &T
) -> (bool,bool) {
    thread::scope(|s| {
        let x = s.spawn(|| dir.contains(a));
        let y = s.spawn(|| dir.contains(b));
        (x.join().unwrap(), y.join().unwrap())
    })
}
fn main() {
    let dir = ["ALFA","BETA"];
    let result = checks(&dir, &"GAMA", &"ALFA");
    println!("{result:?}");
}
