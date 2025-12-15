#include "../drivers/frame_buffer.h"

/* Task 2 functions */
int sum_of_three(int a, int b, int c) {
    return a + b + c;
}

int mul2(int x) {
    return x * 2;
}

int max2(int a, int b) {
    return (a > b) ? a : b;
}

void kmain(void) {
    /* --- Task 2 proof --- */
    volatile int s  = sum_of_three(1, 2, 3);
    volatile int m  = mul2(21);
    volatile int mx = max2(7, 9);
    (void)s; (void)m; (void)mx;

    /* --- Task 3 proof --- */
    fb_clear();
    fb_write_str("Worksheet 2 Part 1 OK");

    while (1) {
        asm volatile("hlt");
    }
}
