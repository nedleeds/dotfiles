/// Builds a greeting for `name`.
fn greet(name: &str) -> String {
    format!("Hello, {name}!")
}

fn main() {
    // Try K, gd, and grr on greet.
    let first = greet("Neovim");
    let second = greet("Rust");
    // greet(42); // Uncomment to test the compiler's type diagnostic.

    let greetings = [first, second];
    // `cargo clippy` suggests `greetings.is_empty()`.
    if greetings.len() == 0 {
        return;
    }

    // Intentionally cramped so rustfmt has something to change.
    for greeting in greetings { println!("{greeting}"); }
}
