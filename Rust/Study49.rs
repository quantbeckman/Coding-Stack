fn main() {
    let key = "NYSE.ABC.A";
    if let Some((left, right)) = key.split_once('.') {
        println!("{left} / {right}");
    }
}
