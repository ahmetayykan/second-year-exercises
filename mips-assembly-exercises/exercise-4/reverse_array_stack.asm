.data
askCount:   .asciiz "Enter number of elements: "
askNum:     .asciiz "Enter an integer: "
newline:    .asciiz "\n"

.text
.globl main

main:
    # Prompt user to enter number of elements
    li $v0, 4
    la $a0, askCount
    syscall

    # Read n from user
    li $v0, 5
    syscall
    move $a0, $v0     # $a0 = n

    # Call function f(n)
    jal f

    # Exit program
    li $v0, 10
    syscall
# void f(int n)
# - Allocates array[n] on stack
# - Calls readLoopStart, reverse, and printLoopStart

f:
    # Function prologue: save callee-saved registers
    addi $sp, $sp, -16
    sw $ra, 12($sp)
    sw $fp, 8($sp)
    sw $s0, 4($sp)
    sw $s1, 0($sp)
    move $fp, $sp

    # Store n in $s1
    move $s1, $a0
    mul  $t0, $s1, 4         # t0 = n * 4 (bytes)
    subu $sp, $sp, $t0       # allocate space on stack for array[n]

    move $s0, $sp            # $s0 = base address of array

    # Call readLoopStart(array, n)
    move $a0, $s0
    move $a1, $s1
    jal readLoopStart

    # Call reverse(array, n)
    move $a0, $s0
    move $a1, $s1
    jal reverse

    # Call printLoopStart(array, n)
    move $a0, $s0
    move $a1, $s1
    jal printLoopStart

    # Restore stack and return
    move $sp, $fp
    lw $s1, 0($sp)
    lw $s0, 4($sp)
    lw $fp, 8($sp)
    lw $ra, 12($sp)
    addi $sp, $sp, 16
    jr $ra
# void readLoopStart(int* array, int n)
# Reads n integers from user and stores them in array
# $a0 = base address of array
# $a1 = number of elements
readLoopStart:
    move $t0, $a0      # $t0 = pointer to array
    move $t1, $a1      # $t1 = remaining count

read_loop:
    beqz $t1, read_done

    # Prompt user to enter an integer
    li $v0, 4
    la $a0, askNum
    syscall

    # Read integer
    li $v0, 5
    syscall

    # Store value in array
    sw $v0, 0($t0)

    # Move to next element
    addi $t0, $t0, 4
    addi $t1, $t1, -1
    j read_loop

read_done:
    jr $ra

# void reverse(int* array, int n)
# Reverses the array in-place
# $a0 = base address of array
# $a1 = number of elements
reverse:
    # Save registers
    addi $sp, $sp, -8
    sw   $ra, 4($sp)
    sw   $s0, 0($sp)

    # Initialize i = 0, j = n - 1
    li   $t0, 0              # i
    move $t1, $a1            # j = n
    addi $t1, $t1, -1        # j = n - 1

reverse_loop:
    bge  $t0, $t1, reverse_end

    # Get array[i]
    sll  $t3, $t0, 2
    add  $t4, $a0, $t3
    lw   $t5, 0($t4)

    # Get array[j]
    sll  $t3, $t1, 2
    add  $t6, $a0, $t3
    lw   $t7, 0($t6)

    # Swap array[i] and array[j]
    sw   $t7, 0($t4)
    sw   $t5, 0($t6)

    # i++, j--
    addi $t0, $t0, 1
    addi $t1, $t1, -1
    j reverse_loop

reverse_end:
    # Restore registers
    lw   $s0, 0($sp)
    lw   $ra, 4($sp)
    addi $sp, $sp, 8
    jr $ra
# void printLoopStart(int* array, int n)
# Prints n elements from array to console
# $a0 = base address of array
# $a1 = number of elements
printLoopStart:
    move $t0, $a0      # pointer to array
    move $t1, $a1      # count

print_loop:
    beqz $t1, print_done

    # Load value from array
    lw $a0, 0($t0)

    # Print value
    li $v0, 1
    syscall

    # Print newline
    li $v0, 4
    la $a0, newline
    syscall

    # Move to next element
    addi $t0, $t0, 4
    addi $t1, $t1, -1
    j print_loop

print_done:
    jr $ra
