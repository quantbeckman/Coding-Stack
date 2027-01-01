use std::sync::mpsc::{sync_channel,TrySendError};
fn main() {
    let (tx,rx) = sync_channel(2);
    tx.send(40).unwrap();
    match tx.try_send(41) {
        Err(TrySendError::Full(n)) => {
            println!("held {n}");
            println!("read {}", rx.recv().unwrap());
            tx.send(n).unwrap();
        }
        Ok(()) => {
            println!("read {}", rx.recv().unwrap());
        }
        Err(_) => panic!("receiver lost"),
    }
    println!("read {}", rx.recv().unwrap());
}
