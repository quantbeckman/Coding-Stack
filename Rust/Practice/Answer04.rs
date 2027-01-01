trait Decode {
    type Value;
    fn read(s: &str) -> Option<Self::Value>;
}
struct Delta;
impl Decode for Delta {
    type Value = i32;
    fn read(s: &str) -> Option<Self::Value> {
        s.parse().ok()
    }
}
fn field<D: Decode>(s: &str) -> Option<D::Value> {
    D::read(s)
}
fn main() {
    for s in ["103", "-2"] {
        println!("{:?}", field::<Delta>(s));
    }
}
