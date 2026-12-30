"""Editor fixture. The unused import and wrong argument type are intentional."""

import os  # Ruff F401: unused import.


def greet(name: str) -> str:
    return f"Hello, {name}!"


def demo() -> tuple[str, str]:
    # Put the cursor on greet and try K, gd, or grr.
    valid = greet("Neovim")
    invalid = greet(42)  # Pyright: int is not assignable to str.
    return valid, invalid

demo()
