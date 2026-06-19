.data 
    message: .asciiz "Enter a positive integer (n): "  # Message to receive a number from the user
    result: .asciiz "nth Fibonacci number: "         # Output message

.text
.globl main
main:
    # Get n from the user
    li $v0, 4              # Load system call for printing string
    la $a0, message         # Load the address of the message "Enter a positive integer (n):"
    syscall                # Print the message

    li $v0, 5              # Load system call for reading an integer
    syscall                # Read integer input from the user
    move $t0, $v0          # Store the entered number in $t0 (n)

    # If n = 0, print 0 and exit
    beq $t0, $zero, print_zero  # If n == 0, go to print_zero

    # Fibonacci initial values
    li $t1, 0  # $t1 = 0 (fib0)
    li $t2, 1  # $t2 = 1 (fib1)
    li $t3, 2  # $t3 = 2 (i = 2)

    # If n == 1, print 1 directly
    beq $t0, 1, print_one  # If n == 1, go to print_one

    # Loop: Calculate Fibonacci starting from i = 2 up to n
loop:
    bgt $t3, $t0, print_result  # Print the result if i > n

    move $t4, $t1  # $t4 = $t1 (temp = fib0)
    move $t1, $t2  # $t1 = $t2 (fib0 = fib1)
    add $t2, $t2, $t4  # $t2 = $t2 + $t4 (fib1 = fib1 + temp)

    addi $t3, $t3, 1  #$t3 = $t3+1
    j loop  # Go to the beginning of the cycle

# Print Fibonacci result
print_result:
    li $v0, 4              # Load system call for printing string
    la $a0, result         # Load the address of the message "nth Fibonacci number:"
    syscall                # Print the message

    li $v0, 1              # Load system call for printing an integer
    move $a0, $t2          # Move the nth Fibonacci number stored in $t2 to $a0 for printing
    syscall                # Print the result

    #Exit Program
    li $v0, 10             # Load system call for exit
    syscall                # End program

# If n == 0, print 0 and exit
print_zero:
    li $v0, 1              # Load system call for printing an integer
    li $a0, 0              # Load 0 to print
    syscall                # Print 0
    li $v0, 10             # Load system call for exit
    syscall                #End program

# If n == 1, print 1 and exit
print_one:
    li $v0, 1              # Load system call for printing an integer
    li $a0, 1              # Load 1 to print
    syscall                # Print 1
    li $v0, 10             # Load system call for exit
    syscall                #End program