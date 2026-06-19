.data
prompt:     .asciiz "Enter a float number: "
resultMsg:  .asciiz "Minimum value is: "

.text
.globl main

main:
    # --- Prompt and read first float ---
    li   $v0, 4             # syscall for print_string
    la   $a0, prompt
    syscall

    li   $v0, 6             # syscall for read_float
    syscall
    mov.s $f2, $f0          # $f2 = min = first float

    # --- Prompt and read second float ---
    li   $v0, 4
    la   $a0, prompt
    syscall

    li   $v0, 6
    syscall
    mov.s $f4, $f0          # $f4 = second float

    # --- Compare second float with current min ---
    c.lt.s $f4, $f2         # if $f4 < $f2
    bc1t updateMinWithF4    # then update min

continueReading:
    # --- Prompt and read third float ---
    li   $v0, 4
    la   $a0, prompt
    syscall

    li   $v0, 6
    syscall
    mov.s $f6, $f0          # $f6 = third float

    # --- Compare third float with current min ---
    c.lt.s $f6, $f2         # if $f6 < $f2
    bc1t updateMinWithF6    # then update min

    j callPrint             # else go print

updateMinWithF4:
    mov.s $f2, $f4          # update min = second float
    j continueReading

updateMinWithF6:
    mov.s $f2, $f6          # update min = third float

callPrint:
    mov.s $f12, $f2         # $f12 = min float (argument for printFloat)
    jal printFloat

    # Exit program
    li   $v0, 10
    syscall


# --- Function: printFloat ---
# In  : $f12 = float value to print
# Desc: Prints a label and the float value
printFloat:
    li   $v0, 4             # syscall to print string
    la   $a0, resultMsg
    syscall

    li   $v0, 2             # syscall to print float
    syscall
    jr   $ra
