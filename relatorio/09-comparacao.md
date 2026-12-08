## 9. Comparação das abordagens

Os três métodos foram avaliados nos mesmos 264 parágrafos de teste, com um total de 116 882 caracteres.

| Método | Caracteres poupados | Poupança |
|---|---:|---:|
| Contração | 25 235 | 21,59% |
| Truncagem | 7 261 | 6,21% |
| Método 3 | 16 161 | 13,83% |

A contração obteve a maior poupança. No exemplo de «Portugal», reconheci mais facilmente `Prtgl` porque conserva as consoantes pela ordem original. Uma limitação é que palavras diferentes podem gerar a mesma abreviatura. Por exemplo, «se» e «são» dão `s`. O dicionário associou `s` a «se» por ser a palavra mais frequente no treino.

O método 3 reduziu «Portugal» a `P6l`, poupando cinco caracteres por ocorrência. Para interpretar a abreviatura, é preciso conhecer a regra de que o número indica quantas letras foram omitidas. Também podem ocorrer colisões. Por exemplo, «cereais», «cerejas» e «células» geram `c5s`, que no dicionário ficou associado a «células».

Para o sistema Eugénio, recomendaria a truncagem porque permite começar a escrever a palavra da forma habitual e usar o seu início como pista para a reconhecer. Por exemplo, `engenha` identifica «engenharia» e `engenhe` identifica «engenheiro». Quando várias palavras partilham um início longo, é preciso escrever mais letras para as distinguir. No caso de «Portugal», `Portuga` poupa apenas um carácter.
