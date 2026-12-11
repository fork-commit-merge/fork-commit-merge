// C - Easy

#include <stdio.h>

int sum(int a, int b) {
    return a + b;
}

int main(void) {
    int a;
    int b;

    printf("Enter two numbers: ");
    if (scanf("%d %d", &a, &b) != 2) {
        return 1;
    }
    printf("The sum is: %d\n", sum(a, b));

    return 0;
}
