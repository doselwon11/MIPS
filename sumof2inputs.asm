.data
X:     .word 0      # Memory location for X
Y:     .word 0      # Memory location for Y
S:     .word 0      # Memory location for the sum
promptX:  .asciiz "Enter integer X: "
promptY:  .asciiz "Enter integer Y: "
resultMsg: .asciiz "The sum of X and Y (X + Y) is "

.text
.globl main

main:
    # Prompt the user for X
    li $v0, 4
    la $a0, promptX
    syscall

    # Read X from user input
    li $v0, 5
    syscall
    sw $v0, X  # Store X in memory

    # Prompt the user for Y
    li $v0, 4
    la $a0, promptY
    syscall

    # Read Y from user input
    li $v0, 5
    syscall
    sw $v0, Y  # Store Y in memory

    # Load X and Y from memory to registers
    lw $t0, X
    lw $t1, Y

    # Calculate the sum (X + Y)
    add $t2, $t0, $t1

    # Store the sum in memory
    sw $t2, S

    # Print the result message
    li $v0, 4
    la $a0, resultMsg
    syscall

    # Print the sum (S)
    lw $a0, S
    li $v0, 1
    syscall

    # Exit program
    li $v0, 10
    syscall
