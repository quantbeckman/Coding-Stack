use std::borrow::Cow;
fn key(s: &str) -> Cow<'_, str> {
    if s.bytes().any(|b| b.is_ascii_lowercase()) {
        Cow::Owned(s.to_ascii_uppercase())
    } else {
        Cow::Borrowed(s)
    }
}
fn main() {
    for raw in ["ALFA", "alfa"] {
        let k = key(raw);
        let owns = matches!(&k, Cow::Owned(_));
        println!("{k} {owns}");
    }
}
