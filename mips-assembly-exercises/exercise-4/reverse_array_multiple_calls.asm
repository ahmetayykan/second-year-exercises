.data
message1:   .asciiz "Enter an integer: "
newline:    .asciiz "\n"

.text
.globl main

main:
    # call f(5)
    li   $a0, 5
    jal  f

    # call f(8)
    li   $a0, 8
    jal  f

    # exit
    li   $v0, 10
    syscall

# Function: f
#   Allocates array[n] on the stack,
#   then calls read?reverse?print
# In : $a0 = n
# Uses callee?saved $s0=array_base, $s1=n
f:
    # Prologue: save ra, fp, s0, s1
    addi $sp, $sp, -16
    sw   $ra, 12($sp)
    sw   $fp,  8($sp)
    sw   $s0,  4($sp)
    sw   $s1,  0($sp)
    move $fp, $sp

    # save n and compute bytes = n*4
    move $s1, $a0
    li   $t0, 4
    mul  $t2, $s1, $t0    # t2 = n*4

    # allocate array on stack & save base in s0
    subu $sp, $sp, $t2
    move $s0, $sp

    # readLoopStart(array, n)
    move $a0, $s0
    move $a1, $s1
    jal  readLoopStart

    # reverseLoopStart(array, n)
    move $a0, $s0
    move $a1, $s1
    jal  reverseLoopStart

    # printLoopStart(array, n)
    move $a0, $s0
    move $a1, $s1
    jal  printLoopStart

    # Epilogue: restore sp, s1, s0, fp, ra
    move $sp, $fp
    lw   $s1, 0($sp)
    lw   $s0, 4($sp)
    lw   $fp, 8($sp)
    lw   $ra,12($sp)
    addi $sp, $sp, 16
    jr   $ra

# Function: readLoopStart
#   Reads $a1 integers into array at $a0

readLoopStart:
    move $t2, $a0        # ptr = base of array
    move $t3, $a1        # count = n

readLoopCheck:
    beq  $t3, $zero, readLoopEnd

    # prompt + read
    li   $v0, 4
    la   $a0, message1
    syscall
    li   $v0, 5
    syscall

    # store into array
    sw   $v0, 0($t2)
    addi $t2, $t2, 4     # ptr += 4
    addi $t3, $t3, -1    # count--
    j    readLoopCheck

readLoopEnd:
    jr   $ra

# Function: reverseLoopStart
#   Reverses $a1 elements in-place at $a0

reverseLoopStart:
    move $t0, $a0        # start ptr
    move $t1, $a1        # n
    li   $t4, 4
    mul  $t2, $t1, $t4   # bytes = n*4
    addu $t1, $a0, $t2
    addi $t1, $t1, -4    # end ptr = last element

reverseLoopCheck:
    bge  $t0, $t1, reverseLoopEnd

    lw   $t2, 0($t0)     # temp = *start
    lw   $t3, 0($t1)     # val   = *end
    sw   $t3, 0($t0)
    sw   $t2, 0($t1)

    addi $t0, $t0, 4     # start++
    addi $t1, $t1, -4    # end--
    j    reverseLoopCheck

reverseLoopEnd:
    jr   $ra


# Function: printLoopStart
#   Prints $a1 integers from array at $a0

printLoopStart:
    move $t0, $a0        # ptr = base of array
    move $t1, $a1        # count = n

printLoopCheck:
    beq  $t1, $zero, printLoopEnd

    lw   $a0, 0($t0)     # load element
    li   $v0, 1
    syscall             # print integer

    # newline
    li   $v0, 4
    la   $a0, newline
    syscall

    addi $t0, $t0, 4     # ptr++
    addi $t1, $t1, -1    # count--
    j    printLoopCheck

printLoopEnd:
    jr   $ra
