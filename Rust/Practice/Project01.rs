#[unsafe(no_mangle)]
pub extern "C" fn qb_extra(
    qty: u16, paid: u32, reference: u32
) -> i64 {
    let diff = i64::from(paid)
             - i64::from(reference);
    i64::from(qty) * diff
}
#[allow(dead_code)]
fn main() {
    println!("{}", qb_extra(6,104,101));
}
