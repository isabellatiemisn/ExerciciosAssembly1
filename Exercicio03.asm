.data 
	msg1:.asciiz"\nInsira as horas trabalhadas:"
	msg2:.asciiz"\nInsira as horas extras:"
	msg3:.asciiz"\nInsira o desconto:"
	msg4:.asciiz"\nEsse é o salário bruto: "
	msg5:.asciiz"\nEsse é o salário líquido: "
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
	li $t4, 15
	
	mul $t5, $t0, $t3
	mul $t6, $t1, $t4
	add $t7, $t5, $t6
	sub $t8, $t7, $t2
	
	li $v0, 4 
	la $a0, msg4 
	syscall 
	
	li $v0, 1
	add $a0, $t7, 0
	syscall 

	li $v0, 4 
	la $a0, msg5 
	syscall 
	
	li $v0, 1
	add $a0, $t8, 0
	syscall 

	
	
	
	
	