use std::time::Instant;

fn main() {

    const BLOCK: i64 = 1_000_000_000_000;
    let mut add = 0;
    let mut completed = 0;
    let now = Instant::now();
    for index in 1..=100_000_000 {
        add += index;
        if add >= BLOCK {
            add -= BLOCK;
            completed += BLOCK;
        }
    }

    let elapsed = now.elapsed().as_secs_f64();
    println!("==========================");
    println!("rust");
    println!("{}", completed + add);
    println!("{:.9}", elapsed);
}
