use std::time::Duration;
fn main() {
    let delay = Duration::from_millis(1550);
    println!("{}", delay.as_secs_f64());
    println!("{}", delay.as_millis());
}
