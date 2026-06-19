.data 
    message: .asciiz "Enter first number (n1): "        #Message asking the user to enter the first number.
    message1: .asciiz "Enter second number (n2): "       #Message asking the user to enter the second number.
    result: .asciiz "The sum is: "                   

.text
.globl main
main:
    li $v0,4              #Load to system call
    la $a0, message        # Upload a message : "Enter first number(n1):
    syscall               #Print the message on the screen

    li $v0,5              #Read first integer from keyboard
    syscall               #Input a integer number
    move $t0,$v0          # $t0 = n1 (first number)

    li $v0,4              #Load to system call
    la $a0, message1      # Upload a message : "Enter second number(n2):"
    syscall               #Print the message on the screen

    li $v0,5              #Read second integer from keyboard
    syscall               ##Input a integer number
    move $t1,$v0          # $t1 = n2 (second number)

    li $t2, 0             # $t2 = 0 (Variable storing the sum)

loop:
    bgt $t0, $t1, exit    # If $t0 > $t1 then exit
    add $t2, $t2, $t0     # $t2 = $t2 + $t0 (addition from n1 to n2)
    addi $t0, $t0, 1      # Increase $t0 by 1
    j loop                # Back to the beginning of the cycle

exit: 
    li $v0, 4             # Load print syscall (print string)
    la $a0, result        # Load the address of the message “The sum is: ”
    syscall               # "The sum is: " print message

    li $v0, 1            
    move $a0, $t2         # Print the sum to the screen
    syscall               # Print result

    #Exit Program
    li $v0, 10           
    syscall               
