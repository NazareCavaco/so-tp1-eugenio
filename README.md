# Eugénio — Geração e avaliação de abreviaturas em Bash

Trabalho Prático 1 de Sistemas Operativos  
Nazaré Cavaco · n.º 25251  
Licenciatura em Engenharia Informática · Universidade Politécnica de Beja

## Objetivo

Comparar três formas de abreviar palavras em português e medir quantos caracteres cada uma permite poupar na escrita de um texto. O projeto usa scripts Bash para construir os dicionários e simular a escrita com abreviaturas para o sistema Eugénio.

## Métodos

- **Contração** — remove as vogais. Por exemplo, `Portugal` passa a `Prtgl`.
- **Truncagem** — conserva o prefixo mais curto que identifica a palavra no vocabulário de treino. No dicionário gerado, `Portugal` passa a `Portuga`.
- **Contagem das letras intermédias** — mantém a primeira e a última letra e indica quantas foram omitidas entre elas. Por exemplo, `Portugal` passa a `P6l`.

## Como executar

Em Ubuntu, abre um terminal na pasta do projeto. Cria a pasta `dados/` e coloca nela o ficheiro `frasesPublico10000.txt` fornecido com o trabalho. Depois, executa os cinco scripts por esta ordem:

```bash
bash scripts/dividir_dados.sh
bash scripts/gerar_contracao.sh
bash scripts/gerar_truncagem.sh
bash scripts/gerar_metodo3.sh
bash scripts/simular_escrita.sh
```

O primeiro script reserva um em cada cinco parágrafos para teste. Dos 1 320 parágrafos, 1 056 servem para construir os dicionários e 264 para avaliar os três métodos no mesmo texto.

Os três scripts seguintes guardam os dicionários na pasta `resultados/`. Cada linha contém a abreviatura e a palavra original, separadas por uma tabulação. O último script simula a escrita e grava a comparação em `resultados/simulacao.tsv`.

## Resultados

O texto de teste tinha **116 882 caracteres**. A percentagem de poupança foi calculada em relação ao comprimento do texto original.

| Método | Caracteres poupados | Poupança |
|---|---:|---:|
| Contração | 25 235 | 21,59% |
| Contagem das letras intermédias | 16 161 | 13,83% |
| Truncagem | 7 261 | 6,21% |

A contração obteve a maior poupança de caracteres neste texto. Para avaliar qual dos métodos permite escrever mais depressa no Eugénio, seria necessário medir o tempo de escrita e as correções com utilizadores.

## Referência

[Eugénio — O génio das palavras](https://labsi2.ipbeja.pt/eugenio/index.php)
