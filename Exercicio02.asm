.data
	msg1: .asciiz "\nDigite o número de camisetas pequenas:"
	msg2: .asciiz "\nDigite o número de camisetas médias:"
	msg3: .asciiz "\nDigite o número de camisetas grandes:"
	msg4: .asciiz "\nEsse será o valor total arrecadado:"
.text
	li $v0, 4
	la $a0, msg1
	syscall

	li $v0, 5
	syscall
	add $t0, $v0, 0

	li $v0, 4
	la $a0, msg2
	syscall

	li $v0, 5
	syscall
	add $t1, $v0, 0
	
	li $v0, 4
	la $a0, msg3
	syscall

	li $v0, 5
	syscall
	add $t2, $v0, 0
	
	li $t3, 10
	li $t4, 12
	li $t5, 15
	
	mul $t6, $t0, $t3 
	mul $t7, $t1, $t4 
	mul $t8, $t2, $t5 
	
	add $t9, $t6, $t7
	add $t9, $t9, $t8 
	
	li $v0, 4 
	la $a0, msg4 
	syscall 
	
	li $v0, 1
	add $a0, $t9, 0
	syscall 
