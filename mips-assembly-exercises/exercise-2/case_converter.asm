.data
    Message: .asciiz "Enter an alphabetic character: "  
    Result: .asciiz "\nThe converted character is: "  

.text
.globl main
main:
    li $v0, 4            # Print message
    la $a0, Message 
    syscall

    li $v0, 12           # Ýnput a single character
    syscall
    move $t0, $v0        # Store character in $t0

    li $t1, 'a'          # ASCII code for 'a'
    li $t2, 'z'          # ASCII code for 'z'
    blt $t0, $t1, uppercase  # If char < 'a', check uppercase conversion
    bgt $t0, $t2, uppercase  # If char > 'z', check uppercase conversion
    subi $t0, $t0, 32        # Convert lowercase to uppercase
    j print_result           # Jump to print result

uppercase:
    li $t1, 'A'          # ASCII code for 'A'
    li $t2, 'Z'          # ASCII code for 'Z'
    blt $t0, $t1, print_result  # If char < 'A', not an uppercase letter
    bgt $t0, $t2, print_result  # If char > 'Z', not an uppercase letter
    addi $t0, $t0, 32        # Convert uppercase to lowercase

print_result:
    li $v0, 4            # Print result message
    la $a0, Result
    syscall

    li $v0, 11           # Print the converted character
    move $a0, $t0
    syscall

    li $v0, 10           # Exit program
    syscall
