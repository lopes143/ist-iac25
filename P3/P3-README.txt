# ===========================================================
# Identificacao do grupo:  [T?? para Tagus ou A?? para Alameda]
#
# Membros [istID, primeiro + ultimo nome]
# 1. ist1113963, Rodrigo Lopes
# 2. ist1114134, Bernardo Lima
# 3. ist1114489, Henrique Santos
$
# ===========================================================
# Descricao da ISA Implementada
# 

# == Formato das Instrucoes ==

76 54 32 10 (8-bits)

li:  00 ... ...
addi:10 ... ...
subi:01 ... ...

abs: 110 .....
relu:111 .....


li   33: 00 10 00 01 = 0x21
addi  2: 10 00 00 10 = 0x82
subi 30: 01 01 11 10 = 0x5e
relu:    11 10 00 00 = 0xe0
abs:     11 00 00 00 = 0xc0

00100011 - 00011110 = XXXXXXX

# Indicar a divisao dos campos da instrucao
# Justificar decisoes: Por que escolheram esse numero de bits? Ha instrucoes com formatos diferentes?

# No primeiro barramento utilizamos o bit 7 e 6 que entram num and e num nor, no nor analisa se os bits são ambos de zero de forma a saber se executa a instrução do li que não está ligada ao registo caso não seja executa outra instrução, verifica se o 7 e o 6 são ambos 1 de forma a saber se será executado o abs e o relu, já o segundo barramento tem um barramento no primeiro ramo que se divide num ramo com os bits de 0 a 5 isto de forma a utilizar os bits "relevantes" para as instruções do addi e subi já o 6 bit é utilizado para averiguar se será usada a instrulção addi ou subi, por fim no segundo ramo do barramento cujo este barramento se encontra utiliza-se o bit 5 que serve para destinguir se deve ser utilizado o relu ou abs (caso se pretenda utilizar uma destas instruções).

# == Sumario dos Estagios do Pipeline==
# Descrever brevemente cada estagio (componentes de hardware utilizados)
# O processador não utiliza Pipeline

# == Sinais de Controlo ==
# Explicar o que cada sinal ativa/desativa/seleciona e como sao gerados.
#
#
# ===========================================================
# Requisitos do enunciado que *nao* estao corretamente implementados:
# (indicar um por linha, ou responder "nenhum")
# - nenhum

#
# ===========================================================
# Top-3 das otimizacoes que a vossa solucao incorpora:
# (maximo 140 caracteres por cada otimizacao)
#
# 1.
#
# 2.
#
# 3.
#
# ===========================================================
