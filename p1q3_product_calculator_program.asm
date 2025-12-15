.data # all variable declarations
num1: .asciiz "Please enter the first non-negative number: " # first prompt
num2: .asciiz "Please enter the second non-negative number: " # second prompt
result: .asciiz "The product result is: " # display the result
return0: .asciiz "The product result is 0 since one or both of your inputs are negative." # return 0 if one or both numbers are negative

.text # any other code goes here
.globl main
main:
	li $v0, 4 # load immediate, v0=4 (4 is print string system call)
	la $a0, num1 # load address of string to print into a0--the first prompt (asking the user to enter the first number)
	syscall # system call 
	li $v0, 5 # load intermediate to read the first input
	syscall # ask user to input the first number
	add $t0, $v0, $0 # set $t0 to the first input


	li $v0, 4 # # load immediate again, v0=4
	la $a0, num2 # print the second prompt (asking the user to enter the second number)
	syscall
	li $v0, 5 # load intermediate to read the second input
	syscall # ask user to input the second number
	add $t1, $v0, $0 # set $t1 to the second input
	mult $t0, $t1 # multiply both inputs

	ble $0, $t0, neg1 # if the first input number is less than or equal to zero
	li $v0, 4
	la $a0, return0 # return zero since the input number is invalid
	syscall
	j exit_program # jump to exit the program
neg1:

	ble $0, $t1, neg2 # if the second input number is less than or equal to zero
	li $v0, 4 
	la $a0, return0 # return zero since the input number is invalid
	syscall
	j exit_program # jump to exit the program
neg2:

	li $v0, 4 # load immediate v0=4 to print the result
	la $a0, result # print the third prompt (the product result)
	syscall
	li $v0, 1 
	mflo $a0 # the result is the register LO
	syscall # display the product to the screen

exit_program:
	li $v0, 10 
	syscall # exit the program
