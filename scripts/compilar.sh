#!/usr/bin/env bash
# Compila a partir de qualquer diretório; mantém os auxiliares em build/.
set -euo pipefail

raiz="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$raiz"

for ferramenta in pdflatex bibtex makeglossaries makeindex perl; do
    if ! command -v "$ferramenta" >/dev/null 2>&1; then
        printf 'Ferramenta ausente: %s. Consulte os pré-requisitos em readme.md.\n' "$ferramenta" >&2
        exit 1
    fi
done

saida="$raiz/build"
mkdir -p "$saida"
# \include escreve arquivos .aux nos mesmos subdiretórios do documento.
while IFS= read -r -d '' arquivo; do
    mkdir -p "$saida/$(dirname -- "$arquivo")"
done < <(find PreTexto PosTexto capitulos -type f -name '*.tex' -print0)

executar() {
    local etapa="$1"
    shift
    printf '%s\n' "$etapa"
    if ! "$@" > "$saida/$etapa.log" 2>&1; then
        printf 'Falha em %s. Veja %s\n' "$etapa" "$saida/$etapa.log" >&2
        tail -n 30 "$saida/$etapa.log" >&2
        exit 1
    fi
}

latex() {
    executar "$1" pdflatex -synctex=1 -interaction=nonstopmode \
        -halt-on-error -file-line-error -output-directory="$saida" main.tex
}

latex 01-pdflatex
(
    cd "$saida"
    export BIBINPUTS="$raiz:${BIBINPUTS:-}"
    executar 02-bibtex bibtex main
    executar 03-makeglossaries makeglossaries main
)
latex 04-pdflatex
latex 05-pdflatex

# Permite estabilizar sumário e referências quando duas passagens não bastam.
for passagem in 6 7 8; do
    if ! grep -Eq 'Rerun to get|Rerun to get outlines|Label\(s\) may have changed' "$saida/main.log"; then
        break
    fi
    latex "0$passagem-pdflatex"
done

if grep -Eq 'There were undefined references|Citation .* undefined|Reference .* undefined|Rerun to get|Label\(s\) may have changed' "$saida/main.log"; then
    printf 'O PDF foi gerado, mas há referências indefinidas ou pendentes. Confira build/main.log.\n' >&2
    exit 1
fi
if [[ ! -s "$saida/main.pdf" ]]; then
    printf 'A compilação não produziu build/main.pdf.\n' >&2
    exit 1
fi
printf '\nPDF gerado: %s/main.pdf\n' "$saida"
printf 'Confira a aparência das páginas e os avisos de layout em build/main.log.\n'
