# Name: Andy Nguyen
# Course: CS 2340.504
# response to question 2, assignment 3
.data
digits: .asciiz "0123456789" # combinations of digits from 0 to 9

.text
.globl main
main:
#method for conversion
	jal conversion # jump and link to conversion method immediately
	move $a1, $v0
	li $v0, 1 # 1 is the code to print string
	syscall	
	li $v0, 10 # 10 is the code to terminate the program (if this line does not exist, the program will not stop running)
	syscall
# convert from the initialized string above to int
conversion:
	la $a0, digits
	li $v0, 0 # initialize $v0 to zero
	li $t6, 48 # load '0' to $t6 (48 is the ASCII value for 0)
	li $t7, 57 # load '9' to $t7 (57 is the ASCII value for 9)
	add $t0, $zero, $a0 # set the pointer to string to $t0
	lbu $t1, 0($t0) # load byte of the digit character to $t1
# conversion loop
cont_conversion:
	blt $t1, $t6, end # if the character digit is less than 0, end this program
	bgt $t1, $t7, end # if the character digit is more than 9, end this program
	subu $t1, $t1, $t6 # convert char to int (without overflow)
	mul $v0, $v0, 10 # multiply $v0 by 10 (in decimal)
	add $v0, $v0, $t1 # $v0 = $v0 * 10 + [char digit]
	addiu $t0, $t0, 1 # move on to the next character
	lbu $t1, 0($t0) # load byte of the next digit character to $t1
	bne $t1, $0, cont_conversion # if the program does not reach the end of string, continue the conversion loop
	jr $ra # jump register to the return address
end:
	li $v0, -1 # if a non-digit character appears, return -1 & terminate the program
	jr $ra # jump register to the return address (return the current value)
