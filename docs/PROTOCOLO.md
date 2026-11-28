# Protocolo USB da Kuaiqu SPPS-D3010

Levantado observando a comunicação do programa original com a fonte e confirmado com testes
diretos na porta serial (novembro de 2026). Serve para quem quiser fazer outro programa.

## Porta

- USB com conversor **Silicon Labs CP210x** (VID `10C4`, PID `EA60`), aparece como porta COM.
- **9600 baud, 8 bits, sem paridade, 1 stop** (8N1).
- A fonte responde em **30 a 60 ms**. Dá para fazer cerca de 10 leituras por segundo.

## Quadro

Sempre **13 bytes ASCII**, sem CR/LF:

```
<CC VVVVVV XXX>      (sem os espaços)
```

- `CC` = comando (2 caracteres).
- `VVVVVV` = valor com 6 dígitos, **× 1000** (tensão em V, corrente em A). Ex.: `005000` = 5,000.
- `XXX` = `000` no envio. Na resposta, o **último dígito** é o estado da trava: `1` = painel
  travado pelo PC, `0` = painel livre.
- A resposta devolve o código do comando com `1` na frente (`01` → `11`, `02` → `12`…).

## Comandos

| Envio | Resposta | Função |
|---|---|---|
| `<01VVVVVV000>` ex. `<01005000000>` | `<11OK000000x>` | ajusta a tensão (5,000 V) |
| `<03AAAAAA000>` ex. `<03000300000>` | `<13OK000000x>` | ajusta o limite de corrente (0,300 A) |
| `<02012200000>` | `<12VVVVVV00x>` | lê a tensão medida |
| `<04003300000>` | `<14AAAAAA00x>` ou `<C4AAAAAA00x>` | lê a corrente medida e o modo |
| `<07000000000>` | (sem resposta) | liga a saída |
| `<08000000000>` | (sem resposta) | desliga a saída |
| `<09100000000>` | `<19OK0000001>` | trava o painel (modo remoto) |
| `<09200000000>` | `<19OK0000000>` | libera o painel (modo local) |

Os dígitos `0122` e `0033` dos comandos de leitura são os que o programa original manda; a fonte
parece ignorá-los.

**Modo CV/CC:** o 1º caractere da resposta de corrente é `1` em **CV** (tensão constante) e `C`
em **CC** (limitando a corrente). Com a saída desligada também vem `C`.

## Com e sem trava do painel

- **Travar (`091`) desliga a saída.** O `07` em seguida religa com os ajustes que já estão no painel.
- **Liberar (`092`) mantém a saída** como estava.
- **Sem trava, a fonte aceita todos os comandos** (`01`, `03`, `07`, `08`) e o painel continua
  funcionando. Mas as leituras `02`/`04` vêm numa **escala com deslocamento**:

  ```
  V_real = (V_lida − 0,03754) ÷ 0,538348     (7 pontos de 1 a 30 V, erro de ±8 mV)
  I_real = (I_lida − 0,65366) ÷ 1,76503      (4 pontos de 0,1 a 1 A, erro de ±1,2 mA; conferida até 3 A)
  ```

  Perto de zero, a corrente convertida dá −5 a −7 mA; mostre 0 abaixo de ~10 mA.
- Com a trava feita pelo PC, as leituras vêm direto na escala real.

## O que a fonte não informa

- Os **ajustes** de tensão e corrente: só a medida. Em CV dá para deduzir a tensão ajustada; em CC,
  o limite de corrente.
- A **trava feita no painel** da fonte: as respostas não mudam em nada.
- As **memórias M1 a M4** do painel: a resposta não muda; só a medida muda, com a saída ligada.

## Outras observações

- Com limite de corrente abaixo de ~0,1 A, a saída pode não ligar.
- A fonte não absorve corrente. Com a saída desligada e uma bateria ligada, ela descarrega a
  bateria devagar (cerca de 4 mA).
- Com corrente alta a tensão lida fica um pouco acima do display (cerca de +0,4 % a 2 A).
