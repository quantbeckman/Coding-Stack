fn main() {
    let receipt = [(40,101),(42,106),(41,102)];
    let mut exchange = receipt;
    exchange.sort_by_key(|r| r.0);
    println!("{:?}", receipt[1]);
    println!("{:?}", exchange[1]);
}
