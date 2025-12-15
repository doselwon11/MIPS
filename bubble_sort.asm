.data
sizePrompt: .asciiz "Please input an integer for the number of elements : "
inputElement : .asciiz "Now input each element and return.\n"
sorted: .asciiz "The element are sorted as: "
space : .asciiz " "
.text
.globl main
main:
	addi $v0, $0, 4 # syscall 4 to print string
	la $a0, sizePrompt #load address of sizePrompt string $a0
	syscall
	addi $v0, $0, 5 # syscall 5 to get user input and imput store in $v0
	syscall
	addi $s1,$v0, 0 #move $s0 to $s1
	mul $a0,$s1,4 #now move size*4(4 for word size) into $a0 = number of bytes need for list
	li $v0,9 #syscall 9 to allocate heap memory
	syscall #address of heap stored in $v0
	add $s0,$v0,$0 #address of heap memory move in t0 $s0
	#size of array in $s1 stored
	li $t0,0 #loop count
	la $a0,inputElement #load address of inputelement string in $a0
	li $v0,4 #syscall 4 to print string
	syscall
readElementLoop:
	slt $t1, $t0, $s1 # if $t0(loop count)<$s1(array size ) set $t1 = 1 else set 0 to $t1
	beq $t1, $0, endReadElementLoop #if $t1==0 go to endreadElementLoop label
	sll $t2, $t0, 2 # multiply $t0(loop count) * 4 4-byte word size
	addi $v0, $0, 5 # get input from user and store in $v0
	syscall
	add $t3, $s0, $t2 # now get address of List[loop count] base address + number of bytes
	sw $v0, 0($t3) # store user input from $v0 to heap memory
	addi $t0, $t0, 1 # increment loop count
	j readElementLoop # jump readElementLoop label
endReadElementLoop:
	move $a0,$s0 #pass address of list (heap memory ) in $a0(argument register)
	move $a1,$s1 #pass size of list in $a1
	jal bubble_sort
	move $a0,$s0 #pass address of list (heap memory ) in $a0(argument register)
	move $a1,$s1 #pass size of list in $a1
	jal printList
exit:
	li $v0,10
	syscall
#starting of bubble sort funcction
bubble_sort:
	addi $sp,$sp,-4 # -4 with current address of stack pointer
	sw $ra,0($sp) #store return address from $ra to stack
	li $t0,0 #loop index i=0
	addi $s7,$a0,0 #store address of heap memory in $s7
firstForLoop: #outer side loop
	bge $t0,$a1,return #if i greater than or equal to size go to return label
	addi $s3,$s7,0 #load address in $s3 from $s7
	li $t1,0 #loop index j=0 inner loop
	addi $t2,$s1,-1 #size -1 in $t2
	sub $t2,$t2,$t0 #sub size-1-i
secondForLoop:#inner loop
	bge $t1,$t2,secondForLoopEnd #while $t1<$t2 else go to secondLoopEnd
	lw $t3,0($s3) # List[j] into $t3
	lw $t4,4($s3) #List[j+1] into $t4
	#if List[j] <= List[j+1] go to skip no need to swap
	ble $t3,$t4,skip #else swap
	addi $a0,$s3,0 #load current element address in $a0 argument register
	jal swap #call swap function
skip:
	addi $t1,$t1,1 #increment j by 1
	addi $s3,$s3,4 #point to next element of Array
	j secondForLoop #jump to secondForLoop inner loop
secondForLoopEnd: #if inner loop completes increment i and jump to outer loop
	addi $t0,$t0,1
	j firstForLoop
return :
	lw $ra,0($sp) #get back return address from stack to $ra
	addi $sp,$sp,4 #increment stack pointer
	jr $ra
	#end of bubble sort
	#print list function
printList:
	li $t0,0#loop count
	addi $s6,$a0,0 #move base address of heap from $a0 to $s6
	la $a0,sorted #print sorted string using syscall 4
	li $v0,4
	syscall
printLoop:
	beq $t0,$s1,returnprintList #if loop count equal to size of list go to returnprintList label
	lw $a0,0($s6) #load element in $a0
	li $v0,1 #syscall 1 to print integer
	syscall
	la $a0,space #load address of spaceComma
	li $v0,4 #syscall 4 to print string
	syscall
	addi $s6,$s6,4 #move to next element address
	addi $t0,$t0,1 #increment loop count
	j printLoop
returnprintList:
	jr $ra #return to address from it called
swap:
	lw $t5,0($a0) #load current element from address passed in $a0 into $t3
	lw $t6,4($a0) #load next element from address passed in $a0+4 into $t4
	sw $t6,0($a0) #store next element to address of current element
	sw $t5,4($a0) #store first element to address of next element
	jr $ra #return
