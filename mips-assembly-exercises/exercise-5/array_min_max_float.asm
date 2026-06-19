.data
array:       .float 5.8, -1.5, 52.4, -8.9, 0.0     # Sample float array
arrayLen:    .word 5                             # Array length

maxResult:   .float 0.0                          # Will store maximum value
minResult:   .float 0.0                          # Will store minimum value

msgMax:      .asciiz "Maximum value: "
msgMin:      .asciiz "\nMinimum value: "

.text
.globl main

main:
    # Load array base address into $a0
    la   $a0, array

    # Load array length into $a1
    lw   $a1, arrayLen

    # Call findMinMax(array, length)
    jal  findMinMax

    # Print maximum
    li   $v0, 4
    la   $a0, msgMax
    syscall

    l.s  $f12, maxResult
    li   $v0, 2
    syscall

    # Print newline
    li   $v0, 4
    la   $a0, msgMin
    syscall

    l.s  $f12, minResult
    li   $v0, 2
    syscall

    # Exit
    li   $v0, 10
    syscall

# Function: findMinMax
# In: $a0 = base address of array
#     $a1 = number of elements
# Out: Writes to maxResult and minResult in memory
findMinMax:
    move $t0, $a0           # $t0 = pointer to array
    move $t1, $a1           # $t1 = counter

    l.s  $f2, 0($t0)        # f2 = first element ? current max
    l.s  $f3, 0($t0)        # f3 = first element ? current min

    addi $t0, $t0, 4        # move to second element
    addi $t1, $t1, -1       # already read first, so decrease count

loopCheck:
    beq  $t1, $zero, done

    l.s  $f4, 0($t0)        # f4 = current element

    # if f4 > f2 ? f2 = f4
    c.le.s $f4, $f2         # if f4 <= max ? skip
    bc1t skipMax
    mov.s $f2, $f4          # else update max

skipMax:
    # if f4 < f3 ? f3 = f4
    c.lt.s $f4, $f3
    bc1f skipMin
    mov.s $f3, $f4

skipMin:
    addi $t0, $t0, 4        # move to next element
    addi $t1, $t1, -1       # count--
    j loopCheck

done:
    # Store max and min to memory
    s.s  $f2, maxResult
    s.s  $f3, minResult
    jr   $ra
