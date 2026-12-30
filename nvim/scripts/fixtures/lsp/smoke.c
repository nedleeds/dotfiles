/** Adds one to the input. */
static int increment(int value) {
    return value + 1;
}

int main(void) {
    int valid = increment(41); /* Try K, gd, and grr on increment. */
    int invalid = increment("41"); /* Intentional type error. */
    return valid + invalid;
}
