// Rust - Easy

use std::io;

fn fibonacci(n: u32) -> u32 {
    match n {
        0 => 0,
        1 => 1,
        _ => fibonacci(n - 1) + fibonacci(n - 2),
    }
}

fn main() {
    // Test cases
    for n in 0..=10 {
        println!("fibonacci({}) = {}", n, fibonacci(n));
    }
}