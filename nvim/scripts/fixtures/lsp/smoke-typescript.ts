/** Greets a person by name. */
function greet(name: string): string {
  return `Hello, ${name}!`;
}

greet("Neovim"); // Try K, gd, and grr on greet.
greet(42); // Intentional type error.
