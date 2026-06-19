.data
    message1: .asciiz "After and operations: "
    message2: .asciiz "\nAfter or operations: "
    message3: .asciiz "\nAfter xor operations: "
    message4: .asciiz "\nAfter nor operations: "

.text
.globl main
main:

    lui $s1, 0x1234      # Load upper 16 bits of 0x12345678 into $s1 (0x12340000)
    ori $s1, $s1, 0x5678 # Add lower 16 bits 0x5678 to complete 0x12345678

    lui $s2, 0xFFFF      # Load upper 16 bits of 0xFFFF9A00 into $s2 (0xFFFF0000)
    ori $s2, $s2, 0x9A00 # Add lower 16 bits 0x9A00 to complete 0xFFFF9A00

    # AND operation
    and $s3, $s2, $s1  

    li $v0, 4             # Print message
    la $a0, message1
    syscall

    li $v0, 1             # Print result of AND operation
    move $a0, $s3
    syscall

    # OR operation
    or $s4, $s1, $s2  

    li $v0, 4             # Print message
    la $a0, message2
    syscall

    li $v0, 1             # Print result of OR operation
    move $a0, $s4
    syscall

    # XOR operation
    xor $s5, $s2, $s1  

    li $v0, 4             # Print message
    la $a0, message3
    syscall

    li $v0, 1             # Print result of XOR operation
    move $a0, $s5
    syscall

    # NOR operation
    nor $s6, $s1, $s2  

    li $v0, 4             # Print message
    la $a0, message4
    syscall

    li $v0, 1             # Print result of NOR operation
    move $a0, $s6
    syscall

    # Exit program
    li $v0, 10           
    syscall   
