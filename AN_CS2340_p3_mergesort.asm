# Name: Andy Nguyen
# Class: CS 2340.503 - Yi Zhao
# NETID: axn210059
.data # all variable declarations
sub1: .space 128 # space to save first subarray
sub1size: .word 0 # first subarray size (initialised)
sub2: .space 128 # space to save second subarray
sub2size: .word 0 # second subarray size (initialised)
merged_array: .space 128 # space for merged list
# prompt to ask the user for the array size
size_prompt: .asciiz "How many numbers do you want your array to contain? Please enter 2, 4, 8, 16, or 32 exclusively: " 
original_array_size: .word 0 # list size (initialised to zero)
# prompt to ask the user to enter the numbers to sort
array_prompt: .asciiz "Enter the numbers to sort: "
# original array, unsorted
original_array: .space 128 # list to sort (32 is the maximum number of integers in this array)
size_error_msg: .asciiz "\nError occurs. The size of your array has to be 2, 4, 8, 16, or 32 exclusively."
result_label: .asciiz "Sorted list of numbers (ascending order): "
space: .asciiz " "
newline: .asciiz "\n"
.text # all functions, including the main one, go from here
.globl main 
main:
	li $v0, 4
	la $a0, size_prompt # ask the user for the array size
	syscall
	li $v0, 5 # load the user input
	syscall
	sw $v0, original_array_size # store input into the variable original_array_size
 	# let the length of the merged array be in $s0
 	li $s0, 1 # starting index = 1
 	# let the size of the original array be in $s1
 	lw $s1, original_array_size
 	li $v0, 4
 	la $a0, array_prompt # ask the user to enter numbers of integers (equivalent to the array size) to store in the array
 	syscall
 	li $t3, 0 # index = 0
 	la $t2, original_array # load the address of original array into $t2
 	# only fill the array and sort if the array size is 2, 4, 8, 16, or 32
 	beq $s1, 2, fill_array
 	beq $s1, 4, fill_array
 	beq $s1, 8, fill_array
 	beq $s1, 16, fill_array
 	beq $s1, 32, fill_array
 	# for any other numbers entered, display the error message and end this program (since the array won't be sorted properly)
 	j size_error_display
size_error_display:
	li $v0, 4
	la $a0, size_error_msg # display the error message if error occurs
	syscall
	j exit # jump to end this program
fill_array:
	li $v0, 5 # input integers
	syscall
	sw $v0, 0($t2) # store the inputs to the array in $t2
	addi $t3, $t3, 1 # index++
	addi $t2, $t2, 4 # move to the next element in the original array
	beq $t3, $s1, mergesortloop # if the array is filled, branch to the merge sort loop
	j fill_array # if the array isn't filled yet, continue to fill the array
# Note: if the array size is not 2^N, the array won't be merge-sorted properly
mergesortloop:
 	bge $s0, $s1, print # if starting index >= original array size, print the result
 	# let the initialized index value i be in $s2
 	li $s2, 0 # i = 0 
while_loop:
 	bge $s2, $s1, end_while_loop # if i >= original array size, end this while loop
 	# let the first subarray be L
 	# let the second subarray be R
 	add $s3, $0, $s2 # L1 in $s3; L1 = i 
 	add $s4, $s2, $s0 # L2 in $s4; L2 = i + original array size
 	addi $s5, $s4, -1 # R1 in $s5; R1 = i + (original array - 1)
 	add $s6, $s4, $s0 # R2 in $s6; i + original array size (or i + 2 * original array size)
 	addi $s6, $s6, -1 # R2 = i + (original array size * 2) - 1
 	bge $s4, $s1, print # if L2 >= original array size, print the result
 	blt $s6, $s1, perform_merge # if R2 < original array size, start merging
 	addi $s6, $s1, -1 # else, R2 = original array size - 1
	end_while_loop:
 		mul $s0, $s0, 2 # double the original array size
 		j mergesortloop # continue the merge sort loop
perform_merge:
 	# copy subarrays
 	# let initializer j be in $t0
 	add $t0, $zero, $s3 # j = L1
 	# let initializer k be in $t1
 	li $t1, 0 # k = 0
# iterate through sub1
for1st:
 	bgt $t0, $s5, end_for1st # if j > R1, end this loop
 	mul $t2, $t0, 4 # j * 4 byte (open up space for one word/integer)
 	lw $t3, original_array($t2) # load j to array => original_array[j]
 	addi $t0, $t0, 1 # j++
 	mul $t2, $t1, 4 # k * 4 byte
 	sw $t3, sub1($t2) # sub1[k] = original_array[j] (store half of the original array to sub1)
 	addi $t1, $t1, 1 # k++
 	j for1st # continue this loop if elements are still in the original array
	end_for1st:
 		sw $t1, sub1size # save size for sub1
 		add $t0, $zero, $s4 # now set j to L2
 		li $t1, 0 # set k back to 0
# iterate through sub2
for2nd:
 	bgt $t0, $s6, end_for2nd # if j > R2, end this loop
 	mul $t2, $t0, 4 # j * 4 byte (2^2)
 	lw $t3, original_array($t2) # original array[j]
 	addi $t0, $t0, 1 # j++
 	mul $t2, $t1, 4 # k * 4 byte (2^2)
 	sw $t3, sub2($t2) # sub2[k] = original_array[j] (store half of the original array to sub2)
 	addi $t1, $t1, 1 # k++
 	j for2nd # continue this loop if elements are still in the original array
 	# after this for loop ends
	end_for2nd:
 		sw $t1, sub2size # save size for sub2
 		jal merge_2subs_together
# merge two sub arrays together
merge_2subs_together:	
 	la $a0, sub1 # load the address of the first subarray
        lw $a1, sub1size # store first array size to $a1
 	la $a2, sub2 # load the address of the second subarray
        lw $a3, sub2size # load second array size to $a3
 	la $t0, merged_array # load the address of the final merged array
 	addi $sp, $sp, -4 # allocate space in stack to push elements into the stack
 	sw $t0, 0($sp) # save elements in the stack
 	jal merge_function # jump & link to merge_function to merge 2 subarrays
 	addi $sp, $sp, 4 # free the stack when done, pop all elements off the stack
 	# copy merged array to the initial array
 	sub $t1, $s6, $s3 # k = R2 - L1
 	addi $t1, $t1, 1 # k++
 	li $t0, 0 # set j back to zero
# move the sorted original array to the merged array
for_loop_array:
 	bge $t0, $t1, end_for_loop_array # if j >= R2 - L1 + 1, end this for array loop
 	mul $t2, $t0, 4 # j * 4 byte
 	lw $t3, merged_array($t2) # load merged_array[j] to $t3
 	add $t2, $t0, $s2 # add i + j
 	mul $t2, $t2, 4 # (i + j) * 4 byte
 	sw $t3, original_array($t2) # original_array[i + j] = merged_array[j]
 	addi $t0, $t0, 1 # j++
 	j for_loop_array # continue this for loop
	end_for_loop_array:
 		mul $t0, $s0, 2 # 2*(starting index)
 		add $s2, $s2, $t0 # i += 2*(starting index)
		j while_loop
print:
	li $v0, 4
	la $a0, result_label # display the label of the final merged array
	syscall
	li $v0, 4
	la $a0, newline # print a new line after the label
	syscall
 	# print sorted array
 	lw $t1, original_array_size # list size
 	la $t2, original_array # point to the beginning of the array
 	li $t0, 0 # array index i = 0
print_loop:
 	beq $t0, $t1, exit # if i >= original_array_size, stop printing
        lw $a0, 0($t2) # else continue to load elements from the array to be printed
 	li $v0, 1 # print each element from the list (1 is the code to print integers)
        syscall
        li $v0, 4
 	la $a0, space # a space character to separate each number
 	syscall
 	addi $t0, $t0, 1 # i++
 	addi $t2, $t2, 4 # move on to next element in the list
 	j print_loop # continue to print the rest of elements onto the console 
# array merge subroutine
merge_function:
 	lw $t4, 0($sp) # load merged array from the stack
 	li $t0, 0 # let i be in $t0
 	li $t1, 0 # let j be in $t1
merge_loop:
	# let the sub1 size be in $a1
 	beq $t0, $a1, cont_loop_sub1 # if i >= size of sub1, exit loop
 	lw $t2, 0($a0) # load an element from first subarray
 	# load the second element into $a1
 	# let the sub2 size be in $a3
 	beq $t1, $a3, cont_loop_sub1 # if j >= size of sub2, exit the loop
 	lw $t3, 0($a2) # load an element from second array
 	ble $t2, $t3, add1st # if sub1[i] <= sub2[j], add elements from the first subarray to the console (sort in the ascending order)
 	sw $t3, 0($t4) # if not, add elements from the second subarray to the finalised merged array
        addi $t1, $t1, 1 # j++
        addi $a2, $a2, 4 # move on to next element of sub2
 	j add2nd # jump to add from the second subarray
# add elements from the first subarray to the merged array to sort
add1st:
 	sw $t2, 0($t4) # save elements from first subarray to merged array
 	addi $t0, $t0, 1 # i++
 	addi $a0, $a0, 4 # move on to next element of sub1
# add elements from the second subarray to the merged array to sort
add2nd:
        addi $t4, $t4, 4 # move on to next element of sub2
 	j merge_loop # continue the array merge loop
# if sub1 still has remaining elements, continue to iterate through sub1
cont_loop_sub1:
 	beq $t0, $a1, cont_loop_sub2 # if there're no more elements in first subarray, go to the second subarray
 	lw $t2, 0($a0) # load elements from first subarray
 	sw $t2, 0($t4) # save elements in the merged array
 	addi $a0, $a0, 4 # move on to the next element in first subarray
 	addi $t4, $t4, 4 # move on to the next position in merged array
 	addi $t0, $t0, 1 # sub1 index++
 	j cont_loop_sub1 # continue to add all elements from sub1 to the merged array
# if sub2 still has remaining elements, continue to iterate through sub2
cont_loop_sub2:
 	beq $t1, $a1, return # if there're no more elements in second subarray, end this loop
 	lw $t2, 0($a2) # load elements from second subarray
 	sw $t2, 0($t4) # save elements in the merged array
 	addi $a2, $a2, 4 # move on to the next element in first subarray
 	addi $t4, $t4, 4 # move on to the next position in merged array
 	addi $t1, $t1, 1 # sub2 index++
 	j cont_loop_sub2 # continue to add all elements from sub2 to the merged array
return:
 	jr $ra # return to the caller function
exit:
        li $v0, 10 # exit the program by syscall 10
 	syscall 
