## 8. Resultados experimentais

Os dicionários foram construídos com 1 056 parágrafos de treino. Cada método foi aplicado separadamente aos mesmos 264 parágrafos de teste com o comando `bash scripts/simular_escrita.sh`.

Cada ocorrência abreviada contou como uma substituição. O script contou os caracteres com `wc -m`, incluindo os espaços, a pontuação e as quebras de linha. A percentagem de poupança foi calculada por `100 × (original − abreviado) / original`.

| Método | Ocorrências substituídas | Caracteres originais | Caracteres finais | Caracteres poupados | Poupança |
|---|---:|---:|---:|---:|---:|
| Contração | 9576 | 116882 | 91647 | 25235 | 21,59% |
| Truncagem | 3446 | 116882 | 109621 | 7261 | 6,21% |
| Método 3 | 4654 | 116882 | 100721 | 16161 | 13,83% |
