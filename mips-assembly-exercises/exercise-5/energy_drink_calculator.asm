.data
prompt:     .asciiz "Enter your weight in pounds: "
resultMsg:  .asciiz "Lethal number of energy drink cans (50% chance): "
poundToKg:  .float 2.2
ld50PerKg:  .float 200.0
caffeinePerCan: .float 160.0

.text
.globl main

main:
    # Step 1: Ask user for weight
    li   $v0, 4
    la   $a0, prompt
    syscall

    # Step 2: Read float input
    li   $v0, 6
    syscall
    mov.s $f1, $f0           # f1 = weight in pounds

    # Step 3: Convert pounds to kg ? kg = pounds / 2.2
    l.s   $f2, poundToKg
    div.s $f3, $f1, $f2      # f3 = weight in kg

    # Step 4: Compute LD50 ? lethalDose = kg * 200
    l.s   $f4, ld50PerKg
    mul.s $f5, $f3, $f4      # f5 = total lethal caffeine in mg

    # Step 5: Divide by caffeine per can ? cans = lethalDose / 160
    l.s   $f6, caffeinePerCan
    div.s $f12, $f5, $f6     # f12 = result (float), ready to print

    # Step 6: Print result message
    li   $v0, 4
    la   $a0, resultMsg
    syscall

    # Step 7: Print float result
    li   $v0, 2
    syscall

    # Step 8: Exit
    li   $v0, 10
    syscall
