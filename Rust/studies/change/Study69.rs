use std::fmt::Display;
trait Field { fn field(&self) -> String; }
impl<T: Display> Field for T {
    fn field(&self) -> String {
        format!("[{self}]")
    }
}
fn main() {
    println!("{}", true.field());
    println!("{}", "XYZ".field());
}
