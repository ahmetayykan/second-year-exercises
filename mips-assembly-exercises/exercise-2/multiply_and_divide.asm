.data
    prompt: .asciiz "Enter a signed integer: "  # Prompt message for input
    result: .asciiz "Result after multiplication: " # Message before output
    newline: .asciiz "\n" # Newline character

.text
.globl main
main:
    # Prompt user for input
    li $v0, 4              # Load system call for printing string
    la $a0, prompt        # Load address of prompt message
    syscall                # Print message

    li $v0, 5              # Load system call for reading an integer
    syscall                # Read integer input
    move $t0, $v0          # Store the input integer in $t0

    # Multiply by 49 (24.5 = 49/2)
    li $t1, 49             # Load 49 into $t1
    mul $t2, $t0, $t1      # Multiply $t0 * 49, result in $t2

    # Divide by 2
    sra $t3, $t2, 1        # Arithmetic shift right by 1 (Equivalent to division by 2)

    # Print result message
    li $v0, 4              # Load system call for printing string
    la $a0, result    # Load address of result message
    syscall                # Print message

    # Print result value
    li $v0, 1              # Load system call for printing integer
    move $a0, $t3          # Move the calculated result into $a0 for printing
    syscall                # Print integer

    # Print newline for formatting
    li $v0, 4              # Load system call for printing string
    la $a0, newline        # Load address of newline character
    syscall                # Print newline

    # Exit program
    li $v0, 10             # Load system call for exit
    syscall                # Terminate program
