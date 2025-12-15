.data
array: .space 100  # Space for the array of numbers
newline: .asciiz "\n"  # String for a newline character

.text
.globl main

main:
    # Initialize pointers and counters
    la $s0, array  # Pointer to the array
    li $t0, 0     # Counter for the array size

input_loop:
    # Prompt the user to enter a number
    li $v0, 4
    la $a0, msg_input
    syscall

    # Read a string from the user
    li $v0, 8
    la $a0, $s0
    li $a1, 100  # Maximum input length
    syscall

    # Convert the input string to an integer
    move $a0, $s0
    li $v0, 5
    syscall

    # Check if the input was a number
    bnez $v0, add_to_array

    # If the input was not a number, exit the loop
    j print_array

add_to_array:
    # Store the integer in the array
    sw $v0, ($s0)
    addi $s0, $s0, 4

    # Increment the array size
    addi $t0, $t0, 1

    # Continue the input loop
    j input_loop

print_array:
    # Print the array of numbers
    li $v0, 4
    la $a0, msg_output
    syscall

    la $s0, array  # Reset the pointer to the beginning of the array
    li $t1, 0     # Reset the counter for printing

print_loop:
    # Check if we have reached the end of the array
    beq $t1, $t0, done

    # Load the next number from the array
    lw $a0, ($s0)
    li $v0, 1
    syscall

    # Print a space
    li $v0, 4
    la $a0, space
    syscall

    # Increment the pointer and counter
    addi $s0, $s0, 4
    addi $t1, $t1, 1

    # Continue the print loop
    j print_loop

done:
    # Print a newline character and exit
    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall

.data
msg_input: .asciiz "Enter a number: "
msg_output: .asciiz "Array of numbers: "
space: .asciiz " "
