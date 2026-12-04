# Manual do usuário — Fonte SPPS-D3010 no PC (v1.5)

Este manual explica cada parte do programa, com imagens da tela. As imagens foram tiradas do próprio
programa.

<p align="center"><img src="img/pagina_fonte.png" width="860" alt="Tela principal do programa"></p>

## Sumário

1. [Segurança](#1-segurança)
2. [Primeiros passos](#2-primeiros-passos)
3. [A barra de cima e as abas](#3-a-barra-de-cima-e-as-abas)
4. [Fonte: leituras e contador](#4-fonte-leituras-e-contador)
5. [Fonte: saída, ajuste e memórias](#5-fonte-saída-ajuste-e-memórias)
6. [Perfis por aparelho](#6-perfis-por-aparelho)
7. [Registrador](#7-registrador)
8. [Visor grande](#8-visor-grande)
9. [Configurações](#9-configurações)
10. [Carregador](#10-carregador)
11. [Descarga](#11-descarga)
12. [Bancada](#12-bancada)
13. [Sequência](#13-sequência)
14. [Curva I×V](#14-curva-iv)
15. [Relatórios](#15-relatórios)
16. [Simulador](#16-simulador)
17. [Solução de problemas](#17-solução-de-problemas)

---

## 1. Segurança

- **A fonte não absorve corrente.** Se uma bateria ficar ligada com a saída desligada, a própria
  fonte a descarrega devagar. Desconecte a bateria quando a carga terminar. No chumbo-ácido, pode
  deixar em flutuação.
- **Baterias de lítio:** carregue sobre uma superfície que não pegue fogo e fique por perto. Se a
  bateria esquentar ou estufar, clique em **Parar**.
- **Polaridade:** vermelho no +. O programa avisa se a bateria estiver invertida, mas o aviso
  depende da leitura; confira antes de ligar.
- **Proteções do programa:** sobretensão, sobrecorrente etc. dependem do PC. Se o programa fechar,
  valem só os limites ajustados na própria fonte.
- **Descarga:** o resistor esquenta. Use um de potência adequada (o programa diz quanto) e longe de
  coisas que derretem.

## 2. Primeiros passos

1. Ligue a fonte ao PC pelo USB. No Windows ela aparece como **Silicon Labs CP210x (COMx)**. Se não
   aparecer, instale o driver CP210x da Silicon Labs.
2. Abra `programa/fonte_spps_d3010.html` no **Chrome** ou no **Edge**. O Firefox não tem Web Serial.
3. Clique em **Conectar** e escolha a porta da fonte na janela do navegador.

O programa **não trava o painel** da fonte ao conectar: os botões da fonte continuam funcionando e o
programa acompanha o que acontece. Ele também **não reenvia ajustes** ao conectar.

**Pelo `Abrir programa da fonte.bat`** (precisa do Python): a página abre em
`http://localhost:8765`, e assim o Chrome guarda a permissão de notificação. Deixe a janela preta
aberta enquanto usa o programa.

**Reconexão automática:** se o cabo USB cair, o programa tenta reabrir a mesma porta por 2 minutos.
Recarga, descarga e sequência esperam e continuam quando a conexão volta. A fonte continua como
estava: se a saída estava ligada, ela continua ligada.

## 3. A barra de cima e as abas

<p align="center"><img src="img/manual/topo.png" width="760" alt="Barra de cima"></p>

| Item | Função |
|---|---|
| Estado | Desconectado, Conectado (COMx), Simulador ou reconectando |
| Leituras | Quantas leituras por segundo (1, 2, 4, 8 ou máximo); ao lado, a taxa real |
| Sobre | Versão, autor e histórico de versões |
| ⚙ Configurações | Partida suave, proteções e avisos (seção 9) |
| Simulador | Usa uma fonte simulada para conhecer o programa (seção 16) |
| 🔓 LOCK | Trava o painel da fonte. Verde com cadeado fechado = travado; clique de novo para liberar. **O LOCK desliga a saída.** |
| Conectar | Conecta ou desconecta |

A trava feita **nos botões da fonte** não aparece no programa: a fonte não informa isso pelo USB.

<p align="center"><img src="img/manual/abas.png" width="760" alt="Abas"></p>

As abas separam as funções: **Fonte** (uso normal), **Carregador**, **Descarga**, **Bancada**,
**Sequência** e **Curva I×V**. Quando uma tarefa está rodando, a aba dela mostra o andamento.

## 4. Fonte: leituras e contador

<p align="center"><img src="img/manual/leituras.png" width="860" alt="Leituras e contador"></p>

- **CV / CC:** em **CV** a fonte mantém a tensão; em **CC** ela está limitando a corrente.
- **Tensão, corrente e potência** em números grandes. Embaixo de cada uma: o ajuste, o limite e a
  resistência da carga (V ÷ I).
- **Mini gráficos:** os últimos 10 s, com o máximo e o mínimo do período.
- **Contador:** mAh, Wh, tempo com a saída ligada e corrente média. Ele só soma com a saída ligada.
  **Recomeça do zero sempre que a saída liga de novo**, pelo programa ou pelo painel; com a saída
  desligada, os valores ficam na tela para consulta.
  **Zerar** recomeça.
- **Visor grande:** abre as leituras em tela cheia (seção 8).

## 5. Fonte: saída, ajuste e memórias

<p align="center"><img src="img/manual/saida_ajuste.png" width="360" alt="Saída, ajuste e memórias"></p>

**Botão da saída:** liga e desliga a saída. Ligada, fica verde.
- Com a **partida suave** ativa, mostra "com partida suave de X s". Durante a subida, o mesmo botão
  cancela.
- Embaixo, o quadro tracejado resume as **proteções** ativas. Clique nele para abrir as
  Configurações.

**Ajuste** (abaixo do botão da saída): os botões giratórios de **tensão** e **corrente** funcionam como os de um aparelho.
- **Arraste** o botão com o mouse.
- **Rodinha do mouse:** pare o mouse em cima do botão e gire. Cada clique anda um tracinho do
  mostrador (por exemplo, 0,2 V na escala de 5 V). Para um valor mais fino, digite.
- **− / +**, **setas do teclado** ou **digite** o valor no campo.
- **Escala** (5 / 15 / 30 V e 1 / 5 / 10 A): troca sozinha quando o valor passa do fim do mostrador
  ou cabe numa escala menor. Também pode ser escolhida na lista "escala até".
- O valor vai para a fonte quando você solta o botão. "não enviado" indica que a fonte ainda não
  recebeu.

**Memórias M1 a M10:**
- Clique em **M1…M10** para mandar a tensão e a corrente daquela memória para a fonte. A saída não
  liga sozinha.
- Atalhos: **Alt+1** a **Alt+0**.
- Para gravar, clique em **gravar o ajuste atual numa memória** e depois na memória. Os valores também
  podem ser digitados direto nos campos.
- As memórias M1–M4 do painel da fonte são separadas destas; a fonte não as informa pelo USB.

## 6. Perfis por aparelho

<p align="center"><img src="img/manual/perfis.png" width="860" alt="Perfis por aparelho"></p>

Um perfil guarda, com um nome, a **tensão**, a **corrente**, a **partida suave** e as **proteções**.
Exemplos: "Notebook 19 V", "Rádio 13,8 V".
- **Salvar o ajuste atual:** digite o nome e clique. O perfil fica com o ajuste que está na tela.
- **Usar:** escolha na lista e clique. O programa aplica tudo e manda os valores para a fonte, sem
  ligar a saída.
- **Excluir** apaga o perfil escolhido.

## 7. Registrador

<p align="center"><img src="img/manual/registrador.png" width="860" alt="Registrador"></p>

O registrador mostra tensão e corrente ao longo do tempo.
- **Parado**, o gráfico mostra a última hora, ao vivo. **Iniciar registro** grava tudo desde o
  começo, para exportar depois.
- **O que mostrar:** tensão e corrente, só a tensão ou só a corrente.
- **Janela:** 1 min (padrão), 5 min, 10 min, 1 hora ou tudo.
- **Gravar:** toda leitura, 1 por segundo, 1 a cada 5 s ou 1 a cada 30 s (para registros longos).
- **Barra de rolagem**, embaixo do gráfico, para voltar no tempo. **Shift + roda** do mouse também
  rola. Fora do "agora", o gráfico fica parado; **▶ Ao vivo** volta.
- **Zoom:**
  - clique e arraste sobre um trecho para ampliar;
  - **Ctrl + roda** amplia ou reduz no ponto do mouse;
  - **duplo clique** volta a ver tudo.
- Passe o mouse sobre o gráfico para ver os valores daquele momento.
- **Triângulos vermelhos** no alto do gráfico marcam **eventos**: saída ligada ou desligada, ajuste
  enviado, proteção, LOCK, conexão, etapas de tarefas. Passe o mouse perto de um deles para ler o
  evento; eles também vão para o CSV.
- **Resumo:** valores atuais, mínimos e máximos, carga, energia, amostras e duração.
- **Exportar registro (CSV)** abre direto no Excel.
- **Juntar registro do DSO-152 (CSV):** a tensão medida pelo osciloscópio aparece em azul, alinhada
  pela hora, e entra também no CSV exportado.

## 8. Visor grande

<p align="center"><img src="img/visor_grande.png" width="860" alt="Visor grande"></p>

Tensão, corrente e potência em tela cheia, para ler de longe. Para abrir, clique em **Visor grande**
nas leituras.
- O botão de baixo liga e desliga a saída.
- **Alerta de corrente** (opcional): se a corrente passar do valor escolhido, a tela pisca em
  vermelho e apita.
- Fecha com **Esc**.

## 9. Configurações

<p align="center"><img src="img/configuracoes.png" width="860" alt="Configurações"></p>

Abra pelo botão **⚙ Configurações** no alto.

**Partida suave:** ao ligar a saída, a tensão sobe de 0 até o ajuste no tempo escolhido. Se a
corrente passar do limite durante a subida, a saída desliga. Bom para ligar pela primeira vez um
aparelho consertado.

**Proteções:** cada uma desliga a saída quando acontece. Marque as que quiser usar:
- tensão acima de X V;
- corrente acima de X A;
- corrente abaixo de X A por Y s (o aparelho parou de consumir). Veja o aviso abaixo;
- o contador chegou a X min de saída ligada, X mAh ou X Wh (contados desde a última vez que a
  saída ligou, ou desde o último "Manter ligada");
- desligar a saída ao desconectar ou fechar a página.

**Aviso antes do desligamento automático:** vale para as proteções "corrente abaixo de X A por Y s"
(falta de consumo) e para os limites do contador (tempo ligado, mAh e Wh). Quando faltar
**1 minuto** para o desligamento, aparece um aviso com contagem regressiva e um alarme
sonoro. Depois, bipes de lembrete aos 30 s, aos 10 s e em cada um dos últimos 5 s.
- **Manter ligada:** fecha o aviso. Na falta de consumo, o tempo sem consumo volta a contar do
  zero. Nos limites do contador, **o contador continua contando** e só o limite recomeça a partir
  daquele momento; o aviso volta no último minuto do novo período.
- **Desligar agora:** desliga a saída na hora.
- Se o aparelho voltar a consumir, o aviso de falta de consumo some sozinho.
- Nos limites de mAh e Wh, o tempo é estimado pela corrente (ou potência) do momento e se ajusta
  se ela mudar.
- No fim da contagem, a saída desliga e o motivo fica anotado no registrador.
- Se o tempo escolhido for menor que 1 minuto, o aviso aparece logo no começo, com a contagem do
  tempo inteiro.
- Use um limite de pelo menos ~10 mA: sem LOCK, a leitura perto de zero tem erro de alguns mA.

<p align="center"><img src="img/manual/aviso_consumo.png" width="460" alt="Aviso de desligamento por falta de consumo"></p>

**Avisos:**
- notificação do Windows ao fim das tarefas;
- tela sempre acesa durante recarga, sequência e descarga;
- sons dos botões.

Os sons de alerta e de fim de tarefa tocam sempre.

## 10. Carregador

<p align="center"><img src="img/carregador.png" width="860" alt="Carregador"></p>

1. Escolha o **tipo** (Li-ion, LiPo, LiFePO4, chumbo-ácido, NiMH, NiCd), o número de **células**, a
   **capacidade** (mAh ou Ah) e a **corrente** (em C ou manual). Os botões de exemplo preenchem tudo.
2. Leia os **Avisos** e "O que a fonte vai fazer".
3. **Testar conexão:** confere se a bateria está ligada, se há curto ou se ela está invertida, sem
   carregar.
4. **Iniciar recarga.**

A bateria animada mostra a porcentagem estimada. As **fases** aparecem embaixo dos botões:
1. teste de conexão;
2. pré-carga (bateria muito descarregada);
3. carga em corrente constante;
4. final em tensão constante;
5. absorção e flutuação (chumbo);
6. fim.

Por tipo de bateria:
- **Lítio:** quando a corrente cai, o programa desliga a saída por alguns segundos e confere a
  tensão em **repouso**. Se ainda não estiver cheia (garras ruins, cabos finos), continua a carga.
- **Chumbo-ácido:** absorção e flutuação. Avisa se a bateria parecer **sulfatada**.
- **NiMH / NiCd:** carga por tempo, a 0,1C.

Na **curva da recarga**, cada evento do histórico aparece como um triângulo vermelho no alto;
passando o mouse sobre o gráfico, aparecem a leitura e o evento daquele momento.

Se a bateria for **desconectada** durante a recarga (garra solta, cabo retirado), o programa percebe
a corrente sumindo de uma vez, desliga a saída e avisa com alarme.

No fim, a saída é desligada; desconecte a bateria. O botão **Relatório / PDF** fica junto à curva
da recarga.

## 11. Descarga

<p align="center"><img src="img/descarga.png" width="860" alt="Descarga"></p>

A fonte não absorve corrente, por isso a descarga usa um **resistor externo** ligado nos bornes,
junto com a bateria. O programa calcula a corrente por V ÷ R.

1. Escolha o tipo, as células e a capacidade nominal.
2. Informe o **valor do resistor**. Meça com os cabos; o ohmímetro da Bancada serve.
3. Escolha a tensão de **corte**.
4. **Iniciar descarga:** o programa mede a tensão em repouso e pede para ligar o resistor.
5. No corte, ele avisa para **tirar o resistor**.

O programa mostra a capacidade em mAh e Wh, o tempo e a **resistência interna**, calculada pela queda
de tensão ao ligar o resistor. **Exportar CSV** e **Relatório / PDF** guardam o resultado.

**Ciclo de capacidade:** carga (com o ajuste da aba Carregador) → descarga → recarga. No fim mostra
a capacidade real e a eficiência. Pode levar muitas horas.

## 12. Bancada

<p align="center"><img src="img/bancada.png" width="860" alt="Bancada"></p>

**Caça-curto:** para achar curto na alimentação de uma placa.
1. Comece com 1 V e 1 A, abaixo do que liga os chips.
2. Ligue nos pontos de alimentação, sem a bateria ou a fonte da placa.
3. O tom fica mais agudo com mais corrente.
4. O componente em curto esquenta: ache com o dedo, álcool isopropílico ou câmera térmica.

Desliga sozinho depois do tempo escolhido.

**Ohmímetro e continuidade:**
- Mede com no máximo 0,1 A, na tensão escolhida (1 V não liga diodos).
- Funciona bem de ~0,5 Ω a ~1 kΩ.
- Mostra a **média** das leituras dos últimos ~20 s.
- Apita abaixo do valor escolhido.
- **Zerar cabos:** encoste as pontas e clique, para descontar a resistência dos cabos.

Nunca meça em circuito ligado.

**Consumo do aparelho:**
- Só observa; ligue o aparelho na aba Fonte.
- Mostra corrente média, pico, mínimo, tempo, mAh e Wh.
- Mostra o tempo acima de um limiar (ex.: acordado × dormindo).
- Estima a **autonomia** com uma bateria.

A fonte faz até ~8 leituras por segundo; picos muito curtos não aparecem inteiros.

## 13. Sequência

<p align="center"><img src="img/sequencia.png" width="860" alt="Sequência"></p>

Uma lista de **passos**. Cada passo tem tensão, corrente e tempo. Com **rampa**, ele sai do valor
anterior e chega a este ao longo do tempo do passo.
- **Repetir** N vezes (0 = sem parar) e o que fazer **no fim** (desligar ou deixar ligada).
- Durante a execução, as colunas **V medida** e **I medida** mostram os valores no fim de cada passo.
  **Pausar** congela o tempo.
- **Sequências guardadas**, **Exportar resultado (CSV)** e **Importar passos (CSV)**.
- **Gerar degraus:** cria passos de X a Y V.
- **Simular uma bateria:** cria passos em que a tensão desce como a de uma bateria descarregando
  (curvas prontas ou a última descarga gravada). Serve para ver em que tensão o aparelho avisa
  bateria fraca ou desliga.

## 14. Curva I×V

<p align="center"><img src="img/curva_iv.png" width="860" alt="Curva I×V"></p>

O programa sobe a tensão em passos e mede a corrente em cada um. Para ao chegar a 90 % da corrente
máxima.
- Exemplos prontos: **LED**, **Diodo**, **Zener**, **Lâmpada / motor**.
- **Resultado:** a tensão em que a corrente chega ao valor escolhido (ex.: Vf do LED a 20 mA).
- **Curvas medidas** ficam guardadas e podem ser comparadas no mesmo gráfico; marque ou desmarque
  cada uma.
- **Exportar CSV** e **Relatório / PDF**.

## 15. Relatórios

Os botões **Relatório / PDF** (recarga, descarga, curva I×V e sequência) abrem uma página com os
dados, o gráfico e o histórico. Imprima, ou escolha **Salvar como PDF** na janela de impressão. Se
nada abrir, permita pop-ups para a página.

## 16. Simulador

<p align="center"><img src="img/manual/simulador.png" width="860" alt="Faixa do simulador"></p>

Clique em **Simulador**, no alto, para usar uma fonte simulada. Na faixa que aparece:
- **Ligado na saída:** escolha o que está "ligado" nos bornes: nada, curto, resistores, baterias
  (vazia, meia carga, LiPo 5S, chumbo, sulfatada, invertida), LED ou diodo.
- **Resistor de 4,7 Ω nos bornes:** simula o resistor da descarga.
- **Velocidade da bateria:** ×1, ×60 ou ×600, para ver uma carga inteira em poucos minutos.
- **Apertar Output no painel:** simula o botão da fonte.

Serve para conhecer todas as funções sem risco.

## 17. Solução de problemas

| Problema | O que fazer |
|---|---|
| A porta não aparece | Instale o driver CP210x; troque o cabo por um de dados; feche outros programas que usem a porta |
| A porta não abre | Feche o programa original da fonte e outras abas com o programa |
| A saída não liga com corrente baixa | Com limite abaixo de ~0,1 A a fonte pode não ligar a saída |
| Leituras diferentes do display | Sem LOCK o programa converte a leitura (±10 mV, ±3 mA); com corrente alta a tensão lida fica ~0,4 % acima |
| O botão LOCK não mostra a trava feita na fonte | Normal: a fonte não informa a trava feita nos botões dela |
| A notificação pergunta toda vez | Abra pelo `Abrir programa da fonte.bat` (localhost) |
| Sem som | Clique uma vez na página (o Chrome só libera o áudio depois de um clique) |
