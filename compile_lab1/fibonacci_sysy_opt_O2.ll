; ModuleID = 'fibonacci_sysy.ll'
source_filename = "fibonacci_sysy.ll"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

declare i32 @getint() local_unnamed_addr

declare void @putint(i32) local_unnamed_addr

declare void @putch(i32) local_unnamed_addr

; Function Attrs: nofree nosync nounwind readnone
define i32 @fibonacci(i32 %n) local_unnamed_addr #0 {
entry:
  %cmp1 = icmp slt i32 %n, 2
  br i1 %cmp1, label %common.ret, label %if_false

common.ret:                                       ; preds = %if_false, %entry
  %accumulator.tr.lcssa = phi i32 [ 0, %entry ], [ %sum, %if_false ]
  %n.tr.lcssa = phi i32 [ %n, %entry ], [ %n_minus2, %if_false ]
  %accumulator.ret.tr = add i32 %n.tr.lcssa, %accumulator.tr.lcssa
  ret i32 %accumulator.ret.tr

if_false:                                         ; preds = %entry, %if_false
  %n.tr3 = phi i32 [ %n_minus2, %if_false ], [ %n, %entry ]
  %accumulator.tr2 = phi i32 [ %sum, %if_false ], [ 0, %entry ]
  %n_minus1 = add nsw i32 %n.tr3, -1
  %call1 = tail call i32 @fibonacci(i32 %n_minus1)
  %n_minus2 = add nsw i32 %n.tr3, -2
  %sum = add i32 %call1, %accumulator.tr2
  %cmp = icmp ult i32 %n.tr3, 4
  br i1 %cmp, label %common.ret, label %if_false
}

define i32 @main() local_unnamed_addr {
entry:
  %call = tail call i32 @getint()
  %cmp2 = icmp sgt i32 %call, 0
  br i1 %cmp2, label %for_body, label %for_end

for_body:                                         ; preds = %entry, %for_body
  %i.03 = phi i32 [ %i_next, %for_body ], [ 0, %entry ]
  %fib_call = tail call i32 @fibonacci(i32 %i.03)
  tail call void @putint(i32 %fib_call)
  tail call void @putch(i32 32)
  %i_next = add nuw nsw i32 %i.03, 1
  %exitcond.not = icmp eq i32 %i_next, %call
  br i1 %exitcond.not, label %for_end, label %for_body

for_end:                                          ; preds = %for_body, %entry
  tail call void @putch(i32 10)
  ret i32 0
}

attributes #0 = { nofree nosync nounwind readnone }
