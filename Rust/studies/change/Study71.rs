use std::io::{BufRead, Cursor};
fn main() {
    let source = Cursor::new(b"100\n\n104\n");
    for line in source.lines() {
        let text = line.expect("Read failed");
        println!("[{text}]");
    }
}
