// mysylib.h
#ifndef MYSYLIB_H
#define MYSYLIB_H

// 声明SysY运行时函数，不定义全局变量
int getint();
int getch();
float getfloat();
int getarray(int a[]);
int getfarray(float a[]);
void putint(int a);
void putch(int a);
void putarray(int n, int a[]);
void putfloat(float a);
void putfarray(int n, float a[]);
void putf(char a[], ...);

#endif