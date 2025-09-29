// #include "lib/sylib.h"  // 错误地包含SysY运行时库头文件
// #include "mysylib.h"  // 使用自定义头文件

// 直接声明SysY函数，避免包含 sylib.h
int getint();
void putint(int a);
void putch(int a);

int fibonacci(int n) {
    if (n <= 1) {
        return n;  
    }
    return fibonacci(n - 1) + fibonacci(n - 2);
}

int main() {
    int n, i;
    n = getint();  // 使用SysY的getint读取整数输入
    for (i = 0; i < n; i++) {
        putint(fibonacci(i));  // 使用SysY的putint输出斐波那契数
        putch(32);  // 输出空格（ASCII码32），用于分隔数字
    }
    putch(10);  // 输出换行（ASCII码10），结束输出
    return 0;
}