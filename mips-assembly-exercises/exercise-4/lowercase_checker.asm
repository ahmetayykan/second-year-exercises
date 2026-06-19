.data
message1:     .asciiz "Enter a character: "
newline:      .asciiz "\n"
message2:     .asciiz "It is a lowercase character.\n"
message3:     .asciiz "It is NOT a lowercase character.\n"

.text
.globl main

main:
    # ask the user to type a character
    li $v0, 4
    la $a0, message1
    syscall

    # read one character from the user
    li $v0, 12
    syscall
    move $t2, $v0    # save it in $t2 so we don’t lose it

    # print a newline so the result shows in the next line
    li $v0, 4
    la $a0, newline
    syscall

    # move the char to $a0 and call the check function
    move $a0, $t2
    jal islower       

    # if it's lowercase, print the message for that
    beq $v0, 1, printLower

printOther:
    # not lowercase, so print this message
    li $v0, 4
    la $a0, message3
    syscall
    j exit

printLower:
    # lowercase, print this one
    li $v0, 4
    la $a0, message2
    syscall

exit:
    # done, end the program
    li $v0, 10
    syscall

# islower function
# just checks if the character is a lowercase letter
# gets the character in $a0
# puts 1 in $v0 if it's lowercase, otherwise 0
islower:
    li $t0, 97     # ASCII for 'a'
    li $t1, 122    # ASCII for 'z'
    li $v0, 0      # assume it's not lowercase

    blt $a0, $t0, endLower   # if it’s before 'a', nope
    bgt $a0, $t1, endLower   # if it’s after 'z', nope

    li $v0, 1      # yep, it's lowercase

endLower:
    jr $ra         # go back to the caller
