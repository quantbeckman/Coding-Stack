struct Slot<'a>(&'a mut u32);
impl Drop for Slot<'_> {
    fn drop(&mut self) {
        *self.0 += 1;
    }
}
fn read(free: &mut u32, valid: bool) -> bool {
    if *free == 0 { return false; }
    *free -= 1;
    let slot = Slot(free);
    println!("inside {}", *slot.0);
    if !valid { return false; }
    true
}
fn main() {
    let mut free = 0;
    let ok = read(&mut free, true);
    println!("{ok} {free}");
}
