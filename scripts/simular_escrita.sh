#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C.UTF-8

teste=dados/teste.txt
original=$(wc -m < "$teste")
tmp=$(mktemp -d resultados/.simulacao.XXXXXX)
trap 'rm -rf -- "$tmp"' EXIT

# Guarda pela ordem original as palavras e tudo o que as separa.
grep -zoE '[[:alpha:]]+|[^[:alpha:]]+' "$teste" > "$tmp/partes" || [[ $? -eq 1 ]]

printf 'metodo\tsubstituidas\toriginal\tabreviado\tpoupados\tpoupanca_pct\n' > "$tmp/resumo.tsv"

for metodo in contracao truncagem metodo3; do
    # Lê cada par e permite procurar a abreviatura pela palavra original.
    declare -A codigo=()
    while IFS=$'\t' read -r curta palavra; do
        codigo["$palavra"]=$curta
    done < "resultados/abreviaturas_$metodo.txt"

    substituidas=0
    while IFS= read -r -d '' parte; do
        escrita=${codigo["$parte"]:-$parte}
        if [[ "$escrita" != "$parte" ]]; then
            ((substituidas += 1))
        fi
        printf '%s' "$escrita"
    done < "$tmp/partes" > "$tmp/texto.txt"

    abreviado=$(wc -m < "$tmp/texto.txt")
    poupados=$((original - abreviado))
    pct=$(awk -v p="$poupados" -v n="$original" 'BEGIN {printf "%.2f", (n ? 100*p/n : 0)}')
    printf '%s\t%d\t%d\t%d\t%d\t%s\n' "$metodo" "$substituidas" "$original" "$abreviado" "$poupados" "$pct" >> "$tmp/resumo.tsv"
done

mv "$tmp/resumo.tsv" resultados/simulacao.tsv
cat resultados/simulacao.tsv
