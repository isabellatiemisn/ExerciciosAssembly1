.data
	msg1:.asciiz "\nDigite um número entre 0 e 100 ou um número negativo para parar: "
	msg2:.asciiz"\nEntre 0 e 25 a quantidade de números foi:"
	msg3:.asciiz"\nEntre 26 e 50 a quantidade de números foi:"
	msg4:.asciiz"\nEntre 51 e 75 a quantidade de números foi:"
	msg5:.asciiz"\nEntre 76 e 100 a quantidade de números foi:"
.text
main:
	li $t1, 0
	li $t2, 0
	li $t3, 0
	li $t4, 0
	entrada: 	
		li $v0, 4 #Entrada de dados
		la $a0, msg1
		syscall
		li $v0, 5
		syscall
		add $t0, $v0, 0
	

	blt $t0, 0, fim
	bgt $t0, 100, entrada
	ble $t0, 25, intervalo1
	ble $t0, 50, intervalo2
	ble $t0, 75, intervalo3
	ble $t0, 100, intervalo4
	
	intervalo1:
		add $t1, $t1, 1
		j entrada
	intervalo2:
		add $t2, $t2, 1
		j entrada
	intervalo3:
		add $t3, $t3, 1
		j entrada
	intervalo4:
		add $t4, $t4, 1
		j entrada
	

	fim:
		li $v0, 4 #Intervalo 1 (0 a 25)
		la $a0, msg2
		syscall
		li $v0, 1
		add $a0, $t1, 0 
		syscall
	
		li $v0, 4 #Intervalo 2 (26 a 50)
		la $a0, msg3
		syscall
		li $v0, 1
		add $a0, $t2, 0 
		syscall
	
		li $v0, 4 #Intervalo 3 (51 a 75)
		la $a0, msg4
		syscall
		li $v0, 1
		add $a0, $t3, 0 
		syscall
	
		li $v0, 4 #Intervalo 4 (76 a 100)
		la $a0, msg5
		syscall
		li $v0, 1
		add $a0, $t4, 0 
		syscall