## 7. Implementação do método 3

O objetivo foi encurtar palavras compridas preservando a primeira e a última letra como pistas para o reconhecimento. A estratégia inspira-se em `i18n`, abreviatura de *internationalization* em que o número 18 representa as letras intermédias. [W3C, «Internationalization»](https://www.w3.org/mission/internationalization/).

O script `scripts/gerar_metodo3.sh` usa as palavras de `dados/treino.txt`. Para cada palavra com pelo menos quatro letras, calcula `tamanho - 2` e coloca esse número entre a primeira e a última letra. Por exemplo, «Portugal» tem oito letras e gera `P6l`. As seis letras intermédias são representadas por um único algarismo, o que poupa cinco caracteres.

Uma limitação é que palavras com o mesmo comprimento e as mesmas letras nas extremidades geram o mesmo código. Por exemplo, «células», «cereais» e «cerejas» geram `c5s`. Para resolver estas colisões, o script ordena as palavras por frequência decrescente no treino e desempata pela grafia. O `awk` guarda a primeira associação de cada código. Assim, `c5s` ficou associado a «células».

| Abreviatura | Palavra original |
|---|---|
| `P6l` | Portugal |
| `c5s` | células |

O dicionário contém 3178 entradas.

### Código de `scripts/gerar_metodo3.sh`

~~~bash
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

~~~
