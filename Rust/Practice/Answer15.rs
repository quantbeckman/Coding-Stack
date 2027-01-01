use std::future::Future;
use std::task::{Context,Waker};
async fn spread(bid: i32, ask: i32) -> i32 {
    println!("read");
    ask - bid
}
fn main() {
    let mut job = Box::pin(spread(98,101));
    let spare = spread(90,99);
    drop(spare);
    println!("created");
    let mut cx = Context::from_waker(Waker::noop());
    println!("{:?}", job.as_mut().poll(&mut cx));
}
