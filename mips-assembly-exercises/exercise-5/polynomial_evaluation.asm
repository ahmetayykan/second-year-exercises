.data
prompt:     .asciiz "Enter a float number (x): "
resultMsg:  .asciiz "Result is: "

.text
.globl main

main:
    # --- Ask user for input ---
    li   $v0, 4              # print string
    la   $a0, prompt
    syscall

    li   $v0, 6              # read float
    syscall
    mov.s $f1, $f0           # store x in $f1

    # --- Compute x*x (x^2) ---
    mul.s $f2, $f1, $f1      # f2 = x^2

    # --- Compute x*x*x (x^3) ---
    mul.s $f3, $f2, $f1      # f3 = x^3

    # --- Compute 5 * x^3 ---
    li.s  $f4, 5.0
    mul.s $f5, $f4, $f3      # f5 = 5 * x^3

    # --- Compute 3 * x^2 ---
    li.s  $f6, 3.0
    mul.s $f7, $f6, $f2      # f7 = 3 * x^2

    # --- Subtract: (5x^3 - 3x^2) ---
    sub.s $f8, $f5, $f7

    # --- Add x to the result ---
    add.s $f9, $f8, $f1

    # --- Subtract 4 ---
    li.s  $f10, 4.0
    sub.s $f12, $f9, $f10    # f12 = final result (ready to print)

    # --- Print the result ---
    li   $v0, 4
    la   $a0, resultMsg
    syscall

    li   $v0, 2              # print float
    syscall

    # --- Exit ---
    li   $v0, 10
    syscall
