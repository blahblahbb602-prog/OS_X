/* C (compiled): gcc main.c -o c_program && ./c_program */
#include <stdio.h>
int main(void) {
    int total = 0;
    printf("Hello from C\n");
    for (int i = 1; i <= 5; i++) {
        total += i;
        printf("%d %d\n", i, total);
    }
    printf("C OK\n");
    return 0;
}
