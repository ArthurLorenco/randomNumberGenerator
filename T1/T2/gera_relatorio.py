#!/usr/bin/env python3
"""Executa os cenarios de escalonamento e atualiza RELATORIO.md."""

from datetime import datetime
from pathlib import Path
import re
import subprocess
import sys


PASTA = Path(__file__).resolve().parent
ARQUIVO_CONFIG = PASTA / "so.h"
ARQUIVO_RELATORIO = PASTA / "RELATORIO.md"
LIMITE_INSTRUCOES = 15_000_000
ENTRADA = "X"
MARCADOR_RELATORIO = "RELATORIO DE EXECUCAO DO SO"

CONFIGURACOES = (
    ("Escalonador simples", "ESC_SIMPLES", 4),
    ("Round-Robin", "ESC_CIRCULAR", 2),
    ("Round-Robin", "ESC_CIRCULAR", 4),
    ("Round-Robin", "ESC_CIRCULAR", 8),
    ("Prioridade dinâmica", "ESC_PRIORIDADE", 2),
    ("Prioridade dinâmica", "ESC_PRIORIDADE", 4),
    ("Prioridade dinâmica", "ESC_PRIORIDADE", 8),
)


def executar(comando, *, verificar=True):
    """Executa um comando no diretório T2 e preserva stdout/stderr."""
    resultado = subprocess.run(
        comando,
        cwd=PASTA,
        text=True,
        encoding="utf-8",
        errors="replace",
        capture_output=True,
        check=False,
    )
    if verificar and resultado.returncode != 0:
        detalhes = resultado.stderr.strip() or resultado.stdout.strip()
        raise RuntimeError(
            f"Comando falhou ({resultado.returncode}): "
            f"{' '.join(comando)}\n{detalhes}"
        )
    return resultado


def configurar_cabecalho(original, escalonador, quantum):
    """Troca exatamente uma definição de cada macro de configuração."""
    texto, n_escalonador = re.subn(
        r"(?m)^(\s*#define\s+CONFIG_ESCALONADOR\s+)\w+",
        rf"\g<1>{escalonador}",
        original,
    )
    texto, n_quantum = re.subn(
        r"(?m)^(\s*#define\s+CONFIG_QUANTUM\s+)\w+",
        rf"\g<1>{quantum}",
        texto,
    )
    if n_escalonador != 1 or n_quantum != 1:
        raise ValueError(
            "so.h deve conter exatamente uma definição de cada macro "
            "de configuração."
        )
    return texto


def extrair_relatorio(saida):
    """Retorna o bloco delimitado impresso pelo kernel, se houver."""
    posicao = saida.find(MARCADOR_RELATORIO)
    if posicao < 0:
        return ""

    inicio = saida.rfind("========================================", 0, posicao)
    if inicio < 0:
        inicio = saida.rfind("\n", 0, posicao) + 1

    fim = saida.rfind(
        "\n========================================",
        posicao + len(MARCADOR_RELATORIO),
    )
    if fim < 0:
        return saida[inicio:].strip()
    return saida[inicio: fim + 41].strip()


def extrair_metrica(texto, padrao):
    correspondencia = re.search(padrao, texto, flags=re.IGNORECASE)
    return int(correspondencia.group(1)) if correspondencia else None


def executar_configuracao(original, nome, escalonador, quantum):
    titulo = f"{nome} (quantum {quantum})"
    try:
        ARQUIVO_CONFIG.write_text(
            configurar_cabecalho(original, escalonador, quantum),
            encoding="utf-8",
        )
        executar(["make", "clean"])
        executar(["make"])
        processo = executar(
            [
                "./sim_batch",
                "so.mob",
                str(LIMITE_INSTRUCOES),
                ENTRADA,
            ],
            verificar=False,
        )
        saida = processo.stdout
        relatorio = extrair_relatorio(saida)
        combinado = relatorio + "\n" + saida
        tempo = extrair_metrica(combinado, r"Tempo total exec:\s*(\d+)")
        preempcoes = extrair_metrica(combinado, r"Total preempcoes:\s*(\d+)")
        syscalls = extrair_metrica(combinado, r"Syscalls:\s*(\d+)")
        sucesso = (
            processo.returncode == 0
            and bool(relatorio)
            and tempo is not None
            and preempcoes is not None
            and syscalls is not None
        )
        erro = ""
        if processo.returncode != 0:
            erro = processo.stderr.strip()
            if not erro:
                erro = f"sim_batch terminou com codigo {processo.returncode}"
        return {
            "titulo": titulo,
            "escalonador": escalonador,
            "quantum": quantum,
            "tempo": tempo,
            "preempcoes": preempcoes,
            "syscalls": syscalls,
            "relatorio": relatorio or "Relatorio nao encontrado na saida.",
            "erro": erro,
            "sucesso": sucesso,
        }
    except (OSError, RuntimeError, ValueError) as erro:
        return {
            "titulo": titulo,
            "escalonador": escalonador,
            "quantum": quantum,
            "tempo": None,
            "preempcoes": None,
            "syscalls": None,
            "relatorio": "Execucao nao concluida.",
            "erro": str(erro),
            "sucesso": False,
        }


def exibir_numero(valor):
    return "—" if valor is None else f"{valor:,}".replace(",", ".")


def montar_relatorio(resultados):
    data = datetime.now().strftime("%d/%m/%Y %H:%M:%S")
    linhas = [
        "# Relatório de desempenho — SO Mancha (T2)",
        "",
        "Resultados gerados por execuções reais do simulador batch. "
        "Uma execução é considerada concluída somente quando o kernel "
        "emite as métricas esperadas e o simulador termina sem erro.",
        "",
        f"- Data: {data}",
        f"- Limite por execução: {exibir_numero(LIMITE_INSTRUCOES)} instruções",
        f"- Entrada de console: `{ENTRADA}`",
        "",
        "## Comparação",
        "",
        "| Configuração | Escalonador | Quantum | Tiques | Preempções | Syscalls | Status |",
        "|---|---|---:|---:|---:|---:|---|",
    ]

    for resultado in resultados:
        status = "OK" if resultado["sucesso"] else "Falhou"
        quantum = (
            "—"
            if resultado["escalonador"] == "ESC_SIMPLES"
            else str(resultado["quantum"])
        )
        linhas.append(
            f"| {resultado['titulo']} | `{resultado['escalonador']}` "
            f"| {quantum} | {exibir_numero(resultado['tempo'])} "
            f"| {exibir_numero(resultado['preempcoes'])} "
            f"| {exibir_numero(resultado['syscalls'])} | {status} |"
        )

    linhas.extend(["", "## Saídas das execuções", ""])
    for indice, resultado in enumerate(resultados, start=1):
        linhas.extend(
            [
                f"### {indice}. {resultado['titulo']}",
                "",
                f"- Resultado: **{'OK' if resultado['sucesso'] else 'Falhou'}**",
                f"- Política: `{resultado['escalonador']}`",
                f"- Quantum configurado: {resultado['quantum']} tique(s)",
                "",
            ]
        )
        if resultado["erro"]:
            linhas.extend(["Erro:", "", "```text", resultado["erro"], "```", ""])
        linhas.extend(["```text", resultado["relatorio"], "```", ""])

    linhas.extend(
        [
            "## Como interpretar",
            "",
            "- O tempo total e o tempo ocioso são medidos em tiques do relógio.",
            "- Preempções contam as trocas causadas pelo fim do quantum.",
            "- `ESC_SIMPLES` é cooperativo; o quantum não controla suas trocas.",
            "- `ESC_CIRCULAR` utiliza uma fila FIFO de processos prontos.",
            "- `ESC_PRIORIDADE` recalcula prioridades conforme o uso do quantum; "
            "valores numéricos menores são escolhidos primeiro.",
            "- Os números dependem da carga de teste e da configuração; "
            "o relatório não declara uma política universalmente superior.",
            "",
            "## Metodologia",
            "",
            "O script configura cada política, limpa e recompila o projeto, "
            "executa `sim_batch` com os mesmos parâmetros e extrai as métricas "
            "do texto produzido pelo kernel. Ao final, restaura o conteúdo "
            "original de `so.h` e recompila a configuração padrão.",
            "",
        ]
    )
    return "\n".join(linhas)


def main():
    if not ARQUIVO_CONFIG.is_file():
        print(f"Arquivo ausente: {ARQUIVO_CONFIG}", file=sys.stderr)
        return 1

    original = ARQUIVO_CONFIG.read_text(encoding="utf-8")
    resultados = []
    try:
        for nome, escalonador, quantum in CONFIGURACOES:
            print(f"[TESTE] {nome}, quantum {quantum}")
            resultado = executar_configuracao(
                original, nome, escalonador, quantum
            )
            resultados.append(resultado)
            status = "OK" if resultado["sucesso"] else "FALHOU"
            print(
                f"[{status}] tempo={exibir_numero(resultado['tempo'])}, "
                f"preempcoes={exibir_numero(resultado['preempcoes'])}"
            )
    finally:
        ARQUIVO_CONFIG.write_text(original, encoding="utf-8")
        executar(["make", "clean"])
        executar(["make"])

    ARQUIVO_RELATORIO.write_text(
        montar_relatorio(resultados),
        encoding="utf-8",
    )
    falhas = sum(not resultado["sucesso"] for resultado in resultados)
    print(f"Relatorio salvo em {ARQUIVO_RELATORIO}")
    print(f"Execucoes validas: {len(resultados) - falhas}/{len(resultados)}")
    return 0 if falhas == 0 else 2


if __name__ == "__main__":
    sys.exit(main())
