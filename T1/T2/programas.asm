; ===== código gerado por mcc =====
.text
_f_imprime_texto:
	push bp
	ld bp, sp
_L6ebb032a_4:
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc ne, _L6ebb032a_6
	ld r0, 0
	jmp _L6ebb032a_7
_L6ebb032a_6:
	ld r0, 1
_L6ebb032a_7:
	cmp r0, 0
	jmpc eq, _L6ebb032a_5
	ld r0, (bp+4)
	ld r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, (bp+4)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+4)
	jmp _L6ebb032a_4
_L6ebb032a_5:
	ld sp, bp
	pop bp
	ret
_f_imprime_linha:
	push bp
	ld bp, sp
	ld r0, (bp+4)
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_so_nova_linha:
	push bp
	ld bp, sp
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_imprime_inteiro:
	push bp
	ld bp, sp
	sub sp, 12
	ld r0, 0
	st r0, (bp+-10)
	ld r0, 0
	st r0, (bp+-12)
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L6ebb032a_23
	ld r0, 0
	jmp _L6ebb032a_24
_L6ebb032a_23:
	ld r0, 1
_L6ebb032a_24:
	cmp r0, 0
	jmpc eq, _L6ebb032a_25
	ld r0, 1
	st r0, (bp+-12)
	ld r0, (bp+4)
	xor r0, -1
	add r0, 1
	st r0, (bp+4)
_L6ebb032a_25:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_26
	ld r0, 0
	jmp _L6ebb032a_27
_L6ebb032a_26:
	ld r0, 1
_L6ebb032a_27:
	cmp r0, 0
	jmpc eq, _L6ebb032a_28
	ld r0, bp
	add r0, -8
	push r0
	ld r0, (bp+-10)
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, 48
	pop r1
	stb r0, (r1)
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-10)
_L6ebb032a_28:
_L6ebb032a_29:
	ld r0, (bp+4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L6ebb032a_31
	ld r0, 0
	jmp _L6ebb032a_32
_L6ebb032a_31:
	ld r0, 1
_L6ebb032a_32:
	cmp r0, 0
	jmpc eq, _L6ebb032a_30
	ld r0, bp
	add r0, -8
	push r0
	ld r0, (bp+-10)
	mul r0, 1
	pop r1
	add r1, r0
	push r1
	ld r0, (bp+4)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	ld r2, r0
	div r0, r1
	mul r0, r1
	sub r2, r0
	ld r0, r2
	push r0
	ld r0, 48
	ld r1, r0
	pop r0
	add r0, r1
	pop r1
	stb r0, (r1)
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-10)
	ld r0, (bp+4)
	push r0
	ld r0, 10
	ld r1, r0
	pop r0
	div r0, r1
	st r0, (bp+4)
	jmp _L6ebb032a_29
_L6ebb032a_30:
	ld r0, (bp+-12)
	cmp r0, 0
	jmpc eq, _L6ebb032a_33
	ld r0, 45
	push r0
	call _f_so_escreve
	add sp, 2
_L6ebb032a_33:
_L6ebb032a_34:
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L6ebb032a_36
	ld r0, 0
	jmp _L6ebb032a_37
_L6ebb032a_36:
	ld r0, 1
_L6ebb032a_37:
	cmp r0, 0
	jmpc eq, _L6ebb032a_35
	ld r0, (bp+-10)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	sub r0, r1
	st r0, (bp+-10)
	ld r0, bp
	add r0, -8
	push r0
	ld r0, (bp+-10)
	mul r0, 1
	pop r1
	add r1, r0
	ldb r0, (r1)
	and r0, 255
	push r0
	call _f_so_escreve
	add sp, 2
	jmp _L6ebb032a_34
_L6ebb032a_35:
	ld sp, bp
	pop bp
	ret
_f_atraso:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, 0
	st r0, (bp+-2)
_L6ebb032a_42:
	ld r0, (bp+-2)
	push r0
	ld r0, (bp+4)
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L6ebb032a_44
	ld r0, 0
	jmp _L6ebb032a_45
_L6ebb032a_44:
	ld r0, 1
_L6ebb032a_45:
	cmp r0, 0
	jmpc eq, _L6ebb032a_43
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L6ebb032a_42
_L6ebb032a_43:
	ld sp, bp
	pop bp
	ret
_f_proc_computacao_a:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _str6ebb032a_4
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
	ld r0, 0
	st r0, (bp+-4)
_L6ebb032a_54:
	ld r0, (bp+-2)
	push r0
	ld r0, 50
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc le, _L6ebb032a_56
	ld r0, 0
	jmp _L6ebb032a_57
_L6ebb032a_56:
	ld r0, 1
_L6ebb032a_57:
	cmp r0, 0
	jmpc eq, _L6ebb032a_55
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-4)
	ld r0, 800
	push r0
	call _f_atraso
	add sp, 2
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L6ebb032a_54
_L6ebb032a_55:
	ld r0, _str6ebb032a_5
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, (bp+-4)
	push r0
	ld r0, 1275
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_58
	ld r0, 0
	jmp _L6ebb032a_59
_L6ebb032a_58:
	ld r0, 1
_L6ebb032a_59:
	cmp r0, 0
	jmpc eq, _L6ebb032a_60
	ld r0, _str6ebb032a_6
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_61
_L6ebb032a_60:
	ld r0, _str6ebb032a_7
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_61:
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_computacao_b:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _str6ebb032a_12
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, 0
	st r0, (bp+-2)
	ld r0, 1
	st r0, (bp+-4)
_L6ebb032a_70:
	ld r0, (bp+-2)
	push r0
	ld r0, 7
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc lt, _L6ebb032a_72
	ld r0, 0
	jmp _L6ebb032a_73
_L6ebb032a_72:
	ld r0, 1
_L6ebb032a_73:
	cmp r0, 0
	jmpc eq, _L6ebb032a_71
	ld r0, (bp+-4)
	push r0
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	ld r1, r0
	pop r0
	mul r0, r1
	st r0, (bp+-4)
	ld r0, 300
	push r0
	call _f_atraso
	add sp, 2
	ld r0, (bp+-2)
	push r0
	ld r0, 1
	ld r1, r0
	pop r0
	add r0, r1
	st r0, (bp+-2)
	jmp _L6ebb032a_70
_L6ebb032a_71:
	ld r0, _str6ebb032a_13
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, (bp+-4)
	push r0
	ld r0, 5040
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_74
	ld r0, 0
	jmp _L6ebb032a_75
_L6ebb032a_74:
	ld r0, 1
_L6ebb032a_75:
	cmp r0, 0
	jmpc eq, _L6ebb032a_76
	ld r0, _str6ebb032a_14
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_77
_L6ebb032a_76:
	ld r0, _str6ebb032a_15
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_77:
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_io:
	push bp
	ld bp, sp
	sub sp, 2
	ld r0, _str6ebb032a_21
	push r0
	call _f_imprime_linha
	add sp, 2
	call _f_so_le
	st r0, (bp+-2)
	ld r0, _str6ebb032a_22
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, _str6ebb032a_23
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-2)
	push r0
	ld r0, 88
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_82
	ld r0, 0
	jmp _L6ebb032a_83
_L6ebb032a_82:
	ld r0, 1
_L6ebb032a_83:
	cmp r0, 0
	jmpc eq, _L6ebb032a_84
	ld r0, _str6ebb032a_24
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_85
_L6ebb032a_84:
	ld r0, _str6ebb032a_25
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_85:
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_neto:
	push bp
	ld bp, sp
	ld r0, _str6ebb032a_27
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, 500
	push r0
	call _f_atraso
	add sp, 2
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_pai:
	push bp
	ld bp, sp
	sub sp, 4
	ld r0, _str6ebb032a_34
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _f_proc_neto
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-2)
	ld r0, (bp+-2)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L6ebb032a_94
	ld r0, 0
	jmp _L6ebb032a_95
_L6ebb032a_94:
	ld r0, 1
_L6ebb032a_95:
	cmp r0, 0
	jmpc eq, _L6ebb032a_96
	ld r0, _str6ebb032a_35
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, _str6ebb032a_36
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-4)
	ld r0, (bp+-4)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_97
	ld r0, 0
	jmp _L6ebb032a_98
_L6ebb032a_97:
	ld r0, 1
_L6ebb032a_98:
	cmp r0, 0
	jmpc eq, _L6ebb032a_99
	ld r0, _str6ebb032a_37
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_100
_L6ebb032a_99:
	ld r0, _str6ebb032a_38
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_100:
	jmp _L6ebb032a_101
_L6ebb032a_96:
	ld r0, _str6ebb032a_39
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_101:
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret
_f_proc_vitima:
	push bp
	ld bp, sp
	ld r0, _str6ebb032a_41
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_104:
	ld r0, 1
	cmp r0, 0
	jmpc eq, _L6ebb032a_105
	ld r0, 1000
	push r0
	call _f_atraso
	add sp, 2
	jmp _L6ebb032a_104
_L6ebb032a_105:
	ld sp, bp
	pop bp
	ret
_f_proc_init:
	push bp
	ld bp, sp
	sub sp, 12
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, _str6ebb032a_81
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _str6ebb032a_82
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _str6ebb032a_83
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _str6ebb032a_84
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _f_proc_computacao_a
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-2)
	ld r0, _str6ebb032a_85
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, _str6ebb032a_86
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _f_proc_computacao_b
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-4)
	ld r0, _str6ebb032a_87
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, _str6ebb032a_88
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _f_proc_io
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-6)
	ld r0, _str6ebb032a_89
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, _str6ebb032a_90
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, _str6ebb032a_91
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, (bp+-2)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_149
	ld r0, 0
	jmp _L6ebb032a_150
_L6ebb032a_149:
	ld r0, 1
_L6ebb032a_150:
	cmp r0, 0
	jmpc eq, _L6ebb032a_151
	ld r0, _str6ebb032a_92
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_152
_L6ebb032a_151:
	ld r0, _str6ebb032a_93
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_152:
	ld r0, _str6ebb032a_94
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, _str6ebb032a_95
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, (bp+-4)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_153
	ld r0, 0
	jmp _L6ebb032a_154
_L6ebb032a_153:
	ld r0, 1
_L6ebb032a_154:
	cmp r0, 0
	jmpc eq, _L6ebb032a_155
	ld r0, _str6ebb032a_96
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_156
_L6ebb032a_155:
	ld r0, _str6ebb032a_97
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_156:
	ld r0, _str6ebb032a_98
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, _str6ebb032a_99
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, (bp+-6)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_157
	ld r0, 0
	jmp _L6ebb032a_158
_L6ebb032a_157:
	ld r0, 1
_L6ebb032a_158:
	cmp r0, 0
	jmpc eq, _L6ebb032a_159
	ld r0, _str6ebb032a_100
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_160
_L6ebb032a_159:
	ld r0, _str6ebb032a_101
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_160:
	ld r0, _str6ebb032a_102
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _f_proc_pai
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-8)
	ld r0, (bp+-8)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L6ebb032a_161
	ld r0, 0
	jmp _L6ebb032a_162
_L6ebb032a_161:
	ld r0, 1
_L6ebb032a_162:
	cmp r0, 0
	jmpc eq, _L6ebb032a_163
	ld r0, _str6ebb032a_103
	push r0
	call _f_imprime_texto
	add sp, 2
	ld r0, (bp+-8)
	push r0
	call _f_imprime_inteiro
	add sp, 2
	ld r0, 10
	push r0
	call _f_so_escreve
	add sp, 2
	ld r0, (bp+-8)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_164
	ld r0, 0
	jmp _L6ebb032a_165
_L6ebb032a_164:
	ld r0, 1
_L6ebb032a_165:
	cmp r0, 0
	jmpc eq, _L6ebb032a_166
	ld r0, _str6ebb032a_104
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_166:
	jmp _L6ebb032a_167
_L6ebb032a_163:
	ld r0, _str6ebb032a_105
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_167:
	ld r0, _str6ebb032a_106
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, _f_proc_vitima
	push r0
	call _f_so_cria_proc
	add sp, 2
	st r0, (bp+-10)
	ld r0, (bp+-10)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc gt, _L6ebb032a_168
	ld r0, 0
	jmp _L6ebb032a_169
_L6ebb032a_168:
	ld r0, 1
_L6ebb032a_169:
	cmp r0, 0
	jmpc eq, _L6ebb032a_170
	ld r0, (bp+-10)
	push r0
	call _f_so_mata_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 0
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_171
	ld r0, 0
	jmp _L6ebb032a_172
_L6ebb032a_171:
	ld r0, 1
_L6ebb032a_172:
	cmp r0, 0
	jmpc eq, _L6ebb032a_173
	ld r0, _str6ebb032a_107
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_174
_L6ebb032a_173:
	ld r0, _str6ebb032a_108
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_174:
	ld r0, (bp+-10)
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_175
	ld r0, 0
	jmp _L6ebb032a_176
_L6ebb032a_175:
	ld r0, 1
_L6ebb032a_176:
	cmp r0, 0
	jmpc eq, _L6ebb032a_177
	ld r0, _str6ebb032a_109
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_178
_L6ebb032a_177:
	ld r0, _str6ebb032a_110
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_178:
	jmp _L6ebb032a_179
_L6ebb032a_170:
	ld r0, _str6ebb032a_111
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_179:
	ld r0, _str6ebb032a_112
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, 1
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_180
	ld r0, 0
	jmp _L6ebb032a_181
_L6ebb032a_180:
	ld r0, 1
_L6ebb032a_181:
	cmp r0, 0
	jmpc eq, _L6ebb032a_182
	ld r0, _str6ebb032a_113
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_183
_L6ebb032a_182:
	ld r0, _str6ebb032a_114
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_183:
	ld r0, 99
	push r0
	call _f_so_espera_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_184
	ld r0, 0
	jmp _L6ebb032a_185
_L6ebb032a_184:
	ld r0, 1
_L6ebb032a_185:
	cmp r0, 0
	jmpc eq, _L6ebb032a_186
	ld r0, _str6ebb032a_115
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_187
_L6ebb032a_186:
	ld r0, _str6ebb032a_116
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_187:
	ld r0, 99
	push r0
	call _f_so_mata_proc
	add sp, 2
	st r0, (bp+-12)
	ld r0, (bp+-12)
	push r0
	ld r0, 1
	xor r0, -1
	add r0, 1
	ld r1, r0
	pop r0
	cmp r0, r1
	jmpc eq, _L6ebb032a_188
	ld r0, 0
	jmp _L6ebb032a_189
_L6ebb032a_188:
	ld r0, 1
_L6ebb032a_189:
	cmp r0, 0
	jmpc eq, _L6ebb032a_190
	ld r0, _str6ebb032a_117
	push r0
	call _f_imprime_linha
	add sp, 2
	jmp _L6ebb032a_191
_L6ebb032a_190:
	ld r0, _str6ebb032a_118
	push r0
	call _f_imprime_linha
	add sp, 2
_L6ebb032a_191:
	ld r0, _str6ebb032a_119
	push r0
	call _f_imprime_linha
	add sp, 2
	ld r0, 0
	push r0
	call _f_so_mata_proc
	add sp, 2
	ld sp, bp
	pop bp
	ret

.data

; ----- literais de string -----
_str6ebb032a_0:
	.db 91, 80, 82, 79, 67, 32, 65, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 99, 111, 109, 112, 117, 116, 97, 99, 105, 111, 110, 97, 108, 41, 0
_str6ebb032a_1:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 83, 111, 109, 97, 32, 49, 46, 46, 53, 48, 32, 61, 32, 0
_str6ebb032a_2:
	.db 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_3:
	.db 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_4:
	.db 91, 80, 82, 79, 67, 32, 65, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 99, 111, 109, 112, 117, 116, 97, 99, 105, 111, 110, 97, 108, 41, 0
_str6ebb032a_5:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 83, 111, 109, 97, 32, 49, 46, 46, 53, 48, 32, 61, 32, 0
_str6ebb032a_6:
	.db 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_7:
	.db 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_8:
	.db 91, 80, 82, 79, 67, 32, 66, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 67, 80, 85, 32, 101, 32, 115, 97, 105, 100, 97, 41, 0
_str6ebb032a_9:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 55, 33, 32, 61, 32, 0
_str6ebb032a_10:
	.db 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_11:
	.db 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_12:
	.db 91, 80, 82, 79, 67, 32, 66, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 97, 114, 101, 102, 97, 32, 67, 80, 85, 32, 101, 32, 115, 97, 105, 100, 97, 41, 0
_str6ebb032a_13:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 55, 33, 32, 61, 32, 0
_str6ebb032a_14:
	.db 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_15:
	.db 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_16:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 101, 115, 116, 101, 32, 98, 108, 111, 113, 117, 101, 97, 110, 116, 101, 32, 100, 101, 32, 83, 79, 95, 76, 69, 41, 0
_str6ebb032a_17:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 67, 97, 114, 97, 99, 116, 101, 114, 101, 58, 32, 39, 0
_str6ebb032a_18:
	.db 39, 32, 0
_str6ebb032a_19:
	.db 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_20:
	.db 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_21:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 73, 110, 105, 99, 105, 97, 100, 111, 32, 40, 116, 101, 115, 116, 101, 32, 98, 108, 111, 113, 117, 101, 97, 110, 116, 101, 32, 100, 101, 32, 83, 79, 95, 76, 69, 41, 0
_str6ebb032a_22:
	.db 91, 80, 82, 79, 67, 32, 73, 79, 93, 32, 67, 97, 114, 97, 99, 116, 101, 114, 101, 58, 32, 39, 0
_str6ebb032a_23:
	.db 39, 32, 0
_str6ebb032a_24:
	.db 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_25:
	.db 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_26:
	.db 91, 78, 69, 84, 79, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 102, 105, 108, 104, 111, 32, 99, 114, 105, 97, 100, 111, 32, 99, 111, 109, 32, 115, 117, 99, 101, 115, 115, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_27:
	.db 91, 78, 69, 84, 79, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 102, 105, 108, 104, 111, 32, 99, 114, 105, 97, 100, 111, 32, 99, 111, 109, 32, 115, 117, 99, 101, 115, 115, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_28:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 80, 97, 105, 32, 99, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 110, 101, 116, 111, 46, 46, 46, 0
_str6ebb032a_29:
	.db 91, 80, 65, 73, 93, 32, 78, 101, 116, 111, 32, 80, 73, 68, 58, 32, 0
_str6ebb032a_30:
	.db 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_31:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 80, 97, 105, 32, 97, 103, 117, 97, 114, 100, 111, 117, 32, 111, 32, 110, 101, 116, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_32:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 101, 115, 112, 101, 114, 97, 114, 32, 111, 32, 110, 101, 116, 111, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_33:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 99, 114, 105, 97, 114, 32, 111, 32, 110, 101, 116, 111, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_34:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 80, 97, 105, 32, 99, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 110, 101, 116, 111, 46, 46, 46, 0
_str6ebb032a_35:
	.db 91, 80, 65, 73, 93, 32, 78, 101, 116, 111, 32, 80, 73, 68, 58, 32, 0
_str6ebb032a_36:
	.db 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_37:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 80, 97, 105, 32, 97, 103, 117, 97, 114, 100, 111, 117, 32, 111, 32, 110, 101, 116, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_38:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 101, 115, 112, 101, 114, 97, 114, 32, 111, 32, 110, 101, 116, 111, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_39:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 99, 114, 105, 97, 114, 32, 111, 32, 110, 101, 116, 111, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_40:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 86, 105, 116, 105, 109, 97, 32, 99, 114, 105, 97, 100, 97, 0
_str6ebb032a_41:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 86, 105, 116, 105, 109, 97, 32, 99, 114, 105, 97, 100, 97, 0
_str6ebb032a_42:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str6ebb032a_43:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 120, 101, 99, 117, 116, 97, 110, 100, 111, 32, 116, 101, 115, 116, 101, 115, 32, 114, 101, 97, 105, 115, 32, 100, 111, 32, 83, 79, 0
_str6ebb032a_44:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str6ebb032a_45:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 100, 101, 32, 99, 111, 109, 112, 117, 116, 97, 99, 97, 111, 46, 46, 46, 0
_str6ebb032a_46:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 65, 58, 32, 0
_str6ebb032a_47:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 99, 111, 109, 32, 109, 117, 108, 116, 105, 112, 108, 105, 99, 97, 99, 97, 111, 46, 46, 46, 0
_str6ebb032a_48:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 66, 58, 32, 0
_str6ebb032a_49:
	.db 91, 84, 69, 83, 84, 69, 32, 51, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 98, 108, 111, 113, 117, 101, 97, 110, 116, 101, 32, 100, 101, 32, 69, 47, 83, 46, 46, 46, 0
_str6ebb032a_50:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 73, 79, 58, 32, 0
_str6ebb032a_51:
	.db 91, 73, 78, 73, 84, 93, 32, 65, 103, 117, 97, 114, 100, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_str6ebb032a_52:
	.db 46, 46, 46, 0
_str6ebb032a_53:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 99, 111, 110, 102, 105, 114, 109, 111, 117, 32, 116, 101, 114, 109, 105, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_54:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_55:
	.db 91, 73, 78, 73, 84, 93, 32, 65, 103, 117, 97, 114, 100, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_str6ebb032a_56:
	.db 46, 46, 46, 0
_str6ebb032a_57:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 99, 111, 110, 102, 105, 114, 109, 111, 117, 32, 116, 101, 114, 109, 105, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_58:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_59:
	.db 91, 73, 78, 73, 84, 93, 32, 65, 103, 117, 97, 114, 100, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_str6ebb032a_60:
	.db 46, 46, 46, 0
_str6ebb032a_61:
	.db 91, 84, 69, 83, 84, 69, 32, 51, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 99, 111, 110, 102, 105, 114, 109, 111, 117, 32, 116, 101, 114, 109, 105, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_62:
	.db 91, 84, 69, 83, 84, 69, 32, 51, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_63:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 112, 97, 105, 46, 46, 46, 0
_str6ebb032a_64:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 112, 97, 105, 58, 32, 0
_str6ebb032a_65:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 72, 105, 101, 114, 97, 114, 113, 117, 105, 97, 32, 112, 97, 105, 47, 110, 101, 116, 111, 32, 116, 101, 114, 109, 105, 110, 97, 100, 97, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_66:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 99, 114, 105, 97, 114, 32, 112, 97, 105, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_67:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 112, 97, 114, 97, 32, 109, 97, 116, 97, 114, 32, 101, 120, 116, 101, 114, 110, 97, 109, 101, 110, 116, 101, 46, 46, 46, 0
_str6ebb032a_68:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 83, 79, 95, 77, 65, 84, 65, 95, 80, 82, 79, 67, 32, 116, 101, 114, 109, 105, 110, 111, 117, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 101, 120, 116, 101, 114, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_69:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 83, 79, 95, 77, 65, 84, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_70:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 109, 111, 114, 116, 111, 32, 110, 97, 111, 32, 112, 111, 100, 101, 32, 109, 97, 105, 115, 32, 115, 101, 114, 32, 101, 115, 112, 101, 114, 97, 100, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_71:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 69, 115, 116, 97, 100, 111, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 109, 111, 114, 116, 111, 32, 105, 110, 99, 111, 114, 114, 101, 116, 111, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_72:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 99, 114, 105, 97, 114, 32, 118, 105, 116, 105, 109, 97, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_73:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 84, 101, 115, 116, 97, 110, 100, 111, 32, 112, 97, 114, 97, 109, 101, 116, 114, 111, 115, 32, 105, 110, 118, 97, 108, 105, 100, 111, 115, 46, 46, 46, 0
_str6ebb032a_74:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 69, 115, 112, 101, 114, 97, 32, 112, 111, 114, 32, 115, 105, 32, 109, 101, 115, 109, 111, 32, 114, 101, 106, 101, 105, 116, 97, 100, 97, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_75:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 69, 115, 112, 101, 114, 97, 32, 112, 111, 114, 32, 115, 105, 32, 109, 101, 115, 109, 111, 32, 100, 101, 118, 101, 114, 105, 97, 32, 102, 97, 108, 104, 97, 114, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_76:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 114, 101, 106, 101, 105, 116, 97, 100, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_77:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 100, 101, 118, 101, 114, 105, 97, 32, 102, 97, 108, 104, 97, 114, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_78:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 77, 97, 116, 97, 114, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 114, 101, 106, 101, 105, 116, 97, 100, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_79:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 77, 97, 116, 97, 114, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 100, 101, 118, 101, 114, 105, 97, 32, 102, 97, 108, 104, 97, 114, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_80:
	.db 91, 73, 78, 73, 84, 93, 32, 84, 111, 100, 111, 115, 32, 111, 115, 32, 116, 101, 115, 116, 101, 115, 32, 116, 101, 114, 109, 105, 110, 97, 114, 97, 109, 46, 0
_str6ebb032a_81:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str6ebb032a_82:
	.db 91, 73, 78, 73, 84, 93, 32, 69, 120, 101, 99, 117, 116, 97, 110, 100, 111, 32, 116, 101, 115, 116, 101, 115, 32, 114, 101, 97, 105, 115, 32, 100, 111, 32, 83, 79, 0
_str6ebb032a_83:
	.db 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 45, 0
_str6ebb032a_84:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 100, 101, 32, 99, 111, 109, 112, 117, 116, 97, 99, 97, 111, 46, 46, 46, 0
_str6ebb032a_85:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 65, 58, 32, 0
_str6ebb032a_86:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 99, 111, 109, 32, 109, 117, 108, 116, 105, 112, 108, 105, 99, 97, 99, 97, 111, 46, 46, 46, 0
_str6ebb032a_87:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 66, 58, 32, 0
_str6ebb032a_88:
	.db 91, 84, 69, 83, 84, 69, 32, 51, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 98, 108, 111, 113, 117, 101, 97, 110, 116, 101, 32, 100, 101, 32, 69, 47, 83, 46, 46, 46, 0
_str6ebb032a_89:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 73, 79, 58, 32, 0
_str6ebb032a_90:
	.db 91, 73, 78, 73, 84, 93, 32, 65, 103, 117, 97, 114, 100, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_str6ebb032a_91:
	.db 46, 46, 46, 0
_str6ebb032a_92:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 99, 111, 110, 102, 105, 114, 109, 111, 117, 32, 116, 101, 114, 109, 105, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_93:
	.db 91, 84, 69, 83, 84, 69, 32, 49, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_94:
	.db 91, 73, 78, 73, 84, 93, 32, 65, 103, 117, 97, 114, 100, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_str6ebb032a_95:
	.db 46, 46, 46, 0
_str6ebb032a_96:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 99, 111, 110, 102, 105, 114, 109, 111, 117, 32, 116, 101, 114, 109, 105, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_97:
	.db 91, 84, 69, 83, 84, 69, 32, 50, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_98:
	.db 91, 73, 78, 73, 84, 93, 32, 65, 103, 117, 97, 114, 100, 97, 110, 100, 111, 32, 80, 73, 68, 32, 0
_str6ebb032a_99:
	.db 46, 46, 46, 0
_str6ebb032a_100:
	.db 91, 84, 69, 83, 84, 69, 32, 51, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 99, 111, 110, 102, 105, 114, 109, 111, 117, 32, 116, 101, 114, 109, 105, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_101:
	.db 91, 84, 69, 83, 84, 69, 32, 51, 93, 32, 83, 79, 95, 69, 83, 80, 69, 82, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_102:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 112, 97, 105, 46, 46, 46, 0
_str6ebb032a_103:
	.db 91, 73, 78, 73, 84, 93, 32, 80, 73, 68, 32, 112, 97, 105, 58, 32, 0
_str6ebb032a_104:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 72, 105, 101, 114, 97, 114, 113, 117, 105, 97, 32, 112, 97, 105, 47, 110, 101, 116, 111, 32, 116, 101, 114, 109, 105, 110, 97, 100, 97, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_105:
	.db 91, 84, 69, 83, 84, 69, 32, 52, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 99, 114, 105, 97, 114, 32, 112, 97, 105, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_106:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 67, 114, 105, 97, 110, 100, 111, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 112, 97, 114, 97, 32, 109, 97, 116, 97, 114, 32, 101, 120, 116, 101, 114, 110, 97, 109, 101, 110, 116, 101, 46, 46, 46, 0
_str6ebb032a_107:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 83, 79, 95, 77, 65, 84, 65, 95, 80, 82, 79, 67, 32, 116, 101, 114, 109, 105, 110, 111, 117, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 101, 120, 116, 101, 114, 110, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_108:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 83, 79, 95, 77, 65, 84, 65, 95, 80, 82, 79, 67, 32, 102, 97, 108, 104, 111, 117, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_109:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 80, 114, 111, 99, 101, 115, 115, 111, 32, 109, 111, 114, 116, 111, 32, 110, 97, 111, 32, 112, 111, 100, 101, 32, 109, 97, 105, 115, 32, 115, 101, 114, 32, 101, 115, 112, 101, 114, 97, 100, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_110:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 69, 115, 116, 97, 100, 111, 32, 100, 101, 32, 112, 114, 111, 99, 101, 115, 115, 111, 32, 109, 111, 114, 116, 111, 32, 105, 110, 99, 111, 114, 114, 101, 116, 111, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_111:
	.db 91, 84, 69, 83, 84, 69, 32, 53, 93, 32, 70, 97, 108, 104, 97, 32, 97, 111, 32, 99, 114, 105, 97, 114, 32, 118, 105, 116, 105, 109, 97, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_112:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 84, 101, 115, 116, 97, 110, 100, 111, 32, 112, 97, 114, 97, 109, 101, 116, 114, 111, 115, 32, 105, 110, 118, 97, 108, 105, 100, 111, 115, 46, 46, 46, 0
_str6ebb032a_113:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 69, 115, 112, 101, 114, 97, 32, 112, 111, 114, 32, 115, 105, 32, 109, 101, 115, 109, 111, 32, 114, 101, 106, 101, 105, 116, 97, 100, 97, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_114:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 69, 115, 112, 101, 114, 97, 32, 112, 111, 114, 32, 115, 105, 32, 109, 101, 115, 109, 111, 32, 100, 101, 118, 101, 114, 105, 97, 32, 102, 97, 108, 104, 97, 114, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_115:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 114, 101, 106, 101, 105, 116, 97, 100, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_116:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 100, 101, 118, 101, 114, 105, 97, 32, 102, 97, 108, 104, 97, 114, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_117:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 77, 97, 116, 97, 114, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 114, 101, 106, 101, 105, 116, 97, 100, 111, 32, 91, 80, 65, 83, 83, 93, 0
_str6ebb032a_118:
	.db 91, 84, 69, 83, 84, 69, 32, 54, 93, 32, 77, 97, 116, 97, 114, 32, 80, 73, 68, 32, 105, 110, 101, 120, 105, 115, 116, 101, 110, 116, 101, 32, 100, 101, 118, 101, 114, 105, 97, 32, 102, 97, 108, 104, 97, 114, 32, 91, 70, 65, 73, 76, 93, 0
_str6ebb032a_119:
	.db 91, 73, 78, 73, 84, 93, 32, 84, 111, 100, 111, 115, 32, 111, 115, 32, 116, 101, 115, 116, 101, 115, 32, 116, 101, 114, 109, 105, 110, 97, 114, 97, 109, 46, 0
