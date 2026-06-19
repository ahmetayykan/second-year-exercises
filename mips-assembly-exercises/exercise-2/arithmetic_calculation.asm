.data
    prompt: .asciiz "Enter a integer value: "  
    prompt1: .asciiz "Enter a second integer value: "  
    prompt2: .asciiz "Result: "

.text
.globl main
main:
	
    #Prints the first message on the screen	
    li $v0, 4       
    la $a0, prompt  
    syscall         
    
    #Saves the first number to $t0.
    li $v0, 5       
    syscall         
    move $t0, $v0   

    #Prints the second message on the screen
    li $v0, 4       
    la $a0, prompt1  
    syscall         
    
    #Saves the second number to $t1.
    li $v0, 5       
    syscall         
    move $t1, $v0   

    # Mathematical operations:
    add $t2, $t1, $t1   # $t2 = $t1 + $t1  (2 * $t1)
    add $t3, $t0, $t2   # $t3 = $t0 + $t2  ($t0 + 2 * $t1)
    li $t4, 5           # $t4 = 5
    sub $t5, $t3, $t4   # $t5 = $t3 - $t4  ($t0 + 2 * $t1 - 5)

    #Prints the Result message on the screen.
    li $v0, 4
    la $a0, prompt2
    syscall

    #Prints the Result on the screen.
    li $v0, 1        
    move $a0, $t5   # Assign the calculated result to $a0
    syscall

    # Exit Program
    li $v0, 10      
    syscall        
