fn main() {
    let saved = {
        let raw = vec![98, 102, 101, 105];
        raw[1..3].to_vec()
    };
    println!("{saved:?}");
}
