## 4. Implementação da divisão entre treino e teste

O script `scripts/dividir_dados.sh` lê o ficheiro `dados/frasesPublico10000.txt` pela ordem original. Cada parágrafo é um bloco de linhas com texto, separado do seguinte por uma ou mais linhas em branco. A variável `dentro` indica se o script já está a ler um parágrafo. O contador `numero` aumenta apenas quando começa um novo parágrafo.

O operador `%` calcula o resto da divisão. Quando `numero % 5 == 0`, o parágrafo segue para `dados/teste.txt`. Por exemplo, dos primeiros dez parágrafos, o 5.º e o 10.º vão para teste e os outros oito vão para `dados/treino.txt`. Todas as linhas de um parágrafo ficam no mesmo conjunto.

Esta regra permite reproduzir a divisão com o mesmo corpus pela mesma ordem. Usei 80% dos parágrafos para construir os dicionários e reservei 20% para avaliar a poupança de caracteres.

| Ficheiro | Parágrafos |
|---|---:|
| `dados/frasesPublico10000.txt` | 1320 |
| `dados/treino.txt` | 1056 |
| `dados/teste.txt` | 264 |

### Código de `scripts/dividir_dados.sh`

~~~bash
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

~~~
