# Notas de versão

## v1.5 — 28/11/2026

- **Registrador:** zoom arrastando sobre o gráfico (Ctrl + roda amplia, duplo clique volta), janela
  de 1 min com barra de rolagem e botão **Ao vivo**, Shift + roda para rolar no tempo.
- **Relatórios** para imprimir ou salvar em PDF: recarga, descarga, curva I×V e sequência.
- **Reconexão automática** quando o cabo USB cai: tenta por 2 minutos, e a recarga, a descarga ou
  a sequência em andamento esperam e continuam.
- **Avisos de fim de tarefa** com notificação do Windows e opção de manter a tela acesa.
- **Aviso antes do desligamento automático** (falta de consumo, tempo ligado, mAh e Wh), com
  contagem regressiva e alarme sonoro no último minuto: dá para manter a saída ligada ou desligar na
  hora, e o motivo fica anotado no registrador.
- **Carregador:** percebe quando a bateria é desconectada durante a recarga, desliga a saída e
  avisa com alarme. A curva da recarga marca os eventos com triângulos vermelhos; passando o mouse,
  mostra a leitura e o evento.
- Versão do programa no topo da tela.
- Tela **Sobre** com o histórico de versões.

## v1.4 — Testes e automação

- **Sequência programada:** degraus e rampas, pausa, repetição, tensão e corrente medidas no fim de
  cada passo, biblioteca de sequências e importação/exportação CSV.
- **Simular uma bateria** descarregando (Li-ion, LiFePO4, chumbo-ácido, NiMH ou a última descarga
  gravada), para ver em que tensão um aparelho avisa bateria fraca.
- **Curva corrente × tensão** (LED, diodo, zener, lâmpada/motor), com várias curvas no mesmo gráfico.
- **Bancada:** caça-curto com tom proporcional à corrente, ohmímetro com continuidade, média das
  leituras e zero dos cabos, e medição de consumo com estimativa de autonomia.

## v1.3 — Controle da fonte

- **Memórias M1 a M10** e **perfis por aparelho** (tensão, corrente, partida suave e proteções).
- **Contador** de mAh, Wh, tempo com a saída ligada e corrente média.
- **Proteções pelo PC:** sobretensão, sobrecorrente, corrente baixa por um tempo, tempo ligado,
  mAh e Wh.
- **Partida suave**, que corta a saída se a corrente passar do limite durante a subida.
- **Visor grande** em tela cheia, com alerta de corrente.
- Escala automática dos botões de tensão e corrente e configurações reunidas em uma gaveta.

## v1.2 — Descarga

- **Descarga com resistor externo**, com corte por tensão, capacidade em mAh e Wh e resistência
  interna da bateria.
- **Ciclo de capacidade:** carga, descarga e recarga, com a capacidade real e a eficiência no fim.

## v1.1 — Carregador

- **Recarga** de Li-ion, LiPo, LiFePO4, chumbo-ácido, NiMH e NiCd, escolhendo células e capacidade.
- Teste de conexão, curto nos conectores, **bateria invertida** e aviso de bateria sulfatada.
- Aba própria com bateria animada, fases da carga e conferência da tensão em repouso antes de dar
  a carga como completa.

## v1.0 — Fonte e registrador

- Conexão pelo USB (Web Serial), ajuste de tensão e corrente, liga/desliga da saída e trava do
  painel opcional (o programa funciona com o painel livre).
- Leituras grandes com mini gráficos dos últimos 10 s.
- **Registrador** com exportação CSV e junção com o registro do DSO-152.
- **Simulador** para testar o programa sem a fonte.
