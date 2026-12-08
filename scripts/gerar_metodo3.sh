#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C.UTF-8
mkdir -p resultados

temporario=$(mktemp resultados/.metodo3.XXXXXX)
trap 'rm -f "$temporario"' EXIT

grep -oE '[[:alpha:]]+' dados/treino.txt |
sort | uniq -c | sort -k1,1nr -k2,2 |
while read -r vezes palavra; do
    tamanho=${#palavra}
    if (( tamanho >= 4 )); then
        omitidas=$((tamanho - 2))
        printf '%s%d%s\t%s\n' "${palavra:0:1}" "$omitidas" "${palavra: -1}" "$palavra"
    fi
done |
awk -F '\t' '!($1 in usada) { print; usada[$1] = 1 }' |
sort > "$temporario"

mv "$temporario" resultados/abreviaturas_metodo3.txt
