.data
askCount:    .asciiz "Enter number of elements: "
message1:    .asciiz "Enter an integer: "
newline:     .asciiz "\n"

array:       .space 100     # 25 integers = 25 * 4 = 100 bytes

.text
.globl main

main:
    # Ask the user how many integers to input
    li $v0, 4
    la $a0, askCount
    syscall

    # Read the count (n)
    li $v0, 5
    syscall
    move $t0, $v0        # $t0 = n (number of elements)

    # Call read function with array address and element count
    la $a0, array        # $a0 = base address of the array
    move $a1, $t0        # $a1 = number of elements to read
    jal read

    # Exit the program
    li $v0, 10
    syscall

# Function: read
# Purpose: reads n integers from user into an array
# Inputs: $a0 = array base address, $a1 = number of elements
read:
    move $t2, $a0        # $t2 = array pointer
    move $t3, $a1        # $t3 = counter (how many left)

readLoop:
    beqz $t3, doneRead  # if counter == 0, we are done

    # Print input prompt
    li $v0, 4
    la $a0, message1
    syscall

    # Read an integer from user
    li $v0, 5
    syscall
    sw $v0, 0($t2)       # store it in array

    addi $t2, $t2, 4     # move to next array position
    subi $t3, $t3, 1     # decrease count
    j readLoop

doneRead:
    jr $ra               # return from function
