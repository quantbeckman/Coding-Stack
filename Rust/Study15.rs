fn main() {
    let cap = 20;
    let request = 18;
    match request {
        q if q > cap => println!("Excess {}", q - cap),
        q => println!("Accepted {q}"),
    }
}
