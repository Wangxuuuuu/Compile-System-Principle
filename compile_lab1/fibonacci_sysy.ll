; fibonacci_sysy.ll
; 目标数据布局和平台标识（x86_64架构）
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; 声明SysY运行时库函数（从SysY库中导入）
declare i32 @getint()
declare void @putint(i32)
declare void @putch(i32)

; 定义fibonacci函数
define i32 @fibonacci(i32 %n) {
entry:
  %cmp = icmp sle i32 %n, 1
  br i1 %cmp, label %if_true, label %if_false

if_true:
  ; 如果 n <= 1，返回 n
  ret i32 %n

if_false:
  %n_minus1 = sub i32 %n, 1
  %call1 = call i32 @fibonacci(i32 %n_minus1)
  %n_minus2 = sub i32 %n, 2
  %call2 = call i32 @fibonacci(i32 %n_minus2)
  %sum = add i32 %call1, %call2
  ret i32 %sum
}

; 定义main函数
define i32 @main() {
entry:
  ; 为局部变量 n 分配栈空间（i32*类型，4字节对齐）
  %n = alloca i32, align 4
  %i = alloca i32, align 4
  %call = call i32 @getint()
  ; 将输入值存储到 n（使用 i32* 类型）
  store i32 %call, i32* %n, align 4
  store i32 0, i32* %i, align 4
  br label %for_cond

for_cond:
  %i_val = load i32, i32* %i, align 4
  %n_val = load i32, i32* %n, align 4
  ; 比较 i < n
  %cmp = icmp slt i32 %i_val, %n_val
  br i1 %cmp, label %for_body, label %for_end

for_body:
  %i_val2 = load i32, i32* %i, align 4
  %fib_call = call i32 @fibonacci(i32 %i_val2)
  call void @putint(i32 %fib_call)
  ; 输出空格（ASCII 32）
  call void @putch(i32 32)
  %i_next = add i32 %i_val2, 1
  store i32 %i_next, i32* %i, align 4
  br label %for_cond

for_end:
  ; 输出换行（ASCII 10）
  call void @putch(i32 10)
  ret i32 0
}