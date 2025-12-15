# Andy Nguyen (axn210059)
# CS 4341.005
# Homework 3, Problem 6
# Array sorting

.data
arr: .word 5, 2, 8, 7, 1, -1 # array with sentinel value at the end
temp: .word 0 # allocate space for temp variable
length: .word 0 # allocate length for temp variable
original_array_msg: .asciiz "Elements of original array: \n"
space: .asciiz " " # space character
sorted_array_msg: .asciiz "\nElements of array sorted in ascending order: \n"

.text
.globl main
main:
	# load the address of arr into $t0
	la $t0, arr
	
	# calculate the array length & store in length variable
	li $t1, 0 # initialize length counter to 0
find_arr_length:
	lw $t2, 0($t0) # load array element
	beq $t2, -1, arr_length_found # if element is -1, end loop
	addi $t1, $t1, 1 # increment length counter
	addi $t0, $t0, 4 # move to next array element
	j find_arr_length # repeat loop
	
arr_length_found:
	la $t2, length # load the length address
	sw $t1, 0($t2) # store length in length variable
	
	# print array elements
	li $v0, 4 # syscall for print_string
	la $a0, original_array_msg # load the address of the message
	syscall
	
	la $t0, arr # reload the address of arr into $t0
	li $t3, 0 # initialize index to 0

print_original_array_loop:
	lw $t4, 0($t0) # load the current array element
	beq $t4, -1, sort_array # if element is -1, end loop & move on to sort
	li $v0, 1 # syscall for printing integer in array
	move $a0, $t4 # move array element to $a0
	syscall
	
	# print a space after each element
	li $v0, 4 # syscall for print_string
	la $a0, space # load the address of the space character
	syscall
	
	addi $t0, $t0, 4 # move to next array element
	j print_original_array_loop # jump back to start of loop
	
sort_array:
	# bubble sort implementation
	la $t0, arr # load address of arr into t0
	lw $t6, 0($t2) # load the length of the array
	
sort_outer:
	addi $t6, $t6, -1 # decrement length for outer loop
	la $t0, arr # load address of arr into t0
	li $t3, 0 # initialize inner loop index to 0
	
sort_inner:
	beq $t3, $t6, sort_outer_end # if inner index equals outer length, end inner loop
	
	# load the current & next array elements
	lw $t5, 0($t0)
	lw $t7, 4($t0)
	
	# compare & swap if necessary
	ble $t5, $t7, noswap
	lw $a0, temp # load temp into $a0
	move $a0, $t5 # temp = arr[i]
	move $t5, $t7 # arr[i] = arr[j]
	move $t7, $a0 # arr[j] = temp
	sw $t5, 0($t0)
	sw $t7, 4($t0)
	
noswap:
	addi $t0, $t0, 4 # move to next array element
	addi $t3, $t3, 1 # increment inner loop index
	j sort_inner # jump back to start of inner loop
	
sort_outer_end:
	bgtz $t6, sort_outer # if outer length greater than 0, repeat outer loop

print_sorted_array:
	# print sorted array elements
	li $v0, 4 # syscall for print_string
	la $a0, sorted_array_msg # load the address of the message
	syscall
	
	la $t0, arr # load the address of arr into $t0
	li $t3, 0 # initialize index to 0
	
print_sorted_array_loop:
	lw $t5, 0($t0) # load the current array element
	beq $t5, -1, exit # if element is -1, end loop
	li $v0, 1 # syscall for printing integer in array
	move $a0, $t5 # move array element to $a0
	syscall
	
	# print space after each element
	li $v0, 4 # syscall for print_string
	la $a0, space # load the address of the space character
	syscall
	
	addi $t0, $t0, 4 # move to next array element
	j print_sorted_array_loop # jump back to start of loop
	
exit: # exit this program
	li $v0, 10
	syscall