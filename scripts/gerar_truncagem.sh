#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
export LC_ALL=C.UTF-8
mkdir -p resultados

vocabulario=$(grep -oE '[[:alpha:]]+' dados/treino.txt | sort -u)
declare -A usos=()

# Conta todos os prefixos de cada palavra distinta.
while IFS= read -r palavra; do
    for ((n=1; n<=${#palavra}; n++)); do
        prefixo=${palavra:0:n}
        usos[$prefixo]=$(( ${usos[$prefixo]:-0} + 1 ))
    done
done <<< "$vocabulario"

temporario=$(mktemp resultados/.truncagem.XXXXXX)
trap 'rm -f "$temporario"' EXIT

# Guarda o primeiro prefixo único que seja mais curto do que a palavra.
while IFS= read -r palavra; do
    for ((n=1; n<${#palavra}; n++)); do
        prefixo=${palavra:0:n}
        if [[ ${usos[$prefixo]} -eq 1 ]]; then
            printf '%s\t%s\n' "$prefixo" "$palavra"
            break
        fi
    done
done <<< "$vocabulario" > "$temporario"

mv "$temporario" resultados/abreviaturas_truncagem.txt
