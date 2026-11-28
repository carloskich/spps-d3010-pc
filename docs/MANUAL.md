# Manual do usuário — Fonte SPPS-D3010 no PC (v1.5)

## Sumário

1. [Segurança](#1-segurança)
2. [Instalação e conexão](#2-instalação-e-conexão)
3. [A barra de cima](#3-a-barra-de-cima)
4. [Fonte](#4-fonte)
5. [Registrador](#5-registrador)
6. [Configurações](#6-configurações)
7. [Carregador](#7-carregador)
8. [Descarga](#8-descarga)
9. [Bancada](#9-bancada)
10. [Sequência](#10-sequência)
11. [Curva I×V](#11-curva-iv)
12. [Relatórios](#12-relatórios)
13. [Simulador](#13-simulador)
14. [Solução de problemas](#14-solução-de-problemas)

---

## 1. Segurança

- A fonte **não absorve corrente**. Uma bateria ligada com a saída desligada é descarregada devagar
  pela própria fonte. Desconecte a bateria quando a carga terminar (no chumbo-ácido, deixe em
  flutuação).
- Carregue baterias de lítio sobre superfície que não pegue fogo e por perto. Se a bateria esquentar
  ou estufar, clique em **Parar**.
- Confira a polaridade: **vermelho no +**. O programa avisa se a bateria estiver invertida, mas o
  aviso depende da leitura; confira antes.
- As proteções do programa (sobretensão, sobrecorrente etc.) dependem do PC. Se o programa fechar,
  valem só os limites ajustados na própria fonte.
- Na descarga, o resistor esquenta. Use um de potência adequada (o programa diz quanto) e longe de
  coisas que derretem.

## 2. Instalação e conexão

1. Ligue a fonte ao PC pelo USB. No Windows ela aparece como **Silicon Labs CP210x (COMx)**.
   Se não aparecer, instale o driver CP210x da Silicon Labs.
2. Abra `programa/fonte_spps_d3010.html` no **Chrome** ou no **Edge**.
3. Clique em **Conectar** e escolha a porta.

O programa **não trava o painel** da fonte ao conectar: você continua usando os botões da fonte, e
o programa acompanha. Ele também **não reenvia ajustes** ao conectar.

**Pelo `Abrir programa da fonte.bat`** (precisa do Python): a página abre em
`http://localhost:8765`. Desse jeito o Chrome guarda a permissão de notificação. Deixe a janela
preta aberta enquanto usa o programa.

**Reconexão automática:** se o cabo USB cair, o programa tenta reabrir a mesma porta por 2 minutos.
Recarga, descarga e sequência esperam e continuam quando a conexão volta. A fonte continua como
estava: se a saída estava ligada, ela continua ligada.

## 3. A barra de cima

| Item | Função |
|---|---|
| Estado | Desconectado, Conectado (COMx), Simulador ou reconectando |
| Leituras | Quantas leituras por segundo (1, 2, 4, 8 ou máximo) e a taxa real |
| Sobre | Versão, autor e histórico de versões |
| ⚙ Configurações | Partida suave, proteções e avisos |
| Simulador | Usa uma fonte simulada (para conhecer o programa) |
| 🔓 LOCK | Trava o painel da fonte. Verde com o cadeado fechado = travado. Clique de novo para liberar. **O LOCK desliga a saída.** |
| Conectar | Conecta ou desconecta |

A trava feita **nos botões da fonte** não aparece no programa: a fonte não informa isso pelo USB.

## 4. Fonte

**Leituras:** tensão, corrente e potência em números grandes, com o modo **CV** (tensão constante)
ou **CC** (limitando a corrente) e um mini gráfico dos últimos 10 s. Abaixo da potência aparece a
resistência da carga.

**Contador:** mAh, Wh, tempo com a saída ligada e corrente média. **Zerar** recomeça.

**Visor grande:** tensão, corrente e potência em tela cheia, para ler de longe. Tem um botão para
ligar/desligar a saída e um **alerta** opcional: se a corrente passar do valor escolhido, a tela
pisca em vermelho e apita. Fecha com **Esc**.

**Botão da saída:** liga e desliga. Com partida suave ligada, mostra "com partida suave de X s"; durante
a subida, o mesmo botão cancela. Embaixo dele, um resumo das proteções ativas (clique para abrir as
Configurações).

**Ajuste:** botões giratórios de tensão e corrente.
- **Arraste** o botão com o mouse, ou pare o mouse em cima dele e gire a **rodinha**: cada clique
  anda um passo (o menor entre o "passo" escolhido e um tracinho do mostrador).
- **− / +**, **setas do teclado** ou **digite** o valor.
- A **escala** (5/15/30 V e 1/5/10 A) troca sozinha quando o valor passa do fim ou cabe numa menor.
- O valor vai para a fonte ao soltar o botão. "não enviado" indica que a fonte ainda não recebeu.

**Memórias M1 a M10:** clique em M para mandar os valores para a fonte (a saída não liga sozinha).
Atalho: **Alt+1** a **Alt+0**. Para gravar, clique em "gravar o ajuste atual numa memória" e depois
na memória. Os valores também podem ser digitados direto nos campos.

**Perfis por aparelho:** guardam tensão, corrente, partida suave e proteções com um nome (ex.:
"Notebook 19 V"). **Usar** aplica tudo e manda os valores para a fonte, sem ligar a saída.

## 5. Registrador

Mostra tensão e corrente (ou só uma, potência ou carga) ao longo do tempo.
- **Parado**, o gráfico mostra a última hora ao vivo. **Iniciar registro** grava tudo desde o
  começo, para exportar.
- **Janela** de 1 min (padrão), 5 min, 10 min, 1 hora ou tudo.
- **Barra de rolagem** embaixo do gráfico para voltar no tempo; **Shift + roda** do mouse também rola.
  Fora do "agora", o gráfico fica parado; **▶ Ao vivo** volta.
- **Zoom:** clique e arraste sobre um trecho para ampliar; **Ctrl + roda** amplia ou reduz no ponto
  do mouse; **duplo clique** volta a ver tudo.
- Passe o mouse sobre o gráfico para ver os valores daquele momento.
- **Exportar registro (CSV)** abre direto no Excel.
- **Juntar registro do DSO-152 (CSV):** a tensão medida pelo osciloscópio aparece em azul, alinhada
  pela hora, e entra também no CSV exportado.

## 6. Configurações

**Partida suave:** ao ligar a saída, sobe a tensão de 0 até o ajuste no tempo escolhido e desliga se
a corrente passar do limite na subida. Bom para ligar pela primeira vez um aparelho consertado.

**Proteções** (desligam a saída):
- tensão acima de X V; corrente acima de X A;
- corrente abaixo de X A por Y s (o aparelho parou de consumir);
- contador chegou a X min de saída ligada, X mAh ou X Wh;
- desligar a saída ao desconectar ou fechar a página.

**Avisos:** notificação do Windows, tela sempre acesa durante recarga, sequência e descarga, e sons
dos botões. Os sons de alerta e de fim de tarefa tocam sempre.

## 7. Carregador

1. Escolha o **tipo** (Li-ion, LiPo, LiFePO4, chumbo-ácido, NiMH, NiCd), o número de **células**, a
   **capacidade** (mAh ou Ah) e a **corrente** (em C ou manual). Os exemplos preenchem tudo.
2. Leia os **Avisos** e "O que a fonte vai fazer".
3. **Testar conexão** confere se a bateria está ligada, se há curto ou se está invertida, sem carregar.
4. **Iniciar recarga.**

As fases aparecem embaixo dos botões: teste de conexão, pré-carga (bateria muito descarregada),
carga em corrente constante, final em tensão constante, absorção/flutuação (chumbo) e fim.

- **Lítio:** quando a corrente cai, o programa desliga a saída por alguns segundos e confere a tensão
  em **repouso**. Se ainda não estiver cheia (garras ruins, cabos finos), continua a carga.
- **Chumbo-ácido:** absorção e flutuação; avisa se a bateria parecer **sulfatada**.
- **NiMH / NiCd:** carga por tempo a 0,1C.
- No fim, a saída é desligada. Desconecte a bateria.
- **Relatório / PDF** junto à curva da recarga.

## 8. Descarga

A fonte não absorve corrente, então a descarga usa um **resistor externo** ligado nos bornes,
junto com a bateria. O programa calcula a corrente por V ÷ R.

1. Escolha o tipo, células, capacidade nominal, o **valor do resistor** (meça com os cabos; o
   ohmímetro da Bancada serve) e a tensão de **corte**.
2. **Iniciar descarga:** o programa mede a tensão em repouso e pede para ligar o resistor.
3. No corte, ele avisa para **tirar o resistor**.

Mostra capacidade em mAh e Wh, tempo e **resistência interna** (pela queda de tensão ao ligar o
resistor). **Exportar CSV** e **Relatório / PDF**.

**Ciclo de capacidade:** carga (com o ajuste da aba Carregador) → descarga → recarga. No fim mostra a
capacidade real e a eficiência. Pode levar muitas horas.

## 9. Bancada

**Caça-curto:** para placa em curto na alimentação. Comece com 1 V e 1 A (abaixo do que liga os
chips), ligue nos pontos de alimentação, sem bateria ou fonte da placa. O tom fica mais agudo com mais
corrente. O componente em curto esquenta: ache com o dedo, álcool isopropílico ou câmera térmica.
Desliga sozinho depois do tempo escolhido.

**Ohmímetro e continuidade:** mede com no máximo 0,1 A, na tensão escolhida (1 V não liga diodos).
Funciona bem de ~0,5 Ω a ~1 kΩ. Mostra a **média** das leituras dos últimos ~20 s. Apita abaixo do
valor escolhido. Para descontar os cabos, encoste as pontas e clique em **Zerar cabos**. Nunca meça
em circuito ligado.

**Consumo do aparelho:** só observa (ligue o aparelho na aba Fonte). Mostra corrente média, pico,
mínimo, tempo, mAh, Wh, tempo acima de um limiar (ex.: acordado × dormindo) e a **autonomia**
estimada para uma bateria. A fonte faz até ~8 leituras por segundo; picos muito curtos não aparecem
inteiros.

## 10. Sequência

Uma lista de **passos** com tensão, corrente, tempo e **rampa** (sai do valor anterior e chega a este
ao longo do tempo do passo).
- **Repetir** N vezes (0 = sem parar) e o que fazer **no fim** (desligar ou deixar ligada).
- Durante a execução, as colunas **V medida** e **I medida** mostram os valores no fim de cada passo.
  **Pausar** congela o tempo.
- **Sequências guardadas**, **Exportar resultado (CSV)** e **Importar passos (CSV)**.
- **Gerar degraus:** cria passos de X a Y V.
- **Simular uma bateria:** cria passos em que a tensão desce como a de uma bateria descarregando
  (curvas prontas ou a última descarga gravada), para ver em que tensão o aparelho avisa bateria
  fraca ou desliga.

## 11. Curva I×V

Sobe a tensão em passos e mede a corrente em cada um. Para ao chegar a 90 % da corrente máxima.
- Exemplos prontos: **LED**, **Diodo**, **Zener**, **Lâmpada / motor**.
- **Resultado:** a tensão em que a corrente chega ao valor escolhido (ex.: Vf do LED a 20 mA).
- **Curvas medidas** ficam guardadas e podem ser comparadas no mesmo gráfico (marque ou desmarque).
- **Exportar CSV** e **Relatório / PDF**.

## 12. Relatórios

Os botões **Relatório / PDF** (recarga, descarga, curva I×V, sequência) abrem uma página com os
dados, o gráfico e o histórico. Imprima ou escolha **Salvar como PDF** na janela de impressão. Se
nada abrir, permita pop-ups para a página.

## 13. Simulador

Clique em **Simulador** para usar uma fonte simulada. Na faixa que aparece, escolha o que está
"ligado" nos bornes: nada, curto, resistores, baterias (vazia, meia carga, LiPo 5S, chumbo, sulfatada,
invertida), LED ou diodo, e a **velocidade** da bateria (×1, ×60, ×600). Serve para conhecer todas as
funções sem risco.

## 14. Solução de problemas

| Problema | O que fazer |
|---|---|
| A porta não aparece | Instale o driver CP210x; troque o cabo por um de dados; feche outros programas que usem a porta |
| A porta não abre | Feche o programa original da fonte e outras abas com o programa |
| A saída não liga com corrente baixa | Com limite abaixo de ~0,1 A a fonte pode não ligar a saída |
| Leituras diferentes do display | Sem LOCK o programa converte a leitura (±10 mV, ±3 mA); com corrente alta a tensão lida fica ~0,4 % acima |
| O botão LOCK não mostra a trava feita na fonte | Normal: a fonte não informa a trava feita nos botões dela |
| A notificação pergunta toda vez | Abra pelo `Abrir programa da fonte.bat` (localhost) |
| Sem som | Clique uma vez na página (o Chrome só libera o áudio depois de um clique) |
