#include "cpu.h"
#include "dispositivos.h"
#include "memoria.h"
#include "objeto.h"
#include <stdio.h>

int main(void)
{
  mem_t *mem = mem_cria();
  disp_t *disp = disp_cria(mem);
  simbolo_t *symbols = NULL;
  char error[256];
  if (!obj_carrega("T1/bios_mancha/exemplos/so.mob", mem, &symbols,
                   error, sizeof(error))) {
    fprintf(stderr, "%s\n", error);
    return 1;
  }

  cpu_t *cpu = cpu_cria(mem, disp);
  cpu_liga(cpu);
  int user_steps = 0;
  for (long i = 0; i < 3000000 && !cpu_parada(cpu); i++) {
    if (i == 100000)
      console_poe_entrada(disp, 'X');
    if (!cpu_modo_supervisor(cpu) && user_steps < 80) {
      char instruction[128];
      cpu_desmonta_proxima(cpu, instruction, sizeof(instruction));
      fprintf(stderr, "U ip=%04X sp=%04X ds=%04X sr=%04X %s\n",
              cpu_r(cpu, 7), cpu_r(cpu, 6), cpu_s(cpu, 6), cpu_sr(cpu),
              instruction);
      user_steps++;
    }
    if (!cpu_modo_supervisor(cpu) && cpu_r(cpu, 7) >= 0x10AE &&
        cpu_r(cpu, 7) <= 0x10D4) {
      char instruction[128];
      cpu_desmonta_proxima(cpu, instruction, sizeof(instruction));
      fprintf(stderr, "READER ip=%04X r0=%04X r1=%04X %s\n",
              cpu_r(cpu, 7), cpu_r(cpu, 0), cpu_r(cpu, 1), instruction);
    }
    cpu_executa_1(cpu);
  }

  int output_length = 0;
  const char *output = console_saida(disp, &output_length);
  fwrite(output, 1, (size_t)output_length, stdout);
  fprintf(stderr, "\nstopped=%d instructions=%ld event=%s\n",
          cpu_parada(cpu), cpu_num_instrucoes(cpu), cpu_ultimo_evento(cpu));

  cpu_destroi(cpu);
  obj_libera_simbolos(symbols);
  disp_destroi(disp);
  mem_destroi(mem);
  return 0;
}
