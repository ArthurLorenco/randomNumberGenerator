# Relatório de desempenho — SO Mancha (T2)

Resultados gerados por execuções reais do simulador batch. Uma execução é considerada concluída somente quando o kernel emite as métricas esperadas e o simulador termina sem erro.

- Data: 14/12/2026 11:54:37
- Limite por execução: 15.000.000 instruções
- Entrada de console: `X`

## Comparação

| Configuração | Escalonador | Quantum | Tiques | Preempções | Syscalls | Status |
|---|---|---:|---:|---:|---:|---|
| Escalonador simples (quantum 4) | `ESC_SIMPLES` | — | 1.735 | 0 | 1.418 | OK |
| Round-Robin (quantum 2) | `ESC_CIRCULAR` | 2 | 5.199 | 2.595 | 1.400 | OK |
| Round-Robin (quantum 4) | `ESC_CIRCULAR` | 4 | 2.623 | 652 | 1.396 | OK |
| Round-Robin (quantum 8) | `ESC_CIRCULAR` | 8 | 2.103 | 258 | 1.396 | OK |
| Prioridade dinâmica (quantum 2) | `ESC_PRIORIDADE` | 2 | — | — | — | Falhou |
| Prioridade dinâmica (quantum 4) | `ESC_PRIORIDADE` | 4 | 3.815 | 948 | 1.420 | OK |
| Prioridade dinâmica (quantum 8) | `ESC_PRIORIDADE` | 8 | 2.382 | 293 | 1.349 | OK |

## Saídas das execuções

### 1. Escalonador simples (quantum 4)

- Resultado: **OK**
- Política: `ESC_SIMPLES`
- Quantum configurado: 4 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: SIMPLES (Cooperativo)
Quantum: 4 tiques (4000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   1735 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     1418
  [8]  Console:      1
  [10] Relogio:      1735
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    1735 |      0 |    5/      0 |   4/   1503 |   5/    232 |       0
  7 |       2 |      0 |    1/      2 |   0/      0 |   0/      0 |       0
  6 |      37 |      0 |    1/      8 |   0/      0 |   1/     29 |       0
  4 |    1491 |      0 |    1/   1472 |   0/      0 |   1/     19 |       0
========================================
```

### 2. Round-Robin (quantum 2)

- Resultado: **OK**
- Política: `ESC_CIRCULAR`
- Quantum configurado: 2 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 2 tiques (2000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   5199 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   2595
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     1400
  [8]  Console:      1
  [10] Relogio:      5199
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    5199 |    318 |  321/    238 |   2/   4322 | 321/    639 |       0
  7 |       4 |      1 |    2/      2 |   0/      0 |   1/      2 |       0
  6 |     111 |     46 |   47/     18 |   0/      0 |  47/     93 |       0
  4 |     187 |     25 |   26/    136 |   0/      0 |  26/     51 |       0
========================================
```

### 3. Round-Robin (quantum 4)

- Resultado: **OK**
- Política: `ESC_CIRCULAR`
- Quantum configurado: 4 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 4 tiques (4000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   2623 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   652
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     1396
  [8]  Console:      1
  [10] Relogio:      2623
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    2623 |     83 |   86/    124 |   2/   2163 |  86/    336 |       0
  7 |       1 |      0 |    1/      1 |   0/      0 |   0/      0 |       0
  6 |      56 |     11 |   12/     11 |   0/      0 |  12/     45 |       0
  4 |      98 |      6 |    7/     72 |   0/      0 |   7/     26 |       0
========================================
```

### 4. Round-Robin (quantum 8)

- Resultado: **OK**
- Política: `ESC_CIRCULAR`
- Quantum configurado: 8 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: CIRCULAR (Round-Robin)
Quantum: 8 tiques (8000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   2103 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   258
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     1396
  [8]  Console:      1
  [10] Relogio:      2103
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    2103 |     32 |   35/     88 |   2/   1744 |  35/    271 |       0
  7 |       2 |      0 |    1/      2 |   0/      0 |   0/      0 |       0
  6 |      45 |      4 |    5/      9 |   0/      0 |   5/     36 |       0
  4 |      81 |      2 |    3/     60 |   0/      0 |   3/     21 |       0
========================================
```

### 5. Prioridade dinâmica (quantum 2)

- Resultado: **Falhou**
- Política: `ESC_PRIORIDADE`
- Quantum configurado: 2 tique(s)

Erro:

```text
[passos:15000000 parado:0 ip:15D2 evt:relogio]
erro: simulacao excedeu o limite de 15000000 passos
```

```text
Relatorio nao encontrado na saida.
```

### 6. Prioridade dinâmica (quantum 4)

- Resultado: **OK**
- Política: `ESC_PRIORIDADE`
- Quantum configurado: 4 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 4 tiques (4000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   3815 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   948
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     1420
  [8]  Console:      1
  [10] Relogio:      3815
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    3815 |    117 |  120/    345 |   2/   2994 | 120/    476 |       0
  7 |      39 |      9 |   10/      3 |   0/      0 |   9/     36 |       0
  6 |      80 |     13 |   14/     25 |   0/      0 |  14/     55 |       0
  4 |      37 |      8 |    9/      2 |   0/      0 |   9/     35 |       0
========================================
```

### 7. Prioridade dinâmica (quantum 8)

- Resultado: **OK**
- Política: `ESC_PRIORIDADE`
- Quantum configurado: 8 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 8 tiques (8000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 7
  Tempo total exec:   2382 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   293
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     1349
  [8]  Console:      1
  [10] Relogio:      2382
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    2382 |     36 |   38/    270 |   1/   1814 |  38/    298 |       0
  7 |       2 |      0 |    1/      2 |   0/      0 |   0/      0 |       0
  6 |      47 |      4 |    5/     10 |   0/      0 |   5/     37 |       0
  4 |      26 |      2 |    3/      3 |   0/      0 |   3/     23 |       0
========================================
```

## Como interpretar

- O tempo total e o tempo ocioso são medidos em tiques do relógio.
- Preempções contam as trocas causadas pelo fim do quantum.
- `ESC_SIMPLES` é cooperativo; o quantum não controla suas trocas.
- `ESC_CIRCULAR` utiliza uma fila FIFO de processos prontos.
- `ESC_PRIORIDADE` recalcula prioridades conforme o uso do quantum; valores numéricos menores são escolhidos primeiro.
- Os números dependem da carga de teste e da configuração; o relatório não declara uma política universalmente superior.

## Metodologia

O script configura cada política, limpa e recompila o projeto, executa `sim_batch` com os mesmos parâmetros e extrai as métricas do texto produzido pelo kernel. Ao final, restaura o conteúdo original de `so.h` e recompila a configuração padrão.
