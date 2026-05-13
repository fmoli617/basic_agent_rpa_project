"""Valida um arquivo Markdown contra as regras em .claude/rules/markdown.md."""

import re
import sys
from pathlib import Path


def lint(path: str) -> list[str]:
    """Executa todas as verificações e retorna lista de erros."""
    file = Path(path)
    if not file.exists() or file.suffix != ".md":
        return []

    lines = file.read_text(encoding="utf-8").splitlines()
    errors: list[str] = []

    def err(line_num: int, msg: str) -> None:
        errors.append(f"  Linha {line_num}: {msg}")

    h1_count = 0
    prev_heading_level = 0
    in_code_block = False

    # Detecta e pula frontmatter YAML (--- no início do arquivo)
    start = 0
    if lines and lines[0].strip() == "---":
        for j in range(1, len(lines)):
            if lines[j].strip() == "---":
                start = j + 1
                break

    for i, line in enumerate(lines, start=1):
        if i <= start:
            continue
        if line.startswith("```"):
            in_code_block = not in_code_block
            continue

        if in_code_block:
            continue

        # Trailing whitespace
        if line != line.rstrip():
            err(i, "espaço no final da linha")

        # Linha muito longa (ignora URLs)
        if len(line) > 120 and not re.search(r"https?://", line):
            err(i, f"linha com {len(line)} caracteres (máximo 120)")

        # Setext headings
        if re.match(r"^[=]{3,}$|^[-]{3,}$", line):
            err(i, "heading Setext detectado — use estilo ATX (#)")

        # Listas com * ou +
        if re.match(r"^(\s*)[\*\+] ", line):
            err(i, "lista não ordenada deve usar '-', não '*' ou '+'")

        # URL nua
        if re.search(r"(?<!\()(https?://\S+)(?!\))", line):
            err(i, "URL nua detectada — use [texto](url)")

        # HTML inline
        if re.search(r"<[a-zA-Z][^>]*>", line):
            err(i, "HTML inline detectado — evite salvo necessidade explícita")

        # Heading ATX
        heading_match = re.match(r"^(#{1,6})\s", line)
        if heading_match:
            level = len(heading_match.group(1))
            if level == 1:
                h1_count += 1
            if line.rstrip().endswith("."):
                err(i, "heading não deve terminar com ponto final")
            if prev_heading_level and level > prev_heading_level + 1:
                err(i, f"salto de nível de heading (H{prev_heading_level} → H{level})")
            prev_heading_level = level

    # H1 único
    if h1_count == 0:
        errors.append("  Arquivo sem H1 — todo arquivo deve começar com um título '#'")
    elif h1_count > 1:
        errors.append(f"  {h1_count} H1 encontrados — apenas um é permitido por arquivo")

    # Última linha em branco
    raw = file.read_text(encoding="utf-8")
    if not raw.endswith("\n"):
        errors.append("  Arquivo não termina com linha em branco")
    elif raw.endswith("\n\n"):
        errors.append("  Arquivo termina com mais de uma linha em branco")

    return errors


def main() -> None:
    """Ponto de entrada do script."""
    if len(sys.argv) < 2:
        print("Uso: python lint_markdown.py <arquivo.md>")
        sys.exit(1)

    path = sys.argv[1]
    errors = lint(path)

    if errors:
        print(f"[markdown-lint] Problemas em {path}:")
        for e in errors:
            print(e)
        sys.exit(1)
    else:
        print(f"[markdown-lint] OK: {path}")


if __name__ == "__main__":
    main()