.data
	msg1:.asciiz"\nInsira a base maior do trapézio:"
	msg2:.asciiz"\nInsira a base menor do trapézio:"
	msg3:.asciiz"\nInsira a altura do trapézio:"
	msg4:.asciiz"\nEssa é a área do trapézio:"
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
	
	li $t3, 2
	add $t0, $t0, $t1
	mul $t0, $t0, $t2
	div $t0, $t0, $t3
	
	li $v0, 4
	la $a0, msg4
	syscall
	
	li $v0, 1
	add $a0, $t0, 0
	syscall
	
	
	