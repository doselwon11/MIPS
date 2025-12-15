.data
array:      .space 40         # Array to store up to 10 integers (10 * 4 bytes)
prompt1:    .asciiz "Enter the number of elements (1-10): "
prompt2:    .asciiz "Enter a number: "
newline:    .asciiz " "
error_msg:  .asciiz "Error: Array can't have more than 10 elements, try again!!\n"
reverse_msg: .asciiz "The content of the array in reverse order is: \n"

.text
.globl main

main:
    # Prompt the user to input the number of elements
    li $v0, 4
    la $a0, prompt1
    syscall

    # Read the number of elements from the user
    li $v0, 5
    syscall
    move $t0, $v0  # $t0 = number of elements

    # Check if the input is valid (1 <= number of elements <= 10)
    li $t1, 1
    li $t2, 10
    blt $t0, $t1, input_error
    bgt $t0, $t2, input_error

    # Initialize array index and pointer
    li $t3, 0  # $t3 = array index
    la $t4, array  # $t4 = pointer to the array

    # Loop to fill up the array
fill_array_loop:
    # Prompt the user to enter a number
    li $v0, 4
    la $a0, prompt2
    syscall

    # Read the number from the user
    li $v0, 5
    syscall
    sw $v0, 0($t4)  # Store the number in the array
    addi $t3, $t3, 1  # Increment array index
    addi $t4, $t4, 4  # Move to the next element

    # Check if we have filled all the elements
    beq $t3, $t0, print_reverse_array

    # Repeat the loop
    j fill_array_loop

input_error:
    # Print an error message and exit
    li $v0, 4
    la $a0, error_msg
    syscall
    j exit

print_reverse_array:
    # Print the content of the array in reverse order
    li $t3, 0  # Reset array index to 0
    la $t4, array  # Reset pointer to the beginning of the array

    li $v0, 4
    la $a0, reverse_msg
    syscall

print_reverse_loop:
    # Load the number from the array and print it
    lw $t5, 0($t4)
    li $v0, 1
    move $a0, $t5
    syscall

    # Print a newline
    li $v0, 4
    la $a0, newline
    syscall

    # Increment array index and move to the previous element
    addi $t3, $t3, 1
    addi $t4, $t4, 4
    blt $t3, $t0, print_reverse_loop

exit:
    # Exit the program
    li $v0, 10
    syscall