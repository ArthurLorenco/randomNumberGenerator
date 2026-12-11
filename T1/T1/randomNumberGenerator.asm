; =========================================================
; randomNumberGenerator.asm
;
; Gerador de numeros semi-aleatorios baseados no relogio do
; Mancha
; =========================================================

        .equ    TOP_STACK = 0x3F0

; ---------------------------------------------------------
; Tabela de Vetores de Interrupção / Inicialização
; ---------------------------------------------------------
        .org    0x0000
        .dw     inicio, TOP_STACK, 0, 0

; ---------------------------------------------------------
; Código Principal
; ---------------------------------------------------------
        .org    0x0080

inicio:
        ; Define o teto de contagem do temporizador para 0xFFFF
        ldq     r1, 0xFF
        outb    r1, (0x22)
        outb    r1, (0x23)

aguarda_tecla:
        ; Polling da porta de status (bit 1 ativa em tecla pressionada)
        in      r0, (0x02)
        and     r0, 0x02
        cmp     r0, 0x00
        jmpc    z, aguarda_tecla

        ; Descarta o caractere lido no buffer
        in      r0, (0x01)

        ; Captura a contagem atual (byte baixo do relógio)
        in      r0, (0x21)

        ; Algoritmo de dispersão de bits (XOR com deslocamento de 3 bits)
        ld      r1, r0
        shl     r1, 3
        xor     r0, r1

        ; Aplica máscara de 8 bits (0 a 255)
        ldq     r1, 0xFF
        and     r0, r1

        ; Prepara divisor para o cálculo do módulo
        ldq     r1, 10

loop_modulo:
        ; Verifica se o valor atual já está no intervalo [0, 9]
        ldq     r2, 9
        cmp     r0, r2
        jmpc    le, imprime_resultado

        ; Subtrai 10 até obter o resto
        sub     r0, r1
        jmpq    loop_modulo

imprime_resultado:
        ; Conversão para caractere numérico ('0'..'9')
        ldq     r1, 0x30    ; 0x30 em hex = 48 em decimal ('0')
        add     r0, r1
        out     r0, (0x01)

        ; Emite espaço em branco
        ldq     r0, 0x20    ; 0x20 em hex = 32 em decimal (' ')
        out     r0, (0x01)

        halt