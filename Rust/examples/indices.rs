fn main() {
    let series: [i64; 4] = [3, 2, -1, 4];
    let mut indices = Vec::new();
    for i in 0..series.len() {
        if series[i] < 0 {
            continue;
        }
        indices.push(i);
    }
    println!("{indices:?}");
    while let Some(i) = indices.pop() {
        println!("{i} {}", series[i]);
    }
}
