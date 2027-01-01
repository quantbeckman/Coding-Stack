enum Event { Quote(i64, i64), Trade(i64) }
fn main() {
    let events = [Event::Quote(99, 103),
                  Event::Trade(102)];
    match &events[1] {
        Event::Quote(b, a) => println!("Gap {}", a - b),
        Event::Trade(p) => println!("Paid {p}"),
    }
}
