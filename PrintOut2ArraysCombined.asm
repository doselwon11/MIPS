.data
array1: .word 0, 2, 3, 7
size1: .word 4

array2: .word 1, 4, 6, 9
size2: .word 4

space: .asciiz " "  # Space character
newline: .asciiz "\n"

.text
.globl main

main:
    # Load the sizes of array1 and array2
    lw $t0, size1
    lw $t1, size2

    # Initialize pointers for array1 and array2
    la $s0, array1
    la $s1, array2

    print_loop:
        # Check if we have reached the end of both arrays
        beqz $t0, print_array2
        beqz $t1, done

        # Load integers from array1 and array2
        lw $t2, 0($s0)
        lw $t3, 0($s1)

        # Print the integer from array1
        li $v0, 1       # syscall code for printing an integer
        move $a0, $t2   # integer to print
        syscall

        # Print a space character
        li $v0, 4       # syscall code for printing a string
        la $a0, space   # space character
        syscall

        # Print the integer from array2
        li $v0, 1       # syscall code for printing an integer
        move $a0, $t3   # integer to print
        syscall

        # Print a space character
        li $v0, 4       # syscall code for printing a string
        la $a0, space   # space character
        syscall

        # Update pointers
        addi $s0, $s0, 4
        addi $s1, $s1, 4

        # Decrement the counters
        sub $t0, $t0, 1
        sub $t1, $t1, 1

        # Continue the loop
        b print_loop

    print_array2:
        # Print the remaining elements of array2
        beqz $t1, done  # If there are no elements in array2, skip printing

        lw $t3, 0($s1)
        li $v0, 1       # syscall code for printing an integer
        move $a0, $t3   # integer to print
        syscall

        # Update pointers and counters
        addi $s1, $s1, 4
        sub $t1, $t1, 1

        # Continue printing array2
        b print_array2

    done:
        # Print a newline character
        li $v0, 4       # syscall code for printing a string
        la $a0, newline
        syscall

        # Exit the program
        li $v0, 10      # syscall code for program exit
        syscall
