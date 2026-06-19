.data
askCount:   .asciiz "Enter number of elements: "
message1:   .asciiz "Enter an integer: "
newline:    .asciiz "\n"

array:      .space 100     # max 25 integers (25 * 4 bytes)

.text
.globl main

main:
    # Ask user how many integers they want to enter
    li $v0, 4
    la $a0, askCount
    syscall

    # Read the number of elements
    li $v0, 5
    syscall
    move $t0, $v0     # $t0 = n (number of elements)

    # Call readLoopStart to fill array
    la $a0, array     # $a0 = base address of array
    move $a1, $t0     # $a1 = number of elements
    jal readLoopStart

    # Call printLoopStart to display array
    la $a0, array
    move $a1, $t0
    jal printLoopStart

    # Exit program
    li $v0, 10
    syscall

# Function: readLoopStart
# Reads n integers from user into array
# Inputs: $a0 = array base address, $a1 = number of elements

readLoopStart:
    move $t2, $a0     # $t2 = pointer to array
    move $t3, $a1     # $t3 = counter

readLoopCheck:
    beqz $t3, readLoopEnd  # stop if counter is zero

    # Ask user for an integer
    li $v0, 4
    la $a0, message1
    syscall

    # Read and store integer
    li $v0, 5
    syscall
    sw $v0, 0($t2)

    addi $t2, $t2, 4   # move to next array slot
    subi $t3, $t3, 1   # decrease counter
    j readLoopCheck

readLoopEnd:
    jr $ra


# Function: printLoopStart
# Prints n integers from array
# Inputs: $a0 = array base address, $a1 = number of elements
printLoopStart:
    move $t0, $a0     # $t0 = pointer to array
    move $t1, $a1     # $t1 = counter

printLoopCheck:
    beqz $t1, printLoopEnd  # stop if counter is zero

    lw $a0, 0($t0)    # load integer
    li $v0, 1
    syscall

    # print newline after number
    li $v0, 4
    la $a0, newline
    syscall

    addi $t0, $t0, 4
    subi $t1, $t1, 1
    j printLoopCheck

printLoopEnd:
    jr $ra
