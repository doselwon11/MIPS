.data # all variable declarations
res: .word 0 # an empty variable to store the result
input_prompt: .asciiz "Please enter a number: " 
sevn: .asciiz "Result (the sum of all even numbers less than or equal to your input): "
error_message: .asciiz "N < 0, invalid for this program!"

.text
.globl main # all other codes go from here
main:
	li $v0, 4 # 4 is the print string system call
	la $a0, input_prompt # load address of the input prompt to print into $a0
	syscall
	li $v0, 5 # load $v0=5 to take user inputs
	syscall
	add $t1, $v0, $zero # set $t1 to the number that the user enters
	blt $t1, 0, error # if the input number less than zero then the error occurs
	li $t0, 1 # load address of the input number to print into $t0
# loop to find all even numbers less than or equal to N
loop:	
	div $t2, $t0, 2 # make the integer in $t0 divided by 2 and set $t2 to that quotient to find all even numbers
	mfhi $t2 # HI is the remainder of a quotient
	bne $t2, $zero, odd # if the remainder is not equal to 0, it's an odd number (won't be used in the calculations)
	add $s0, $s0, $t0 # perform the calculation
odd:
	add $t0, $t0, 1 # set $t0 to ($t0 + integer to be printed)
	ble $t0, $t1, loop # branch to statement if the even numbers are less than or equal to the value N, perform the loop written above
	
	li $v0, 4
	la $a0, sevn # display the result prompt
	syscall
	li $v0, 1 # load address of the sum to print into $v0
	add $a0, $s0, $zero # send the result to register $a0 & display the result
	syscall
	j end # after displaying the result, jump to end the program
error:
	li $v0, 4
	la $a0, error_message # display the error message if an error occurs
	syscall
	li $s0, -1 # store -1 to the result (not a real result)

end:
	sw $s0, res # store the result in $s0 (only if the input number is valid)
	li $v0, 10 # 10 is the code for exiting the program
	syscall # system call to exit the program
	
	
	
