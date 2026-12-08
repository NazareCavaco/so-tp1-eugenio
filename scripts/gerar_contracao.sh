#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C.UTF-8
mkdir -p resultados

vogais='aeiouáàâãäéèêëíìîïóòôõöúùûüAEIOUÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜ'

grep -oE '[[:alpha:]]+' dados/treino.txt |
sort | uniq -c | sort -k1,1nr -k2,2 |
while read -r vezes palavra; do
    curta=${palavra//[$vogais]/}
    if [[ -n "$curta" && "$curta" != "$palavra" ]]; then
        printf '%s\t%s\n' "$curta" "$palavra"
    fi
done |
awk -F '\t' '!($1 in usada) { print; usada[$1] = 1 }' |
sort > resultados/abreviaturas_contracao.txt
