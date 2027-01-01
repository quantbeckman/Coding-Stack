struct Shares(i64);
struct Cents(i64);
fn payment(q: Shares, p: Cents) -> Cents {
    Cents(q.0 * p.0)
}
fn main() {
    let cost = payment(Shares(4), Cents(105));
    println!("{} cents", cost.0);
}
