.data
Input:.asciiz "Digite um numero maior que zero: "
Erro:.asciiz "Numero inválido. Tente novamente.\n"
octal:.asciiz "O numero e octal.\n"
naoOctal:.asciiz "O numero nao e octal.\n"
.text
main:
lerNumero:
    # Mensagem de Input
    li $v0, 4
    la $a0, Input
    syscall

    # Lê o número
    li $v0, 5
    syscall
    move $t0, $v0

    # Verifica se o número é > 0
    blez $t0, Invalido

    # Preparar para verificar se o número é octal
    move $t1, $t0
    li $t2, 0

verificarDigitos:
    # Se número = 0 (todos os dígitos verificados)
    beqz $t1, Octal

    # Obter o último dígito (dividindo o número por 10)
    rem $t4, $t1, 10
    div $t1, $t1, 10
    
    # Verificar se o dígito é maior que 7
    bgt $t4, 7, NaoOctal
    j verificarDigitos

Invalido:
    # Imprime mensagem de número inválido
    li $v0, 4
    la $a0, Erro
    syscall

    j lerNumero

Octal:
    li $v0, 4
    la $a0, octal
    syscall

    j Fim

NaoOctal:
    li $v0, 4
    la $a0, naoOctal
    syscall

    j lerNumero

Fim:
    li $v0, 10
    syscall
