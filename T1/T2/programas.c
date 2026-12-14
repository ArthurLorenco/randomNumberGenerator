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
    int soma;

    imprime_linha("[PROC A] Iniciado (tarefa computacional)");
    iteracao = 0;
    soma = 0;
    while (iteracao <= 50) {
        soma = soma + iteracao;
        atraso(800);
        iteracao = iteracao + 1;
    }

    imprime_texto("[TESTE 1] Soma 1..50 = ");
    imprime_inteiro(soma);
    if (soma == 1275) {
        imprime_linha(" [PASS]");
    } else {
        imprime_linha(" [FAIL]");
    }
    so_mata_proc(0);
}

void proc_computacao_b(void)
{
    int iteracao;
    int produto;

    imprime_linha("[PROC B] Iniciado (tarefa CPU e saida)");
    iteracao = 0;
    produto = 1;
    while (iteracao < 7) {
        produto = produto * (iteracao + 1);
        atraso(300);
        iteracao = iteracao + 1;
    }

    imprime_texto("[TESTE 2] 7! = ");
    imprime_inteiro(produto);
    if (produto == 5040) {
        imprime_linha(" [PASS]");
    } else {
        imprime_linha(" [FAIL]");
    }
    so_mata_proc(0);
}

void proc_io(void)
{
    int caractere;

    imprime_linha("[PROC IO] Iniciado (teste bloqueante de SO_LE)");
    caractere = so_le();
    imprime_texto("[PROC IO] Caractere: '");
    so_escreve(caractere);
    imprime_texto("' ");
    if (caractere == 'X') {
        imprime_linha("[PASS]");
    } else {
        imprime_linha("[FAIL]");
    }
    so_mata_proc(0);
}

void proc_neto(void)
{
    imprime_linha("[NETO] Processo filho criado com sucesso [PASS]");
    atraso(500);
    so_mata_proc(0);
}

void proc_pai(void)
{
    int pid_neto;
    int resultado;

    imprime_linha("[TESTE 4] Pai criando processo neto...");
    pid_neto = so_cria_proc(proc_neto);
    if (pid_neto > 0) {
        imprime_texto("[PAI] Neto PID: ");
        imprime_inteiro(pid_neto);
        imprime_linha(" [PASS]");

        resultado = so_espera_proc(pid_neto);
        if (resultado == 0) {
            imprime_linha("[TESTE 4] Pai aguardou o neto [PASS]");
        } else {
            imprime_linha("[TESTE 4] Falha ao esperar o neto [FAIL]");
        }
    } else {
        imprime_linha("[TESTE 4] Falha ao criar o neto [FAIL]");
    }

    so_mata_proc(0);
}

void proc_vitima(void)
{
    imprime_linha("[TESTE 5] Vitima criada");
    while (1) {
        atraso(1000);
    }
}

void proc_init(void)
{
    int pid_a;
    int pid_b;
    int pid_io;
    int pid_pai;
    int pid_vitima;
    int resultado;

    so_escreve(10);
    imprime_linha("----------------------------------------");
    imprime_linha("[INIT] Executando testes reais do SO");
    imprime_linha("----------------------------------------");

    imprime_linha("[TESTE 1] Criando processo de computacao...");
    pid_a = so_cria_proc(proc_computacao_a);
    imprime_texto("[INIT] PID A: ");
    imprime_inteiro(pid_a);
    so_escreve(10);

    imprime_linha("[TESTE 2] Criando processo com multiplicacao...");
    pid_b = so_cria_proc(proc_computacao_b);
    imprime_texto("[INIT] PID B: ");
    imprime_inteiro(pid_b);
    so_escreve(10);

    imprime_linha("[TESTE 3] Criando processo bloqueante de E/S...");
    pid_io = so_cria_proc(proc_io);
    imprime_texto("[INIT] PID IO: ");
    imprime_inteiro(pid_io);
    so_escreve(10);

    imprime_texto("[INIT] Aguardando PID ");
    imprime_inteiro(pid_a);
    imprime_linha("...");
    resultado = so_espera_proc(pid_a);
    if (resultado == 0) {
        imprime_linha("[TESTE 1] SO_ESPERA_PROC confirmou termino [PASS]");
    } else {
        imprime_linha("[TESTE 1] SO_ESPERA_PROC falhou [FAIL]");
    }

    imprime_texto("[INIT] Aguardando PID ");
    imprime_inteiro(pid_b);
    imprime_linha("...");
    resultado = so_espera_proc(pid_b);
    if (resultado == 0) {
        imprime_linha("[TESTE 2] SO_ESPERA_PROC confirmou termino [PASS]");
    } else {
        imprime_linha("[TESTE 2] SO_ESPERA_PROC falhou [FAIL]");
    }

    imprime_texto("[INIT] Aguardando PID ");
    imprime_inteiro(pid_io);
    imprime_linha("...");
    resultado = so_espera_proc(pid_io);
    if (resultado == 0) {
        imprime_linha("[TESTE 3] SO_ESPERA_PROC confirmou termino [PASS]");
    } else {
        imprime_linha("[TESTE 3] SO_ESPERA_PROC falhou [FAIL]");
    }

    imprime_linha("[TESTE 4] Criando processo pai...");
    pid_pai = so_cria_proc(proc_pai);
    if (pid_pai > 0) {
        imprime_texto("[INIT] PID pai: ");
        imprime_inteiro(pid_pai);
        so_escreve(10);
        resultado = so_espera_proc(pid_pai);
        if (resultado == 0) {
            imprime_linha("[TESTE 4] Hierarquia pai/neto terminada [PASS]");
        }
    } else {
        imprime_linha("[TESTE 4] Falha ao criar pai [FAIL]");
    }

    imprime_linha("[TESTE 5] Criando processo para matar externamente...");
    pid_vitima = so_cria_proc(proc_vitima);
    if (pid_vitima > 0) {
        resultado = so_mata_proc(pid_vitima);
        if (resultado == 0) {
            imprime_linha("[TESTE 5] SO_MATA_PROC terminou processo externo [PASS]");
        } else {
            imprime_linha("[TESTE 5] SO_MATA_PROC falhou [FAIL]");
        }

        resultado = so_espera_proc(pid_vitima);
        if (resultado == -1) {
            imprime_linha("[TESTE 5] Processo morto nao pode mais ser esperado [PASS]");
        } else {
            imprime_linha("[TESTE 5] Estado de processo morto incorreto [FAIL]");
        }
    } else {
        imprime_linha("[TESTE 5] Falha ao criar vitima [FAIL]");
    }

    imprime_linha("[TESTE 6] Testando parametros invalidos...");
    resultado = so_espera_proc(1);
    if (resultado == -1) {
        imprime_linha("[TESTE 6] Espera por si mesmo rejeitada [PASS]");
    } else {
        imprime_linha("[TESTE 6] Espera por si mesmo deveria falhar [FAIL]");
    }

    resultado = so_espera_proc(99);
    if (resultado == -1) {
        imprime_linha("[TESTE 6] PID inexistente rejeitado [PASS]");
    } else {
        imprime_linha("[TESTE 6] PID inexistente deveria falhar [FAIL]");
    }

    resultado = so_mata_proc(99);
    if (resultado == -1) {
        imprime_linha("[TESTE 6] Matar PID inexistente rejeitado [PASS]");
    } else {
        imprime_linha("[TESTE 6] Matar PID inexistente deveria falhar [FAIL]");
    }

    imprime_linha("[INIT] Todos os testes terminaram.");
    so_mata_proc(0);
}
