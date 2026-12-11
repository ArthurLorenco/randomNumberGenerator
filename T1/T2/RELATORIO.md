# Relatório de desempenho — SO Mancha (T2)

Resultados gerados por execuções reais do simulador batch. Uma execução é considerada concluída somente quando o kernel emite as métricas esperadas e o simulador termina sem erro.

- Data: 11/12/2026 16:08:53
- Limite por execução: 15.000.000 instruções
- Entrada de console: `X`

## Comparação

| Configuração | Escalonador | Quantum | Tiques | Preempções | Syscalls | Status |
|---|---|---:|---:|---:|---:|---|
| Escalonador simples (quantum 4) | `ESC_SIMPLES` | — | 377 | 0 | 865 | OK |
| Round-Robin (quantum 2) | `ESC_CIRCULAR` | 2 | 1.113 | 554 | 865 | OK |
| Round-Robin (quantum 4) | `ESC_CIRCULAR` | 4 | 562 | 138 | 865 | OK |
| Round-Robin (quantum 8) | `ESC_CIRCULAR` | 8 | 456 | 54 | 865 | OK |
| Prioridade dinâmica (quantum 2) | `ESC_PRIORIDADE` | 2 | 3.917 | 1.956 | 865 | OK |
| Prioridade dinâmica (quantum 4) | `ESC_PRIORIDADE` | 4 | 810 | 199 | 865 | OK |
| Prioridade dinâmica (quantum 8) | `ESC_PRIORIDADE` | 8 | 510 | 61 | 865 | OK |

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
  Total proc criados: 4
  Tempo total exec:   377 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   0
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      377
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     377 |      0 |    4/      0 |   3/    240 |   4/    137 |       0
  2 |     194 |      0 |    1/     39 |   0/      0 |   1/    155 |       0
  3 |     266 |      0 |    1/    194 |   0/      0 |   1/     72 |       0
  4 |     280 |      0 |    1/    267 |   0/      0 |   1/     13 |       0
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
  Total proc criados: 4
  Tempo total exec:   1113 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   554
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      1113
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    1113 |    190 |  192/    217 |   1/    514 | 192/    382 |       0
  2 |     841 |    238 |  239/    364 |   0/      0 | 239/    477 |       0
  3 |     550 |    110 |  111/    329 |   0/      0 | 111/    221 |       0
  4 |     134 |     16 |   17/    101 |   0/      0 |  17/     33 |       0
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
  Total proc criados: 4
  Tempo total exec:   562 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   138
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      562
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     562 |     49 |   51/    113 |   1/    248 |  51/    201 |       0
  2 |     418 |     59 |   60/    181 |   0/      0 |  60/    237 |       0
  3 |     271 |     26 |   27/    164 |   0/      0 |  27/    107 |       0
  4 |      75 |      4 |    5/     58 |   0/      0 |   5/     17 |       0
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
  Total proc criados: 4
  Tempo total exec:   456 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   54
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      456
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     456 |     20 |   22/     94 |   1/    194 |  22/    168 |       0
  2 |     339 |     23 |   24/    151 |   0/      0 |  24/    188 |       0
  3 |     223 |     10 |   11/    137 |   0/      0 |  11/     86 |       0
  4 |      58 |      1 |    2/     44 |   0/      0 |   2/     14 |       0
========================================
```

### 5. Prioridade dinâmica (quantum 2)

- Resultado: **OK**
- Política: `ESC_PRIORIDADE`
- Quantum configurado: 2 tique(s)

```text
========================================
  RELATORIO DE EXECUCAO DO SO
========================================
Escalonador: PRIORIDADE DINAMICA
Quantum: 2 tiques (2000 inst)
----------------------------------------
METRICAS GERAIS DO SISTEMA:
  Total proc criados: 4
  Tempo total exec:   3917 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   1956
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      3917
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |    3917 |    914 |  916/    872 |   1/   1215 | 916/   1830 |       0
  2 |    2477 |    525 |  526/   1426 |   0/      0 | 526/   1051 |       0
  3 |    2116 |    417 |  418/   1281 |   0/      0 | 418/    835 |       0
  4 |     747 |    100 |  101/    546 |   0/      0 | 101/    201 |       0
========================================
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
  Total proc criados: 4
  Tempo total exec:   810 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   199
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      810
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     810 |     69 |   71/    210 |   1/    318 |  71/    282 |       0
  2 |     609 |     85 |   86/    266 |   0/      0 |  86/    343 |       0
  3 |     362 |     39 |   40/    203 |   0/      0 |  40/    159 |       0
  4 |      28 |      6 |    7/      2 |   0/      0 |   7/     26 |       0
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
  Total proc criados: 4
  Tempo total exec:   510 tiques de relogio
  Tempo ocioso:       0 tiques de relogio
  Total preempcoes:   61
----------------------------------------
INTERRUPCOES RECEBIDAS:
  [0]  Boot:         1
  [7]  Syscalls:     865
  [8]  Console:      1
  [10] Relogio:      510
----------------------------------------
METRICAS POR PROCESSO:
PID | Retorno | Preemp | Pronto(v/t) | Bloq(v/t) | Exec(v/t) | Resp.Med
----+---------+--------+-------------+-----------+-----------+---------
  1 |     510 |     22 |   24/    191 |   1/    134 |  24/    185 |       0
  2 |     378 |     26 |   27/    166 |   0/      0 |  27/    212 |       0
  3 |     198 |     12 |   13/    100 |   0/      0 |  13/     98 |       0
  4 |      21 |      1 |    2/      6 |   0/      0 |   2/     15 |       0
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
