# Trabalho 2 — Sistema Operacional Mancha

Este diretório contém um mini sistema operacional multiprogramado para o
simulador Mancha. O núcleo gerencia processos, troca contextos, atende chamadas
de sistema e oferece três políticas de escalonamento.

## Funcionalidades

- Criação, execução, bloqueio, espera e encerramento de processos.
- Pilha e contexto independentes por processo.
- Chamadas de sistema para leitura/escrita no console e gerência de processos.
- Bloqueio de leitura quando não há entrada e retomada após a chegada de dados.
- Escalonamento cooperativo, Round-Robin e prioridade dinâmica.
- Contadores de execução, preempção, estados e interrupções.
- Simulador batch para testes sem a interface ncurses.
- Geração automatizada do relatório de comparação em `RELATORIO.md`.

O programa de teste inicia quatro processos: `init`, duas tarefas de CPU e uma
tarefa que lê e ecoa um caractere. A saída no console pode aparecer intercalada
entre tarefas, pois a escrita é feita por caractere e cada caractere é uma
chamada de sistema independente.

## Estrutura

| Arquivo                             | Responsabilidade                                            |
| ----------------------------------- | ----------------------------------------------------------- |
| `bios.asm`                          | Vetores, traps, console, relógio, disco e serviços da BIOS. |
| `ponte.asm`                         | Inicialização do kernel, trampolins e wrappers assembly/C.  |
| `so.c`, `so.h`                      | Processos, filas, políticas, syscalls e métricas.           |
| `programas.c`                       | Processos de usuário usados na demonstração.                |
| `sim_batch_main.c`                  | Executável headless para simulações automatizadas.          |
| `gera_relatorio.py`                 | Executa os sete cenários e cria `RELATORIO.md`.             |
| `Makefile`                          | Compilação, execução, testes e limpeza.                     |
| `so.asm`, `programas.asm`, `so.mob` | Arquivos gerados pelo compilador/montador.                  |
| `sim_batch`                         | Runner compilado para a plataforma host.                    |

Os arquivos `.asm`, `.mob` e `sim_batch` são artefatos de build. Edite os
arquivos-fonte e regenere-os com `make`; não altere esses artefatos manualmente.

## Ferramentas necessárias

Os comandos do `Makefile` esperam esta estrutura de diretórios:

```text
T1/
├── compilador_c/bin/mcc
├── simulador_completo/bin/montador
├── simulador_completo/bin/simulador
├── simulador_completo/src/
└── T2/
```

O compilador C para Mancha e o montador precisam ser executáveis no ambiente
host. Em Windows, use uma distribuição Linux via WSL e execute os comandos a
partir do diretório `T1/T2`. O runner `sim_batch` é compilado pelo `gcc` desse
mesmo ambiente.

## Compilar e executar

Entre no diretório do trabalho:

```sh
cd T1/T2
```

Compile o kernel, os programas de usuário, o objeto e o runner:

```sh
make
```

Execute no simulador interativo:

```sh
make run
```

Execute sem interface gráfica, fornecendo `X` como entrada do processo de E/S:

```sh
make batch
```

O runner também aceita os parâmetros:

```text
sim_batch arquivo.mob [max_instrucoes] [entrada] [atraso_em_instrucoes]
```

Exemplo de entrada após 20.000 instruções:

```sh
./sim_batch so.mob 2000000 X 20000
```

O programa termina com código diferente de zero se o arquivo não puder ser
carregado ou se o limite de instruções for atingido antes de a máquina parar.

## Configurar o escalonador

As macros `CONFIG_ESCALONADOR` e `CONFIG_QUANTUM`, em `so.h`, definem a
configuração padrão. As opções válidas são:

| Macro            | Comportamento                                                     |
| ---------------- | ----------------------------------------------------------------- |
| `ESC_SIMPLES`    | Cooperativo; não preempta por quantum.                            |
| `ESC_CIRCULAR`   | Round-Robin com fila FIFO de processos prontos.                   |
| `ESC_PRIORIDADE` | Prioridade dinâmica; o menor valor numérico é escolhido primeiro. |

O quantum é dado em tiques do relógio, com cada tique correspondendo a 1.000
instruções. O modo simples ignora o quantum para fins de preempção.

Após alterar as macros, recompile:

```sh
make clean
make
```

## Gerar a comparação

O alvo `report` recompila e executa estas sete combinações: escalonador simples
e Round-Robin/prioridade dinâmica com quantums 2, 4 e 8.

```sh
make report
```

O script restaura `so.h` ao conteúdo original mesmo se um cenário falhar,
recompila a configuração padrão e grava os resultados em `RELATORIO.md`. O
comando retorna erro se alguma execução não produzir as métricas esperadas.

## Atualizações dos testes

Após a apresentação dia 11/12, mudei as configurações dos testes para serem mais robustos, testarem mais funcionamentos e terem comparações com resultados diferentes. O que está sendo testado em programas.c é:

- proc_init coordena os testes e cria os processos.
- proc_computacao_a calcula a soma de 0 a 50 e verifica se dá 1275.
- proc_computacao_b calcula 7! e verifica se dá 5040.
- proc_io lê um caractere com SO_LE e verifica se recebeu X.
- proc_pai cria o processo neto e espera que ele termine.
- proc_neto imprime uma mensagem e termina; testa criação e espera entre processos.
- proc_vitima é criado para o init testar SO_MATA_PROC matando outro processo antes que ele termine normalmente.

## Limitações do modelo

- O console tem buffer finito; caracteres enviados além da capacidade do
  simulador/BIOS podem ser descartados.
- A BIOS trata a E/S de disco de forma síncrona. O exemplo atual exercita o
  console, não o disco.
- As exceções de CPU são tratadas pela BIOS e interrompem a simulação; o kernel
  não recupera individualmente um processo com falha.
- O sistema é didático: não implementa proteção completa de memória nem
  isolamento entre processos.
