.data
    prompt1: .asciiz "Enter an integer number: "   # Message to ask for an integer input
    prompt2: .asciiz "Enter a bit position (0-31): "   # Message to ask for a bit position
    result_msg: .asciiz "The value of the selected bit is: "  # Message before displaying the bit value
    newline: .asciiz "\n"  # Newline for formatting

.text
.globl main
main:
    # Ask user to enter an integer number
    li $v0, 4              # Load system call for printing string
    la $a0, prompt1        # Load address of prompt1 message
    syscall                # Print message

    li $v0, 5              # Load system call for reading an integer
    syscall                # Read user input (integer)
    move $t0, $v0          # Store the entered integer in $t0

    # Ask user to enter a bit position (0-31)
    li $v0, 4              # Load system call for printing string
    la $a0, prompt2        # Load address of prompt2 message
    syscall                # Print message

    li $v0, 5              # Load system call for reading an integer
    syscall                # Read user input (bit position)
    move $t1, $v0          # Store the entered bit position in $t1

    # Extract the selected bit value
    srlv $t2, $t0, $t1     # Shift right $t0 by $t1 positions (brings target bit to LSB)
    andi $t2, $t2, 1       # Apply AND operation to get only the least significant bit (0 or 1)

    # Print result message
    li $v0, 4              # Load system call for printing string
    la $a0, result_msg     # Load address of result message
    syscall                # Print message

    # Print the bit value (0 or 1)
    li $v0, 1              # Load system call for printing an integer
    move $a0, $t2          # Move the bit value into $a0 (for printing)
    syscall                # Print the bit value

    # Print a newline for formatting
    li $v0, 4              # Load system call for printing string
    la $a0, newline        # Load address of newline character
    syscall                # Print newline

    # Exit the program
    li $v0, 10             # Load system call for exit
    syscall                # Terminate the program
