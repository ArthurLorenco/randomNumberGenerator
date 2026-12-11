CC ?= gcc
PYTHON ?= python3
CFLAGS ?= -std=gnu11 -O2 -Wall -Wextra

MCC := ../compilador_c/bin/mcc
MONTADOR := ../simulador_completo/bin/montador
SIMULADOR := ../simulador_completo/bin/simulador
SIMULADOR_SRC := ../simulador_completo/src

BIOS := bios.asm
PONTE := ponte.asm

.PHONY: all run batch report clean

all: so.mob sim_batch

so.asm: so.c so.h
	$(MCC) so.c -o $@

programas.asm: programas.c so.h
	$(MCC) programas.c -o $@

so.mob: $(BIOS) $(PONTE) so.asm programas.asm
	$(MONTADOR) $(BIOS) $(PONTE) so.asm programas.asm -o $@

sim_batch: sim_batch_main.c \
		$(SIMULADOR_SRC)/cpu.c \
		$(SIMULADOR_SRC)/dispositivos.c \
		$(SIMULADOR_SRC)/instrucao.c \
		$(SIMULADOR_SRC)/memoria.c \
		$(SIMULADOR_SRC)/objeto.c
	$(CC) $(CFLAGS) -I$(SIMULADOR_SRC) -o $@ \
		$(SIMULADOR_SRC)/cpu.c \
		$(SIMULADOR_SRC)/dispositivos.c \
		$(SIMULADOR_SRC)/instrucao.c \
		$(SIMULADOR_SRC)/memoria.c \
		$(SIMULADOR_SRC)/objeto.c \
		sim_batch_main.c

run: so.mob
	$(SIMULADOR) so.mob

batch: so.mob sim_batch
	./sim_batch so.mob 1000000 X

report: so.mob sim_batch
	$(PYTHON) gera_relatorio.py

clean:
	rm -f so.asm programas.asm so.mob sim_batch
