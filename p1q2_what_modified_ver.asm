	.data	
arg1:	.word	100 # first argument
arg2:	.word	30 # second argument


	.text
	.globl main
main:
	la	$t1, arg1 # load the address of the first argument/number into $t1
	la 	$s1, arg2 # load the address of the second argument/number into $s1
	lw	$t1, 0($t1) # convert the address of the first argument into actual argument to be printed
	lw	$s1, 0($s1) # convert the address of the second argument into actual argument to be printed
	mult 	$t1, $s1 # multiply two arguments/ numbers

	li	$v0, 1 # load intermediate to print out the result
	add	$a0, $s3, $zero 
	mflo	$a0 # the product is the register LO
	syscall
	j exit # jump to exit the program
	
fori:
	add	$s3, $s3, $s1	
	addi	$t1, $t1, -1
	bnez	$t1, fori		
exit:
	# exit the program
	li	$v0, 10
	syscall		
