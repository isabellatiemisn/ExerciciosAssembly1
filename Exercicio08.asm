.data
	msg1:.asciiz"\nDigite um número:"
	msg2:.asciiz"\nEsse é o resultado: "
.text
main: 
	li $v0, 4
	la $a0, msg1
	syscall
	
	li $v0, 5
	syscall
	add $t0, $v0, 0
	bgt $t0, 0, se
	blt $t0, 0, se2
	
se:
	mul $t0, $t0, 2
	j fimse
se2:
	mul $t0, $t0, 3
fimse:
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1
	add $a0, $t0, 0
	syscall
	
	