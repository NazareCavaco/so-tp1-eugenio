## 3. Metodologia

Realizei o trabalho em Bash numa máquina virtual com Ubuntu. Dividi o corpus `dados/frasesPublico10000.txt` em 1 056 parágrafos de treino (80%) e 264 de teste (20%). Usei o treino para construir os três dicionários. Apliquei cada dicionário separadamente ao texto de teste original, para que os três métodos partissem dos mesmos 116 882 caracteres.

### Sequência de execução

A partir da pasta principal do projeto, usei os seguintes comandos.

~~~bash
bash scripts/dividir_dados.sh
bash scripts/gerar_contracao.sh
bash scripts/gerar_truncagem.sh
bash scripts/gerar_metodo3.sh
bash scripts/simular_escrita.sh
~~~

### Simulação da escrita

Cada dicionário guarda a abreviatura na primeira coluna e a palavra original na segunda. O simulador lê cada par e associa a palavra à sua abreviatura. Ao percorrer o texto de teste, procura cada palavra inteira e, quando encontra uma correspondência, escreve a abreviatura. Para as palavras sem entrada, escreve a forma original. Copia também os espaços, a pontuação e as quebras de linha.

Cada ocorrência abreviada conta como uma substituição. Por exemplo, no método 3, as 17 ocorrências de «Portugal» passaram a `P6l`. Cada substituição poupou cinco caracteres, num total de 85. O script mede os comprimentos com `wc -m` e guarda as métricas em `resultados/simulacao.tsv`. A tabela da secção 8 foi gerada a partir desse ficheiro.

### Código de `scripts/simular_escrita.sh`

~~~bash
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

~~~
