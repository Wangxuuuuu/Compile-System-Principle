// 研究斐波那契数列源程序:
#include <stdio.h>
#include "mymacro.h"

#define MAX_N 20

int fibonacci(int n) {
    if (n <= 1) {
        return n;
    }
    return fibonacci(n-1) + fibonacci(n-2);
}

int main() {
    printf("自定义宏文件中的数字是: %d\n", MYMACRO_NUMBER);
    printf("斐波那契数列的前%d个元素:\n", MAX_N);
    for (int i = 0; i <= MAX_N; i++) {
        printf("F(%d) = %d\n", i, fibonacci(i));
    }
    return 0;
}