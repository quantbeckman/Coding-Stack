fn main() {
    let key = "NYSE.ABC.A";
    if let Some((left, right)) = key.rsplit_once('.') {
        println!("{left} / {right}");
    }
}
