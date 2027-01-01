extern "C" fn extra(
    qty: u16, paid: u32, reference: u32
) -> i64 {
    let diff = i64::from(paid)
             - i64::from(reference);
    i64::from(qty) * diff
}
fn main() {
    let run: extern "C" fn(u16,u32,u32) -> i64
        = extra;
    println!("{}", run(6,104,101));
}
