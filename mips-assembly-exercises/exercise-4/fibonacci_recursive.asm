.data
prompt:     .asciiz "Enter number: "
result:     .asciiz "Fibonacci number is: "

.text
.globl main

main:
    # Print the prompt message
    li $v0, 4
    la $a0, prompt
    syscall

    # Read number from user
    li $v0, 5
    syscall
    move $a0, $v0     # $a0 = n, pass it to fib function

    jal fib           # call fib(n)
    move $t1, $v0     # store result in $t1

    # Print result label
    li $v0, 4
    la $a0, result
    syscall

    # Print the result number
    li $v0, 1
    move $a0, $t1
    syscall

    # Exit the program
    li $v0, 10
    syscall

# Recursive fib function
# Input: $a0 = n
# Output: $v0 = fib(n)
fib:
    addi $sp, $sp, -12     # make space for 3 values: $ra, $a0, $t1
    sw $ra, 8($sp)         # save return address
    sw $a0, 4($sp)         # save n
    sw $t1, 0($sp)         # save temp $t1

    li $t0, 2
    blt $a0, $t0, base_case   # if n < 2, jump to base case

    # fib(n-1)
    addi $a0, $a0, -1
    jal fib
    move $t1, $v0          # store fib(n-1) in $t1

    # fib(n-2)
    lw $a0, 4($sp)         # restore original n
    addi $a0, $a0, -2
    jal fib
    add $v0, $v0, $t1      # fib(n) = fib(n-1) + fib(n-2)

    # Restore stack and return
    lw $t1, 0($sp)
    lw $a0, 4($sp)
    lw $ra, 8($sp)
    addi $sp, $sp, 12
    jr $ra

base_case:
    move $v0, $a0          # if n < 2, fib(n) = n
    lw $t1, 0($sp)
    lw $a0, 4($sp)
    lw $ra, 8($sp)
    addi $sp, $sp, 12
    jr $ra
