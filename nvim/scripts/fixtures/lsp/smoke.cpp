/** Adds one to the input. */
static int increment(int value) {
    return value + 1;
}

int main() {
    const int valid = increment(41); // Try K, gd, and grr on increment.
    const int invalid = increment("41"); // Intentional type error.
    return valid + invalid;
}
