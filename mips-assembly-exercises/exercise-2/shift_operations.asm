.data
    message1: .asciiz "\nAfter sll operations: "  
    message2: .asciiz "\nAfter srl operations: "  
    message3: .asciiz "\nAfter sra operations: "  

.text
.globl main
main:
    # Load 32-bit value 0x87654321 into $s1
    lui $s1, 0x8765      # Load upper 16 bits (0x87650000)
    ori $s1, $s1, 0x4321 # Add lower 16 bits (0x4321) ? 0x87654321

    # Shift Left Logical (SLL)
    sll $s2, $s1, 16     # $s2 = $s1 << 16

    li $v0, 4            # Print message
    la $a0, message1
    syscall

    li $v0, 1            # Print integer result
    move $a0, $s2
    syscall

    li $v0, 4            # Print newline
    la $a0, message2
    syscall

    # Shift Right Logical (SRL)
    srl $s3, $s1, 8      # $s3 = $s1 >> 8 (logical)

    li $v0, 1            # Print integer result
    move $a0, $s3
    syscall

    li $v0, 4            # Print newline
    la $a0, message3
    syscall

    # Shift Right Arithmetic (SRA)
    sra $s4, $s1, 12     # $s4 = $s1 >> 12 (arithmetic)

    li $v0, 1            # Print integer result
    move $a0, $s4
    syscall

    # Exit program
    li $v0, 10
    syscall
