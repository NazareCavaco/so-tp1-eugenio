#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."

awk '
{ sub(/\r$/, "") }

/^[[:space:]]*$/ {
    if (dentro) print "" > destino
    dentro = 0
    next
}

!dentro {
    numero++
    if (numero % 5 == 0)
        destino = "dados/teste.txt"
    else
        destino = "dados/treino.txt"
    dentro = 1
}

{ print $0 > destino }

END {
    if (dentro) print "" > destino
}
' dados/frasesPublico10000.txt
