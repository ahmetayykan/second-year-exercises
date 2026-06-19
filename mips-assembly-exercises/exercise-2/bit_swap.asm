.data
    prompt: .asciiz "Enter an unsigned integer: "  
    result_msg: .asciiz "Result after swapping bits: " 
    newline: .asciiz "\n"

.text
.globl main
main:
    # Prompt user for input
    li $v0, 4              
    la $a0, prompt        
    syscall                

    li $v0, 5             
    syscall                
    move $t0, $v0          # Store user input in $t0

    # Apply bit masks to separate even and odd indexed bits
    li $t1, 0xAAAAAAAA     # Mask for even-positioned bits (10101010...)
    and $t2, $t0, $t1      # Extract even bits
    srl $t2, $t2, 1        # Shift even bits to the right

    li $t3, 0x55555555     # Mask for odd-positioned bits (01010101...)
    and $t4, $t0, $t3      # Extract odd bits
    sll $t4, $t4, 1        # Shift odd bits to the left

    # Merge swapped bits
    or $t5, $t2, $t4       # Combine swapped even and odd bits

    # Print result message
    li $v0, 4             
    la $a0, result_msg     
    syscall                

    # Print result value
    li $v0, 1             
    move $a0, $t5         
    syscall                

    # Print newline for formatting
    li $v0, 4              
    la $a0, newline        
    syscall                

    # Exit program
    li $v0, 10             
    syscall                
