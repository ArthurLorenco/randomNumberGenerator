#include "so.h"

void imprime_texto(char *texto)
{
    while (*texto != '\0') {
        so_escreve(*texto);
        texto = texto + 1;
    }
}

void imprime_linha(char *texto)
{
    imprime_texto(texto);
    so_escreve(10);
}

void so_nova_linha(void)
{
    so_escreve(10);
}

void imprime_inteiro(int valor)
{
    char digitos[8];
    int quantidade;
    int negativo;

    quantidade = 0;
    negativo = 0;
    if (valor < 0) {
        negativo = 1;
        valor = -valor;
    }

    if (valor == 0) {
        digitos[quantidade] = '0';
        quantidade = quantidade + 1;
    }

    while (valor > 0) {
        digitos[quantidade] = (valor % 10) + '0';
        quantidade = quantidade + 1;
        valor = valor / 10;
    }

    if (negativo) {
        so_escreve('-');
    }
    while (quantidade > 0) {
        quantidade = quantidade - 1;
        so_escreve(digitos[quantidade]);
    }
}

void atraso(int limite)
{
    int iteracao;

    iteracao = 0;
    while (iteracao < limite) {
        iteracao = iteracao + 1;
    }
}

void proc_computacao_a(void)
{
    int iteracao;

    imprime_linha("[PROC A] Iniciado (tarefa computacional)");
    iteracao = 0;
    while (iteracao < 5) {
        imprime_texto("[A:");
        imprime_inteiro(iteracao);
        imprime_texto("] ");
        atraso(800);
        iteracao = iteracao + 1;
    }

    so_escreve(10);
    imprime_linha("[PROC A] Concluido com sucesso");
    so_mata_proc(0);
}

void proc_computacao_b(void)
{
    int iteracao;

    imprime_linha("[PROC B] Iniciado (tarefa mista)");
    iteracao = 0;
    while (iteracao < 5) {
        imprime_texto("[B:");
        imprime_inteiro(iteracao);
        imprime_texto("] ");
        atraso(300);
        iteracao = iteracao + 1;
    }

    so_escreve(10);
    imprime_linha("[PROC B] Concluido com sucesso");
    so_mata_proc(0);
}

void proc_io(void)
{
    int caractere;

    imprime_linha("[PROC IO] Iniciado (SO_LE)");
    caractere = so_le();
    imprime_texto("[PROC IO] Caractere: '");
    so_escreve(caractere);
    imprime_linha("'");
    so_mata_proc(0);
}

void proc_init(void)
{
    int pid_a;
    int pid_b;
    int pid_io;
    int resultado;

    so_escreve(10);
    imprime_linha("----------------------------------------");
    imprime_linha("[INIT] Inicializando SO Mancha");
    imprime_linha("[INIT] Modo usuario (S=0, I=0)");
    imprime_linha("----------------------------------------");

    imprime_linha("[INIT] Criando Processo A...");
    pid_a = so_cria_proc(proc_computacao_a);
    imprime_texto("[INIT] Processo A PID: ");
    imprime_inteiro(pid_a);
    so_escreve(10);

    imprime_linha("[INIT] Criando Processo B...");
    pid_b = so_cria_proc(proc_computacao_b);
    imprime_texto("[INIT] Processo B PID: ");
    imprime_inteiro(pid_b);
    so_escreve(10);

    imprime_linha("[INIT] Criando Processo IO...");
    pid_io = so_cria_proc(proc_io);
    imprime_texto("[INIT] Processo IO PID: ");
    imprime_inteiro(pid_io);
    so_escreve(10);

    imprime_texto("[INIT] Esperando PID ");
    imprime_inteiro(pid_a);
    imprime_linha("...");
    resultado = so_espera_proc(pid_a);
    imprime_texto("[INIT] Retomado! PID ");
    imprime_inteiro(pid_a);
    imprime_linha(" acabou.");

    imprime_texto("[INIT] Esperando PID ");
    imprime_inteiro(pid_b);
    imprime_linha("...");
    resultado = so_espera_proc(pid_b);
    imprime_texto("[INIT] Retomado! PID ");
    imprime_inteiro(pid_b);
    imprime_linha(" acabou.");

    imprime_texto("[INIT] Esperando PID ");
    imprime_inteiro(pid_io);
    imprime_linha("...");
    resultado = so_espera_proc(pid_io);
    imprime_texto("[INIT] Retomado! PID ");
    imprime_inteiro(pid_io);
    imprime_linha(" acabou.");

    resultado = so_espera_proc(1);
    if (resultado == -1) {
        imprime_linha("[INIT] Espera self: erro -1 (OK)");
    }

    resultado = so_espera_proc(99);
    if (resultado == -1) {
        imprime_linha("[INIT] Espera inexist: erro -1 (OK)");
    }

    imprime_linha("[INIT] Filhos concluidos.");
    imprime_linha("[INIT] Finalizando init...");
    so_mata_proc(0);
}
