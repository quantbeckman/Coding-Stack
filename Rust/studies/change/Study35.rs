struct Order { size: i64 }
struct Receipt(i64);
impl Order {
    fn close(self, canceled: i64) -> Receipt {
        Receipt(self.size - canceled)
    }
}
fn main() {
    let order = Order { size: 12 };
    let receipt = order.close(5);
    println!("{}", receipt.0);
}
