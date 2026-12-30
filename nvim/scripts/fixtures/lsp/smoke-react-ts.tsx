/** Greets a person by name. */
function Greeting({ name }: { name: string }): string {
  return `Hello, ${name}!`;
}

const valid = <Greeting name="Neovim" />; // Try K, gd, and grr on Greeting.
const invalid = <Greeting name={42} />; // Intentional type error.
