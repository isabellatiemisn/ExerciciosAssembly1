.data
	msg1:.asciiz"\nDigite um número:"
	msg2:.asciiz"\nEsse é o resultado:"
.text
main:	
	li $v0, 4
	la $a0, msg1
	syscall 
	
	li $v0, 5
	syscall
	add $t0, $v0, 0
	rem $t1, $t0, 2
	beq $t1, 0, se
	j senao
se:
	add $t0, $t0, 5
	j fimse
senao:
	add $t0, $t0, 8
fimse: 
	li $v0, 4
	la $a0, msg2
	syscall
	
	li $v0, 1
	add $a0, $t0, 0
	syscall
	