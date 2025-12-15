.data
value: .asciiz "0123456789"
.text
.globl main
main: 	addi $sp, $sp, -4 # allocate the stack frame to 4
	sw $ra, ($sp) # save the return address
	add $t6, $0, 0x30 # load ‘0’ to $t6 (0x30 = 48 = ASCII value for ‘0’)
	add $t7, $0, 0x39 # load ‘9’ to $t7 (0x39 = 57 = ASCII value for ‘9’)
	add $s0, $0, $0 # set the pointer to string to $s0
	add $t0, $a0, $0 # set $a0 to $t0
loop:	lb $t1, ($t0) # load byte of the digit character to $t1
	beq $t1, $0, done # if $t1 equals zero, done (reach ‘null’)
	slt $t2, $t1, $t6 
	bne $t2, $0, error # if the digit character is less than 0, return error
	slt $t2, $t7, $t1
	bne $t2, $0, error # if the digit character is greater than 9, return error
	sub $t1, $t1, $t6 # convert char to int (without overflow)
	beq $s0, $0, first
	mul $s0, $s0, 10 # multiply $s0 to 10 in decimal
first:	add $s0, $s0, $t1 
	addi $t0, $t0, 1 # move on to the next character
	j loop
error:	addi $s0, $0, -1
done:	add $v0, $s0, $0 # result
	lw $ra, ($sp)
	addi $sp, $sp, 4 # free the stack frame
	jr $ra # return
