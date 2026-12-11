; Mini SO para o processador Mancha completo.
; Monte com: montador ../src/bios.asm so.asm -o so.mob
;
; Limites intencionais desta primeira versão: quatro processos simultâneos,
; até 16 PIDs por execução e programas residentes neste mesmo módulo. Os
; processos rodam em modo usuário, sem acesso direto às portas ou às áreas
; do kernel. O Mancha não oferece uma instrução de espera ociosa: o contexto
; idle mantém as interrupções habilitadas enquanto aguarda o próximo tick.

        .equ    NPROC = 4
        .equ    MAX_PID = 16
        .equ    Q_RR = 0
        .equ    Q_PRIORIDADE = 1
        .equ    QUANTUM = 4
        .equ    RELOGIO_INTERVALO = 1000
        .equ    SO_ESCALONADOR = Q_RR
        .equ    LIMITE_USUARIO = 0x6000
        .equ    LIMITE_PILHAS = 0x0200

        .equ    LIVRE = 0
        .equ    PRONTO = 1
        .equ    EXECUTANDO = 2
        .equ    BLOQ_LEITURA = 3
        .equ    BLOQ_ESPERA = 4

        .equ    SO_LE = 1
        .equ    SO_ESCREVE = 2
        .equ    SO_CRIA_PROC = 3
        .equ    SO_MATA_PROC = 4
        .equ    SO_ESPERA_PROC = 5

; ------------------------------------------------------------------------
; Aplicações residentes. S=0 e I=0: instruções privilegiadas e E/S direta
; geram a interrupção 2. Todo acesso à console passa pelas syscalls.

        .text
        .org    0x1000

init_usuario:
        ld      r0, SO_CRIA_PROC
        ld      r1, trabalhador_a
        ld      r2, 'A'
        trap    7
        ld      r3, r0

        ld      r0, SO_CRIA_PROC
        ld      r1, trabalhador_b
        ld      r2, 'B'
        trap    7
        ld      r4, r0

        ld      r0, SO_CRIA_PROC
        ld      r1, leitor
        ld      r2, 0
        trap    7
        ld      bp, r0

        ld      r0, SO_ESPERA_PROC
        ld      r1, r3
        trap    7
        ld      r0, SO_ESPERA_PROC
        ld      r1, r4
        trap    7
        ld      r0, SO_ESPERA_PROC
        ld      r1, bp
        trap    7
        ld      r0, SO_MATA_PROC
        ld      r1, -1
        trap    7
init_usuario_fim:
        jmp     init_usuario_fim

trabalhador_a:
        ld      r4, r0
        ld      r2, 6
trabalhador_a_laco:
        ld      r0, SO_ESCREVE
        ld      r1, r4
        trap    7
        call    atraso_usuario
        add     r2, -1
        cmp     r2, 0
        jmpc    ne, trabalhador_a_laco
        ld      r0, SO_MATA_PROC
        ld      r1, -1
        trap    7
        jmp     trabalhador_a

trabalhador_b:
        ld      r4, r0
        ld      r2, 6
trabalhador_b_laco:
        ld      r0, SO_ESCREVE
        ld      r1, r4
        trap    7
        call    atraso_usuario
        add     r2, -1
        cmp     r2, 0
        jmpc    ne, trabalhador_b_laco
        ld      r0, SO_MATA_PROC
        ld      r1, -1
        trap    7
        jmp     trabalhador_b

leitor:
        ld      r0, SO_LE
        trap    7
        ld      r1, r0
        ld      r0, SO_ESCREVE
        trap    7
        ld      r1, 10
        ld      r0, SO_ESCREVE
        trap    7
        ld      r0, SO_MATA_PROC
        ld      r1, -1
        trap    7
        jmp     leitor

atraso_usuario:
        push    bp
        ld      bp, sp
        ld      r1, 1500
atraso_usuario_laco:
        add     r1, -1
        cmp     r1, 0
        jmpc    ne, atraso_usuario_laco
        ld      sp, bp
        pop     bp
        ret

; As pilhas ficam abaixo do limite de dados de usuário. São separadas das
; áreas de contexto, que são usadas somente pelo kernel.
        .data
        .org    0x6000
so_pilha0: .ds 256
so_topo0:
so_pilha1: .ds 256
so_topo1:
so_pilha2: .ds 256
so_topo2:
so_pilha3: .ds 256
so_topo3:

; ------------------------------------------------------------------------
; Kernel supervisor. Os dados e o código do kernel começam acima do limite
; de usuário configurado nos quadros iniciais.

        .text
        .org    0x8000

_kernel_inicio:
        ; A BIOS usa pilha_sistema para quadros e pilha_nucleo para o kernel.
        ; O kernel instala as rotinas de interrupção de processo, syscalls,
        ; o escalonador e o relógio antes de habilitar interrupções externas.
        ld      r0, _so_falha_seg
        ld      r1, 8
        st      r0, (r1)
        ld      r0, _so_falha_priv
        ld      r1, 16
        st      r0, (r1)
        ld      r0, _so_falha_div0
        ld      r1, 24
        st      r0, (r1)
        ld      r0, _so_falha_ilegal
        ld      r1, 32
        st      r0, (r1)
        ld      r0, _so_falha_pagina
        ld      r1, 40
        st      r0, (r1)

        ld      r0, SO_LE
        add     r0, r0
        add     r0, tabela_syscalls
        ld      r1, so_sys_le
        st      r1, (r0)
        ld      r0, SO_ESCREVE
        add     r0, r0
        add     r0, tabela_syscalls
        ld      r1, so_sys_escreve
        st      r1, (r0)
        ld      r0, SO_CRIA_PROC
        add     r0, r0
        add     r0, tabela_syscalls
        ld      r1, so_sys_cria
        st      r1, (r0)
        ld      r0, SO_MATA_PROC
        add     r0, r0
        add     r0, tabela_syscalls
        ld      r1, so_sys_mata
        st      r1, (r0)
        ld      r0, SO_ESPERA_PROC
        add     r0, r0
        add     r0, tabela_syscalls
        ld      r1, so_sys_espera
        st      r1, (r0)

        ld      r0, so_escalona_relogio
        st      r0, (retomada_escalonador)
        ld      r0, so_escalona_syscall
        st      r0, (retomada_syscall)
        ld      r0, QUANTUM
        st      r0, (so_quantum)
        st      r0, (so_quantum_restante)
        ld      r0, SO_ESCALONADOR
        st      r0, (so_modo_escalonador)

        ; O relógio gera uma interrupção periódica; console + relógio no
        ; controlador externo (máscara 0b0101).
        ld      r0, RELOGIO_INTERVALO
        ld      r1, r0
        shr     r1, 8
        outb    r1, (0x22)
        outb    r0, (0x23)
        ld      r0, 5
        outb    r0, (0x30)

        ; Cria init e restaura seu quadro inicial. create recebe r1=entry,
        ; r2=argumento e devolve o PID em r0.
        ld      r1, init_usuario
        ld      r2, 0
        call    so_cria_interno
        cmp     r0, 0
        jmpc    lt, so_panico_inicio
        ei
        ld      r0, 0
        call    so_escolhe_proximo
        call    so_restaura_slot
        ld      sp, pilha_sistema
        add     sp, -32
        rete

so_panico_inicio:
        ld      r0, so_msg_erro_inicio
        call    bios_imprime
        halt

; ---------------------------------------------------------------- syscalls

so_sys_le:
        call    bios_console_disponivel
        cmp     r0, 0
        jmpc    eq, so_sys_le_bloqueia
        call    bios_console_le
        ret
so_sys_le_bloqueia:
        ld      r0, (so_corrente)
        call    so_ptr_estado
        ld      r1, BLOQ_LEITURA
        st      r1, (r0)
        ld      r0, (so_corrente)
        call    so_pid_do_slot
        ld      r0, so_stat_bloqueado_n
        ld      r1, r2
        call    so_metric_inc
        ld      r0, (so_corrente)
        call    so_atualiza_prioridade
        ld      r0, 1
        st      r0, (syscall_troca_contexto)
        ld      r0, -1
        ret

so_sys_escreve:
        ld      r0, r1
        call    bios_putc
        ld      r0, 0
        ret

so_sys_cria:
        call    so_cria_interno
        ret

so_sys_mata:
        ld      r0, r1
        cmp     r0, -1
        jmpc    ne, so_sys_mata_pid
        ld      r0, (so_corrente)
        call    so_pid_do_slot
        ld      r1, r2
so_sys_mata_pid:
        st      r1, (so_pid_alvo)
        ld      r0, (so_pid_alvo)
        call    so_localiza_pid
        cmp     r0, 0
        jmpc    lt, so_sys_mata_erro
        st      r0, (so_slot_alvo)
        call    so_finaliza_alvo
        ld      r0, (so_slot_alvo)
        cmp     r0, (so_corrente)
        jmpc    ne, so_sys_mata_ok
        ld      r0, 1
        st      r0, (syscall_troca_contexto)
so_sys_mata_ok:
        ld      r0, 0
        ret
so_sys_mata_erro:
        ld      r0, -1
        ret

so_sys_espera:
        ld      r0, r1
        cmp     r0, 1
        jmpc    lt, so_sys_espera_erro
        cmp     r0, (so_next_pid)
        jmpc    ge, so_sys_espera_erro
        st      r1, (so_pid_alvo)
        ld      r0, (so_corrente)
        call    so_pid_do_slot
        cmp     r2, (so_pid_alvo)
        jmpc    eq, so_sys_espera_erro
        ld      r0, (so_pid_alvo)
        call    so_localiza_pid
        cmp     r0, 0
        jmpc    lt, so_sys_espera_ja_terminou
        ld      r0, (so_corrente)
        call    so_ptr_estado
        ld      r1, BLOQ_ESPERA
        st      r1, (r0)
        ld      r0, (so_corrente)
        call    so_ptr_waitpid
        ld      r1, (so_pid_alvo)
        st      r1, (r0)
        ld      r0, (so_corrente)
        call    so_pid_do_slot
        ld      r0, so_stat_bloqueado_n
        ld      r1, r2
        call    so_metric_inc
        ld      r0, (so_corrente)
        call    so_atualiza_prioridade
        ld      r0, 1
        st      r0, (syscall_troca_contexto)
        ld      r0, -1
        ret
so_sys_espera_ja_terminou:
        ld      r0, 0
        ret
so_sys_espera_erro:
        ld      r0, -1
        ret

; ------------------------------------------------------------- escalonador

; Entrada pelo relógio: sp aponta para o quadro fixo da BIOS. O quadro do
; processo corrente é salvo antes de qualquer seleção.
so_escalona_relogio:
        ld      r0, (so_clock_ticks)
        add     r0, 1
        st      r0, (so_clock_ticks)
        ld      r0, (so_corrente)
        cmp     r0, -1
        jmpc    eq, so_tick_sem_corrente
        st      r0, (so_tmp_slot)
        call    so_copia_entrada
        ld      r0, (so_tmp_slot)
        call    so_pid_do_slot
        ld      r0, so_stat_exec_t
        ld      r1, r2
        ld      r2, 1
        call    so_metric_add
        ld      r0, (so_quantum_restante)
        add     r0, -1
        st      r0, (so_quantum_restante)
        call    so_conta_estados
        call    so_acorda_bloqueados
        ld      r0, (so_quantum_restante)
        cmp     r0, 0
        jmpc    gt, so_tick_retorna_mesmo
        ld      r0, (so_corrente)
        call    so_marca_pronto
        call    so_pid_do_slot
        ld      r0, so_stat_preempcoes
        ld      r1, r2
        call    so_metric_inc
        ld      r0, (so_total_preempcoes)
        add     r0, 1
        st      r0, (so_total_preempcoes)
        ld      r0, (so_corrente)
        call    so_atualiza_prioridade
        ld      r0, -1
        st      r0, (so_corrente)
        call    so_escolhe_proximo
        call    so_restaura_slot
        rete
so_tick_sem_corrente:
        ld      r0, (so_idle_ticks)
        add     r0, 1
        st      r0, (so_idle_ticks)
        call    so_conta_estados
        call    so_acorda_bloqueados
        call    so_escolhe_proximo
        call    so_restaura_slot
        rete
so_tick_retorna_mesmo:
        call    so_restaura_corrente
        rete

; A BIOS chega aqui depois do handler de syscall já ter retornado. Se o
; chamador bloqueou, guardamos seu quadro. Se morreu, o slot está livre e
; o quadro é descartado. O processo seguinte recebe seu próprio frame.
so_escalona_syscall:
        ld      r0, (so_corrente)
        cmp     r0, -1
        jmpc    eq, so_syscall_escolhe
        call    so_ptr_estado
        ld      r1, (r0)
        cmp     r1, LIVRE
        jmpc    eq, so_syscall_descarta
        ld      r0, (so_corrente)
        st      r0, (so_tmp_slot)
        call    so_copia_entrada
        jmp     so_syscall_descarta
so_syscall_descarta:
        ld      r0, -1
        st      r0, (so_corrente)
so_syscall_escolhe:
        call    so_acorda_bloqueados
        ld      r0, (so_live_count)
        cmp     r0, 0
        jmpc    eq, so_emite_relatorio
        call    so_escolhe_proximo
        call    so_restaura_slot
        rete

so_restauracao_idle:
        ld      r0, so_frame_idle
        ld      r1, pilha_sistema
        add     r1, -32
        call    bios_copia_quadro
        ret

so_restaura_corrente:
        ld      r0, (so_corrente)
        cmp     r0, -1
        jmpc    eq, so_restauracao_idle
so_restaura_slot:
        ld      r0, (so_corrente)
        cmp     r0, -1
        jmpc    eq, so_restaura_idle_frame
        st      r0, (so_tmp_slot)
        call    so_ptr_frame
        ld      r0, (r0)
        ld      r1, pilha_sistema
        add     r1, -32
        call    bios_copia_quadro
        ret
so_restaura_idle_frame:
        ld      r0, so_frame_idle
        ld      r1, pilha_sistema
        add     r1, -32
        call    bios_copia_quadro
        ret

so_copia_entrada:
        ld      r0, (so_tmp_slot)
        call    so_ptr_frame
        ld      r1, (r0)
        ld      r0, pilha_sistema
        add     r0, -32
        call    bios_copia_quadro
        ret

so_escolhe_proximo:
        ld      r0, (so_queue_count)
        cmp     r0, 0
        jmpc    eq, so_escolhe_idle
        ld      r0, (so_modo_escalonador)
        cmp     r0, Q_PRIORIDADE
        jmpc    eq, so_seleciona_prioridade
        ld      r0, 0
        call    so_queue_remove
        jmp     so_define_corrente
so_seleciona_prioridade:
        call    so_queue_select_priority
so_define_corrente:
        cmp     r0, 0
        jmpc    lt, so_escolhe_idle
        st      r0, (so_corrente)
        call    so_ptr_estado
        ld      r1, EXECUTANDO
        st      r1, (r0)
        ld      r0, (so_corrente)
        call    so_pid_do_slot
        ld      r0, so_stat_exec_n
        ld      r1, r2
        call    so_metric_inc
        ld      r0, (so_clock_ticks)
        st      r0, (so_tmp_now)
        ld      r0, (so_corrente)
        call    so_pid_do_slot
        ld      r0, so_stat_ready_since
        ld      r1, r2
        call    so_metric_ptr
        ld      r2, (r0)
        ld      r0, (so_tmp_now)
        sub     r0, r2
        ld      r2, r0
        ld      r0, so_stat_resposta_t
        ld      r1, (so_tmp_pid)
        call    so_metric_add
        ld      r0, so_stat_resposta_n
        ld      r1, (so_tmp_pid)
        call    so_metric_inc
        ld      r0, (so_quantum)
        st      r0, (so_quantum_restante)
        ret
so_escolhe_idle:
        ld      r0, -1
        st      r0, (so_corrente)
        ld      r0, so_frame_idle
        ld      r1, 0
        st      r1, (r0)
        ret

; -------------------------------------------------------------- processos

so_cria_interno:
        st      r1, (so_tmp_entry)
        st      r2, (so_tmp_arg)
        ld      r0, (so_next_pid)
        cmp     r0, MAX_PID
        jmpc    gt, so_cria_erro
        st      r0, (so_tmp_pid)
        ld      r1, 0
so_cria_procura_slot:
        cmp     r1, NPROC
        jmpc    ge, so_cria_erro
        ld      r2, r1
        add     r2, r2
        add     r2, so_states
        ld      r3, (r2)
        cmp     r3, LIVRE
        jmpc    eq, so_cria_slot
        add     r1, 1
        jmp     so_cria_procura_slot
so_cria_slot:
        st      r1, (so_tmp_slot)
        ld      r3, so_states
        add     r3, r1
        add     r3, r1
        ld      r0, PRONTO
        st      r0, (r3)
        ld      r3, so_pids
        add     r3, r1
        add     r3, r1
        ld      r0, (so_tmp_pid)
        st      r0, (r3)
        ld      r3, so_waitpids
        add     r3, r1
        add     r3, r1
        ld      r0, 0
        st      r0, (r3)
        ld      r0, (so_tmp_slot)
        call    so_ptr_frame
        ld      r1, (r0)
        ld      r0, (so_tmp_arg)
        st      r0, (r1)
        add     r1, 2
        ld      r0, 0
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        ld      r2, LIMITE_PILHAS
        st      r2, (r1)
        add     r1, 2
        ld      r2, (so_tmp_entry)
        st      r2, (r1)
        add     r1, 2
        ld      r0, 0
        st      r0, (r1)                 ; sr: usuário, I=0, D=0
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)
        add     r1, 2
        st      r0, (r1)                 ; cs
        add     r1, 2
        ld      r0, LIMITE_USUARIO
        st      r0, (r1)                 ; cl
        add     r1, 2
        ld      r2, (so_tmp_slot)
        add     r2, r2
        add     r2, so_ds_bases
        ld      r0, (r2)
        st      r0, (r1)                 ; ds: pilha privada do processo
        add     r1, 2
        ld      r0, LIMITE_PILHAS
        st      r0, (r1)                 ; dl
        ld      r0, (so_tmp_pid)
        ld      r1, so_stat_criacao_t
        ld      r2, (so_clock_ticks)
        call    so_metric_set
        ld      r0, so_stat_ready_n
        ld      r1, (so_tmp_pid)
        call    so_metric_inc
        ld      r0, (so_clock_ticks)
        ld      r2, r0
        ld      r0, so_stat_ready_since
        ld      r1, (so_tmp_pid)
        call    so_metric_set
        ld      r0, so_stat_prioridade
        ld      r1, (so_tmp_pid)
        ld      r2, 50
        call    so_metric_set
        ld      r0, (so_tmp_slot)
        call    so_queue_add
        ld      r0, (so_live_count)
        add     r0, 1
        st      r0, (so_live_count)
        ld      r0, (so_created_count)
        add     r0, 1
        st      r0, (so_created_count)
        ld      r0, (so_next_pid)
        add     r0, 1
        st      r0, (so_next_pid)
        ld      r0, (so_tmp_pid)
        ret
so_cria_erro:
        ld      r0, -1
        ret

so_finaliza_alvo:
        ld      r0, (so_slot_alvo)
        call    so_ptr_estado
        ld      r1, (r0)
        cmp     r1, PRONTO
        jmpc    ne, so_finaliza_sem_fila
        ld      r0, (so_slot_alvo)
        call    so_queue_remove_slot
so_finaliza_sem_fila:
        ld      r0, (so_slot_alvo)
        call    so_ptr_estado
        ld      r1, LIVRE
        st      r1, (r0)
        ld      r0, (so_live_count)
        add     r0, -1
        st      r0, (so_live_count)
        ld      r0, (so_slot_alvo)
        call    so_pid_do_slot
        ld      r0, so_stat_fim_t
        ld      r1, (so_tmp_pid)
        ld      r2, (so_clock_ticks)
        call    so_metric_set
        ret

so_localiza_pid:
        st      r0, (so_pid_alvo)
        ld      r1, 0
so_localiza_laco:
        cmp     r1, NPROC
        jmpc    ge, so_localiza_nao
        ld      r2, r1
        add     r2, r2
        add     r2, so_states
        ld      r3, (r2)
        cmp     r3, LIVRE
        jmpc    eq, so_localiza_proximo
        ld      r2, r1
        add     r2, r2
        add     r2, so_pids
        ld      r3, (r2)
        cmp     r3, (so_pid_alvo)
        jmpc    eq, so_localiza_achou
so_localiza_proximo:
        add     r1, 1
        jmp     so_localiza_laco
so_localiza_achou:
        ld      r0, r1
        ret
so_localiza_nao:
        ld      r0, -1
        ret

so_marca_pronto:
        st      r0, (so_tmp_slot)
        call    so_ptr_estado
        ld      r1, PRONTO
        st      r1, (r0)
        ld      r0, (so_tmp_slot)
        call    so_pid_do_slot
        ld      r0, so_stat_ready_n
        ld      r1, r2
        call    so_metric_inc
        ld      r0, (so_clock_ticks)
        ld      r2, r0
        ld      r0, so_stat_ready_since
        ld      r1, (so_tmp_pid)
        call    so_metric_set
        ld      r0, (so_tmp_slot)
        call    so_queue_add
        ret

; ------------------------------------------------------ pendências / ticks

so_acorda_bloqueados:
        ld      r1, 0
so_acorda_laco:
        cmp     r1, NPROC
        jmpc    ge, so_acorda_fim
        st      r1, (so_tmp_slot)
        call    so_ptr_estado
        ld      r2, (r0)
        cmp     r2, BLOQ_LEITURA
        jmpc    eq, so_acorda_leitura
        cmp     r2, BLOQ_ESPERA
        jmpc    eq, so_acorda_espera
        jmp     so_acorda_proximo
so_acorda_leitura:
        call    bios_console_disponivel
        cmp     r0, 0
        jmpc    eq, so_acorda_proximo
        call    bios_console_le
        ld      r2, r0
        ld      r0, (so_tmp_slot)
        call    so_ptr_frame
        ld      r1, (r0)
        st      r2, (r1)                 ; retorno de SO_LE em r0 do quadro
        ld      r0, (so_tmp_slot)
        call    so_marca_pronto
        jmp     so_acorda_proximo
so_acorda_espera:
        ld      r0, (so_tmp_slot)
        call    so_ptr_waitpid
        ld      r0, (r0)
        call    so_localiza_pid
        cmp     r0, 0
        jmpc    ge, so_acorda_proximo
        ld      r0, (so_tmp_slot)
        call    so_ptr_frame
        ld      r1, (r0)
        ld      r2, 0
        st      r2, (r1)
        ld      r0, (so_tmp_slot)
        call    so_marca_pronto
so_acorda_proximo:
        ld      r1, (so_tmp_slot)
        add     r1, 1
        jmp     so_acorda_laco
so_acorda_fim:
        ret

so_conta_estados:
        ld      r1, 0
so_conta_estados_laco:
        cmp     r1, NPROC
        jmpc    ge, so_conta_estados_fim
        st      r1, (so_tmp_slot)
        call    so_ptr_estado
        ld      r2, (r0)
        cmp     r2, LIVRE
        jmpc    eq, so_conta_estados_proximo
        ld      r0, (so_tmp_slot)
        call    so_pid_do_slot
        ld      r3, r2
        ld      r0, (so_tmp_slot)
        call    so_ptr_estado
        ld      r2, (r0)
        cmp     r2, PRONTO
        jmpc    eq, so_conta_ready
        cmp     r2, EXECUTANDO
        jmpc    eq, so_conta_running
        ld      r0, so_stat_bloqueado_t
        jmp     so_conta_add
so_conta_ready:
        ld      r0, so_stat_ready_t
        jmp     so_conta_add
so_conta_running:
        ld      r0, so_stat_exec_t
so_conta_add:
        ld      r1, r3
        ld      r2, 1
        call    so_metric_add
so_conta_estados_proximo:
        ld      r1, (so_tmp_slot)
        add     r1, 1
        jmp     so_conta_estados_laco
so_conta_estados_fim:
        ret

so_atualiza_prioridade:
        st      r0, (so_tmp_slot)
        call    so_pid_do_slot
        st      r2, (so_tmp_pid)
        ld      r0, (so_quantum)
        ld      r1, (so_quantum_restante)
        sub     r0, r1
        mul     r0, 100
        ld      r1, (so_quantum)
        cmp     r1, 0
        jmpc    eq, so_prioridade_fim
        div     r0, r1
        st      r0, (so_tmp_percentual)
        ld      r0, so_stat_prioridade
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r2, (r0)
        ld      r1, (so_tmp_percentual)
        add     r2, r1
        shr     r2, 1
        ld      r0, so_stat_prioridade
        ld      r1, (so_tmp_pid)
        call    so_metric_set
so_prioridade_fim:
        ret

; --------------------------------------------------------- filas/prioridade

so_queue_add:
        ld      r1, (so_queue_count)
        cmp     r1, NPROC
        jmpc    ge, so_queue_add_fim
        ld      r2, r1
        add     r2, r2
        add     r2, so_queue
        st      r0, (r2)
        add     r1, 1
        st      r1, (so_queue_count)
so_queue_add_fim:
        ret

; r0 = posição da fila a remover; retorna slot em r0.
so_queue_remove:
        st      r0, (so_queue_pos)
        ld      r1, (so_queue_count)
        cmp     r1, 0
        jmpc    eq, so_queue_vazia
        ld      r2, (so_queue_pos)
        add     r2, r2
        add     r2, so_queue
        ld      r0, (r2)
        ld      r1, (so_queue_pos)
        add     r1, 1
so_queue_shift:
        cmp     r1, (so_queue_count)
        jmpc    ge, so_queue_shift_fim
        ld      r2, r1
        add     r2, r2
        add     r2, so_queue
        ld      r3, (r2)
        sub     r2, 2
        st      r3, (r2)
        add     r1, 1
        jmp     so_queue_shift
so_queue_shift_fim:
        ld      r1, (so_queue_count)
        add     r1, -1
        st      r1, (so_queue_count)
        ret
so_queue_vazia:
        ld      r0, -1
        ret

so_queue_remove_slot:
        st      r0, (so_tmp_slot)
        ld      r1, 0
so_queue_remove_slot_laco:
        cmp     r1, (so_queue_count)
        jmpc    ge, so_queue_remove_slot_fim
        ld      r2, r1
        add     r2, r2
        add     r2, so_queue
        ld      r3, (r2)
        cmp     r3, (so_tmp_slot)
        jmpc    eq, so_queue_remove_slot_achou
        add     r1, 1
        jmp     so_queue_remove_slot_laco
so_queue_remove_slot_achou:
        ld      r0, r1
        call    so_queue_remove
so_queue_remove_slot_fim:
        ret

so_queue_select_priority:
        ld      r0, 0
        st      r0, (so_tmp_scan)
        ld      r0, 32767
        st      r0, (so_tmp_best_prio)
        ld      r0, 0
        st      r0, (so_tmp_best_pos)
so_qprio_laco:
        ld      r1, (so_tmp_scan)
        cmp     r1, (so_queue_count)
        jmpc    ge, so_qprio_remove
        ld      r0, r1
        add     r0, r0
        add     r0, so_queue
        ld      r0, (r0)
        st      r0, (so_tmp_slot)
        call    so_pid_do_slot
        ld      r0, so_stat_prioridade
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r1, (r0)
        ld      r2, (so_tmp_best_prio)
        cmp     r1, r2
        jmpc    ge, so_qprio_proximo
        st      r1, (so_tmp_best_prio)
        ld      r0, (so_tmp_scan)
        st      r0, (so_tmp_best_pos)
so_qprio_proximo:
        ld      r1, (so_tmp_scan)
        add     r1, 1
        st      r1, (so_tmp_scan)
        jmp     so_qprio_laco
so_qprio_remove:
        ld      r0, (so_tmp_best_pos)
        call    so_queue_remove
        ret

; --------------------------------------------------------------- utilitários

so_ptr_estado:
        add     r0, r0
        add     r0, so_states
        ret
so_ptr_waitpid:
        add     r0, r0
        add     r0, so_waitpids
        ret
so_ptr_frame:
        add     r0, r0
        add     r0, so_frames
        ret
so_pid_do_slot:
        add     r0, r0
        add     r0, so_pids
        ld      r2, (r0)
        st      r2, (so_tmp_pid)
        ret

; Métricas são indexadas por PID-1 e sobrevivem à reutilização do slot.
; so_metric_ptr: r0=base, r1=PID; retorna endereço em r0.
so_metric_ptr:
        add     r1, -1
        add     r1, r1
        add     r0, r1
        ret
; so_metric_inc: r0=base, r1=PID.
so_metric_inc:
        call    so_metric_ptr
        ld      r1, (r0)
        add     r1, 1
        st      r1, (r0)
        ret
; so_metric_add: r0=base, r1=PID, r2=quantidade.
so_metric_add:
        st      r2, (so_tmp_delta)
        call    so_metric_ptr
        ld      r1, (r0)
        ld      r2, (so_tmp_delta)
        add     r1, r2
        st      r1, (r0)
        ret
; so_metric_set: r0=base, r1=PID, r2=valor.
so_metric_set:
        st      r2, (so_tmp_delta)
        call    so_metric_ptr
        ld      r2, (so_tmp_delta)
        st      r2, (r0)
        ret

; ------------------------------------------------------------ falhas usuário

so_conta_interrupcao:
        ; r0=número da interrupção; usa bp para preservar r0-r4 no quadro.
        add     r0, r0
        add     r0, bios_contadores_interrupcoes
        ld      bp, (r0)
        add     bp, 1
        st      bp, (r0)
        ret

_so_falha_seg:
        ld      r0, 1
        call    so_conta_interrupcao
        jmp     so_falha_comum
_so_falha_priv:
        ld      r0, 2
        call    so_conta_interrupcao
        jmp     so_falha_comum
_so_falha_div0:
        ld      r0, 3
        call    so_conta_interrupcao
        jmp     so_falha_comum
_so_falha_ilegal:
        ld      r0, 4
        call    so_conta_interrupcao
        jmp     so_falha_comum
_so_falha_pagina:
        ld      r0, 5
        call    so_conta_interrupcao
so_falha_comum:
        ld      r0, (sp+16)
        and     r0, 0x8000
        cmp     r0, 0
        jmpc    eq, so_falha_usuario
        ld      r0, so_msg_erro_kernel
        call    bios_imprime
        halt
so_falha_usuario:
        ld      r0, so_msg_falha_usuario
        call    bios_imprime
        ld      r0, (sp+14)
        call    bios_imprime_hex
        ld      r0, so_msg_newline
        call    bios_imprime
        ld      r0, (so_corrente)
        cmp     r0, -1
        jmpc    eq, so_falha_sem_processo
        st      r0, (so_slot_alvo)
        call    so_finaliza_alvo
        ld      r0, -1
        st      r0, (so_corrente)
        jmp     so_escalona_syscall
so_falha_sem_processo:
        ld      r0, so_msg_erro_kernel
        call    bios_imprime
        halt

; -------------------------------------------------------------- relatório

so_emite_relatorio:
        ld      r0, so_msg_relatorio
        call    bios_imprime
        ld      r0, (so_created_count)
        call    bios_imprime_dec
        ld      r0, so_msg_ticks
        call    bios_imprime
        ld      r0, (so_clock_ticks)
        call    bios_imprime_dec
        ld      r0, so_msg_idle
        call    bios_imprime
        ld      r0, (so_idle_ticks)
        call    bios_imprime_dec
        ld      r0, so_msg_preempcoes
        call    bios_imprime
        ld      r0, (so_total_preempcoes)
        call    bios_imprime_dec
        ld      r0, so_msg_int
        call    bios_imprime
        ld      r0, 0
so_rel_int_laco:
        cmp     r0, 11
        jmpc    ge, so_rel_processos
        st      r0, (so_tmp_int)
        call    bios_imprime_dec
        ld      r0, '='
        call    bios_putc
        ld      r1, (so_tmp_int)
        add     r1, r1
        add     r1, bios_contadores_interrupcoes
        ld      r0, (r1)
        call    bios_imprime_dec
        ld      r0, ' '
        call    bios_putc
        ld      r0, (so_tmp_int)
        add     r0, 1
        jmp     so_rel_int_laco
so_rel_processos:
        ld      r0, so_msg_proc
        call    bios_imprime
        ld      r1, 1
so_rel_proc_laco:
        cmp     r1, (so_next_pid)
        jmpc    ge, so_rel_fim
        st      r1, (so_tmp_pid)
        ld      r0, so_msg_pid
        call    bios_imprime
        ld      r0, (so_tmp_pid)
        call    bios_imprime_dec
        ld      r0, so_msg_pre
        call    bios_imprime
        ld      r0, so_stat_preempcoes
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, so_msg_run
        call    bios_imprime
        ld      r0, so_stat_exec_t
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, so_msg_ready
        call    bios_imprime
        ld      r0, so_stat_ready_t
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, so_msg_block
        call    bios_imprime
        ld      r0, so_stat_bloqueado_t
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, so_msg_turnaround
        call    bios_imprime
        ld      r0, so_stat_fim_t
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r2, (r0)
        ld      r0, so_stat_criacao_t
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r1, (r0)
        sub     r2, r1
        ld      r0, r2
        call    bios_imprime_dec
        ld      r0, so_msg_entries
        call    bios_imprime
        ld      r0, so_stat_ready_n
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, '/'
        call    bios_putc
        ld      r0, so_stat_bloqueado_n
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, '/'
        call    bios_putc
        ld      r0, so_stat_exec_n
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r0, (r0)
        call    bios_imprime_dec
        ld      r0, so_msg_response
        call    bios_imprime
        ld      r0, so_stat_resposta_t
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r2, (r0)
        st      r2, (so_tmp_delta)
        ld      r0, so_stat_resposta_n
        ld      r1, (so_tmp_pid)
        call    so_metric_ptr
        ld      r1, (r0)
        cmp     r1, 0
        jmpc    eq, so_rel_sem_resposta
        ld      r0, (so_tmp_delta)
        div     r0, r1
        jmp     so_rel_imprime_resposta
so_rel_sem_resposta:
        ld      r0, 0
so_rel_imprime_resposta:
        call    bios_imprime_dec
        ld      r0, so_msg_newline
        call    bios_imprime
        ld      r1, (so_tmp_pid)
        add     r1, 1
        jmp     so_rel_proc_laco
so_rel_fim:
        ld      r0, so_msg_fim
        call    bios_imprime
        halt

; ---------------------------------------------------------------- dados SO

        .data
so_states:              .dw 0, 0, 0, 0
so_pids:                .dw 0, 0, 0, 0
so_waitpids:            .dw 0, 0, 0, 0
so_frames:              .dw so_frame0, so_frame1, so_frame2, so_frame3
so_ds_bases:            .dw 0x6000, 0x6200, 0x6400, 0x6600
so_queue:               .ds NPROC
so_queue_count:         .dw 0
so_queue_pos:           .dw 0
so_corrente:            .dw -1
so_next_pid:            .dw 1
so_live_count:          .dw 0
so_created_count:       .dw 0
so_clock_ticks:         .dw 0
so_idle_ticks:          .dw 0
so_total_preempcoes:    .dw 0
so_quantum:             .dw QUANTUM
so_quantum_restante:    .dw QUANTUM
so_modo_escalonador:    .dw Q_RR
so_tmp_entry:           .dw 0
so_tmp_arg:             .dw 0
so_tmp_pid:             .dw 0
so_tmp_slot:            .dw 0
so_slot_alvo:           .dw 0
so_pid_alvo:            .dw 0
so_tmp_delta:           .dw 0
so_tmp_percentual:      .dw 0
so_tmp_now:             .dw 0
so_tmp_int:             .dw 0
so_tmp_best_pos:        .dw 0
so_tmp_best_prio:       .dw 32767
so_tmp_scan:            .dw 0

so_frame0: .ds 16
so_frame1: .ds 16
so_frame2: .ds 16
so_frame3: .ds 16
so_frame_idle:
        .dw 0,0,0,0,0,0,0,so_idle
        .dw 0xA000,0,0,0,0,0,0,0
        .text
so_idle:
        ei
        jmp     so_idle

; Históricos indexados por PID-1. Os valores são ticks do relógio, com a
; resolução RELOGIO_INTERVALO instruções por tick.
        .data
so_stat_criacao_t:      .ds MAX_PID
so_stat_fim_t:          .ds MAX_PID
so_stat_ready_since:    .ds MAX_PID
so_stat_ready_n:        .ds MAX_PID
so_stat_bloqueado_n:    .ds MAX_PID
so_stat_exec_n:         .ds MAX_PID
so_stat_ready_t:        .ds MAX_PID
so_stat_bloqueado_t:    .ds MAX_PID
so_stat_exec_t:         .ds MAX_PID
so_stat_preempcoes:     .ds MAX_PID
so_stat_resposta_t:     .ds MAX_PID
so_stat_resposta_n:     .ds MAX_PID
so_stat_prioridade:     .ds MAX_PID

so_msg_erro_inicio: .db "SO: falha ao criar init",10,0
so_msg_erro_kernel: .db "SO: falha fatal em modo supervisor",10,0
so_msg_falha_usuario: .db "SO: excecao de usuario em ip=",0
so_msg_relatorio: .db 10,"SO: processos=",0
so_msg_ticks: .db " ticks=",0
so_msg_idle: .db " ocioso=",0
so_msg_preempcoes: .db " preempcoes=",0
so_msg_int: .db " interrupcoes[0..10] ",0
so_msg_proc: .db 10,"PID / preempcoes / tempo(exec,pronto,bloqueado)",10,0
so_msg_pid: .db "PID ",0
so_msg_pre: .db " pre=",0
so_msg_run: .db " exec=",0
so_msg_ready: .db " pronto=",0
so_msg_block: .db " bloqueado=",0
so_msg_turnaround: .db " retorno=",0
so_msg_entries: .db " estados(pronto/bloq/exec)=",0
so_msg_response: .db " resposta_media=",0
so_msg_newline: .db 10,0
so_msg_fim: .db "SO encerrado.",10,0
