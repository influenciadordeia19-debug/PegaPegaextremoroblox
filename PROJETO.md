# PEGA-PEGA EXTREMO — documento do projeto

Projeto de Junior e do filho no Roblox Studio. Repositório: `influenciadordeia19-debug/PegaPegaextremoroblox` (criado em 05/12/2026, vazio na criação).

## Identidade
- Estilo: perseguição, terror divertido, sobrevivência e poderes especiais.
- Plataforma: Roblox (Luau).
- Nome do projeto citado: Extremo Game BR SP.

## Ideia central
Jogadores entram no lobby, o jogo sorteia um monstro, o monstro persegue e derruba fugitivos, companheiros podem resgatar feridos, quem não é salvo a tempo é eliminado e sobreviventes recebem recompensas.

## Fluxo da partida
1. Lobby com contagem de 15 segundos.
2. Sorteio aleatório do monstro; demais são fugitivos.
3. Teletransporte para a arena; partida planejada de 180 segundos.
4. Monstro ataca e derruba fugitivos.
5. Ferimentos e resgate.
6. Resultado, moedas e retorno ao lobby.

## Regras de ferimento e resgate (mecânica criada por Junior e o filho)
- Monstro acerta: fugitivo cai.
- Tempo para resgate: 10 segundos.
- Resgate leva 3 segundos, com o salvador perto do companheiro.
- Resgatado volta machucado: anda mais devagar, braço machucado/quebrado (animação mancando segurando o braço), não pode salvar outro jogador.
- Só um resgate por jogador por rodada; segunda captura elimina.
- Sem resgate em 10 segundos: eliminado.

## Monstros (conceitos próprios, inspirados em arquétipos)
- Perseguidor mascarado: ataques físicos e perseguição.
- Monstro verde natalino: habilidades especiais e movimentos rápidos.
- Observação: criar nomes, visual e habilidades originais, sem copiar personagens protegidos.

## Poderes planejados
Fugitivos: Impulso, Rasteira, Invisibilidade, Superpulo, Escudo, Distração.
Monstros: Ataque especial, Corrida monstruosa, Rastreamento, Grito de terror, Armadilha.
Todos com tempo de recarga.

## Economia
Moedas por sobreviver, participar, salvar companheiros, vencer como monstro e desafios. Loja para personagens, skins, efeitos, animações e melhorias equilibradas. Progresso salvo entre sessões.

## O que já funciona (segundo o documento trazido por Junior em 05/12/2026)
- Arena e lobby criados pelo script, obstáculos e árvores, teletransporte básico.
- Lobby com contagem, partida de 180 segundos, papéis de pegador e fugitivo, captura por contato.
- HUD: faixa de status, cronômetro, fugitivos em amarelo, título PEGA-PEGA EXTREMO acima da faixa, faixa redimensionada com borda amarela (testado e confirmado).
- Base de moedas e recompensas no código inicial.

## A fazer
- Aparência/identificação do monstro (o sorteio aleatório já existe no código 0.2).
- Ataque com detecção de acerto e queda.
- Resgate (10s/3s), limite de um por rodada, eliminação na segunda captura.
- Ferimento: lentidão, animação, estado de ferido, recuperação entre rodadas.
- Poderes com botões e recarga.
- Modelos, skins, animações, sons e efeitos.
- Loja, desbloqueios, inventário e salvamento.
- Menu, lobby, testes multiplayer, publicação.

## Estrutura atual no Studio
- Workspace: mapa criado pelo script (lobby, arena, obstáculos).
- ServerScriptService: script `PegaPegaExtremo` (mapa, rodadas, jogadores, captura).
- Players > PlayerGui: `PegaPegaHUD`.

## Código completo
Em 05/12/2026 Junior enviou `PegaPegaExtremo.rbxl`. O script integral `pegapegaextremo` (versão 0.2, 427 linhas, 10.436 bytes) foi extraído e preservado em `src/server/pegapegaextremo.server.luau` no GitHub. Correções ao documento anterior, conferidas no código: o sorteio aleatório do pegador já existe (`math.random`) e, ao ser pego, o fugitivo vira PEGADOR também (modo infecção), em vez de cair para resgate. Ainda não há aparência de monstro, queda/resgate, poderes, loja ou salvamento.

## Roteiro
1. Preservar/backup do script atual e subir no GitHub via Rojo.
2. Sorteio aleatório do monstro.
3. Ataque e queda.
4. Resgate e ferimento.
5. Poderes.
6. Personagens/skins/sons.
7. Loja e salvamento.
8. Acabamento e testes.
9. Publicação.

## Garantias técnicas
- Sorteio não escolhe quem saiu; monstro não salva; caído não corre nem usa poder.
- Resgate validado pelo servidor; um resgate por rodada.
- Poderes com limites/recarga; moedas e desbloqueios persistentes.
- Funcionar em computador e celular.

## Ideias enviadas por Junior em áudio em 05/12/2026
- Partida pensada para 8 jogadores: 7 vítimas/fugitivos e 1 pegador sorteado aleatoriamente.
- O sorteado vira um monstro de terror. Haverá cerca de 3 skins de monstro: 1 grátis e outras compráveis. Vítimas também terão skins compráveis.
- Primeira captura derruba a vítima, com chance de um companheiro reviver. Mostrar barras de tempo/progresso do salvamento e da vida/sangue.
- Após reviver, a vítima fica com metade da vida, mancando e com braço quebrado; se for pega de novo, morre/elimina de vez.
- Poder do monstro: rasteira/deslize rápido apertando botão de poder para alcançar e pegar a vítima. Ideia de interação com mochila nas costas da vítima ainda a detalhar.
- Poderes das vítimas citados: correr rápido e pulo duplo. Junior pediu sugestões de outros poderes.
- Junior enviará depois uma lista de personagens de terror de referência; criar versões originais inspiradas em arquétipos, sem copiar nomes/visual protegidos.
- A confirmar: janela total para resgate (documento anterior: 10 segundos; áudio enfatiza 3 segundos de canalização do resgate) e número mínimo para iniciar.

## Missões, loja e mochila espelho (áudio de Junior em 05/12/2026)
- Missões por partida e recorrentes para gerar moedas e dar vontade de continuar jogando.
- Skins diferenciadas também para vítimas; monstros de terror com uma opção grátis, uma premium e outras compráveis para upgrade. Junior enviará listagem de referência.
- Loja com skins e itens exclusivos.
- Item lendário: mochila com espelho nas costas. Correndo, o jogador vê o reflexo/atrás e percebe o monstro se aproximando. Junior cogitou preço alto, em torno de 3.000 Robux.
- Implementação a validar: espelho com reflexo real do mundo é pesado no Roblox; alternativa viável é um retrovisor/câmera traseira em janelinha na tela cumprindo a mesma função. Equilibrar para não virar vantagem injusta: preço alto, raridade e/ou versão de moedas com radar mais fraco.

## Mirror Backpack (nome oficial do item lendário)
- Nome em inglês definido por Junior em 05/12/2026: **Mirror Backpack** (mochila com espelho).
- É uma mochila bonita com um espelho nas costas que reflete quem está atrás do jogador, funcionando como um retrovisor: correndo, a vítima consegue ver o monstro vindo pelas costas sem virar a câmera.
- Junior enviará foto de referência depois para guiar o visual e os comandos/scripts do item.
- Implementação é etapa posterior à versão 0.3 (loja/itens). A função de ver atrás pode ser feita com câmera traseira/retrovisor na tela se o reflexo real ficar pesado, mantendo o nome e a aparência de espelho na mochila.

## Versão 0.3 construída localmente em 05/12/2026
- Servidor reescrito em `src/server/pegapegaextremo.server.luau` mantendo mapa, lobby, arena, HUD e moedas da 0.2.
- Papéis MONSTRO/FUGITIVO com atributos Papel, Estado (NORMAL/CAIDO/FERIDO/ELIMINADO) e JaResgatado no Player.
- Monstro com corpo escurecido, destaque vermelho e velocidade 17.5.
- Primeira captura derruba: caído deitado, sem andar/pular, barra de vida acima da cabeça esvaziando em 10 segundos; sem resgate, elimina e volta ao lobby.
- Resgate com ProximityPrompt de 3 segundos validado no servidor (só fugitivo NORMAL, distância conferida); resgatado volta FERIDO com 50 de vida, velocidade 12, destaque laranja e inclinação de mancada; só um resgate por rodada e segunda captura elimina.
- Poderes via RemoteEvent `PoderesEvento` + cliente `src/client/Poderes.client.luau` com botões na tela e teclas: Rasteira do monstro (dash validado no servidor, recarga 6s), Correr rápido da vítima (3s, recarga 8s) e Pulo duplo da vítima (cliente).
- Fim de rodada: monstro vence sem fugitivo vivo/caído; fugitivos vencem no fim do tempo. Moedas: sobrevivente 100, monstro vencedor 150, resgate +25.
- Sintaxe conferida com luau-compile (parse + compilação) nos dois arquivos. Ainda não testado dentro do Roblox Studio nem sincronizado via Rojo.

## Versão 0.4 construída localmente em 05/12/2026
- **Personagens originais (regra fixa):** nada de usar nome/visual de personagem protegido de filme. Monstros são criações nossas inspiradas em arquétipos: **Mascarado do Lago** (grátis, corpo escuro + máscara clara simples) e **Verde Natalino** (premium/bloqueado, corpo verde + gorro). Seleção no lobby pelos botões do cliente, validada no servidor; bloqueado não aplica. Skins de vítima ficam para a loja, estrutura preparada.
- **Moedas:** dinheiro virtual criado pelo código. O servidor soma moedas por sobrevivência, vitória, resgate e missões; o total fica salvo na DataStore `PegaPegaExtremo_v1` (chave por UserId), carregado ao entrar e salvo ao sair, a cada 60s e no fechamento do servidor, sempre com `pcall`. No Studio sem API ligada, falha graciosamente e vale o valor da sessão. Gastar Robux de verdade é outra coisa (loja/gamepass futura); moedas servem para incentivar jogar e comprar itens do jogo.
- **Missões** (lista em `src/shared/Missoes.luau`, painel compacto com 3 ativas em `src/client/Missoes.client.luau`, aviso "+moedas" ao completar, recompensa uma única vez):
  - Partida (zeram a cada rodada): sobreviver 60s (+40), salvar 1 companheiro (+50), sobreviver a rodada (+60), derrubar 3 como monstro (+75), vencer como monstro (+100), usar poderes 5x (+30), ser resgatado e sobreviver (+60).
  - Diárias (progresso salvo na DataStore, zeram no dia seguinte UTC): jogar 3 rodadas (+50), salvar 3 (+100), derrubar 5 (+100), sobreviver 2 rodadas (+100), usar poderes 15x (+60), vencer 2 rodadas (+120).
- **Ambiente:** noite com neblina (Lighting/Atmosphere pelo script), arena mais escura, letreiros novos no lobby (Missões = Moedas, Loja em breve, Monstros, Mirror Backpack lendária em breve), lápides, abóboras, árvores secas, tochas com luz (poucas, por performance) e lua grande, tudo feito de peças por código, sem assets externos.
- **Buffs/poderes na tela:** botões com ícone de texto, nome e tecla (Rasteira [Q], Correr [SHIFT], Pulo Duplo [2x]), barrinha de recarga enchendo, contagem, borda brilhando enquanto o poder está ativo; posição no canto inferior direito acima do botão de pulo do celular.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Ainda não testado dentro do Roblox Studio nem sincronizado via Rojo; DataStore precisa do jogo publicado (ou API de Studio ligada) para salvar de verdade.
