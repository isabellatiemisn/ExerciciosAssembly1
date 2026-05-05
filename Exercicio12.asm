.data
	msg1:.asciiz"\nDigite a altura:"
	msg2:.asciiz"\nEssa é a maior altura do grupo:"
	msg3:.asciiz"\nEssa é a menor altura do grupo:"
.text
main: 
	li $v0, 4
	la $a0, msg1
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, 0
	add $t1, $t0, 0
	add $t2, $t0, 0
	li $t3, 1
	
	enquanto:
		add $t3, $t3, 1
		li $v0, 4
		la $a0, msg1
		syscall
	
		li $v0, 5
		syscall
		add $t0, $v0, 0
		bgt $t0,$t1, maior
		blt $t0,$t2, menor
		j fimenquanto
	
		maior:	
			add $t1, $t0, 0
			j fimenquanto
		menor:
			add $t2, $t0, 0
		
	fimenquanto:
		ble $t3, 4, enquanto
	
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1
	add $a0, $t1, 0
	syscall
	
	li $v0, 4
	la $a0, msg3
	syscall
	
	li $v0, 1
	add $a0, $t2, 0
	syscall
	