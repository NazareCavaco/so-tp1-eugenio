## 6. Implementação da truncagem

O script `scripts/gerar_truncagem.sh` extrai as palavras de `dados/treino.txt` e reúne cada palavra uma única vez. Na primeira passagem, conta na tabela `usos` quantas palavras distintas começam por cada prefixo. Assim, mesmo que «engenharia» apareça várias vezes no treino, contribui uma única vez para a contagem de cada um dos seus prefixos.

Na segunda passagem, o script testa os prefixos de cada palavra por ordem crescente de comprimento. Assim que encontra um prefixo mais curto do que a palavra e com contagem igual a 1, guarda o par abreviatura–palavra. O comando `break` termina a procura nessa palavra. Desta forma, cada abreviatura gerada é o prefixo mais curto que identifica a palavra no vocabulário de treino.

A truncagem conserva as letras iniciais pela ordem habitual, o que dá uma pista para reconhecer a palavra. A poupança depende de quantas letras são necessárias para a distinguir. Por exemplo, «engenharia» e «engenheiro» distinguem-se na sétima letra. Se todos os prefixos mais curtos forem partilhados, a palavra fica por extenso. É o caso de «engenho», que também é o início de «engenhos».

| Abreviatura | Palavra original |
|---|---|
| `Portuga` | Portugal |
| `engenha` | engenharia |
| `engenhe` | engenheiro |

O dicionário contém 7560 entradas.

### Código de `scripts/gerar_truncagem.sh`

~~~bash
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

~~~
