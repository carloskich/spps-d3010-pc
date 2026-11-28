# Fonte SPPS-D3010 no PC

Programa novo para controlar a fonte de bancada **Kuaiqu SPPS-D3010** (30 V · 10 A) pelo USB,
em português, que abre direto no navegador sem instalar nada. Além de ajustar tensão e corrente,
ele vira carregador de baterias, medidor de capacidade, caça-curto, ohmímetro, gerador de
sequências e traçador de curvas.

Autor: **Carlos Santa Kich** · Licença: [MIT](LICENSE) · Versão atual: **v1.5**
([notas de versão](CHANGELOG.md)) · **[Manual do usuário](docs/MANUAL.md)**

> **Nada é alterado na fonte.** O programa só usa os comandos que a própria fonte já aceita pelo
> USB (os mesmos do programa original). Para voltar ao programa do fabricante, basta fechar este.

<p align="center"><img src="docs/img/pagina_fonte.png" width="860" alt="A tela principal do programa, com tensão, corrente, potência, registrador e ajuste"></p>

## Motivação

A SPPS-D3010 é uma boa fonte de bancada, mas o programa que acompanha é limitado, tem problemas com a vírgula decimal
e trava o painel da fonte assim que conecta. Este
projeto é um programa escrito do zero, com dois objetivos: usar a fonte no dia a dia de uma
bancada de manutenção (consertos, baterias, testes de placas) e registrar tudo o que ela mede,
como fizemos com o [osciloscópio DSO-152](https://github.com/carloskich/dso152-firmware), para
analisar os dois juntos.

## O que ele faz

**Fonte**
- Tensão e corrente em números grandes, com mini gráficos dos últimos 10 s, modo CV/CC e potência.
- Ajuste por **botões giratórios** (arrastar, rodinha do mouse, setas ou digitado), com escala
  automática e som de encoder.
- **Memórias M1 a M10** e **perfis por aparelho** (tensão, corrente, partida suave e proteções).
- **Contador** de mAh, Wh, tempo com a saída ligada e corrente média.
- **Proteções pelo PC**: desliga a saída por sobretensão, sobrecorrente, corrente baixa, tempo,
  mAh ou Wh. **Partida suave** que sobe a tensão aos poucos e corta se houver curto.
- **Visor grande** em tela cheia, para ler de longe, com alerta de corrente.
- **LOCK** opcional: o programa funciona com o painel da fonte livre.

**Registrador**
- Gráfico ao vivo da última hora, janela de 1 min com **barra de rolagem**, **zoom** arrastando
  sobre o gráfico, exportação **CSV** e junção com o registro do **DSO-152**.

**Carregador**
- Recarga de **Li-ion, LiPo, LiFePO4, chumbo-ácido, NiMH e NiCd**, escolhendo células e capacidade.
- Teste de conexão, curto nos conectores, **bateria invertida**, aviso de bateria sulfatada,
  fases da carga, conferência da tensão em repouso no fim e relatório.

**Descarga**
- Medição da **capacidade real** com um resistor externo (a fonte não absorve corrente), corte por
  tensão, **resistência interna** e **ciclo de capacidade** (carga → descarga → recarga).

**Bancada**
- **Caça-curto** com tom que sobe com a corrente, **ohmímetro** com continuidade e zero dos cabos,
  **consumo** de aparelho com estimativa de autonomia.

**Sequência e Curva I×V**
- **Sequência programada** com degraus, rampas, pausa, repetição, biblioteca e CSV, e
  **simulação de bateria** descarregando.
- **Curva corrente × tensão** de LED, diodo, zener e outros, com comparação de curvas.

**Geral**
- **Reconexão automática** se o cabo USB cair, sem parar a tarefa em andamento.
- Avisos de fim com som, **notificação do Windows** e tela sempre acesa.
- **Relatórios** para imprimir ou salvar em PDF.
- **Simulador** para conhecer o programa sem a fonte.

## Telas

Imagens tiradas do próprio programa, no modo simulador.

<table>
<tr>
<td><img src="docs/img/carregador.png" alt="Carregador"><br><sub>Carregador: Li-ion 1S terminando a carga em tensão constante</sub></td>
<td><img src="docs/img/descarga.png" alt="Descarga"><br><sub>Descarga com resistor: capacidade medida e resistência interna</sub></td>
</tr>
<tr>
<td><img src="docs/img/bancada.png" alt="Bancada"><br><sub>Bancada: caça-curto, ohmímetro e consumo</sub></td>
<td><img src="docs/img/sequencia.png" alt="Sequência"><br><sub>Sequência programada em andamento, com valores medidos por passo</sub></td>
</tr>
<tr>
<td><img src="docs/img/curva_iv.png" alt="Curva I×V"><br><sub>Curva I×V de um LED e de um diodo</sub></td>
<td><img src="docs/img/visor_grande.png" alt="Visor grande"><br><sub>Visor grande em tela cheia</sub></td>
</tr>
<tr>
<td><img src="docs/img/configuracoes.png" alt="Configurações"><br><sub>Configurações: partida suave, proteções e avisos</sub></td>
<td><img src="docs/img/sobre.png" alt="Sobre"><br><sub>Tela Sobre, com o histórico de versões</sub></td>
</tr>
</table>

## Como usar

1. Ligue a fonte ao PC pelo USB. No Windows ela aparece como **Silicon Labs CP210x (COMx)**;
   se não aparecer, instale o driver CP210x da Silicon Labs.
2. Baixe a pasta do programa (botão *Code → Download ZIP*, ou a página de *Releases*).
3. Abra **`programa/fonte_spps_d3010.html`** no **Chrome** ou no **Edge** (o Firefox não tem Web Serial).
4. Clique em **Conectar** e escolha a porta da fonte.

**Opcional:** com o Python instalado, abra pelo **`Abrir programa da fonte.bat`**. Ele serve a
página em `http://localhost:8765`, e assim o Chrome guarda a permissão de notificação (aberta
como arquivo, ele pergunta toda vez).

Para conhecer o programa sem a fonte, clique em **Simulador**.

> **Segurança:** a fonte não absorve corrente. Bateria ligada com a saída desligada é descarregada
> devagar pela própria fonte: desconecte a bateria quando a carga terminar. Na descarga, o
> resistor externo esquenta; use um de potência adequada, longe de coisas que derretem.

## Notas de desenvolvimento

- O protocolo foi levantado observando a comunicação do programa original com a fonte e depois
  confirmado com testes diretos na porta serial. Está descrito em [docs/PROTOCOLO.md](docs/PROTOCOLO.md).
- **Sem LOCK** a fonte aceita todos os comandos, mas devolve a medida numa escala com deslocamento.
  O programa converte com uma calibração feita em 7 pontos de tensão (1 a 30 V, erro de ±8 mV) e
  4 de corrente (0,1 a 1 A, erro de ±1,2 mA, conferida até 3 A).
- Com limite de corrente abaixo de ~0,1 A a saída pode não ligar; por isso o mínimo usado nos
  testes é 0,1 A.
- A trava feita no **painel** da fonte e as memórias **M1 a M4** do painel **não aparecem** na
  comunicação; o programa só conhece o LOCK que ele mesmo envia e os ajustes que ele mesmo manda.
- A fonte responde em 30 a 60 ms; o programa lê até ~8 vezes por segundo.
- Tudo fica num único arquivo HTML, sem dependências externas e sem internet. As configurações
  ficam guardadas no navegador.

## Protocolo USB (resumo)

9600 baud, 8N1. Quadros ASCII de 13 bytes `<CC VVVVVV XXX>`, valores × 1000.

| Envio | Resposta | Função |
|---|---|---|
| `<01VVVVVV000>` | `<11OK000000x>` | ajusta a tensão |
| `<03AAAAAA000>` | `<13OK000000x>` | ajusta o limite de corrente |
| `<02012200000>` | `<12VVVVVV00x>` | lê a tensão |
| `<04003300000>` | `<14AAAAAA00x>` ou `<C4…>` | lê a corrente; `1` = CV, `C` = CC |
| `<07000000000>` | — | liga a saída |
| `<08000000000>` | — | desliga a saída |
| `<09100000000>` / `<09200000000>` | `<19OK000000x>` | trava / libera o painel |

O último dígito das respostas (`x`) é `1` com o painel travado pelo PC e `0` com ele livre.
Detalhes e calibração em [docs/PROTOCOLO.md](docs/PROTOCOLO.md).

## Agradecimentos

Projeto desenvolvido com a ajuda do Claude (Anthropic), com a fonte e o DSO-152 ligados ao PC
durante os testes.

Este projeto não tem relação com a Kuaiqu. Kuaiqu e SPPS-D3010 são marcas dos seus donos.
