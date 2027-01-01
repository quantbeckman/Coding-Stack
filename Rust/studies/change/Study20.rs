fn main() {
    let files = [[2, -1], [3, 4]];
    let mut sum = 0;
    'batch: for file in files {
        if file[0] == 0 { continue 'batch; }
        for q in file {
            if q < 0 { break 'batch; }
            sum += q;
        }
    }
    println!("{sum}");
}
