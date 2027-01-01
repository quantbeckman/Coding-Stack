fn main() {
    let a: &[u8] = &[0,0,1];
    let b: &[u8] = &[2,0,0,1,4];
    let mut buffer = Vec::new();
    for part in [a,b] {
        buffer.extend_from_slice(part);
        let mut groups = buffer.chunks_exact(4);
        for bytes in groups.by_ref() {
            let raw = bytes.try_into().unwrap();
            println!("{}", u32::from_be_bytes(raw));
        }
        buffer = groups.remainder().to_vec();
        println!("pending {}", buffer.len());
    }
}
