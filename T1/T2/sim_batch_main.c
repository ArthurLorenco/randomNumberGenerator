#include <errno.h>
#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "cpu.h"
#include "dispositivos.h"
#include "memoria.h"
#include "objeto.h"

#define LIMITE_PADRAO 2000000L

static int le_inteiro_positivo(const char *texto, long minimo, long *valor)
{
    char *fim;
    long convertido;

    errno = 0;
    convertido = strtol(texto, &fim, 10);
    if (errno != 0 || fim == texto || *fim != '\0' ||
        convertido < minimo || convertido > LONG_MAX) {
        return 0;
    }

    *valor = convertido;
    return 1;
}

static void injeta_entrada(disp_t *disp, const char *entrada)
{
    const unsigned char *caractere;

    caractere = (const unsigned char *)entrada;
    while (*caractere != '\0') {
        console_poe_entrada(disp, (char)*caractere);
        caractere++;
    }
    console_poe_entrada(disp, '\n');
}

static int contem_texto(const char *texto, int tamanho, const char *busca)
{
    int i;
    int j;

    i = 0;
    while (i < tamanho) {
        j = 0;
        while (busca[j] != '\0' && i + j < tamanho &&
               texto[i + j] == busca[j]) {
            j++;
        }
        if (busca[j] == '\0') {
            return 1;
        }
        i++;
    }
    return 0;
}

int main(int argc, char **argv)
{
    long limite;
    long atraso_entrada;
    long passos;
    int tamanho_saida;
    int ultimo_tamanho;
    int entrada_injetada;
    int relatorio_emitido;
    const char *entrada;
    const char *saida;
    char erro[256];
    simbolo_t *simbolos;
    mem_t *memoria;
    disp_t *dispositivos;
    cpu_t *cpu;

    if (argc < 2 || argc > 5) {
        fprintf(stderr,
                "uso: sim_batch arquivo.mob [max_instrucoes] "
                "[entrada] [atraso_em_instrucoes]\n");
        return 1;
    }

    limite = LIMITE_PADRAO;
    atraso_entrada = 0;
    entrada = NULL;
    if (argc >= 3 && !le_inteiro_positivo(argv[2], 1, &limite)) {
        fprintf(stderr, "erro: max_instrucoes deve ser um inteiro positivo\n");
        return 1;
    }
    if (argc >= 4) {
        entrada = argv[3];
    }
    if (argc >= 5 &&
        !le_inteiro_positivo(argv[4], 0, &atraso_entrada)) {
        fprintf(stderr, "erro: atraso deve ser um inteiro nao negativo\n");
        return 1;
    }

    memoria = mem_cria();
    if (memoria == NULL) {
        fprintf(stderr, "erro: nao foi possivel alocar a memoria do simulador\n");
        return 1;
    }

    dispositivos = disp_cria(memoria);
    if (dispositivos == NULL) {
        fprintf(stderr, "erro: nao foi possivel criar os dispositivos\n");
        mem_destroi(memoria);
        return 1;
    }

    cpu = cpu_cria(memoria, dispositivos);
    if (cpu == NULL) {
        fprintf(stderr, "erro: nao foi possivel criar a CPU\n");
        disp_destroi(dispositivos);
        mem_destroi(memoria);
        return 1;
    }

    simbolos = NULL;
    erro[0] = '\0';
    if (!obj_carrega(argv[1], memoria, &simbolos, erro, sizeof(erro))) {
        fprintf(stderr, "erro: %s\n", erro);
        cpu_destroi(cpu);
        disp_destroi(dispositivos);
        mem_destroi(memoria);
        return 1;
    }
    obj_libera_simbolos(simbolos);

    entrada_injetada = 0;
    if (entrada != NULL && atraso_entrada == 0) {
        injeta_entrada(dispositivos, entrada);
        entrada_injetada = 1;
    }

    cpu_liga(cpu);
    passos = 0;
    ultimo_tamanho = 0;

    while (!cpu_parada(cpu) && passos < limite) {
        if (entrada != NULL && !entrada_injetada &&
            passos >= atraso_entrada) {
            injeta_entrada(dispositivos, entrada);
            entrada_injetada = 1;
        }

        cpu_executa_1(cpu);
        passos++;

        saida = console_saida(dispositivos, &tamanho_saida);
        if (tamanho_saida > ultimo_tamanho) {
            fwrite(saida + ultimo_tamanho, 1,
                   (size_t)(tamanho_saida - ultimo_tamanho), stdout);
            fflush(stdout);
            ultimo_tamanho = tamanho_saida;
        }
    }

    saida = console_saida(dispositivos, &tamanho_saida);
    if (tamanho_saida > ultimo_tamanho) {
        fwrite(saida + ultimo_tamanho, 1,
               (size_t)(tamanho_saida - ultimo_tamanho), stdout);
        fflush(stdout);
    }

    relatorio_emitido = contem_texto(
        saida, tamanho_saida, "RELATORIO DE EXECUCAO DO SO"
    );
    fprintf(stderr, "\n[passos:%ld parado:%d ip:%04X evt:%s]\n",
            passos, cpu_parada(cpu), cpu_r(cpu, 7), cpu_ultimo_evento(cpu));

    if (!cpu_parada(cpu)) {
        fprintf(stderr, "erro: simulacao excedeu o limite de %ld passos\n",
                limite);
        cpu_destroi(cpu);
        disp_destroi(dispositivos);
        mem_destroi(memoria);
        return 2;
    }

    if (!relatorio_emitido) {
        fprintf(stderr,
                "erro: a maquina parou sem emitir o relatorio final do kernel\n");
        cpu_destroi(cpu);
        disp_destroi(dispositivos);
        mem_destroi(memoria);
        return 3;
    }

    cpu_destroi(cpu);
    disp_destroi(dispositivos);
    mem_destroi(memoria);
    return 0;
}
