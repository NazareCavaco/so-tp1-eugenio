## 5. Implementação da contração

O script `scripts/gerar_contracao.sh` usa `grep -oE '[[:alpha:]]+'` para extrair uma palavra por linha de `dados/treino.txt`. O comando `sort` agrupa as palavras iguais e `uniq -c` conta as ocorrências. Uma segunda ordenação coloca primeiro as palavras mais frequentes. Em caso de empate, a ordem é determinada pela grafia da palavra.

A expressão `${palavra//[$vogais]/}` remove todas as vogais definidas no script, incluindo as maiúsculas e as acentuadas. O script guarda a forma obtida quando resta pelo menos uma letra e a palavra fica mais curta. Em «Portugal», a ordem das consoantes é preservada, o que me ajudou a reconhecer `Prtgl`.

Uma limitação é que várias palavras podem gerar a mesma abreviatura. Por exemplo, «se», «os» e «são» geram `s`. Como as palavras chegam por ordem decrescente de frequência, o `awk` resolve a colisão guardando a primeira. Neste caso, o dicionário associa `s` a «se».

O ficheiro `resultados/abreviaturas_contracao.txt` guarda a abreviatura na primeira coluna e a palavra original na segunda, separadas por uma tabulação.

| Abreviatura | Palavra original |
|---|---|
| `Prtgl` | Portugal |
| `s` | se |

O dicionário contém 9479 entradas.

### Código de `scripts/gerar_contracao.sh`

~~~bash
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

~~~
