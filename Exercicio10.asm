.data
	msg1:.asciiz"\nInsira um número: "
	msg2:.asciiz"\nInsira outro número: "
	msg3:.asciiz"\n Esse é o resto da divisão: "
.text
main:	
	entrada1:
		li $v0, 4
		la $a0, msg1
		syscall
	
		li $v0, 5
		syscall
		add $t0, $v0, 0
		beq $t0, 0, entrada1
	
	entrada2:
		li $v0, 4
		la $a0, msg2
		syscall
	
		li $v0, 5
		syscall
		add $t1, $v0, 0
		beq $t1, 0, entrada2

	bge $t0, $t1, se
	j senao
	
se: 
	div $t2, $t0, $t1
	mul $t3, $t1, $t2
	sub $t4, $t0, $t3
	j fimse

senao:
	add $t3, $t0, 0
	add $t0, $t1, 0
	add $t1, $t3, 0
	j se
	
fimse:
	li $v0, 4
	la $a0, msg3
	syscall
	
	li $v0, 1
	add $a0, $t4, 0
	syscall
	
