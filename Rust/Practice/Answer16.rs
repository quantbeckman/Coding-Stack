use std::future::{pending,ready,Future};
use std::task::{Context,Waker};
async fn change(wait: bool) -> i32 {
    let first = ready(101).await;
    println!("first {first}");
    let second = if wait {
        pending::<i32>().await
    } else {
        ready(105).await
    };
    second - first
}
fn main() {
    let mut f = Box::pin(change(false));
    let mut cx = Context::from_waker(Waker::noop());
    println!("{:?}", f.as_mut().poll(&mut cx));
}
