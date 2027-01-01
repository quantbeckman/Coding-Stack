fn main() {
    let receipt = [(40,101),(41,102),(42,106)];
    let mut exchange = receipt;
    exchange.sort_by_key(|r| r.0);
    println!("{:?}", receipt[1]);
    println!("{:?}", exchange[1]);
}
