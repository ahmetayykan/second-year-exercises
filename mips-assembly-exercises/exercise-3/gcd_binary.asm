.data
    message: .asciiz "Enter the first positive integer (a): "  # Prompt message for first input
    message1: .asciiz "Enter the second positive integer (b): " # Prompt message for second input
    result: .asciiz "Greatest Common Divisor (GCD): "           # Output message

.text
.globl main
main:
    # Ask the user for the first number (a)
    li $v0, 4               # Load system call for printing string
    la $a0, message         # Load the address of the message "Enter the first positive integer (a):"
    syscall                 # Print the message

    li $v0, 5               # Load system call for reading an integer
    syscall                 # Read integer input from user
    move $t0, $v0           # Store the first number in $t0 (a)

    # Ask the user for the second number (b)
    li $v0, 4               # Load system call for printing string
    la $a0, message1        # Load the address of the message "Enter the second positive integer (b):"
    syscall                 # Print the message

    li $v0, 5               # Load system call for reading an integer
    syscall                 # Read integer input from user
    move $t1, $v0           # Store the second number in $t1 (b)

    li $t2, 0               # Initialize d = 0 (used to store power of 2)

# Step 1: Remove common factors of 2 (while a and b are both even)
remove_even_factors:
    andi $t3, $t0, 1        # Check if a is even (a & 1 == 0)
    andi $t4, $t1, 1        # Check if b is even (b & 1 == 0)
    or $t5, $t3, $t4        # If both are even, $t5 will be 0

    bne $t5, $zero, compare_ab # If one of them is odd, exit the loop

    srl $t0, $t0, 1         # Divide a by 2 (a = a / 2)
    srl $t1, $t1, 1         # Divide b by 2 (b = b / 2)
    addi $t2, $t2, 1        # Increase d (d = d + 1)
    j remove_even_factors   # Repeat the process

# Step 2: Find GCD using subtraction and division by 2
compare_ab:
    beq $t0, $t1, compute_g # If a == b, go to compute_g (we found the GCD)

    andi $t3, $t0, 1        # Check if a is even
    beqz $t3, div_a         # If a is even, divide by 2

    andi $t4, $t1, 1        # Check if b is even
    beqz $t4, div_b         # If b is even, divide by 2

    # If a > b, replace a with (a - b) / 2
    bgt $t0, $t1, sub_a
    sub $t1, $t1, $t0       # Else, replace b with (b - a) / 2
    srl $t1, $t1, 1         # Divide b by 2
    j compare_ab            # Repeat the process

sub_a:
    sub $t0, $t0, $t1       # a = a - b
    srl $t0, $t0, 1         # Divide a by 2
    j compare_ab            # Repeat the process

div_a:
    srl $t0, $t0, 1         # a = a / 2
    j compare_ab            # Repeat the process

div_b:
    srl $t1, $t1, 1         # b = b / 2
    j compare_ab            # Repeat the process

# Step 3: Compute final GCD
compute_g:
    move $t3, $t0           # GCD g = a (since a == b now)
    
    # Multiply g by 2^d (left shift g by d times)
compute_power:
    beqz $t2, print_result  # If d == 0, print result
    sll $t3, $t3, 1         # g = g * 2
    subi $t2, $t2, 1        # d = d - 1
    j compute_power         # Repeat multiplication

# Print the GCD result
print_result:
    li $v0, 4               # Print string syscall
    la $a0, result          # Load the address of the message "Greatest Common Divisor (GCD): "
    syscall                 # Print the message

    li $v0, 1               # Print integer syscall
    move $a0, $t3           # Move the final GCD result into $a0 for printing
    syscall                 # Print the result

    # Exit program
    li $v0, 10              
    syscall                 
