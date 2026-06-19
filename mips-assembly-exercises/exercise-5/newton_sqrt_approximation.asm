.data
promptN:    .asciiz "Enter the number (n): "           # Prompt for the number to take square root of
promptX:    .asciiz "Enter initial guess (x): "        # Prompt for initial approximation
resultMsg:  .asciiz "Next approximation (x') is: "     # Message shown before result
half:       .float 0.5                                 # Constant 0.5 for multiplying

.text
.globl main

main:
    # Step 1: Prompt and read n (the number)
    li   $v0, 4
    la   $a0, promptN
    syscall

    li   $v0, 6              # Read float
    syscall
    mov.s $f1, $f0           # Store n in $f1

    # Step 2: Prompt and read x (initial guess)
    li   $v0, 4
    la   $a0, promptX
    syscall

    li   $v0, 6              # Read float
    syscall
    mov.s $f2, $f0           # Store x in $f2

    # Step 3: Compute x' = (1/2) * (x + n/x)

    div.s $f3, $f1, $f2      # f3 = n / x
    add.s $f4, $f2, $f3      # f4 = x + (n / x)
    l.s   $f5, half          # f5 = 0.5
    mul.s $f12, $f5, $f4     # f12 = (1/2) * (x + n/x) ? result to be printed

    # Step 4: Print result message
    li   $v0, 4
    la   $a0, resultMsg
    syscall

    # Step 5: Print the calculated float value (x')
    li   $v0, 2
    syscall

    # Step 6: Exit program
    li   $v0, 10
    syscall
