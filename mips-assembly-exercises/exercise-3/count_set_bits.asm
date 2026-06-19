.data 
	message : .asciiz "Enter a number:"      #Message asking the user to enter a number
.text
.globl main
main:
	li $v0,4            #Load to system call
	la $a0, message      #Upload Enter a number : message
	syscall		    #Print the message on the screen

	li $v0,5            #Read integer from keyboard
	syscall		    #Ýnput a integer number
	
	move $t0,$v0        #Store the entered number in the $t0 register
	
	li $t1, 0           #Reset the $t1 register (to count the number of 1s in binary), $t1 counter register
	
loop:
	beq $t0,$zero,done  #If $t0 = 0, go to done.
	andi $t2, $t0, 1    #Get the lowest bit
	add $t1, $t1, $t2   #If 1, increase the counter
	srl $t0, $t0, 1     #Shift the $t0 register one bit to the right to check the next bit.
	j loop              #Continue the loop
done:
	
	li $v0, 1            #Print integer syscall
	move $a0, $t1        # Assign the sum of the 1s stored in $t1 to $a0 to print it on the screen
	syscall              #Print the result
	
	#Exit Program
	li $v0, 10           
	syscall     