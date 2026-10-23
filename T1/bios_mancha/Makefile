MONTADOR = ../simulador_completo/bin/montador

EXEMPLOS_ASM = $(wildcard exemplos/*.asm)
EXEMPLOS_MOB = $(EXEMPLOS_ASM:.asm=.mob)

all: $(EXEMPLOS_MOB) so

exemplos/%.mob: exemplos/%.asm src/bios.asm
	$(MONTADOR) src/bios.asm $< -o $@

so: exemplos/so.mob

exemplos/so.mob: exemplos/so.asm src/bios.asm
	$(MONTADOR) src/bios.asm $< -o $@

clean:
	rm -f exemplos/*.mob

.PHONY: all clean so
