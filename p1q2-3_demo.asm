.data # all variable declarations
num1: .asciiz "Please enter the first non-negative number: " # first prompt
num2: .asciiz "Please enter the second non-negative number: " # second prompt
result: .asciiz "The product result is: " # display the result

.text # any other code goes here
.globl main
main:
	li $v0, 4 # load immediate, v0=4 (4 is print string system call)
	la $a0, num1 # this line of code will load address of string to print into a0; the first prompt (asking the user to enter the first number)
	syscall # system call 
	li $v0, 5 # load intermediate to read the first input
	syscall # ask user's first input
	move $t1, $v0 # set $t1 to the content of $v0; move the first integer input to another register


	li $v0, 4 # # load immediate again, v0=4
	la $a0, num2 # print the second prompt (asking the user to enter the second number)
	syscall
	li $v0, 5 # load intermediate to read the second input
	syscall # ask user's second input
	move $s1, $v0 # set $s1 to the content of $v0; move the second integer input to another register

	ble $0, $t1, neg1 # if the first input number is less than or equal to zero
	li $s3, 0 # load zero into $s3; return 0 as the result
	j final # exit the code
neg1:

	ble $0, $s1, neg2 # if the second input number is less than or equal to zero
	li $s3, 0 # load zero into $s3; return 0 as the result
	j final # exit the code
neg2:


	addi $s3, $0, 0
	beqz $t1, final
fori:
	add $s3, $s3, $s1
	addi $t1, $t1, -1
	bnez $t1, fori
final:

	li $v0, 4 # load immediate v0=4 to print the result
	la $a0, result # print the third prompt (the product result)
	syscall
	li $v0, 1 # display the product to the screen
	move $a0, $s3 # set $a0 to the content of $s3
	syscall

	li $v0, 10 #exit system call
	syscall
