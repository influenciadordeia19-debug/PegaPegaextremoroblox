# PEGA-PEGA EXTREMO — catálogo de lançamento e temporadas

Personagens e itens originais, inspirados em arquétipos de terror divertido. Não usar nomes nem visual exato de personagens de filmes.

## Categorias
1. **Grátis** — entra no jogo e já usa, ou desbloqueia em missões fáceis. Serve para o jogador novo se apaixonar.
2. **Moedinhas do jogo** — ganha jogando missões e rodadas. Serve para incentivar a continuar jogando todo dia.
3. **Premium (Robux)** — compra com dinheiro de verdade dentro do Roblox. Serve para receita e itens especiais/lendários.

## Lançamento: quantos criar
Total enxuto para lançar sem travar a produção: **21 itens de catálogo**
- 6 monstros (2 grátis, 2 de moedinhas, 2 premium)
- 9 skins de vítima (3 grátis, 3 de moedinhas, 3 premium)
- 6 itens/mochilas (2 grátis, 2 de moedinhas, 2 premium)

### Monstros (7)
| Categoria | Personagem | Como desbloqueia |
|---|---|---|
| Grátis | Mascarado do Lago | Já vem liberado |
| Grátis | Espantalho da Colheita | Completar 5 missões no total (visual pronto na 0.7: chapéu pontudo, palha, rosto de estopa costurado e foice; desbloqueio e contador salvos, servidor valida) |
| Moedinhas | Vampira da Lua | 2.500 moedas (visual pronto e compra funcionando na 0.7) |
| Moedinhas | Palhaço da Neblina | 4.000 moedas |
| Premium | Green | Robux (preço a definir) |
| Premium | Ogro Sombrio | Robux (preço a definir) |
| Premium raro | Hacker X1 | **499 Robux** (visual pronto na 0.9.1: corpo preto, tronco verde neon com glitch em pixels, núcleo vermelho no peito, olhos vermelhos e cubinhos de glitch; criação ORIGINAL inspirada no arquétipo hacker, sem nome nem visual de personagem existente; NÃO vende por moedinhas — cadeado premium no painel Classes até a loja Robux abrir) |

### Skins de vítima (9)
| Categoria | Skin | Como desbloqueia |
|---|---|---|
| Grátis | Sobrevivente | Já vem liberada |
| Grátis | Atleta XR7 (jogador de futebol, camisa vermelha nº 7) | Jogar 3 rodadas |
| Grátis | Militar Extremo (fuzil nas costas) | Salvar 1 companheiro |
| Moedinhas | Skatista Neon | 1.200 moedas |
| Moedinhas | Anjo Guerreiro Medieval (armadura, asas e espada) | 2.000 moedas |
| Moedinhas | Pirata | 3.000 moedas |
| Premium | Astronauta | Robux |
| Premium | Ninja Neon | Robux |
| Premium | Guardião Branco | Robux |

### Itens e mochilas (6)
| Categoria | Item | Efeito |
|---|---|---|
| Grátis | Mochila Comum | Visual |
| Grátis | Lanterna | Visual + luz fraca |
| Moedinhas | Mochila Escudo | Aguenta 1 pegada e quebra |
| Moedinhas | Radar de Monstro | Apita quando o monstro está perto |
| Premium | Fumaça Colorida Premium | Efeito especial ao usar poder |
| Premium lendário | Mirror Backpack | Espelho/retrovisor nas costas para ver quem vem atrás; preço alto cogitado por Junior: cerca de 3.000 Robux. Na 0.7: modelada no jogo na versão BRANCA (principal, espelho grande + neon azul) e variante PRETA; função de visão traseira pelo botão ESPELHO; lendária/bloqueada, liberada para testadores da lista `TESTER_USER_IDS` |

### As 3 mochilas classificadas (0.8, painel Classes → aba ITENS)
Uma equipada por vez; **todas** têm a visão traseira (botão ESPELHO vira a câmera para trás na partida).

| Categoria | Mochila | Como desbloqueia |
|---|---|---|
| Grátis (evento) | Mochila Câmera (preta, lente azul nas costas) | **12 dias de login** no evento de Natal (ver abaixo) |
| Moedinhas | Mochila Retrovisor (preta, telinha nas costas) | **5.000 moedas** — compra funcionando no painel Classes |
| Exclusiva Robux (lendária) | Mirror Backpack de espelho **BRANCA** (principal) + variante **PRETA** | Pacote premium (cerca de 3.000 Robux cogitados); por enquanto só testadores |

### Evento de Natal: login diário (0.8)
- Período: **08/12/2026 (lançamento) até 25/12/2026 (Natal)** — datas editáveis no topo do script do servidor (`EVENTO_INICIO`/`EVENTO_FIM`).
- Entrar no jogo em um novo dia (fuso de Brasília) conta **1 dia de login** e paga moedas do dia: **50 no dia 1, +10 por dia, teto de 150**.
- Com **12 dias de login** (não precisa ser seguidos) ganha a **Mochila Câmera grátis**, automática e uma vez só.
- Painel do evento no lobby mostra dias, recompensa de hoje e progresso. No Studio o evento conta sempre, para testar fora da data.

## Economia das moedinhas
- Jogador ativo ganha aproximadamente 300 a 600 moedas por dia com missões e rodadas.
- Item de moedinhas barato: 1.200 (poucos dias de jogo).
- Item de moedinhas desejado: 2.500 a 4.000 (cerca de 1 a 2 semanas), para dar objetivo sem frustrar.
- Missões diárias e de partida já implementadas na 0.4 alimentam essa economia.

## Temporadas
Renovar a cada 45 a 60 dias, sem apagar o que o jogador já comprou:
- +2 monstros novos (1 de moedinhas, 1 premium)
- +3 skins de vítima (1 grátis de evento/missões, 1 de moedinhas, 1 premium)
- +1 item novo
- Missões temáticas da temporada (Natal, Halloween, férias, carnaval sombrio etc.)
- Decoração do lobby/arena combinando com o tema
- Item de evento por tempo limitado para incentivar jogar na temporada

Em um ano, isso vira cerca de 18 monstros, 27 skins de vítima e 12 itens, sem precisar criar tudo de uma vez.

## Tela de missões e espaço de jogo
- HUD compacta durante a partida (3 missões ativas) e painel grande de missões no lobby, com progresso, recompensa e botão de resgatar quando aplicável.
- Arena atual de 220x220 para 8 jogadores e rodada de 180 segundos: manter no lançamento, com obstáculos, esconderijos e rotas de fuga para usar poderes. Ajustar tamanho/tempo depois do teste com jogadores reais.

### Personagem de inclusão (0.8)
| Categoria | Personagem | Como desbloqueia |
|---|---|---|
| Grátis | **Inclusão TEA** (sobrevivente) | Já vem liberado para todos: cordão de girassol, fone abafador e roupa de cores calmas. Personagem de inclusão e respeito — nunca monstro, nunca piada. Equipar salva na conta. |
