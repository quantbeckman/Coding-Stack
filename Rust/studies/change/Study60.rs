fn rule(cap: i64) -> impl Fn(i64) -> bool {
    move |q| q <= cap
}
fn main() {
    let accepted = rule(8);
    for q in [8, 10, 12] {
        println!("{q} {}", accepted(q));
    }
}
