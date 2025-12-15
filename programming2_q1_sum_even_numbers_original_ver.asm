.data # all variable declarations
n: .word 9 # set N to any integer
res: .word 0 # an empty variable to store the result
sevn: .asciiz "Result (the sum of all even numbers less than or equal to the value N): "

.text
.globl main # all other codes go from here
main:
	lw $t1, n # load the value N to $t1
	li $t0, 1 # load the integer to register $t0
# loop to find all even numbers less than or equal to N
loop:	
	div $t2, $t0, 2 # set $t2 to (integer in $t0 divided by 2) to find all even numbers
	mfhi $t2 # HI is the remainder of a quotient
	bne $t2, $zero, odd # if the remainder is not equal to 0, it's an odd number (won't be used in the calculations)
	add $s1, $s1, $t0 # perform the calculation
odd:
	add $t0, $t0, 1 # set $t0 to ($t0 + integer to be printed)
	ble $t0, $t1, loop # branch to statement if the even numbers are less than or equal to the value N, perform the loop written above
	
	li $v0, 4 # 4 is the size of int
	la $a0, sevn # display the prompt
	syscall
	li $v0, 1 # load the result to be printed
	add $a0, $s1, $zero # send the result to register $a0 & display the result
	syscall
	sw $s1, res # store the result in $s1

exit:
	li $v0, 10 # 10 is the code for exiting the program
	syscall # system call to exit the program
	
	
	
