.data
    message: .asciiz "Enter an integer: "    # Message asking the user to log in
    result: .asciiz "Hexadecimal: "        # Message to show hexadecimal result

.text
.globl main
main:
    # Get integer from user
    li $v0, 4            #Load to system call
    la $a0, message      # Upload a message : "Enter an integer:"
    syscall              #Print the message on the screen

    li $v0, 5            #Read integer from keyboard
    syscall              #Input a integer number
    move $t0, $v0        # Save the entered integer in $t0

    # Print the result to the screen
    li $v0, 4            #Load to system call
    la $a0, result       #Upload a message : "Hexademical:"
    syscall              #Print the message on the screen

    li $v0, 34           # Print syscall in hexadecimal format
    move $a0, $t0        # Load the value to be printed in hexadecimal
    syscall              # Print hexadecimal result on screen


    # Exit Program
    li $v0, 10           
    syscall
