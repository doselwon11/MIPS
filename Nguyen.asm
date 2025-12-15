# Name: Andy Nguyen
# Course: CS 2340.503 - Yi Zhao
# Date started: 16 October 2023
# Programming Project 2 

.data # .word = int
array1: 	.word 1,4,6,9 # the first array (known)
sizeofa1: 	.word 4 # size of the first array (known)
array2: 	.word 0,2,3,7 # the second array (known)
sizeofa2: 	.word 4 # size of the second array (known)
space: 		.asciiz " " # space characters to separate numbers

.text
.globl main
main:
	# note: $t0 - $t9 for temporary variables
	# $s0 - $s7 for saved variables
	lw $t0, sizeofa1 # load the size of array 1 to register $t0
	lw $t1, sizeofa2 # load the size of array 2 to register $t1
	
	la $s0, array1 # load the address of array 1 to register $t0
	la $s1, array2 # load the address of array 2 to register $t0
merge_loop:
	# check if there are still remaining elements from both arrays
	beq $t0, $0, printarray2 # if the number of elements from the first array is none left, move on to the second array
	beq $t1, $0, display_merged_array # if the number of elements from the second array is none left, print out the result
	
	lw $t2, 0($s0) # load numbers from the first array to $t2
	lw $t3, 0($s1) # load numbers from the second array to $t3
	
	# print an integer from the first array
	li $v0, 1 # 1 is the code for printing integers
	move $a0, $t2 # set $a0 to integer to be printed
	syscall # system call to print out numbers
	# print the space character to separate two numbers
	li $v0, 4 # 4 is the code for printing strings
	la $a0, space # set $a0 to space character to be printed
	syscall # system call to print out the space character
	# update pointer for first array
	addi $s0, $s0, 4
	# decrement the counter by 1 for first array (the counter indicates the number of integers left to be printed onto the console)
	sub $t0, $t0, 1
	# print an integer from the second array
	li $v0, 1
	move $a0, $t3
	syscall
	# continue to print the space character
	li $v0, 4
	la $a0, space
	syscall
	# update pointer for second array
	addi $s1, $s1, 4
	# decrement the counter by 1 for second array
	sub $t1, $t1, 1
	# continue to print out numbers from both arrays
	b merge_loop
printarray2:
	# print the remaining elements/numbers from the second array
	beq $t1, $0, display_merged_array # if the number of elements in the second array is down to zero, display the final merged array
	lw $t3, 0($s1)
	# update pointers and counters; decrement the counters by 1
	addi $s1, $s1, 4
	sub $t1, $t1, 1
	# continue to print numbers from the second array until there's none left
	b printarray2
display_merged_array:
	li $v0, 4 # 4 is the print system string call
	la $a0, space
	syscall # print the merged array to the console
	li $v0, 10 # exit the program
	syscall
