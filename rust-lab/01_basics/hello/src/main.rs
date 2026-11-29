//! 01_basics: first Rust program.
//! Run: cargo run -p hello

fn main() {
    let models = ["llama-3-8b", "qwen-2.5-7b", "mistral-7b"];
    for (i, m) in models.iter().enumerate() {
        println!("worker {i} -> serving {m}");
    }
}
