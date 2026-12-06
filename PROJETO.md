# PEGA-PEGA EXTREMO — documento do projeto

Projeto de Junior e do filho no Roblox Studio. Repositório: `influenciadordeia19-debug/PegaPegaextremoroblox` (criado em 05/12/2026, vazio na criação).

## Identidade
- Estilo: perseguição, TERROR de verdade, sobrevivência e poderes especiais.
- **Direção de arte (correção de Junior em 05/12/2026): NÃO é cartoon.** Clima de terror: escuro, vermelho contido, tipografia forte e legível (título/letreiros em fonte de terror, textos de jogo em fonte forte), interface limpa, bonita e com qualidade, letreiros bem feitos, sem cara genérica de IA e sem botão cinza sem graça. Foice e geradores gastos/enferrujados no clima de terror, sem gore/sangue excessivo (a arma do assassino era motosserra até a 0.9.4; virou foice na 0.9.5). Manter legibilidade, tamanhos pequenos na tela e o vermelho fraquinho do monstro para não cansar a vista.
- Plataforma: Roblox (Luau).
- Nome do projeto citado: Extremo Game BR SP.

## Ideia central
Jogadores entram no lobby, o jogo sorteia um monstro, o monstro persegue e derruba fugitivos, companheiros podem resgatar feridos, quem não é salvo a tempo é eliminado e sobreviventes recebem recompensas.

## Fluxo da partida
1. Lobby com contagem de 30 segundos (0.9.1: era 15; aumentada para dar tempo de equipar skins e mochilas e mexer no painel Classes antes da partida).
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
- **Personagens originais (regra fixa):** nada de usar nome/visual de personagem protegido de filme. Monstros são criações nossas inspiradas em arquétipos: **Mascarado do Lago** (grátis, corpo escuro + máscara clara simples) e **Green** (premium/bloqueado, corpo verde + gorro). Seleção no lobby pelos botões do cliente, validada no servidor; bloqueado não aplica. Skins de vítima ficam para a loja, estrutura preparada.
- **Moedas:** dinheiro virtual criado pelo código. O servidor soma moedas por sobrevivência, vitória, resgate e missões; o total fica salvo na DataStore `PegaPegaExtremo_v1` (chave por UserId), carregado ao entrar e salvo ao sair, a cada 60s e no fechamento do servidor, sempre com `pcall`. No Studio sem API ligada, falha graciosamente e vale o valor da sessão. Gastar Robux de verdade é outra coisa (loja/gamepass futura); moedas servem para incentivar jogar e comprar itens do jogo.
- **Missões** (lista em `src/shared/Missoes.luau`, painel compacto com 3 ativas em `src/client/Missoes.client.luau`, aviso "+moedas" ao completar, recompensa uma única vez):
  - Partida (zeram a cada rodada): sobreviver 60s (+40), salvar 1 companheiro (+50), sobreviver a rodada (+60), derrubar 3 como monstro (+75), vencer como monstro (+100), usar poderes 5x (+30), ser resgatado e sobreviver (+60).
  - Diárias (progresso salvo na DataStore, zeram no dia seguinte UTC): jogar 3 rodadas (+50), salvar 3 (+100), derrubar 5 (+100), sobreviver 2 rodadas (+100), usar poderes 15x (+60), vencer 2 rodadas (+120).
- **Ambiente:** noite com neblina (Lighting/Atmosphere pelo script), arena mais escura, letreiros novos no lobby (Missões = Moedas, Loja em breve, Monstros, Mirror Backpack lendária em breve), lápides, abóboras, árvores secas, tochas com luz (poucas, por performance) e lua grande, tudo feito de peças por código, sem assets externos.
- **Buffs/poderes na tela:** botões com ícone de texto, nome e tecla (Rasteira [Q], Correr [SHIFT], Pulo Duplo [2x]), barrinha de recarga enchendo, contagem, borda brilhando enquanto o poder está ativo; posição no canto inferior direito acima do botão de pulo do celular.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Ainda não testado dentro do Roblox Studio nem sincronizado via Rojo; DataStore precisa do jogo publicado (ou API de Studio ligada) para salvar de verdade.

## Versão 0.5 construída localmente em 05/12/2026 (feedback do teste no Studio)
- Junior e o filho testaram a 0.4 com 2 personagens e apontaram: botão de poder gigante/ilegível, título e contagem grandes demais, texto demais na tela, máscara do Mascarado do Lago não visível (só silhueta vermelha forte) e lobby provisório feio (lobby temático fica para etapa própria, com tema de terror definido, sem cara genérica).
- **Interface limpa:** durante a partida fica só uma pílula pequena no topo (tempo/vivos/caídos, fonte 15); título grande só no lobby, contagem, revelação do monstro e resultado. Painel de missões menor (198px) e recolhível, fecha sozinho na partida e abre no lobby; aviso de missão virou toast curto "+moedas"; painel de skins discreto e menor.
- **Um poder por papel (pedido do filho):** monstro só tem a **rasteira** (botão/Q); inocente só tem o **Pulo Alto** (botão/E, impulso vertical 80 validado no servidor, só com pé no chão, recarga 7s). Removidos correr rápido e pulo duplo. Botão único de 88px com ícone + nome legível em tamanho fixo (sem TextScaled estourando) e barrinha de recarga. Missões "use seu poder" continuam contando os dois papéis.
- **Monstro:** destaque vermelho bem fraquinho (FillTransparency 0,88, contorno 0,65, Occluded — não enxerga através de parede), pensando em vista sensível. Máscara maior que a frente da cabeça, com laterais, tira vermelha atrás, olhos, faixa e boca torta costurada; posição calculada pelo tamanho real da cabeça (R6/R15). Gorro do Green maior, acima da cabeça.
- **Motosserra gasta e enferrujada** na mão direita do monstro (pedido do filho): corpo enferrujado/tinta gasta, alça, lâmina de aço gasto com dentes da corrente, tudo de peças soldadas, sem sangue/gore. Peças visuais com CanTouch desligado e fora da conexão de toque: motosserra/máscara não capturam ninguém; captura continua corpo + distância. Some junto com a pasta da skin na limpeza da rodada.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente máscara, motosserra na mão (R6/R15), botão no celular e HUD.

## Revisão da 0.5 em 05/12/2026 (filho de Junior + direção de arte)
- **Assassino com DOIS poderes** (a rasteira saiu): **Visão [Q]** — vê os inocentes através das paredes por 5 segundos, destaque desenhado só no cliente dele (`Highlight` AlwaysOnTop local), nenhum outro jogador vê; pensado para iniciante não ficar sem achar ninguém até o tempo acabar. **Correr [E]** — velocidade 26 por 4 segundos com rastro azul espectral atrás (Trail azul que some rápido, sem exagero).
- **Inocente com UM poder:** Pulo Alto [E], como já estava. **Recarga de 15 segundos em todos os poderes** (assassino e inocente), botões pequenos e legíveis (78px): dois para o assassino, um para o inocente, com barrinha e contagem. A recarga visual só começa quando o servidor aceita o poder.
- **Geradores (objetivo bônus):** 3 geradores de metal gasto na arena, luz vermelhinha fraca apagado → verde contido aceso. Inocente **NORMAL ou FERIDO** conserta segurando o ProximityPrompt por 6 segundos, com barrinha de progresso em cima do gerador; ferido pode porque já anda devagar e cai com um toque. Monstro, caído e eliminado não consertam; o cliente nem mostra o botão para quem não pode e o servidor valida papel, estado, distância e tempo segurado. Soltar, cair ou sair de perto zera o progresso. Quem termina ganha **+50 moedas, velocidade 22 por 4 segundos e vê o assassino através das paredes por 5 segundos** (só na tela de quem consertou). Gerador aceso não pode ser refeito na mesma rodada e reseta entre rodadas. Missões novas: consertar 1 gerador na partida (+60) e 3 no dia (+100). **Gerador não muda a condição de vitória:** continua monstro eliminando todo mundo ou inocentes sobrevivendo até o tempo acabar.
- **Direção de arte aplicada:** nada de cartoon. HUD escura com vermelho contido e título em fonte de terror, letreiros em tábua escura com linha vermelha e letra forte cor de osso, arena/lobby escurecidos e dessaturados, botões de poder quase pretos com borda na cor do poder, painéis escuros com borda vermelha contida, motosserra enferrujada e geradores de metal gasto. Sem gore/sangue excessivo, tamanhos pequenos e legíveis, vermelho do monstro continua fraquinho.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente visão através das paredes, rastro azul, geradores/progresso, botões no celular e letreiros.

## Novas mecânicas ainda na 0.5 em 05/12/2026 (Junior e o filho)
- **Rasteira defensiva do inocente [Q]**, além do Pulo Alto [E], recarga de 15s: desliza rápido para frente (ferido desliza um pouco menos); o servidor confere a distância durante o deslize e, se acertar o assassino, causa **50 de dano** e ele fica **tonto/paralisado por 2,5 segundos** (estrelinhas girando e "TONTO!" na cabeça, sem andar, pular, capturar ou usar poder), dando tempo de fugir. Acerto durante a própria tontura não renova o stun nem causa dano de novo. Quem acerta ganha uma proteção curtinha de 0,8s para não ser pego no mesmo encostão. Assassino mantém Visão [Q] e Correr [E].
- **Vida:** assassino com **900**, inocente com **100**, barra de vida embaixo na tela com número atual/máximo. Dezoito rasteiras que acertam derrubam o assassino; se a vida dele zerar, **os inocentes vencem a rodada** (inclusive quem estava caído recebe a recompensa de sobrevivente). Encostar do assassino continua derrubando a vítima, agora deixando ela com metade da vida (50/100); resgatado continua com 50/100. O servidor guarda os pontos de vida e espelha na barra por atributos, sem deixar o Humanoid zerar, para o Roblox não matar/renascer ninguém fora das regras (estados NORMAL/CAIDO/FERIDO/ELIMINADO intactos); morte externa improvável elimina o fugitivo ou dá a vitória aos inocentes se for o assassino.
- **Estamina para assassino e inocente**, barra logo abaixo da barra de vida: segurar **Shift** (ou o botão "SEGURAR: CORRER" no celular) corre mais rápido gastando energia (inocente 16→22, assassino 17,5→23, ferido 12→15 com estamina máxima menor, 60). Acabou a energia, anda automaticamente na velocidade normal, fica "cansado" e só corre de novo depois de recuperar metade da barra; a estamina recarrega sozinha após uma pausa curtinha. Caído não corre. O servidor valida pedido, estado, tontura, movimento e energia e reaplica a velocidade, para não virar trapaça pelo cliente. Interação com poderes: o poder de correr do assassino (rastro azul, recarga 15s) e o prêmio de velocidade do gerador **não gastam estamina**; quando o impulso acaba, se continuar segurando Shift, a corrida comum volta gastando normalmente. Rasteira e Pulo Alto também não gastam estamina, só recarga.
- Interface continua limpa/pequena/legível no estilo terror: barras escuras com borda vermelha contida embaixo à esquerda, botões de poder pequenos à direita, vermelho do monstro fraquinho, máscara visível, motosserra, geradores e visão através das paredes mantidos.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente rasteira/stun, barras no celular e sensação da estamina.

## Versão 0.6 construída localmente em 05/12/2026 (Natal de terror, lançamento)
- **Lobby refeito** (Junior rejeitou o provisório como horrível): praça/vila natalina sombria de 140x140 com chão de pedra, praça e caminhos de pedra, neve acumulada e **neve caindo** (emissor de partículas), cerca de madeira com mourões nevados e **portão ao sul** com arco, letreiros "PEGA-PEGA EXTREMO" e "NATAL DE TERROR" (frente e verso), guirlandas escuras e luzinhas falhando. Casinhas escuras da vila atrás da cerca, só silhueta com janelas acesas falhando.
- **Árvore de Natal gigante torta** no fundo da praça: camadas desviando para o lado, neve em cima, anéis de luzinhas piscando com falhas, estrela torta apagando no topo e presentes estranhos em volta. **Trenó quebrado** com saco vermelho a leste, **boneco de neve assustador** a oeste (olhos de carvão, dentes, cachecol vermelho, chapéu torto, braços de galho levantados), pinheiros sombrios, árvores secas com enfeites escuros e postes de luz fraca.
- **Áreas sinalizadas** em barracas de madeira com telhado nevado, balcão, guirlandas e letreiros grandes em tábua escura com letra legível virados para a praça: **LOJA** (skins e itens, com presentes na vitrine), **MISSÕES** (ganhe moedas), **MONSTROS** (escolha no lobby) e **MIRROR BACKPACK** (item lendário, com espelho de vitrine). São áreas visuais do lançamento; compra continua etapa da loja.
- **Ranking real** perto do portão: placa atualiza a cada 5 segundos com os 5 jogadores do servidor com mais moedas (dado de verdade do leaderstats, sem nome inventado; sem jogador mostra "AGUARDANDO JOGADORES").
- Spawn organizado no sul da praça (300, 4, 22), olhando para a árvore, com espaço livre para 8 jogadores circularem entre as barracas.
- **Arena no mesmo clima**, sem mudar rotas/spawns/geradores: chão de pedra com caminhos em cruz e neve acumulada, paredes de madeira escura com neve em cima e fileiras de luzinhas falhando, obstáculos viraram **presentes gigantes** com fita dourada e neve (mesmos lugares/tamanhos da 0.5), plataformas de pedra nevadas, pinheiros sombrios com enfeites nos cantos, árvores secas com bolinhas escuras, lápides nevadas, presentes menores, postes e neve caindo.
- **Green** continua premium bloqueado na seleção, visual reforçado no tema: gorro torto, cachecol vermelho gasto e cinto escuro com fivela dourada (R6/R15).
- **Mecânicas da 0.5 intactas:** poderes dos dois papéis, recarga de 15s, vida 900/100, rasteira 50 de dano, stun de 2,5s, estamina, geradores, missões, moedas salvas, máscara visível, motosserra enferrujada e vermelho fraquinho do monstro.
- **Performance:** tudo de peças por código, sem assets externos; poucas PointLights de verdade (postes principais, estrela da árvore e geradores), resto é Neon; luzinhas falhando são trocadas por um loop leve; neve com 2 emissores de partículas.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente lobby/letreiros, árvore, boneco, barracas, neve e performance no celular.

## Versão 0.7 construída localmente em 05/12/2026 (Assistir, Classes e Mirror Backpack)
- **Referências visuais da Mirror Backpack (enviadas por Junior):** Junior mandou imagens de conceito da mochila em `~/workspace/user/media_library/image/`: um painel com **3 variantes pretas** — (1) mochila com espelho, (2) retrovisor na mochila com telinha mostrando o ambiente atrás, (3) item de visão traseira com câmera — e a imagem da versão **BRANCA futurista com espelho grande e luzes neon azuis**, que é a **PRINCIPAL escolhida** por Junior. A versão **preta** fica como **variante alternativa** da mesma mochila.
- **Botão ASSISTIR (lobby):** se houver partida em andamento, quem está no lobby pode assistir: a câmera (só do cliente) gruda nos jogadores vivos da arena, com botões ◀ ▶ para trocar de jogador e **SAIR** para voltar ao lobby. Sem partida, o botão avisa "SEM PARTIDA AGORA". Espectador não usa poderes, não interfere e a assistida para sozinha quando a rodada acaba. O servidor informa quem está em partida pelo atributo `EmPartida` (e `Papel`/`Estado`).
- **Botão CLASSES (lobby):** painel estilo terror com abas **ASSASSINOS** e **SOBREVIVENTES** listando o catálogo de lançamento com categoria e estado. **GRÁTIS** equipável quando o visual existe (Mascarado do Lago); **MOEDINHAS** com compra funcionando para quem já tem visual — **Vampira da Lua por 2.500 moedas** (servidor confere saldo, desconta uma vez, salva o desbloqueio e já equipa); quem não tem visual ainda mostra o preço e **EM BREVE**, sem cobrar. **ROBUX/premium** aparece com cadeado (Green continua equipável só se desbloqueado). O painel antigo de skins do cliente de missões foi removido e substituído pelo Classes. **Skins de sobrevivente são só catálogo nesta etapa**: o visual delas ainda não foi modelado, então aparecem como EM BREVE/premium honestamente, sem skin corporal inventada.
- **Mirror Backpack modelada:** mochila por peças soldadas nas costas — corpo rígido, **espelho grande** de vidro na parte de trás, moldura de **neon azul**, bolsos laterais, alça de cima e alças de ombro. Variante **BRANCA** (principal) e variante **PRETA** (alternativa), selecionáveis no painel Classes (aba Sobreviventes). Continua **lendária/bloqueada**: só equipa quem tem `MirrorDesbloqueada` (premium futuro) ou está na **lista de testadores** `TESTER_USER_IDS` no topo do script do servidor — para Junior testar, basta colocar o UserId da conta dele na lista; aí o desbloqueio entra sozinho ao conectar e dá para equipar/trocar a cor no Classes, inclusive no lobby (visual) e na arena (fugitivo).
- **Função retrovisor:** botão pequeno **ESPELHO** durante a partida, só para quem está com a mochila equipada: liga/desliga a **visão traseira** (a câmera vira para trás do personagem, mostrando quem vem pelas costas). **Limitação documentada:** não é reflexo real em tempo real dentro do espelho — reflexo de verdade pesa demais no Roblox; a mochila tem a aparência de espelho e a função é cumprida pela câmera traseira, como já previsto no documento.
- Desbloqueios e mochila equipada são salvos na DataStore junto com moedas/missões/skin. Mecânicas da 0.6 intactas; botões Assistir/Classes só aparecem no lobby e o painel de missões continua recolhendo na partida.
- Sintaxe conferida com `luau-compile --only-parse` nos 5 arquivos .luau (servidor, Poderes, Missoes, Lobby novo e Missoes compartilhadas). Não executado no Studio nesta etapa; conferir visualmente espectador, painel Classes no celular, mochila nas costas (R6/R15) e a visão traseira.

## Espantalho da Colheita (ainda na 0.7, referência de Junior)
- Junior mandou foto de referência de espantalho de terror (milharal/colheita): chapéu alto pontudo gasto, cabelo de palha caindo, roupa escura velha, segurando uma foice. Visual criado é **original nosso**, inspirado no arquétipo, sem copiar personagem de filme.
- **Visual no jogo:** corpo pintado de marrom de roupa velha (74,58,40), rosto de **saco de estopa** (placa frontal + laterais em Fabric) com olhos escuros e **boca costurada** simples (linha + pontos), **chapéu alto pontudo** torto (aba larga + anéis empilhados diminuindo + ponta), **palha** saindo do chapéu (cabelo dos lados e atrás), do **pescoço** e das **mangas**, destaque fraquinho cor de palha. Sem gore.
- **Foice no lugar da motosserra, só nessa skin:** cabo comprido de madeira gasto na mão direita, inclinado, com lâmina curva de metal feita de 5 pecinhas em arco. As outras skins (Mascarado, Green, Vampira) continuam com a motosserra e não foram alteradas; a pasta `SkinMonstroVisual` continua sendo destruída na limpeza da rodada.
- **Desbloqueio GRÁTIS por missões:** completar **5 missões no total** (partida ou diárias). Foi criado o contador persistido `MissoesConcluidasTotal` (+ atributo `SkinEspantalhoDesbloqueada`), salvo na DataStore junto com moedas/skins e restaurado no login (quem já tem 5+ entra desbloqueado). Ao completar a 5ª missão, o servidor avisa na tela.
- **Painel Classes:** Espantalho aparece como pronto; bloqueado mostra "🔒 MISSÕES X/5" com o progresso, liberado mostra EQUIPAR e equipado mostra ✓ EQUIPADO. O servidor valida o desbloqueio no pedido `Skin:EspantalhoDaColheita` e `applyMonsterSkin` tem trava extra que cai para o Mascarado se algo vier sem desbloqueio.
- Sintaxe conferida com `luau-compile --only-parse` nos 5 arquivos .luau. Não executado no Studio; conferir visualmente chapéu/palha/foice em R6/R15.

## Versão 0.8 construída localmente em 05/12/2026 (login diário de Natal + as 3 mochilas)
- **Evento de login diário de Natal (pedido de Junior):** entrar no jogo em um **novo dia** conta **1 dia de login** no evento e paga as **moedas do dia**: 50 no dia 1, +10 a cada dia, teto de 150 (dia 11 em diante). Com **12 dias de login** (não precisa ser seguidos) o jogador ganha a **Mochila Câmera de graça**, com resgate automático e aviso na tela, sem duplicar. Tudo salvo na DataStore (`EventoDiasLogin`, `EventoUltimoDia`, desbloqueios), junto com moedas/missões/skins.
- **Datas parametrizadas** no topo do script do servidor: `EVENTO_INICIO = "2026-12-08"` (lançamento) e `EVENTO_FIM = "2026-12-25"` (Natal), com `EVENTO_DIAS_META = 12` e os valores de moedas ao lado — dá para testar em outra época ou repetir no ano seguinte só mexendo ali. **Dia do evento no fuso de Brasília (UTC-3 fixo)**, calculado tirando 3h do relógio UTC (as missões diárias continuam em UTC). **No Studio o evento conta sempre**, mesmo fora das datas, para testar o ano inteiro; no jogo publicado, fora do período o painel some e o login não conta.
- **Painel/calendário do evento no lobby** (cliente `Lobby.client.luau`, embaixo do painel de missões): título "🎄 LOGIN DE NATAL", dias de login X/12, recompensa de hoje ("Hoje: +N moedas ✔"), barrinha de progresso verde e o aviso da Mochila Câmera (ou "SUA!" quando desbloqueada). Estilo terror natalino: painel escuro com borda verde contida. Os números vêm de atributos que o servidor preenche (`LoginEventoDias`, `LoginRecompensaHoje`, `LoginHojeColetado`, `LoginEventoAtivo`); entrar e sair no mesmo dia não conta de novo.
- **Classificação das 3 mochilas — painel Classes ganhou a aba ITENS** (Assassinos | Sobreviventes | Itens; as Mirror saíram da aba Sobreviventes):
  - **GRÁTIS (evento): Mochila Câmera** — preta com placa escura, **lente de câmera** de vidro azul com anel de neon e pontinho vermelho de "gravando". Desbloqueia com os 12 dias de login; no painel, bloqueada mostra "🔒 LOGIN X/12".
  - **MOEDINHAS (5.000): Mochila Retrovisor** — preta com **telinha** acesa nas costas (vidro azul claro com moldura de neon) e camerazinha no topo. Compra funcionando igual à Vampira: servidor confere saldo, desconta uma vez, salva `MochilaRetrovisorDesbloqueada` e já equipa.
  - **EXCLUSIVA ROBUX (lendária): Mirror Backpack de espelho BRANCA (principal) + variante PRETA**, no mesmo pacote premium — continuam bloqueadas, equipáveis só para quem tem `MirrorDesbloqueada` (testadores da lista `TESTER_USER_IDS`, até a loja premium existir).
- **Uma mochila por vez:** equipar outra troca a anterior; clicar na equipada guarda. O visual é montado por peças na mesma função (`attachBackpack` ramifica por modelo) e o servidor valida o desbloqueio **de cada modelo** no pedido `EquiparMochila:<modelo>`. **Todas as mochilas têm a visão traseira**: o botão ESPELHO na partida (fugitivo NORMAL/FERIDO) vira a câmera para trás — continua sem ser reflexo real no espelho/tela, pela limitação já documentada.
- Mecânicas das versões anteriores intactas. Sintaxe conferida com `luau-compile --only-parse` nos 5 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente painel do evento, aba Itens, lente/telinha das mochilas em R6/R15 e a contagem de dias no Studio (onde o evento está sempre ativo).

## Inclusão TEA (ainda na 0.8, pedido de Junior)
- **Personagem de sobrevivente "Inclusão TEA"**, criado a pedido de Junior para falar de **inclusão e respeito** dentro do jogo: mesmo sendo um jogo de terror, aqui todo mundo joga junto e respeita os amiguinhos. Tratamento sério e respeitoso: ele é um sobrevivente como qualquer outro, **nunca monstro e nunca piada**.
- **GRÁTIS para todos**, sem desbloqueio e sem moeda: no painel Classes (aba Sobreviventes) aparece como "Inclusão TEA" com os estados EQUIPAR / ✓ EQUIPADO (clicar de novo guarda). O servidor valida o pedido `Vitima:InclusaoTEA` (é grátis, equipa para todos) e a escolha fica **salva na DataStore** (`SkinVitima`) junto com moedas/missões/skins.
- **Visual por peças** (pasta `SkinVitimaVisual`, aplicada no lobby e como vítima na partida): **cordão de girassol** no peito — cordão verde com florzinhas amarelas e crachá/cartãozinho; o girassol é o símbolo das deficiências ocultas —, **fone abafador** verde-água sobre as orelhas (arco + conchas) e **roupa de cores calmas** (moletom azul claro e calça neutra), sem exagero.
- **Limpeza correta:** a pasta do visual some ao desequipar, ao virar monstro (o visual de sobrevivente nunca aparece no monstro) e na limpeza entre rodadas — e é recolocada no lobby/partida se continuar equipada. O sistema de monstro não foi alterado.
- **Plaquinha no lobby**, perto do portão, em cor calma e letra forte legível: **"RESPEITE TODOS OS AMIGUINHOS. AQUI TODO MUNDO JOGA."**
- Sintaxe conferida com `luau-compile --only-parse` nos 5 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente cordão/fone em R6/R15 e a posição do crachá.

## Primeira pessoa + tensão por proximidade (ainda na 0.9, Junior e o filho)
- **Câmera em PRIMEIRA PESSOA durante a partida** (cliente `Poderes.client.luau`, função `refreshCameraMode`): quem está jogando — monstro e inocentes — fica travado em primeira pessoa (`LockFirstPerson`, zoom travado em 0,5) para o terror ficar mais realista. A trava segue os atributos `EmPartida`/`Papel`/`Estado` que o servidor já mantém.
- **Escolha documentada — lobby com câmera LIVRE:** no lobby a câmera volta para terceira pessoa (modo Classic, com o zoom original do jogador restaurado). Motivos: no lobby o jogador precisa ver o próprio personagem (skin de sobrevivente, mochila nas costas), mexer no painel de Classes e usar o modo **Assistir**, que tem câmera de espectador própria (gruda no Humanoid de quem está jogando). Eliminado também fica com a câmera livre, esperando no lobby. Primeira pessoa obrigatória é na partida, que é onde o realismo importa.
- **Skin/mochila em primeira pessoa:** o Roblox já esconde o corpo do próprio jogador em primeira pessoa (cabeça, peças da skin e mochila ficam transparentes para quem joga), então nada tampa a tela; os outros jogadores continuam vendo a skin e a mochila normalmente.
- **Botão ESPELHO continua funcionando:** a visão traseira das mochilas usa câmera Scriptable por cima da primeira pessoa e, ao desligar, volta para a primeira pessoa sozinha (o `stopMirror` devolve a câmera para o Humanoid e o `CameraMode` travado assume).
- **Tensão por proximidade (só no cliente do inocente):** a cada 0,15s o cliente mede a distância até o assassino e vira um número de 0 a 1 (começa a sentir a **45 studs**, máximo a **10 studs**), suavizado para não dar tranco. Vale para inocente NORMAL, FERIDO e até CAÍDO (assassino rondando o resgate acelera o coração). O assassino não recebe tensão. Fora da partida ou eliminado, zera tudo.
- **Som contido, com fallback visual garantido:** dois loops opcionais — coração (volume máximo **0,35**, acelera de 0,85x para 1,6x conforme a proximidade) e fundo de tensão (máximo **0,23**) — nada alto nem estridente, pensando no público infantil e em ouvido sensível. Como o projeto não tem áudios próprios, a tabela **`CONFIG_SONS` no topo de `src/client/Poderes.client.luau`** está com os IDs **vazios**: sem ID, nenhum som toca (ID inventado poderia não tocar ou tocar coisa errada). Para ligar depois: pegar áudios gratuitos de "heartbeat" e "horror tension" no Marketplace de Criadores do Roblox, copiar o número do endereço da página e colar entre as aspas da `CONFIG_SONS` (o código aceita o número puro ou o endereço `rbxassetid://...` inteiro; ID que não carrega é ignorado sozinho).
- **Vinheta vermelha pulsante (funciona SEMPRE, mesmo sem áudio):** quatro faixas vermelhas nas bordas da tela que aparecem e pulsam no "ritmo do coração" — quanto mais perto o assassino, mais fortes e mais rápidas (transparência mínima limitada, sem tapar o jogo). É ela que garante o aviso de aproximação enquanto os sons não são configurados.
- Sintaxe conferida com `luau-compile --only-parse` nos arquivos .luau. Não executado no Studio nesta etapa; conferir: trava de primeira pessoa ao entrar/sair da partida, ESPELHO e Assistir depois da trava, e a vinheta apertando com o assassino perto (testar com 2 jogadores).

## Versão 0.9.1 construída localmente em 05/12/2026 (correção do ataque + pedidos do teste)

### Correção urgente: o ataque por botão agora existe de verdade
- **O erro da 0.9, registrado sem rodeio:** a versão 0.9 anunciou nos comentários e nas constantes (`ATTACK_RANGE`/`ATTACK_COOLDOWN`) que a captura era por botão, mas **nunca implementou** botão, handler nem golpe — e a captura por toque (`connectMonsterTouch`: `Touched` no corpo do monstro + loop de proximidade de 4,5 studs chamando `capture()`) continuou ativa. O filho de Junior testou e confirmou: continuava "encostou, morreu".
- **A 0.9.1 remove a captura por toque:** a função `connectMonsterTouch` e sua chamada no loop da rodada foram apagadas. Conferência por busca no código: `capture()` tem **um único chamador** restante, o golpe `monsterAttack`; não resta nenhuma conexão `.Touched` de captura no servidor.
- **Como o ataque funciona agora:** o monstro tem o botão **ATACAR** na tela (junto dos poderes, com barrinha de recarga), a tecla **F** e o **clique do mouse**, todos mandando o evento `"Atacar"` pelo `PoderesEvento`. O servidor valida: quem pede é o monstro da rodada, rodada ativa, sem tontura, recarga de **1,2s** (`attackReadyAt`). O golpe balança a arma da skin com brilho/faísca nas peças (motosserra; foice no Espantalho) e som opcional via `ATTACK_SOUND_ID` (vazio por enquanto, mesma regra dos outros sons do projeto). Só derruba a **vítima válida mais próxima** dentro de **6,5 studs** e no **cone de frente** (`ATTACK_CONE_DOT = 0.25`, ~75° no total), chamando o `capture()` de sempre — que mantém as proteções existentes (tontura do assassino, rasteira e graça pós-rasteira). Sem vítima no alcance: golpe no vazio, só efeito e recarga. O cliente pinta a recarga de 1,2s no botão quando o servidor confirma (`"AtaqueAceito"`).

### Lobby de 30 segundos
- A intermissão do lobby passou de **15s para 30s** (`INTERMISSION = 30`), para dar tempo de equipar skins e mochilas e mexer no painel Classes. A contagem na tela usa a própria constante, então já mostra 30.

### Doces de Natal decorativos
- **Bengalas de doce (candy cane)** gigantes (cantos) e médias (paredes, árvore, barracas) com listras vermelhas gastas e brancas osso, neve no pé e uma luzinha falhando no gancho, no lobby e na arena; **biscoitos de gengibre** com olhos de glacê e botões de bala perto da árvore e das barracas (lobby) e das paredes (arena).
- **Só decoração:** todas as peças com `CanCollide` e `CanTouch` desligados e fora dos caminhos em cruz, dos spawns e das rotas principais — enfeite não trava ninguém nem muda rota de fuga.

### Armários para se esconder (arena)
- **Seis armários altos** de metal escuro com porta vermelha gasta e neve no teto, encostados nas paredes oeste/leste (±98) e nos fundos norte/sul, sempre com a frente livre como rota de fuga.
- **Entrar:** inocente **NORMAL ou FERIDO** usa o prompt **"Esconder/Sair"** do armário (um por armário; distância conferida no servidor). Assassino **não entra** (o prompt nem aparece para ele e o servidor recusa), caído e eliminado **não entram**.
- **Escondido:** o personagem é teletransportado para dentro do armário, fica **invisível e sem nome/barra de vida** para os outros (transparência total + `DisplayDistanceType.None`), **travado** (ancorado, velocidade 0, sem poderes — o servidor ignora qualquer pedido de poder de quem está escondido) e **protegido**: o golpe do assassino ignora escondidos, e o poder de **visão do assassino não revela** quem está no armário (o cliente pula quem tem o atributo `Escondido`). A porta abre e fecha com um giro rápido ao entrar/sair (efeito visual simples; sem som próprio por enquanto).
- **Sair:** o mesmo prompt devolve o jogador para a frente do armário, visível e livre. Se a rodada acabar, o jogador for eliminado ou sair do jogo, o reset restaura visual, nome, movimento e libera o armário.
- **Limitações:** escondido **não resgata** companheiro e **não conserta gerador** (precisa sair antes); o texto do prompt é único ("Esconder/Sair") porque o Roblox não muda o texto por jogador; a tensão por proximidade continua valendo para o escondido (ele ouve o coração, mas o assassino não o vê).

### Hacker X1 — assassino novo (premium raro)
- Pedido do filho de Junior a partir de uma foto de referência (hacker sombrio de lenda do Roblox). **Criação ORIGINAL nossa, inspirada só no arquétipo "hacker sombrio"**: não usa o nome nem copia o visual do personagem da foto.
- **Visual:** corpo preto, tronco verde-escuro com casca e **padrão de glitch em quadradinhos de pixel** verdes neon e pretos (distribuição própria, assimétrica), **núcleo vermelho neon no peito**, **olhos vermelhos simples**, faixa de glitch na testa e **cubinhos de glitch flutuando** ao redor do tronco/ombros. Arma: **foice**, como o padrão (era motosserra até a 0.9.4; a 0.9.5 trocou a arma padrão por foice).
- **Categoria (decisão de Junior): PREMIUM RARO em Robux — 499 Robux** de referência (CATALOGO.md e PLANO-NEGOCIOS.md). **Não vende por moedinhas**: no painel Classes ele aparece com **cadeado premium** (como Green/Ogro) até a loja de Robux abrir; o servidor só equipa com o desbloqueio `SkinHackerX1Desbloqueada` (salvo na DataStore) e o `applyMonsterSkin` tem a mesma trava (sem desbloqueio, cai para o Mascarado do Lago).

- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau. Não executado no Studio nesta etapa; conferir no teste: golpe ATACAR acertando/errando, armário escondendo de verdade (segundo jogador não vê nome nem corpo), Hacker X1 bloqueado no painel Classes.

## Versão 0.9.2 construída localmente em 05/12/2026 (roleta, temporadas, poderes por personagem, HUD e loja/inventário)

### Roleta do Assassino (pedido de Junior)
- Quando a intermissão do lobby (30s) acaba e a partida vai começar, **não** revela mais o assassino direto: todos os participantes veem a **ROLETA DO ASSASSINO** (`src/client/Roleta.client.luau`, RemoteEvent próprio `RoletaEvento`).
- **Visual:** tela escurecida, título em fonte de terror, roda com um segmento por participante (nomes escritos nos segmentos, cores alternadas de terror natalino — vermelho gasto, verde pinho, osso, vinho), ponteiro dourado no topo. A roda gira **5s** (`ROULETTE_SPIN_TIME`) com desaceleração (tween Quint/Out, ~5 voltas) e para **exatamente** no nome sorteado; aí uma **faca montada de peças voa e crava** na roda apontando o vencedor, o segmento dele doura e a tela anuncia **"O ASSASSINO É: \<nome\>"** por **2,6s** (`ROULETTE_REVEAL_TIME`). Depois a tela some sozinha. Funciona no celular (a interface é toda em escala/offset pensada para tela pequena).
- **Regras de sincronização (o ponto crítico):**
  - O **servidor continua sendo a única fonte do sorteio**: ele sorteia o monstro como sempre (`monsterIndex` sobre a lista de participantes) e manda para cada participante, por `FireClient`, **a lista de nomes na mesma ordem + o índice sorteado + o tempo de giro**. O cliente **nunca** sorteia nada: só anima a roda até parar no índice que o servidor mandou. Resultado da roleta = monstro da rodada, sempre.
  - Durante a roleta, todos os participantes estão **congelados na arena** (raiz ancorada, `setFrozen`) já com papel, skin e vida prontos, e a trava `rouletteActive` faz o servidor **ignorar qualquer pedido de poder/ataque**. A **contagem de 180s só começa depois** do giro + revelação + 1,2s do aviso "\<nome\> É O ASSASSINO! FUJAM!".
  - **Quem entra atrasado não trava nada:** quem não era participante no sorteio não recebe o evento, não vê a roleta, fica no lobby e só vê o aviso com o resultado; joga na próxima rodada.

### Temporadas das mochilas (decisão de Junior)
- As mochilas **não lançam todas de uma vez**: **Temporada 1 (Natal)** só tem a **Mochila Câmera** ativa, como promoção gratuita do evento.
- **Requisito da Câmera virou DUPLO:** 12 dias de login (`EVENTO_DIAS_META`) **e** 3 partidas jogadas durante o evento (`EVENTO_PARTIDAS_META = 3`). O contador de partidas do evento (`LoginEventoPartidas`, salvo na DataStore como `EventoPartidas`) sobe no começo de cada rodada para quem participa com o evento ativo; o desbloqueio é centralizado no servidor (`checkCameraUnlock`) e o painel do evento mostra **os dois progressos** (login X/12 e partidas X/3; a barrinha é a média dos dois).
- **Retrovisor e Mirror (branca/preta):** continuam visíveis na LOJA com cadeado **"🔒 TEMPORADA QUE VEM"**, **sem compra e sem equipar** para jogador comum (o servidor bloqueia a compra e o desbloqueio fora de temporada). Os visuais **não** foram removidos. **Testadores** (lista `TESTER_USER_IDS` / atributo `Testador`) continuam usando como já estava.
- Roteiro registrado no CATALOGO.md e no LANCAMENTO.md: **T1 Natal** (Câmera grátis) → **T2 Carnaval/Praia Brasil** (próxima mochila; Retrovisor é a candidata) → **temporada futura especial** com a **Mirror lendária**.

### Poder especial por personagem (decisão de Junior e do filho)
- O **Pulo Alto saiu do inocente genérico** (botão e handler removidos dos dois lados). Todo inocente mantém a **RASTEIRA**; o especial depende da **skin equipada**. Sobrevivente normal **não tem especial**.
- **Todas as skins de sobrevivente agora equipam de verdade** (antes só o TEA equipava): desbloqueio validado e salvo no servidor — TEA grátis; Atleta por **3 rodadas jogadas** (total salvo `RodadasJogadasTotal`); Militar por **1 resgate** (total salvo `ResgatesTotal`); Skatista/Anjo/Pirata por **moedinhas** (1.200/2.000/3.000, compra genérica no servidor); Astronauta/Ninja/Guardião **premium** (atributo de desbloqueio, como os monstros premium — a venda em Robux abre quando os passes existirem). O visual das skins novas é **simples nesta etapa**: paleta de cores (camisa/calça) + peças de assinatura (fuzil do Militar nas costas, asas do Anjo, capacete de vidro do Astronauta, faixas neon do Skatista/Ninja, faixa dourada do Guardião). Modelagem detalhada é etapa futura — sem prometer o que não tem.
- **Como usa:** botão pequeno **ESPECIAL** ao lado dos poderes na partida (o rótulo muda por personagem: FOCO, DISPARADA, ESCUDO, DASH, BÊNÇÃO, MAPA, PULO LUNAR, FUMAÇA, INVESTIDA), tecla **E** no PC. O cliente só pede (`"Especial"`); o **servidor valida** papel, estado, skin equipada, desbloqueio e recarga. Recarga padrão **20s** (Pirata **30s**), guardada no servidor por jogador.
- **Os especiais (comportamento exato implementado):**
  - **Inclusão TEA — Foco Calmo:** por **5s** o atributo `FocoCalmo` fica ligado: o cliente do assassino **não desenha** esse jogador no poder de visão, e o cliente do próprio TEA **zera a tensão** (som e vinheta) enquanto durar.
  - **Atleta XR7 — Disparada:** impulso de velocidade **+30 por 2s** (mesmo sistema de boost dos poderes, com rastro azul).
  - **Militar Extremo — Escudo Tático:** arma um bloqueio com **bolha visual azul**; o **próximo golpe** do assassino que acertaria esse jogador é **anulado** (o golpe gasta a recarga do assassino, ninguém cai) e o escudo acaba. Fica armado até bater o golpe, acabar a rodada ou resetar.
  - **Skatista Neon — Dash de Skate:** deslize rápido e longo (**velocidade 70 por 0,5s**) na direção do olhar, **sem dano e sem tontura**.
  - **Anjo Guerreiro Medieval — Bênção:** cura **30 de vida** de si e dos aliados vivos (NORMAL/FERIDO) num **raio de 12**; aliado **CAÍDO** dentro do raio **não levanta**: ganha **+3s** na contagem dele (`downBonus`, a barra de resgate usa o total com bônus).
  - **Pirata — Mapa do Tesouro:** revela os **3 geradores por 6s só na tela dele** (destaque dourado) e paga **+10 moedas** ao usar. Recarga **30s**.
  - **Astronauta — Pulo Lunar:** o antigo Pulo Alto (impulso vertical 80, só com o pé no chão; pedir no ar não gasta a recarga).
  - **Ninja Neon — Fumaça:** por **3s** o cliente do assassino esconde corpo, nome e barra desse jogador (transparência local + nome desligado) e a visão dele também não revela. **Invisível não é invencível:** se o assassino acertar a posição, o golpe pega.
  - **Guardião Branco — Investida do Escudo:** avança rápido (**60 por 0,45s**); se encostar no assassino, **empurra** ele longe (impulso 42 + salto) e deixa **tonto por 1,5s, sem dano**.
- **Equilíbrio:** um especial por vez — não funciona durante a rasteira/dash nem empilha com ela; efeitos simples e leves. O poder **vem junto com o personagem** (grátis/moedinhas/premium), **nada de vender poder separado**. A LOJA mostra o nome do poder de cada personagem no detalhe ("⚡ \<poder\>").

### HUD: moedas sempre visíveis, vida só na partida (pedido do filho)
- **Contador de MOEDAS novo:** pílula dourada no **canto superior direito**, **sempre visível e legível** (ícone 🪙 + "MOEDAS" + número formatado no padrão BR, ex.: 1.250), no **lobby e na partida**. Atualiza **ao vivo** a cada moeda ganha (missão, gerador, resgate, login, especial do Pirata...), lendo o `leaderstats` direto. Antes as moedas só apareciam dentro do painel de Classes, pequenas.
- **Barra de VIDA (e estamina) só na partida:** a condição de exibição foi apertada para exigir `EmPartida` de verdade. **No lobby não aparece barra nenhuma**: quem fica em destaque no topo do lobby é o contador de moedas. A barrinha de moedas dentro da LOJA também ficou maior e no mesmo formato ("🪙 MOEDAS 1.250").
- **Revisão de textos da interface (o que foi ajustado):**
  - Aviso de missão completa (toast) **desceu de 48px para 100px** no topo: em 48 ele ficava **em cima da faixa de status do lobby** (título + faixa ocupam o topo até ~92px) e os textos se atropelavam. Em 100 fica livre no lobby e na partida.
  - Painel de missões: cabeçalho 12→13 e linhas 11→12.
  - LOJA: detalhe dos itens 11→12, botão de ação 11→12 e um pouco mais largo (118→126px, para caber textos como "🔒 TEMPORADA QUE VEM"), saldo de moedas 12→14.
  - Painel do evento de Natal: título 12→13, linhas de progresso/recompensa 11→12, rodapé 10→11.
  - Botões de poder na partida: rótulo 11→12.
  - Mantida a regra: na partida a interface continua **limpa e pequena** (só a pílula de status no topo, moedas discretas no canto, barras e botões nas bordas).

### LOJA e INVENTÁRIO separados (pedido do filho)
- O botão **CLASSES** do lobby virou **🛒 LOJA**: é o mesmo painel de compra de antes (validações do servidor intactas), agora com **4 abas — ASSASSINOS, SOBREVIVENTES, ITENS e PRODUTOS** — com preços, cadeados e compra como já funcionava. A aba **PRODUTOS** já lista os planejados (Dobro de Moedas, Chance Dobrada de Monstro, Pacote de Moedas, VIP) como **🔒 EM BREVE**: os passes/produtos do Roblox ainda não foram criados por Junior; quando forem, os IDs entram no cliente e no servidor.
- Botão novo **🎒 INVENTÁRIO** no lobby (junto de ASSISTIR e LOJA): painel **só com a coleção do jogador** — sobreviventes desbloqueados, assassinos desbloqueados, mochilas desbloqueadas e a **trilha de velocidade** (rastro azul, automática, selo "JÁ É SUA"). **Sem preço e sem cadeado**: quem não tem, nem aparece. Cada item equipável tem botão **EQUIPAR**, que manda o mesmo pedido da loja (o servidor valida de novo). Abrir um painel fecha o outro. A lista lê os atributos/desbloqueios existentes e atualiza ao vivo se algo desbloquear com o painel aberto.
- Textos de ajuda e mensagens do servidor que falavam "painel Classes" agora falam **LOJA**.

- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau. Não executado no Studio nesta etapa; conferir no teste: a roleta parando no nome certo e destravando a rodada, Câmera pedindo login + partidas, cada especial com a skin certa (e o botão ESPECIAL sumindo para o Sobrevivente normal), moedas no topo atualizando, barra de vida fora do lobby, LOJA com 4 abas e INVENTÁRIO só com o que já tem.

## Versão 0.9.3 construída localmente em 05/12/2026 (mapa mais fechado + terraço, feedback do teste do filho)

O filho de Junior testou a 0.9.2 e apontou: a arena estava **muito aberta/livre**, tinha **plataformas voando do nada** e **rampas sem sentido**. A 0.9.3 redesenha só o mapa da arena; mecânicas, spawns de partida, roleta, armários, doces, escudo e todo o resto ficam como estavam, salvo os ajustes de posição documentados abaixo.

### O que foi removido
- **"Plataforma Alta"** (28×3×18 flutuando em (0, 12, -70), sem nenhum apoio): apagada.
- **"Rampa"** inclinada em (0, 5, -42), que não levava a lugar nenhum: apagada. Não resta nenhuma rampa nem WedgePart de circulação na arena (os únicos wedges restantes são telhados de casa, que são telhado mesmo).
- **Plataforma Central**: não foi removida, mas **apoiada no chão** — antes o bloco de pedra (30×3×30 em y=3) flutuava 1,5 stud acima do piso; agora está centrado em y=1,5, encostado no chão, como um palanque baixo de subir pulando.

### Como o mapa fechou (corredores e becos)
Tudo novo é **apoiado no chão** e foi posicionado com folga dos spawns (~8 studs), sem cobrir geradores nem armários, e sem fechar os caminhos em cruz (eles continuam passando, só mais estreitos em trechos):
- **2 casinhas da vila dentro da arena** (20×12×16, parede escura, telhado inclinado com janelinha acesa que entra no sistema de luzes falhando): uma a **noroeste (-72, -58)** e outra a **sudeste (74, 58, virada a 180°)**. São obstáculos sólidos para dar a volta; o espaço entre cada casa e a parede da arena vira um **beco de fuga**.
- **4 muros de neve compacta** (5 de altura, com capinha de neve): horizontal em **(-20, -20)** (26 de comprimento), vertical em **(22, 18)** (26), horizontal em **(8, 58)** (30) e horizontal em **(58, -64)** (24). Quebram as retas e a visão; sempre dá para contornar pelas pontas.
- **2 cercas altas de madeira** (trilhos + mourões com neve, 6,4 de altura): horizontal em **(-55, 30)** formando um corredor de ~7 studs com o presente gigante de (-45, 45); vertical em **(62, -20)** formando um beco de ~8 studs com o presente gigante de (45, -40). A cerca leste termina em z=-7 justamente para não apertar o spawn (65, 0).
- **4 pinheiros extras nas bordas** (escala 0,9, sem enfeites): (-102, -44), (102, 48), (-40, 103) e (48, -105) — sombra e esconderijo visual encostados nas paredes.

### A segunda área: Terraço da Vila (elevado, apoiado, com escadas)
- **Deck de madeira de 80×36** no fundo norte da arena (x de -40 a 40, z de -100 a -64), **piso a 9 studs** de altura, sustentado por **9 pilares de madeira** (grade 3×3 em x ∈ {-34, 0, 34}, z ∈ {-94, -82, -70}) que nascem no chão: apoio visual completo, nada flutua. Faixa de neve decorativa na beirada sul.
- **Embaixo do deck** fica uma área coberta e escura (7 studs livres entre o chão e o tabuado), que funciona como esconderijo no nível do chão.
- **Duas escadas de degraus de verdade** (nada de rampa): uma a **oeste (x=-30)** e outra a **leste (x=30)**, cada uma com **9 degraus** de 1 de altura × 2 de fundo, descendo da borda sul do deck (z=-64) até quase o chão (z=-46), com **corrimão inclinado** dos dois lados acompanhando a subida. Quem sobe por uma escada pode descer pela outra ou pular das bordas do deck: **não é beco sem saída**.
- **Guarda-corpo baixo** (mourões + trilho a 2,2 do piso) nas 4 bordas do deck, aberto **só** nas bocas das duas escadas (x de -34 a -26 e de 26 a 34 na borda sul). Luzinhas falhando nos cantos do guarda-corpo (só Neon, sem PointLight nova).

### Impactos em spawns, geradores e armários (ajustes documentados)
- **Gerador 3 subiu para o terraço:** de (20, 0, 82), no sul, para **(20, 9, -82)**, sobre o deck. Os geradores 1 (-78, 18) e 2 (78, -18) não mudaram. Continuam 3 geradores funcionando do mesmo jeito (conserto, prêmio, missões); quem conserta no terraço vê a arena toda, mas o assassino precisa subir por uma das escadas — e o fugitivo pode fugir pela outra escada ou pulando do deck.
- **Spawn norte (0, 4, -65) → (0, 4, -52):** o ponto antigo ficou **embaixo do deck**; agora o jogador nasce na frente do terraço, entre as duas escadas, em área aberta. Os outros 7 spawns não mudaram.
- **Armário da parede norte (24, -100) → (56, -100):** o antigo ficou embaixo do deck (o armário tem 9,5 de altura e o deck está a 9). O novo ponto fica no trecho livre da parede norte, a leste do terraço. Os outros 5 armários não mudaram.
- **Árvore seca (0, -94) → (-58, -100):** também estava sob o deck; foi para o canto noroeste, fora da projeção do tabuado.
- Doces de Natal (bengalas/biscoitos), presentes gigantes, lápides, postes e os caminhos em cruz não mudaram de lugar.

### Limitações e o que conferir no Studio
- Nada foi executado no Studio nesta etapa: conferir visualmente o terraço (pilares, escadas, guarda-corpo), se os degraus sobem com fluidez (degrau de 1×2 é o padrão confortável do Roblox), o corrimão inclinado acompanhando a escada e as casinhas/becos sem travar a movimentação.
- O corrimão das escadas é uma barra inclinada calculada pelo ângulo da escada (sobe 9 em 18 de fundo, ~26,6°); se no Studio ela parecer deslocada, é ajuste fino de posição/ângulo, sem impacto na jogabilidade.
- Quem está no terraço continua alcançável pelo poder de visão do assassino e pelos especiais normalmente; o terraço não tem regra própria, é só terreno elevado.
- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau.

## Versão 0.9.4 construída localmente em 05/12/2026 (terceira pessoa + monstro nasce no terraço, feedback do teste do filho)

Dois ajustes de teste, sem mexer em nenhuma outra mecânica da 0.9.3:

### Terceira pessoa em tudo (a primeira pessoa foi desfeita)
- **Decisão de Junior após o teste:** a câmera em **primeira pessoa na partida ficou ruim de jogar**. A trava colocada na 0.9 (`LockFirstPerson` + zoom travado em 0,5 no cliente `Poderes.client.luau`, função `refreshCameraMode`) foi **removida**.
- Agora **lobby e partida** usam o comportamento **padrão do Roblox**: `CameraMode = Classic`, zoom liberado nos limites normais (mínimo 0,5, máximo 400), sem trava em nenhum momento. A `refreshCameraMode` ficou só como garantia: ela reaplica esse estado padrão ao entrar/sair da partida, ao trocar de papel/estado e ao renascer, para nenhum resíduo de versão antiga deixar a câmera presa.
- **O que continua funcionando igual:** o botão **ESPELHO** (visão traseira das mochilas) e o modo **Assistir** usam câmera própria (`Scriptable`/`Custom` com assunto no Humanoid de quem está sendo visto) e, ao desligar, **devolvem a câmera normal de terceira pessoa** — esse retorno já era o comportamento deles e não precisou mudar. A **vinheta de tensão por proximidade** continua valendo em terceira pessoa, sem alteração (ela nunca dependeu da câmera).
- A seção "Primeira pessoa + tensão por proximidade (ainda na 0.9)" deste documento fica como **registro histórico** da 0.9; a parte da câmera **não vale mais** a partir da 0.9.4. Vale a tensão (som contido + vinheta), que continua.

### O monstro nasce no meio do terraço, num círculo vulcânico
- O ponto de nascimento do monstro mudou: ele **não usa mais os spawns do chão**. No teleporte inicial da rodada, o monstro vai para a constante **`MONSTER_SPAWN = (0, DECK_TOP + 4, -82)`** — o **meio do deck do Terraço da Vila** (o deck vai de x -40 a 40 e z -100 a -64, piso a 9 studs; o centro é (0, -82)). Os **inocentes continuam nascendo nos spawns normais no chão** (`arenaPositions`), todos longe do terraço.
- **Decoração do ponto (círculo de invocação):** um **disco de pedra vulcânica escura** (Basalt, 15 de diâmetro) **rente ao piso do deck**, com **rachaduras de lava** (tirinhas finas de Neon vermelho/laranja saindo do centro), um **anel de 10 pedras vulcânicas** em volta com **luzinhas vermelhas falhando** entre algumas delas e **uma PointLight vermelha contida** (alcance 17) no centro. Clima de ritual/summon para combinar com a revelação da roleta.
- **Sem atrapalhar o jogo:** disco, lava, pedras e luzinhas têm **colisão e toque desligados** (o disco é rente ao piso) — o monstro nasce no meio do círculo e sai andando normalmente, inclusive descendo pelas escadas. O gerador 3 continua no terraço em (20, 9, -82), fora do círculo.
- **Roleta/revelação sem mudança:** os participantes nascem, ficam **congelados** durante a roleta (o monstro congelado em cima do círculo, no terraço) e são liberados juntos quando a contagem começa, como já era.
- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau. Não executado no Studio nesta etapa; conferir no teste: câmera livre em terceira pessoa no lobby e na partida (inclusive depois de usar ESPELHO e Assistir), monstro nascendo no centro do terraço sobre o círculo, e a descida dele pelas escadas sem travar.

## Versão 0.9.5 construída localmente em 05/12/2026 (abertura, foice, visão verde, claridade, marca do caído, roleta de cassino)

Correções e refinamentos do teste da 0.9.4, pedidos por Junior e pelo filho:

### Tela de abertura da partida
- Depois da roleta e da revelação, a tela de cada participante fica **TODA PRETA** por **2 segundos** (`OPENING_TIME`, no servidor) com **"PEGA-PEGA EXTREMO"**, **"COMEÇOU!"** e, embaixo, **o nome do próprio jogador** (o cliente usa o `LocalPlayer.Name`; cada um vê o seu nome, o servidor não manda nome nenhum). A tela é do cliente `Roleta.client.luau` (GUI `AberturaHUD`, DisplayOrder 30), com fade de entrada de 0,25s e fade de saída de 0,45s.
- **Sincronização:** o servidor dispara o novo RemoteEvent **`AberturaEvento`** (manda só o tempo) e **segura todos os participantes congelados** (`setFrozen` + trava `rouletteActive`) durante a abertura. Só quando a tela abre é que ele descongela todo mundo, anuncia o assassino e a **contagem de 180s começa junto** — ninguém sai na frente e a abertura não atrasa ninguém de forma injusta. A espera extra de 1,2s que existia depois do anúncio foi removida. Quem não é participante não recebe o evento e não vê a tela.

### Arma do assassino: FOICE (a motosserra saiu)
- O filho achou a motosserra **grande demais** no teste. No caminho cogitou-se uma faca, mas a decisão final dele é **FOICE**: a arma padrão das skins que usavam motosserra (Mascarado, Green, Vampira, Ogro, Hacker X1, Palhaço) agora é a nova `attachAssassinScythe` — cabo de madeira gasto (3,0 de comprimento) + lâmina curva de 5 pecinhas em arco, **menor que a motosserra antiga e menor que a foice comprida do Espantalho** (4,4), que **continua só dele**.
- As peças se chamam "Foice..." de propósito: o **brilho do golpe** (`playAttackSwingEffect`) procura esse nome e cobre as duas foices. A mecânica do ATACAR/F não mudou: mesmo alcance (6,5), cone de frente e recarga de 1,2s. A função `attachChainsaw` e as peças "Motosserra..." foram removidas do código; citações em seções antigas deste documento são histórico das versões em que a motosserra existia.

### Poder de visão do assassino em VERDE CLARO
- Os inocentes mostrados pelo poder de visão através das paredes agora aparecem em **verde-limão brilhante (140, 255, 120)**, não mais vermelho (214, 92, 96) — o filho apontou que já tem vermelho demais no jogo. Continua **só na tela do assassino e só durante os 5s do poder**, criado no cliente dele (`VisaoLocalInocente`, em `Poderes.client.luau`). Não confundir com a marca do caído (abaixo): audiências e momentos diferentes.

### Claridade do mapa (valores ajustados no servidor, seção CLIMA)
O jogo estava **escuro demais**. Ajustes, mantendo a meia-noite e o clima de terror:
- `Lighting.Brightness`: **1.4 → 2.1**
- `Lighting.Ambient`: **(42, 48, 78) → (74, 80, 112)**
- `Lighting.OutdoorAmbient`: **(55, 55, 95) → (92, 94, 128)**
- `Lighting.FogColor`: **(30, 36, 58) → (44, 50, 76)**; `FogStart` **60 → 95**; `FogEnd` **220 → 320** (névoa menos densa, enxerga mais longe)
- `Atmosphere.Density`: **0.35 → 0.26**; `Atmosphere.Color` **(90, 90, 140) → (104, 104, 152)**; `Decay` **(30, 30, 60) → (38, 38, 68)**
Resultado esperado: personagens, rotas e letreiros bem visíveis, sem virar dia e sem lavar o terror.

### Marca verde do caído — reforçada
- Conferido: a marca que existia era só o destaque **amarelo fraco do servidor** (`Occluded`, some atrás da parede, igual para todo mundo) — na prática, o caído **não** era visível através das paredes. Agora é de verdade, no cliente `Poderes.client.luau`: um loop leve (0,25s) cria o Highlight local **`MarcaVerdeCaido`** — **verde vivo (64, 255, 120), preenchimento 0.45, contorno cheio, `AlwaysOnTop`** — no personagem de cada companheiro com `Estado == CAIDO`, **só na tela de quem é inocente** (o assassino nunca vê). Some sozinha quando o caído levanta, é eliminado, sai do jogo ou a rodada acaba. Um Highlight por caído: leve no celular.

### Efeitos das skills — revisão de clareza (sem pesar)
- **Visão através das paredes** (`showThroughWalls`): preenchimento **0.55 → 0.5** e contorno **0.15 → 0.05** — todos os destaques por parede (visão verde, assassino revelado pelo gerador, geradores do Pirata) leem melhor de longe.
- **Brilho do golpe da foice:** o flash Neon nas peças dura **0,15s → 0,2s**, legível no balanço.
- **Rastro de velocidade** (poder Correr do assassino, Disparada do XR7): mesmo Trail único, com começo mais visível (transparência **0,25 → 0,15**) e `LightEmission` **0,6 → 0,8**.
- Nada de emissores novos nem loops novos: só ajustes de cor/intensidade/duração nos efeitos que já existiam (Highlights, Trail, flash de material, estrelas da tontura e bolhas, que já estavam claros).

### Roleta de cassino (refinamento visual)
- A roda ganhou visual de **roleta de cassino** (inspiração: a roleta do vídeo de propaganda): **aro de madeira escura com filete dourado** atrás do disco, **12 bolinhas douradas** igualmente espaçadas sobre o anel (como os pinos da roleta real), segmentos com **filete claro separando as "casinhas"**, placa um pouco mais alta (0,15 → 0,16) e nomes com fonte até 16.
- **Nomes em ordem, garantido:** os segmentos são montados com `ipairs` sobre a lista que o servidor manda — **um nome por segmento, na ordem dos jogadores da partida, sem embaralhar nem repetir**, nome inteiro na placa (o corte `AtEnd` só existe como segurança para nomes absurdamente longos). A **faca continua cravando** no segmento vencedor no final, e a sincronização não mudou: **o servidor sorteia e manda o índice; o cliente só anima** até parar nele.

- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau. Não executado no Studio nesta etapa; conferir no teste: a tela preta abrindo junto com a largada, a foice nova na mão de cada skin (e a comprida só no Espantalho), a visão do assassino em verde, o mapa mais claro sem perder o terror, a marca verde do caído vista de longe por um inocente (e invisível para o assassino) e a roleta com cara de cassino parando no nome certo.

## Versão 0.9.6 construída localmente em 05/12/2026 (correção da roleta cinza + moedas x placar, dos prints do teste)

### A roleta toda cinza, sem nome de ninguém — causa encontrada e corrigida
Junior testou a 0.9.5 no Studio com prints: na hora do sorteio, a roleta aparecia como um **redondo todo cinza, sem os segmentos coloridos e sem o nome de nenhum jogador**. Investigação no código (cliente `Roleta.client.luau` e payload do servidor):
- **O payload do servidor estava certo:** ele manda a lista de nomes (`player.Name` de cada participante, na ordem), o índice sorteado e o tempo de giro. A lista **não** chegava vazia.
- **A causa era o pivô de rotação do grupo de segmentos:** o `spinGroup` (o Frame que segura as placas e gira no tween) estava **sem `AnchorPoint` e sem `Position` centrados** — ou seja, âncora no canto superior esquerdo (0, 0). No Roblox, um objeto de interface gira **em torno da sua âncora**: a roda girava em torno do **canto**, não do miolo. Durante o giro as placas coloridas orbitavam para fora do disco e, na parada (o ajuste final quase nunca é múltiplo de 360), o grupo inteiro ficava **deslocado para fora da roda** — na tela sobrava só o disco escuro/cinza, sem segmento e sem nome. Era exatamente o print.
- **Correção:** `spinGroup` agora tem `AnchorPoint (0.5, 0.5)` e `Position (0.5, 0.5)`: cobre a moldura igual a antes, mas gira em torno do centro da roleta. A matemática de parada (parar o centro do segmento sorteado no ponteiro do topo) volta a valer como foi desenhada.
- **Reforço de ZIndex (segunda causa possível, eliminada):** as placas e os textos dos nomes estavam no **ZIndex padrão (1), abaixo do disco (2)**. No comportamento padrão de ZIndex (Sibling) o grupo (3) ainda ficava por cima, mas qualquer mudança de comportamento deixaria o disco cobrindo os segmentos. Agora é explícito e ordenado: aro 1, disco/bolinhas 2, **placas 3, nomes 4**, miolo 6, ponteiro 7, faca 8.
- **Legibilidade e fallback:** nome ganhou **contorno escuro** (lê sobre qualquer cor de segmento); a **altura da placa acompanha o tamanho do segmento** (com pouca gente — o teste era de 2 jogadores — a placa fica mais alta, até 0,30; com 8 fica 0,16); e se algum nome vier vazio ou não for texto, o cliente usa o **nome do jogador de mesmo índice** (`Players:GetPlayers()`), com "Jogador N" como último recurso. Segmento sem nome não acontece mais. A faca continua cravando no segmento sorteado e o anúncio usa o mesmo nome exibido na placa.

### Moedas sobrepostas ao placar de pessoas — corrigido
- Nos prints, a pílula **MOEDAS** (canto superior direito) ficava **por cima do placar de pessoas** que o Roblox abre no mesmo canto, com os textos se misturando ("MOEDAS" sobre "Pessoas"). Esse placar é da **interface nativa do Roblox** (é ele que mostra a coluna de moedas do leaderstats): **não dá para mover nem redimensionar** pelo jogo, e ele abre para baixo com a altura da lista de jogadores.
- **Correção:** quem se moveu foi a pílula. Ela saiu do canto superior direito e agora fica na **lateral direita, acima do botão ESPELHO e dos botões de poder** (`AnchorPoint (1, 1)`, `Position (1, -10, 1, -248)`), um canto onde nada mais abre por cima. Pílula e placar ficam **legíveis ao mesmo tempo, no PC e no celular**. O resto não mudou: mesmo tamanho, mesma cor dourada, continua sempre visível no lobby e na partida e atualizando ao vivo pelo leaderstats.

- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau. Não executado no Studio nesta etapa; conferir no teste: a roleta girando **em torno do centro**, com segmentos coloridos e nomes legíveis, parando no sorteado com a faca; e a pílula de moedas visível na lateral direita **com o placar de pessoas aberto ao mesmo tempo**.

## Versão 0.9.7 construída localmente em 05/12/2026 (corrimão das escadas do terraço, feedback do teste do filho)

O filho de Junior testou a 0.9.6 jogando e apontou as **escadas do Terraço da Vila**: está **fácil cair** delas e o corrimão está **torto e do lado contrário**. Ele tinha razão — e não era "ajuste fino de posição/ângulo", como a seção 0.9.3 supôs. Investigação na `buildStairs` do servidor encontrou **três erros de verdade**:

### O que estava torto/errado (causas encontradas no código)
- **Inclinação invertida:** a barra era girada com `CFrame.Angles(math.rad(-26.57), 0, 0)`; com esse sinal, a ponta do lado do **chão** (z≈-46) ficava a **~11,8 de altura** e a ponta do lado do **deck** (z≈-64) a **~2,8** — o corrimão subia para o lado errado, ao contrário da escada, que desce para o chão.
- **Barra fora da escada:** o trilho ficava em **x = centro ± 4,3**, mas os degraus só vão até **± 4,0**: a barra flutuava **ao lado** da escada, sem nada embaixo.
- **Um único pé que nem encostava:** só existia um `PeCorrimao` (3,4 de altura em z=-46,5), e naquele ponto a barra passava a **~11,6 de altura** — o pé não tocava o trilho. O corrimão inteiro ficava solto no ar, sustentado por nada.

### Como os corrimãos foram refeitos (as duas escadas, os dois lados)
- **Trilho reto por dois pontos, sem ângulo chutado:** o trilho agora é montado a partir de dois pontos calculados sobre a **linha dos bicos dos degraus** (que passa por (z=-62, y=9) e (z=-46, y=1), o mesmo ritmo 1 de altura × 2 de fundo dos degraus): pé a **y=3,3 em z=-46** e topo a **y=11,3 em z=-62**, sempre **2,3 studs acima da linha dos degraus** (altura confortável, na mesma família dos 2,2 do guarda-corpo do deck). A orientação usa `CFrame.new(meio, topo)`: o eixo da barra fica exatamente sobre a linha dos dois pontos — **não existe mais sinal de ângulo para trocar**. Comprimento resultante ~17,89 (antes era uma barra de 20,2 maior que a própria escada).
- **Mourões verticais apoiados nos degraus:** 5 por lado, nos degraus **1, 3, 5, 7 e 9** (peças `MouraoEscada`, substituindo o `PeCorrimao`): nascem no piso do degrau e sobem 2,9, **entrando um pouco no trilho** (a linha dele passa a 2,8 sobre o centro do degrau) — sem folga e sem flutuar.
- **Dentro da largura da escada:** trilho e mourões a **± 3,7** (peças de 0,5 vão de 3,45 a 3,95, apoiadas no degrau que vai até 4,0), nos **dois lados** de cada escada — o lado de fora protege da queda e o de dentro acompanha a parede de baixo do deck. Sobram **~6,9 studs livres de passagem** no meio: não bloqueia subida nem descida.
- **Junção com o guarda-corpo do deck:** o topo do trilho termina a **11,3** em z=-62; o trilho do guarda-corpo está a **11,2** e os mourões das bocas das escadas estão em z=-64 — a passagem da escada para o deck fica **contínua, sem degrau de altura** nem vão aberto na boca.
- **Checagem numérica feita fora do jogo** (script de conferência com a mesma matemática do código): altura do trilho acima da linha dos degraus = **2,3 em todos os pontos** de z=-62 a z=-46; topo de cada mourão 0,1 acima da linha do trilho (embutido, sem vão); pontas e comprimento conferem.

- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau (servidor, Lobby, Missoes, Poderes, Roleta e Missoes compartilhadas); cabeçalhos em **VERSAO 0.9.7** (servidor e os 4 clientes). Não executado no Studio nesta etapa; conferir no teste: subir e descer as duas escadas segurando a vista no corrimão (trilho reto acompanhando os degraus, mourões em cima dos degraus dos dois lados), a junção com o guarda-corpo nas bocas das escadas e se a passagem continua folgada com 2 jogadores cruzando na escada.

## Versão 0.9.8 construída localmente em 05/12/2026 (efeitos especiais, corrida/estamina, andar +5% e animações próprias — foco do filho de Junior)

O filho testou a 0.9.7 e foi direto: **os efeitos especiais estão ruins** e ele quer foco neles. Junto vieram: a troca da trilha azul por **raios amarelos**, um **botão de correr de verdade para os dois papéis**, **estamina 120 do assassino e 100 do inocente**, o **andar de todos 5% mais rápido** e **animações próprias** de locomoção (com corrida estilo ninja para o Ninja Neon). Nada de mecânica nova: é a mesma 0.9.7 com efeitos, corrida e movimento refeitos com carinho.

### 1. Raios amarelos no lugar da trilha azul
- A `Trail` azul (`addBlueTrail`/`RastroAzul`) foi **removida**. No lugar entra `addLightningEffect` no servidor: um loop leve por jogador (token, cancela o anterior) que a cada 0,07s solta **2 faíscas** — pecinhas finas e tortas de Neon amarelo (255,216,60 / 255,242,160) em volta do tronco, que somem em 0,18s — e pulsa uma **PointLight amarela** (`FlashAmarelo`, brilho 1,5 ↔ 0,3, alcance 7) no corpo. No máximo ~6 pecinhas vivas por vez: leve no celular, sem asset externo.
- Vale para **toda supervelocidade**: poder **Correr** do assassino, **Disparada** do Atleta XR7 e o **prêmio de velocidade do gerador** — este último **não tinha efeito nenhum** e agora tem. `clearSpeedEffect` (ex-`clearSpeedTrail`) apaga tudo na hora em reset, queda e tontura, e ainda limpa peças `RastroAzul*` por segurança.
- A corrida comum com estamina **não** ganha raios: raio amarelo = supervelocidade (poder/bônus), sempre. O item do INVENTÁRIO virou **"Raios de Velocidade"** e o botão CORRER [E] do assassino trocou o destaque azul por **amarelo**; o azul ficou só para a estamina (barra e botão de segurar).

### 2. Botão de correr unificado (os dois papéis)
- Conferido no teste: o botão **já existia** para os dois papéis ("SEGURAR: CORRER", cliente de Poderes), mas era pequeno (128×34), escondido no canto e sem retorno visual — na prática, parecia que não tinha. Agora é **um botão só, igual para assassino e inocente**: **168×48**, em cima das barras (longe dos botões de poder da direita), **acende em azul enquanto está segurando**, o texto vira **"CANSADO..."** quando a estamina acaba, e no celular **levantar o dedo em qualquer lugar da tela solta o correr** (antes, se o dedo escorregasse para fora do botão, o personagem podia ficar correndo sozinho). No PC, **Shift** continua fazendo o mesmo, e o servidor continua decidindo tudo (dreno, cansaço, velocidade) como já era.
- Comportamento da corrida (inalterado): segurar com estamina = corre drenando; soltou ou acabou = anda normal e recarrega após 0,8s; zerou = "cansado" até recuperar metade. O poder Correr do assassino continua separado (mais rápido, com raios, sem gastar estamina).

### 3. Estamina: assassino 120, inocente 100
- Constantes no servidor: `STAMINA_MAX = 100` (inocente), novo **`STAMINA_MAX_MONSTER = 120`** (assassino) e `STAMINA_MAX_INJURED = 60` — o ferido mantém a **regra proporcional de sempre: 60% da base do inocente** (o assassino não tem estado ferido, então não precisa de versão dele). Dreno (25/s) e recarga (20/s) não mudaram: o assassino corre ~4,8s seguidos contra ~4s do inocente, e o "cansado" libera aos 50% do máximo de cada um (60 para ele, 50 para o inocente).
- O máximo certo entra **desde o início da partida**: o reset da rodada usa 120 para o monstro, o loop de estamina usa o máximo do papel se precisar recriar a entrada, e como a HUD lê `EstaminaMaxima` dos atributos (que o `resetStamina` já sincroniza), o assassino **já nasce com a barra em 120/120** e o inocente com 100/100.

### 4. Andar +5% para todos (decisão confirmada pelo filho)
- A **velocidade normal de andar** de todos subiu **5%** (fator 1,05 sobre cada base): **inocente 16 → 16,8** (`SPEED_NORMAL`), **assassino 17,5 → 18,375** (`SPEED_MONSTER`), **ferido 12 → 12,6** (`SPEED_INJURED`). Valores finais são estes três, gravados nas constantes.
- Os **bônus não mudaram de valor nem de percentual**: sprint de estamina (22/23/15), poder Correr (26), prêmio do gerador (22), Disparada (30), rasteira (55/42) e dashes (70/60) continuam exatamente como estavam — onde o código aplicava o bônus por cima da base (o `applySpeed` usa o maior entre base e bônus), ele agora parte da base nova, sem nenhuma outra conta alterada.

### 5. Revisão geral dos efeitos (leve, sem sistema novo)
Um ajudante só novo — `spawnSparkBurst`, explosãozinha de pecinhas que sobem desvanecendo — reusado em tudo; o resto é ajuste de cor/intensidade/duração no que já existia:
- **Golpe da foice:** além do flash Neon de 0,2s nas peças, agora voam **4 faíscas cor de osso** (255,238,190) no balanço — o golpe "corta o ar" visível de longe.
- **Atordoamento:** estrelas um pouco maiores (0,45 → **0,55**) e o texto "TONTO!" ganhou **contorno preto explícito** (antes a cor padrão do contorno lavava no céu claro).
- **Resgate:** quem levanta ganha **9 faíscas verdes subindo** (110,255,150) — verde é a cor de "amigo a salvo" do jogo (marca do caído, visão). O momento do resgate agora se vê, não é só texto.
- **Bênção do Anjo:** aliado curado ganha **faíscas verdes**; aliado caído que ganhou +3s ganha **faíscas douradas**; e o próprio Anjo **brilha em dourado** quando a bênção ajuda alguém — de longe dá para saber quem curou.
- **Fumaça do Ninja:** era **só o atributo**, sem visual nenhum no servidor (só o cliente do assassino escondia o corpo). Agora estoura uma **nuvenzinha de 9 peças cinza-roxas sem Neon** (fumaça não brilha), maiores (1,25), subindo devagar e desvanecendo em 0,9s.
- **Dash de Skate / Investida do Escudo:** faíscas na saída — **rosa neon** (255,120,220) do Skatista e **brancas** (245,245,255) do Guardião.
- **Rasteira:** poeirinha cor de osso sem brilho na saída do deslize (antes era só o movimento, sem efeito nenhum).
- **Escudo Tático (Militar):** a bolha ganhou uma **PointLight azul suave** dentro (0,7 de brilho, alcance 7) — na arena escura a bolha sozinha quase sumia; e quando o escudo **bloqueia** um golpe, estouram **8 faíscas azuis** no protegido: os dois lados agora **veem** o bloqueio, não só leem o texto.
- **Cores consistentes (regra da casa):** visão do assassino = verde-limão claro; caído/resgate/cura = verde; supervelocidade = raios amarelos; escudo = azul; bênção = dourado. Nada novo foge dessa paleta.

### 6. Animações próprias de locomoção (cliente novo: `Animacoes.client.luau`)
- **Técnica:** tudo **procedural por código, sem nenhum AnimationId externo**. O script gira as **juntas Motor6D** do personagem por matemática (seno do passo, inclinação, dobra de joelho), quadro a quadro, com os "ingredientes" da pose (amplitudes, inclinação, pesos de estado) **amortecidos** — a troca andar → correr → pular não dá tranco.
- **Quem anima quem:** cada cliente anima **só o próprio personagem** — é assim que o Roblox funciona (a posse de rede do personagem é do dono, e a pose das juntas **replica sozinha** para os outros verem). Custo de rede zero além do normal. Vale no **lobby e na partida**.
- **R6 e R15:** as juntas são achadas pelo nome sem espaço (`righthip`, `rightshoulder`, `waist` no R15 / `rootjoint` no R6, `rightknee`...); junta que não existe é pulada (R6 não tem joelho/cotovelo: a perna mexe inteira). Leve no celular: um loop só, poucas contas por quadro.
- **Poses:** **parado** = respiração leve; **andar** = braços e pernas em oposição com balancinho do corpo; **correr** = balanço maior, **corpo inclinado para a frente**, joelhos dobrando mais, cotovelos bombeando; **pular** = **pernas encolhidas** (joelhos bem dobrados, uma perna à frente) e braços levantados; **ferido mancando** = a pose do `setLimp` reaproveitada e completa — **os mesmos 8° de inclinação** na cintura (mesmo ângulo e sentido do servidor, para não brigarem; o `setLimp` continua como base e a pose do cliente, escrita a cada quadro, prevalece), com oscilação por passo, perna direita balançando só 55%, **braço direito parado junto ao corpo com cotovelo dobrado** (o braço quebrado) e só o esquerdo balançando; **Ninja Neon correndo** = **corrida estilo ninja**: corpo bem inclinado e mais baixo, **um braço para trás**, o outro bombeando curto, passos ~35% mais rápidos.
- **O Animate padrão do Roblox:** é **desligado (`Disabled`) no personagem do jogador** e as trilhas dele são paradas — sem isso, ele e o script brigam pelas mesmas juntas e o corpo treme. É **local e seguro**: só no personagem do próprio jogador, neste cliente; o servidor não toca nisso. Personagem novo (morte/renascimento) recomeça o processo sozinho.
- **Quando o script solta as juntas:** nos estados em que o **servidor manda na pose** — **caído** (deitado, `PlatformStand`) e **morto** — as juntas voltam suavemente para a pose neutra e o script não interfere. Ao levantar/resgatar, a locomoção volta sozinha. Escondido no armário e congelado na roleta: velocidade zero = pose de parado (respiração), sem conflito.
- **Limitações documentadas:** os sinais de rotação seguem a convenção padrão das rigs (X negativo = membro para a frente; joelho dobra com X positivo) — se no Studio algum joelho parecer dobrar para o lado errado na rig de teste, é **inverter um sinal** na seção POSE do arquivo (está marcado no código); tornozelos não são animados (imperceptível na velocidade do jogo); **emotes/danças do Roblox não funcionam** no personagem enquanto o script está ativo (o jogo não usa emotes no lobby nem na partida).

- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau (servidor, Lobby, Missoes, Poderes, Roleta, **Animacoes (novo)** e Missoes compartilhadas); cabeçalhos em **VERSAO 0.9.8** (servidor e os 5 clientes). Não executado no Studio nesta etapa; conferir no teste: os raios amarelos nas três supervelocidades (e NENHUM rastro azul), o botão de correr grande acendendo nos dois papéis e soltando ao levantar o dedo, a barra do assassino nascendo em 120/120, o andar 5% mais rápido sem os bônus mudarem de sensação, cada efeito novo (fumaça visível, bênção brilhando, escudo bloqueando com faíscas) e as animações: andar/correr/pular com estilo, o ferido mancando com o braço parado, o Ninja Neon correndo estilo ninja — e, na rig de teste, se os joelhos dobram para o lado certo.

## Versão 0.9.9 construída localmente em 05/12/2026 (tensão sem vermelho, armário completo e nada de nome/barra na cabeça — feedback do teste do filho)

Quatro frentes pedidas pelo filho no teste da 0.9.8, sem mecânica nova além da abertura de armário pelo assassino: **some a luz vermelha da tensão**, o **armário** fica utilizável de verdade (entrar de frente, espiar pela fresta e o assassino podendo abrir), **nomes fora da cabeça** e **barra de vida padrão fora da cabeça**.

### 1. Tensão sem luz vermelha: PISCA-PISCA DE NATAL (cliente `Poderes.client.luau`)
- A **vinheta vermelha pulsante da 0.9 foi removida por completo** (as quatro faixas `Vinheta*` e o loop que as pintava não existem mais; conferido por busca: não restou nenhum resto de brilho vermelho de proximidade no cliente — a tensão era o único efeito de proximidade do jogo).
- No lugar, o **PiscaPiscaTensao**: **50 luzinhas coloridas** (Frames redondinhos com `UICorner`, sem imagem externa) nas quatro bordas da tela — 16 no topo, 16 na base, 9 em cada lateral — nas cores do cordão de Natal (vermelho natalino, verde, dourado, azul e rosa, alternando). Cada luzinha tem **fase própria**, então o piscar "anda" pela borda em vez de piscar tudo junto.
- **A leitura é a mesma da tensão de sempre** (o número 0–1 medido a cada 0,15s, 45 studs → 10 studs, só para inocente NORMAL/FERIDO/CAÍDO, zerado pelo Foco Calmo do TEA): **longe** = piscar lento (~1,2 piscadas/s) e fraquinho (35% de força); **perto** = piscar rápido (~6/s) e aceso (100%), com a luzinha "inchando" de 11 para 16px quando acende. Sem tensão (assassino longe/fora da partida), o cordão some inteiro.
- **Os sons de tensão não mudaram nada:** coração e fundo continuam atrás da `CONFIG_SONS`, com os IDs **vazios** como já estavam — sem ID, nenhum som toca e o pisca-pisca avisa sozinho. A seção "Primeira pessoa + tensão por proximidade (ainda na 0.9)" fica como histórico: a parte da vinheta **não vale mais** a partir da 0.9.9 (a da câmera já não valia desde a 0.9.4).

### 2. Armário: entrar DE FRENTE para a porta (servidor, `enterLocker`)
- **O defeito da 0.9.1, conferido no código:** o `enterLocker` até tentava virar o jogador para a porta, mas o ponto de mira do `CFrame.new(pos, alvo)` era `(locker.CF * CFrame.new(0, 0, -5)).Position` — um ponto **no chão** (o `locker.CF` tem y=0), enquanto o personagem fica a y=3,2. Resultado: o corpo inteiro inclinava **~30° de cara para baixo** em direção à porta, e com a câmera de terceira pessoa empurrada para fora do armário, a sensação era a de estar virado errado/de costas, sem achar o botão de sair.
- **Correção:** a mira agora fica **na mesma altura do personagem** (`Vector3.new(doorPoint.X, pos.Y, doorPoint.Z)`): ele olha **reto** para a porta, de frente para a fresta e para o prompt de sair. E o `enterLocker` **desliga o `AutoRotate`** do Humanoid enquanto ele está escondido — apertar para andar não vira mais o personagem dentro do armário. O `exitLocker` **religa o `AutoRotate`** ao sair (menos se estiver caído, cuja pose é do sistema de queda).

### 3. Armário: FRESTA com veneziana para espiar (servidor, `buildLocker`/`setLockerDoor`)
- A porta **não é mais uma placa só**: virou um conjunto de peças que giram juntas na dobradiça (lista `DoorParts`, cada peça com seu deslocamento guardado; o `setLockerDoor` anima todas pelo mesmo ângulo). Composição: **painel de baixo** (0,2–4,45; é a peça principal, segura os prompts e a maçaneta continua ao lado), **painel de cima** (5,15–9,3) e, no meio, a **fresta horizontal de 0,7 de altura (4,45–5,15)** — bem na altura dos olhos de quem está dentro (a raiz fica a 3,2; os olhos, a ~4,8).
- A fresta tem **laterais fechando o vão** e **duas lâminas inclinadas de veneziana** (35°) nas bordas, formando um funilzinho: o canal livre no meio (~0,38 de altura, centrado nos olhos) deixa quem está dentro **ver a frente do armário e onde o assassino está**, sem sair. Quem está fora vê só a veneziana escura de frente — e, como já era, o escondido continua **invisível (transparência total) e sem nome**, então não há o que enxergar dele nem pela fresta.
- É **geometria de verdade**, não truque visual: não existe painel no vão, então a visão passa pelo espaço entre as peças.

### 4. Assassino ABRE armários (servidor `monsterOpenLocker` + cliente de Poderes)
- **Prompt próprio do assassino:** cada armário ganhou um segundo `ProximityPrompt`, **`ArmarioAbrirPrompt`** ("Abrir / Armário"), na mesma porta. Ele **só aparece na tela de quem é o MONSTRO**: o loop de prompts do cliente de Poderes (o mesmo que já filtrava Resgate/Gerador/Esconder por papel) liga `ArmarioAbrirPrompt` só para `Papel == "MONSTRO"` — inocente nunca vê esse prompt, e o assassino continua sem ver o "Esconder/Sair". Quem valida é o servidor, como sempre.
- **Com alguém dentro:** o escondido é **expulso** pelo `exitLocker` de sempre — a porta abre, ele reaparece **na frente do armário**, visível, com movimento restaurado e livre para correr, e recebe o aviso "O assassino abriu o armario! CORRE!"; o assassino recebe "Tinha alguem escondido ai!". **Abrir não derruba ninguém:** para pegar o expulso, o assassino precisa usar o **ATACAR** normal (alcance 6,5, cone de frente, recarga 1,2s) — sem captura automática na abertura.
- **Vazio:** a porta abre por 0,8s e fecha, sem efeito nenhum (e o assassino vê "Armario vazio...").
- **Validações do servidor:** rodada ativa, participante, papel MONSTRO, **sem tontura** (tonto não abre nada), distância ≤ 10 studs conferida no servidor e um respiro de **1s por armário** (`AbrirEm`) para não virar abre-fecha infinito. O assassino continua **sem poder entrar** nos armários — ele só abre.

### 5. Sem nomes e sem barra de vida na cabeça — para TODOS (servidor, `hideNameAndHealthBar`)
- **O problema:** o nome do Humanoid aparecia sobre a cabeça de todo mundo (e o assassino podia usar o nome para localizar inocentes), e a **barrinha de vida padrão do Roblox** (a que muda de verde para amarelo/vermelho) aparecia sobre a cabeça de quem tomava dano — feia e duplicada com a nossa HUD.
- **Correção:** a nova função `hideNameAndHealthBar(character)` põe `DisplayDistanceType = None` (apaga nome **e** barra para quem olha, de perto, de longe e através de parede — nome de Humanoid não atravessa parede com o display desligado), `HealthDisplayType = AlwaysOff` e `NameDisplayDistance`/`HealthDisplayDistance = 0` de reforço. É chamada em **todo personagem que nasce** (no `CharacterAdded` do `setupPlayer` e no personagem que já existia quando o script liga), vale para **assassino e inocentes, no lobby e na partida**, e o `setPlayerHiddenVisual` foi ajustado para **nunca mais religar** o nome ao sair do armário (antes ele restaurava `Viewer`).
- A **fumaça do Ninja** (cliente de Poderes) também foi simplificada: ela mexia no `DisplayDistanceType` do ninja na tela do assassino e **restaurava `Viewer`** ao fim — agora não toca mais no Humanoid (nome/barra já estão sempre desligados); continua escondendo o corpo e os BillboardGuis localmente.
- **A única barra de vida do jogo é a da HUD** (em cima da estamina, embaixo na tela), como o filho pediu. **O que NÃO é barra de vida e continua:** a barrinha "SOCORRO!" sobre o caído é o **cronômetro do resgate** (tempo para salvar, não vida) e a marca verde do caído é dos inocentes — os dois são mecânicas de resgate, não a barra padrão do Roblox.

### Limitações e o que conferir no Studio
- Nada foi executado no Studio nesta etapa. Conferir: o pisca-pisca acelerando/acendendo conforme o assassino se aproxima (e sumindo com ele longe); entrar no armário e nascer **de frente para a porta**, enxergando a fresta e o prompt de sair; espiar pela fresta e ver a frente do armário; o assassino vendo **só** o prompt "Abrir" (e o inocente nunca vendo esse prompt), abrindo armário vazio (abre e fecha) e ocupado (o escondido sai na frente e consegue correr antes de qualquer ATACAR); e **nenhum nome nem barrinha** sobre a cabeça de ninguém, em nenhum momento.
- A fresta é um canal reto na altura dos olhos: espiar funciona melhor com a câmera perto da porta (em terceira pessoa, a câmera do escondido fica do lado de fora do armário e a fresta serve ao olhar do personagem/primeira aproximação da câmera); o alinhamento fino das lâminas (35°) pode pedir ajuste visual.
- Sintaxe conferida com `luau-compile --only-parse` em todos os arquivos .luau (servidor, Lobby, Missoes, Poderes, Roleta, Animacoes e Missoes compartilhadas); cabeçalhos em **VERSAO 0.9.9** (servidor e os 5 clientes). Nada subiu ao GitHub nesta etapa.

## Versão 1.0 construída localmente em 05/12/2026 (VERSÃO DE LANÇAMENTO: pente-fino de bugs, áudio ligado, loja com cards e área de teste, Hacker X1 refeito + glitch, roleta de prêmios, minigame dos geradores, animações de skill de todos e passe gráfico)

Pacote pedido por Junior (revisão de bugs, áudio, loja nova, área de teste, compras habilitadas, aparências fiéis às artes, inventário melhorado) + pacote adicional do filho (animação do golpe da foice, roleta de prêmios do lobby, Hacker X1 refeito com coroa e duas espadas + Ataque Glitch, animações de skill de todos, minigame de fios dos geradores e qualidade gráfica). Arquivos novos: `src/shared/Sons.luau`, `src/client/Sons.client.luau`, `src/client/RoletaPremios.client.luau`. Servidor passou a ~7.950 linhas.

### 1. Revisão geral de bugs (pente-fino) — corrigidos
- **BUG GRAVE: o Palhaço da Neblina era impossível de comprar.** Estava no `COIN_SHOP` do servidor (4.000 moedas) e no catálogo do cliente, mas o servidor NÃO tinha handler para `"Comprar:PalhacoDaNeblina"` nem para `"Skin:PalhacoDaNeblina"` (o pedido caía no vazio), NÃO tinha ramo visual no `applyMonsterSkin` (equipar ele mostraria a máscara do Mascarado) e o cliente o marcava `Pronto = false` ("EM BREVE"). Corrigido por inteiro: compra igual à da Vampira, equipar, visual completo (ver item 5) e `Pronto = true`.
- **BUG GRAVE: o Ogro Sombrio também não existia de verdade.** Sem handler `"Skin:OgroSombrio"`, sem ramo visual e `Pronto = false`. Corrigido: handler de equipar (exige o desbloqueio premium), visual completo com corpo 30% maior (`ScaleTo(1.3)`, desfeito no `restoreBody`) e `Pronto = true`.
- **Guarda de desbloqueio incompleta no `applyMonsterSkin`:** só Espantalho e Hacker X1 conferiam o desbloqueio; Verde e Vampira confiavam só no caminho de equipar. Agora TODAS as skins de assassino conferem o próprio atributo de desbloqueio (com bypass só dentro da área de teste, via atributo `EmTeste`), e a skin de monstro SALVA também é validada na carga (`setupPlayer`): save antigo ou mexido não equipa skin bloqueada.
- **Vazamento de estado por jogador:** `PlayerRemoving` não limpava `attackReadyAt`, `downBonus`, `tacticalShield`, `downYaw` e `spawnProtectUntil` — cada jogador que saía deixava entradas para sempre. A limpeza de rodada também não limpava `downYaw`, `spawnProtectUntil` e `speedBoosts`. Tudo incluído nas duas limpezas.
- **Persistência faltando:** `savePlayerData` não tinha campos para os desbloqueios do Palhaço/Ogro (nem existiam como atributo) nem para o cooldown da roleta de prêmios. Atributos criados no `setupPlayer`, salvos e carregados.
- **Correção interna da própria 1.0 (cilindros):** num Part cilindro do Roblox o comprimento fica no eixo X; a auréola do Anjo, a aba do chapéu do Pirata, o anel e os tanques do Astronauta, os botõezinhos do painel, o tapa-olho, as rodinhas do skate, o cabo das espadas do Hacker e o chapéu do boneco de treino saíram com os eixos trocados na primeira escrita e foram corrigidos (discos usam `(espessura, diâmetro, diâmetro)` girados 90° no Z; o cabo da espada virou caixa na inclinação da lâmina).
- **Conferido e NÃO era bug:** o loop de vigia do conserto de gerador cancela certo quando o jogador sai/some (`player.Parent`); `reward()` é só um somador de moedas; a ordem do handler de poderes (teste → portão da rodada → armário → gerador → estamina → poderes) foi revisada e mantida.

### 2. Áudio completo (estrutura 100% ligada; IDs para preencher na publicação)
- **Tabela ÚNICA** `CONFIG_SONS` em `src/shared/Sons.luau` (24 sons): MusicaLobby, MusicaPartida, Coracao, Tensao, Clique, AbrirLoja, CompraOk, CompraNao, RoletaGirando, RoletaParou, FacaCrava, Abertura, GolpeFoice, Atordoamento, Queda, Resgate, Cura, Dash, Fumaca, Gerador, Armario, Especial, Vitoria, Derrota.
- **TODOS os IDs estão VAZIOS de propósito:** nenhum ID público gratuito era certeza suficiente; ID inventado poderia tocar outra coisa ou nada. O cabeçalho do arquivo traz o passo a passo para Junior preencher na publicação e um termo de busca sugerido por som. Sem ID, nenhum objeto de som é criado: **o jogo roda silencioso e sem erros**, e ligar o áudio inteiro é só preencher a tabela.
- **Cliente novo `Sons.client.luau`:** músicas em loop trocando pelo atributo `EmPartida` (lobby ↔ partida); efeitos que o servidor manda pelo RemoteEvent novo `SomEvento` (o servidor só avisa "toca X para este jogador"; quem decide o som é o cliente); roleta do assassino (girando em loop durante o giro, para + faca crava no fim); som da abertura; e o BindableEvent `SomLocalEvento`, pelo qual os outros clientes pedem sons de interface (clique, abrir loja, roleta de prêmios). Volumes contidos: músicas 0,30–0,32, efeitos no máximo 0,55.
- **Servidor:** `emitSound`/`emitSoundAll` ligados nos momentos certos — golpe da foice (no assassino), queda (vítima e assassino), eliminação, atordoamento, resgate (os dois lados), compras aprovada/negada (Vampira, Palhaço, Retrovisor e sobreviventes de moedinhas), especial genérico, cura do Anjo (em quem usou), fumaça do Ninja, dash dos especiais, armário (entrar/sair/assassino abrindo — só depois das validações), gerador consertado e vitória/derrota individuais no fim da rodada. Os loops de tensão (coração/fundo) continuam no cliente Poderes, lendo a MESMA tabela compartilhada (o Poderes caiu para a tabela vazia local se o módulo não for achado, sem erro). O `ATTACK_SOUND_ID` 3D antigo do servidor continua independente, como estava.

### 3. Loja nova: cards com prévia 3D
- Cada item virou um **CARD** (124px): **ViewportFrame** à esquerda com um bonequinho 3D montado das cores e peças de assinatura da skin (máscara, chapéu de palha, capa da Vampira, nariz do Palhaço, gorro do Green, peitoral do Ogro, coroa e espadas do Hacker, fone do TEA, capacete do Militar, skate, asas e auréola do Anjo, chapéu do Pirata, bolha e mochila do Astronauta, faixas do Ninja, escudo do Guardião; mochilas vistas **de costas**, que é onde elas aparecem), nome, preço/categoria, **o PODER escrito** (tabela `PODERES_TEXTO`) e os botões **COMPRAR/EQUIPAR** e **TESTAR**. Produtos (passes/pacotes, ainda EM BREVE) mostram um símbolo grande (⭐/🎲/🎁/👑) no lugar da prévia. Abas e regras de compra são as mesmas; sons de clique/abrir loja ligados.
- O bonequinho da prévia é uma aproximação em peças de bloco — a mesma linguagem das skins do jogo —, não o modelo exato da partida.

### 4. Área de teste (regras)
- Botão **TESTAR** em qualquer card de assassino/sobrevivente leva o jogador à **Área de Teste** (praça fechada em (0, 520), construída por script, fora da arena): piso, paredes baixas, letreiro, plataforma de chegada e **três bonecos de treino** — um MONSTRO (rasteira, investida, especiais), um FUGITIVO de chapéu (golpe do assassino) e um CAÍDO com prompt de resgate de 3s (resgate comum e a Bênção do Anjo, que no teste levanta o boneco num raio maior, 30 studs, para testar de longe).
- **Regras impostas pelo servidor:** (1) só fora de partida — participante de rodada não entra, e se uma rodada começar, quem está testando sai em silêncio antes da seleção; (2) a skin aplicada é TEMPORÁRIA: as skins de verdade ficam guardadas (`TesteOriginalVitima/Monstro`) e o `savePlayerData` grava as ORIGINAIS — testar nunca vira posse nem salva a skin do teste; (3) nada é cobrado e nada paga prêmio: nenhum caminho do teste chama `reward()` (o Mapa do Tesouro do Pirata no teste só explica, não paga); (4) dentro do teste, as ações de partida vão para os bonecos (com as mesmas mensagens de cliente da partida, então os gestos de animação tocam igual) e as ações de loja são bloqueadas com aviso; (5) sair é pelo botão **✖ SAIR DO TESTE** (o cliente do Lobby troca os botões do lobby por ele enquanto `EmTeste`), e a skin volta ao que estava equipado.
- Detalhes de feedback dos bonecos: rasteira/investida → estrelinhas girando sobre a cabeça; golpe → boneco cai e levanta em 5s; boneco caído resgatado → levanta e cai de novo em 8s para testar outra vez.

### 5. Hacker X1 refeito + Ataque Glitch; aparências das skins
- **Hacker X1:** ganhou **COROA** (faixa dourada, 5 pontas e gema verde neon) e **DUAS ESPADAS DE ENERGIA VERDES**, uma em cada mão (cabo, guarda, lâmina em 3 segmentos com um "pixel" deslocado — o glitch — e ponta), substituindo a foice dele; as peças da lâmina mantêm o prefixo "Foice" de propósito, para o brilho do golpe (`playAttackSwingEffect`) cobrir as espadas sem mudar o efeito. O visual glitch verde/preto que já existia (tronco em pixels, núcleo, olhos, cubinhos) foi mantido.
- **ATAQUE GLITCH (poder extra dele; ele mantém Visão e Correr):** alcance **18 studs**, duração **3,5s**, recarga **25s** (botão GLITCH verde, tecla **R**, só aparece com ele equipado). Sobreviventes NORMAL/FERIDO, não escondidos, no raio, recebem `GlitchTela`: a tela deles vira um **erro de sistema falso** (fundo azul escuro, "⚠ ERRO DO SISTEMA", código `0xGL1TCH_X1`, barras coloridas tremendo e o quadro tremelicando) — só visual, os controles continuam funcionando por baixo. Caídos não são atingidos (já estão no chão). Sem dano e sem revelar posição: é um poder de atrapalhar, por isso a recarga é a maior dos assassinos.
- **Palhaço da Neblina (visual novo):** corpo roxo-acinzentado gasto, placa de rosto branca, nariz de bola vermelho neon, olhos escuros com sobrancelhas tortas, sorriso largo torto, tufos de cabelo gastos, gola de babado e botões grandes.
- **Ogro Sombrio (visual novo):** corpo 1,3×, cinza-esverdeado de pedra, peitoral e ombreiras de metal escuro, cinto, maxilar pesado com dois dentes de baixo e dois chifrinhos.
- **Sobreviventes mais fiéis às artes** (em `attachSurvivorSkin`): Anjo com asas em dois segmentos por lado, auréola dourada, peitoral de armadura e cinto dourado; Astronauta com mochila de traje (caixa + dois tanques + faixa vermelha), painel de peito com 3 botõezinhos coloridos e anel do capacete; Ninja Neon com máscara no rosto, faixa na testa com pontas atrás e faixas neon nos braços; Guardião Branco com **escudo no braço esquerdo** (placa branca + cruz dourada) e ombreiras; Pirata com chapéu (aba + topo), tapa-olho com tirinha e cinto de capitão com fivela; Skatista com **skate sob o pé direito** (prancha, faixa neon e rodinhas); Militar com capacete e bolsinhos de farda (o fuzil nas costas continua); Atleta XR7 com o **número 7 no peito** (SurfaceGui na camisa — se no Studio o 7 sair nas costas, trocar `NormalId.Front` por `NormalId.Back` naquela linha, está comentado no código). **Limite honesto:** tudo continua sendo peça de bloco soldada; o que se promete é silhueta e cores certas, não modelagem detalhada.

### 6. Roleta de prêmios do lobby
- Cliente novo `RoletaPremios.client.luau` + RemoteEvent `RoletaPremiosEvento`. Botão **🎡 ROLETA DE PRÊMIOS** na esquerda da tela (só no lobby; some na partida e no teste) com o selo da espera.
- **Giro grátis 1× a cada 1 hora:** o horário do próximo giro fica no atributo `RoletaPremiosProximo` (os.time), **salvo no DataStore** — sair e voltar não reseta. O servidor sorteia por pesos e o cliente anima a roda (mesma técnica e matemática da roleta do assassino: placas no centro, grupo com AnchorPoint 0,5/0,5, parada no topo em 270°) por 5s.
- **Tabela (pesos somam 100; as chances aparecem escritas na tela):** 50 moedas 30% • 100 moedas 25% • 150 moedas 18% • 250 moedas 12% • 400 moedas 8% • 750 moedas 4% • 1.500 moedas 2% • **HACKER X1 1%**. Valor esperado ≈ **189 moedas por giro** — perto do que 1–2 partidas pagam, sem inflacionar (a economia rende ~300–600/dia). Cair no Hacker X1 **desbloqueia a skin premium dele para sempre** (salvo); se já tiver, o segmento vira **1.000 moedas**. Trava anti-giro-duplo no servidor; em partida ou no teste, não gira.

### 7. Minigame dos geradores: quebra-cabeça de fios
- Apertar o prompt do gerador (agora só 0,5s, o "plugar") abre o **QUEBRA-CABEÇA DE FIOS** na tela de quem vai consertar: 5 fios (vermelho, amarelo, azul, verde, roxo) à esquerda e 5 saídas **embaralhadas** à direita; clica no fio, clica na saída da mesma cor, a linha colorida liga; cor errada pisca o painel em vermelho e desseleciona (sem punição); ligou os 5 → "CONECTADO! ⚡" e o cliente avisa o servidor.
- **O servidor valida tudo antes de consertar:** o gerador tem que estar sendo consertado POR ELE, sem estar pronto, com **tempo mínimo de 2,5s** no minigame (`GENERATOR_MIN_TIME`), distância conferida e elegibilidade (papel/estado) — evento falso não conserta. Fechar no X, cair, ser eliminado, entrar em armário, andar para longe (vigia no cliente a cada 0,2s + vigia no servidor a cada 0,15s) ou a rodada acabar **cancela sem punição**; o monstro continua podendo interromper como sempre (derrubar quem conserta cancela pelo mesmo caminho). Recompensas do conserto **não mudaram** (+50 moedas, velocidade temporária e visão do assassino).

### 8. Animações de skill de todos (cliente Animacoes)
- Sistema de **gestos procedurais** novos sobre o loop de poses, disparados pelas confirmações que o servidor já mandava (e replicando pela posse de rede, como a locomoção): **GOLPE** (braço direito levanta e varre para baixo com giro de tronco — é a animação do golpe da foice, firme na mão direita, e das espadas do Hacker), **VISÃO** (dois braços aos olhos), **CORRIDA/disparada** (tronco à frente), **RASTEIRA** (corpo para trás, agachado, braços abertos), **GLITCH** (braços para cima tremendo rápido, com tremor no pescoço/tronco) e um gesto por especial de sobrevivente: Foco Calmo (mãos nas orelhas), Disparada (saída de corrida), Escudo/Investida (braço esquerdo à frente), Dash (inclinado e agachado), Bênção (braços abertos para o alto), Mapa (mão na testa), Pulo Lunar (braços para cima) e Fumaça (braços cruzados, agachado). Os assassinos — que não tinham gesto nenhum — ganham golpe, visão, corrida e (Hacker) glitch. Envelope senoidal de entrada/saída, sem tranco; nos estados em que o servidor manda na pose (caído etc.), o script continua soltando as juntas.

### 9. Qualidade gráfica (mesmo tema: Natal de terror)
- **Pinheiros (`pineTree`):** as camadas de BOLAS verdes viraram **árvore de verdade**: tronco visível + 4 camadas de galhos em discos achatados estreitando, disco de neve sobre cada camada e pontas de galho nas duas camadas de baixo. ~13 peças por pinheiro (antes ~9).
- **Árvore gigante do lobby:** mesmo tratamento — tronco mais grosso com **3 raízes**, 5 camadas de discos com o desvio torto de sempre, neve em disco, pontas de galho nas 3 camadas de baixo e **enfeites pendurados** nas camadas 2 e 4; o anel de luzinhas por camada caiu de `12 - i` para `11 - i` para compensar as peças novas. Nenhuma luz nova (a PointLight continua só a da estrela).
- **Casas da vila:** porta com maçaneta, degrau de pedra, molduras em cruz nas janelas e **chaminé com neve**. **Casas da arena:** porta com maçaneta e molduras em cruz. **Presentes:** laço (duas folhinhas da fita) sobre o topo. **Lápides:** base enterrada e **topo arredondado** (meia-bola). **Postes:** **globo de vidro fosco** em volta da lâmpada.
- **Desempenho no celular:** o passe troca formas e soma poucas dezenas de peças no mapa inteiro, sem criar PointLights novas, sem texturas externas e sem mudar materiais pesados; os enfeites fracos removidos foram as bolas das copas (substituídas, não somadas).

### 10. Inventário melhorado
- As linhas da coleção ganharam a **mesma prévia visual da loja** (bonequinho menor, 62×66, mochilas de costas) antes de equipar, com o poder já escrito no detalhe de cada linha. Linhas sem personagem (extras) continuam simples. A lista de atributos que atualiza o inventário ganhou os desbloqueios do Palhaço e do Ogro (não existiam).

### Limitações e o que conferir no Studio
- **Nada foi executado no Studio.** Conferir: comprar o Palhaço com moedinhas e equipar (visual roxo + nariz); equipar o Ogro se desbloqueado (corpo maior); TESTAR qualquer skin (ir à área, usar os poderes nos bonecos, sair e ver a skin original de volta, sem cobrança); a roleta de prêmios (girar, esperar o resultado cair no segmento certo, o selo de 1h e o Hacker a 1%); o minigame dos geradores (ligar os fios, errar uma cor, andar para longe e ver cancelar); o botão GLITCH do Hacker e a tela de erro nas vítimas; o gesto do golpe ao atacar; a árvore nova e os pinheiros; e o "7" do Atleta (frente ou costas da camisa).
- Os sons só vão tocar quando os IDs forem preenchidos em `src/shared/Sons.luau` (na publicação); até lá, silêncio sem erros é o comportamento esperado.
- A prévia 3D da loja é uma aproximação em blocos das skins; modelagem detalhada continua sendo etapa futura.
- Sintaxe conferida com `luau-compile --only-parse` em TODOS os arquivos .luau (servidor, 7 clientes incluindo os novos Sons e RoletaPremios, e os 2 compartilhados); cabeçalhos em **VERSAO 1.0**. Nada subiu ao GitHub nesta etapa.

## Versão 1.0.1 construída localmente em 05/12/2026 (correções da família: XR7 é futebol normal + drible, e o efeito Matrix exclusivo do Hacker X1)

Duas correções pedidas pela família ao aprovar a 1.0: o pôster do Atleta XR7 tinha saído com cara de futebol americano (o Theo corrigiu na hora: "é futebol de bola normal") e o Hacker X1 ganhou a identidade Matrix que o Theo pediu. Nada de mecânica nova além do drible visual; o resto da 1.0 está intacto.

### 1. Atleta XR7 é FUTEBOL NORMAL (soccer)
- **Conferência completa:** não havia NENHUMA peça de futebol americano no código (sem capacete, ombreira ou bola oval em servidor, loja ou teste — a confusão era da arte de divulgação). Mesmo assim o uniforme foi refeito para LER futebol sem dúvida, em `attachSurvivorSkin` (servidor), que é a mesma função usada na partida, no lobby e na área de teste:
  - Camisa vermelha com o **número 7** no peito (já existia).
  - **Calção branco:** a "calça" branca da paleta cobre a coxa e agora contrasta com o meião, lendo como calção.
  - **Meião vermelho** novo: cobre a perna de baixo inteira no R15 e a metade de baixo da perna no R6.
  - **Chuteira preta** nova: caixinha no pé, um pouco comprida para a frente (R15 no pé; R6 na ponta da perna).
  - **Bola de futebol normal:** bola branca redonda com 6 manchinhas pretas (os pentágonos), ao lado do **pé direito**, soldada com **Weld comum** (não WeldConstraint) de propósito — é o que permite animar o C0 dela no drible. Some com a pasta `SkinVitimaVisual`, como tudo da skin.
- **Prévia da LOJA/INVENTÁRIO (cliente Lobby):** o bonequinho do Atleta, que não tinha peça de assinatura, ganhou meião vermelho, chuteirinhas e a bola ao lado do pé. O texto do poder virou "Disparada com drible".
- **Disparada com DRIBLE:** o especial continua o mesmo (velocidade 30 por 2s, recarga 20s), mas na ativação a bola **quica e gira ao lado do pé por ~0,9s** (`animateDribbleBall` no servidor, animando o C0 da solda e devolvendo o C0 original no fim; se a skin sair no meio, o loop para sozinho) e o cliente **Animacoes** faz o gesto **"Drible"**: 3 toques alternados de perna (quadril/joelho somados à pose), corpo agachado e inclinado. Vale também na **área de teste** (a bola quica antes da disparada de teste).

### 2. Hacker X1 — efeito MATRIX (só dele)
- **Regra:** os efeitos do Hacker X1 são diferentes de todos os outros assassinos. Onde os outros soltam raios amarelos/faíscas, ele solta **números verdes estilo Matrix**. Novo efeito no servidor: `addMatrixEffect`/`clearMatrixEffect` — pecinhas transparentes com um **SurfaceGui de um dígito verde** (fonte Code, frente e verso para ler de qualquer ângulo) que nascem em volta do tronco, **caem ~1,6 studs e somem em ~0,55s**, 1 a cada 0,09s (máx. ~10 vivas), mais a PointLight verde pulsando **FlashMatrix**. É efeito do mundo: todo mundo vê os números em volta dele.
- **Onde entra:** **Correr** dele (no lugar dos raios amarelos), **Visão** dele (os outros assassinos não têm efeito corporal na Visão; ele ganha os números pelos 5s do poder), **brilho do golpe** (no lugar das faíscas cor de osso; o flash Neon das espadas continua) e o **Ataque Glitch** (no lugar do estouro de faíscas verdes da 1.0). `clearSpeedEffect` também limpa o efeito Matrix, então tontura e reset cortam os números junto.
- **Na tela das vítimas do glitch (cliente Poderes):** junto da mensagem de erro falsa, cai a **chuva de números Matrix**: 14 coluninhas de dígitos verdes criadas uma única vez, que o loop da tela de erro move para baixo e recicla no topo com dígitos novos. Só aparece nessa tela — que só o Hacker X1 provoca.
- **Os outros assassinos não mudaram:** raios amarelos na supervelocidade, faíscas cor de osso no golpe e nenhum número em lugar nenhum.

### Limitações e o que conferir no Studio
- **Nada foi executado no Studio.** Conferir: equipar o XR7 e ver o uniforme completo (7, calção, meião, chuteira e bola no pé direito, R6 e R15); usar a Disparada e ver a bola quicar/girar com o gesto de chutes; a prévia do XR7 na loja; jogar de Hacker X1 e usar Visão/Correr/Glitch e atacar, vendo os números verdes caindo em volta dele (e NÃO nos outros assassinos); ser vítima do glitch e ver a chuva de números na tela de erro; e o desempenho no celular com os números ativos.
- A bola fica ao lado do pé também andando/correndo (é peça da skin, como o skate do Skatista); o quique é só na Disparada.
- Os dígitos Matrix são de um caractere por pecinha (colunas de verdade pediriam peças empilhadas); na tela da vítima, as coluninhas têm 4 dígitos, que é onde a chuva aparece maior.
- Sintaxe conferida com `luau-compile --only-parse` em TODOS os arquivos .luau (servidor, 7 clientes e os 2 compartilhados); cabeçalhos em **VERSAO 1.0.1** (o `src/shared/Missoes.luau` segue com o cabeçalho histórico dele). Nada subiu ao GitHub nesta etapa.

## Versão 1.0.2 construída localmente em 06/12/2026 (CORREÇÃO URGENTE: as regressões da 1.0/1.0.1 que o Theo encontrou testando)

O Theo testou a 1.0/1.0.1 e relatou: "sumiu o tempo do lobby, você removeu a partida, tá tudo duro, travado e pisando, dá pra cair do lobby — bagunçou tudo". Ele estava certo. Investigação no código encontrou as causas reais, uma a uma:

### Regressão 1 (A GRAVE): o script do servidor MORRIA na inicialização — sem contagem, sem partida, botões mortos
- **Causa:** a construção da ÁREA DE TESTE (1.0) chamava um helper `block(nome, tamanho, CFrame, cor, material, pai)` que **nunca foi definido** (o helper que existe é `part`, com outra assinatura). Esse trecho roda em nível superior: a chamada de função nil **estoura o script do servidor** naquele ponto. Tudo o que é definido DEPOIS no arquivo nunca executava: os bonecos do teste, `entrarTeste`/`sairTeste`, a roleta de prêmios, o handler do `powerEvent` (poderes, loja, skins, teste — tudo passa por ele) e o **LOOP PRINCIPAL DE RODADAS**.
- **Por que parecia "quase funcionando":** o mapa (construído antes do erro) e o `PlayerAdded` (também antes) sobreviviam — o jogador nascia no lobby, andava e caía para fora, mas não havia contagem de 30s, não havia partida e os botões não respondiam. Exatamente o relato do Theo.
- **Correção:** o helper `block` foi definido, com a assinatura que os usos esperam, logo antes da seção da área de teste. Verificação depois da correção: `luau-analyze` no servidor **não aponta mais nenhum global indefinido** fora da API do Roblox.

### Regressão 2: `resetCharacterVisual` não existia
- **Causa:** `entrarTeste`/`sairTeste` chamavam `resetCharacterVisual(player)`, função **nunca definida** na 1.0. Mesmo com a Regressão 1 corrigida, entrar/sair do teste estouraria erro, o jogador ficaria preso com `EmTeste = true` e o loop de rodadas chamaria `sairTeste` no início da rodada e morreria no mesmo erro.
- **Correção:** a função foi criada (limpa o visual atual e reaplica o certo: skin de monstro para quem está testando assassino; skin de sobrevivente equipada nos demais casos, o mesmo caminho do `resetPlayer`).

### Regressão 3: constante inexistente em `sairTeste`
- **Causa:** `teleport(player, LOBBY_SPAWN_POSITION)` — essa constante não existe; o spawn do lobby é `lobbyPosition`. Nil dentro do teleport = erro.
- **Correção:** trocado para `lobbyPosition`.

### Regressão 4: personagens DUROS ("travado e pisando")
- **Causa:** o `Animacoes.client.luau` da 1.0 **desligava o script Animate padrão do Roblox** e tentava animar a locomoção inteira por matemática nas juntas. As amplitudes/fases procedurais não batem com a rig de cada avatar (o próprio código admitia que o sinal do joelho podia sair invertido — o "pisando"), e com o Animate desligado qualquer atrito deixava o corpo sem animação.
- **Correção:** o arquivo foi reescrito. A locomoção volta a ser **100% o Animate padrão do Roblox** (fluida, como até a 0.9.9). O procedural fica só para os **gestos curtos** (golpe da foice, gesto de cada poder/especial, glitch) e para a **inclinação ninja** do Ninja Neon, escritos via `BindToRenderStep` em prioridade `Last`, só durante o gesto e com envelope senoidal (começa e termina em zero). Fora de gesto, o script **não escreve nada** — por construção, ele não pode mais travar a locomoção.

### Regressão 5 (cliente de Lobby): inventário quebrava ao clicar
- **Causa:** `buildInventory` era referenciado (no `task.delay` do botão de ação das linhas) **antes** da declaração local no arquivo — resolvia para um global nil e o clique estourava erro; o inventário não atualizava depois de equipar/comprar por ele.
- **Correção:** declaração antecipada (`local buildInventory`) e a definição virou atribuição.

### Ninguém cai do mapa em lugar nenhum (ordem do Junior)
- **Lobby:** 4 paredes invisíveis (30 de altura) no perímetro do piso (x 230..370, z −70..70). A cerca de madeira é decorativa e vazada no portão; a entrada na arena é por teleporte, então fechar o portão com parede invisível não bloqueia nada.
- **Arena:** 4 paredes invisíveis (44 de altura) justo dentro das paredes de madeira (±109,5), fechando inclusive a saída por cima do **terraço**.
- **Área de teste:** 4 paredes invisíveis (24 de altura) — as visíveis têm só 3 e dava para pular.
- **Rede de segurança (último recurso):** loop do servidor a cada 0,5s; quem estiver abaixo de y = −25 (todos os pisos jogáveis têm topo em y = 0) é devolvido a um spawn válido, sem morrer: participante → spawn da arena (monstro → meio do terraço; caído **não** é movido, a contagem do resgate manda nele); quem está no teste → plataforma de chegada; os demais → lobby. O `teleport` já zera a velocidade, então não há loop de queda.

### Conferência do LOBBY (pedido do Theo: o lobby tem que ser o dele)
Conferido item a item no código de construção — **a 1.0 não descaracterizou o lobby**; o que ela mexeu lá foi para melhor:
- Tema Natal de terror da 0.6/0.9.x: praça de pedra, cerca com portão e letreiros, casinhas da vila, neve, luzinhas falhando, lua — tudo presente.
- Barracas **LOJA, MISSOES, MONSTROS e MIRROR BACKPACK** construídas e sinalizadas (função `booth`, nas posições de sempre).
- Placa de respeito do TEA ("RESPEITE TODOS OS AMIGUINHOS. AQUI TODO MUNDO JOGA.") perto do portão — presente.
- Placa de **RANKING** com atualização ao vivo a cada 5s (top 5 por moedas reais do servidor) — presente e funcionando no código.
- **Árvore gigante refeita na 1.0** (tronco com raízes + camadas de galhos em disco, sem a bola verde) — presente, mantida.
- Spawn do lobby (300, 4, 22) dentro do perímetro fechado pelas paredes novas.

### Conferência dos sistemas das versões anteriores (sem travar)
- **Armários (0.9.9):** entrar de frente (mira na altura dos olhos + AutoRotate desligado), porta em painéis com **fresta de veneziana** para espiar, prompt próprio **"Abrir" do assassino** (`monsterOpenLocker`) — tudo presente no código.
- **Geradores + minigame de fios (1.0):** o prompt abre o minigame, o servidor valida a conclusão (`GENERATOR_MIN_TIME = 2,5s`, distância, elegibilidade) e o cancelamento fecha o minigame na tela (`GeradorMinigameFecha`) — protocolo cliente/servidor conferido dos dois lados.
- **Pisca-pisca de tensão (0.9.9):** a GUI `PiscaPiscaTensao` está no cliente de Poderes; a vinheta vermelha continua removida.
- **Terceira pessoa (0.9.4):** `CameraMode = Classic` com zoom liberado em lobby e partida; nenhum `LockFirstPerson` restou no caminho ativo.
- **Nomes e barra de vida ocultos (0.9.9):** `hideNameAndHealthBar` (`DisplayDistanceType.None` + `HealthDisplayType.AlwaysOff`) chamada no `CharacterAdded` e no personagem já existente — a única barra de vida é a da HUD.

### Revisão estática do fluxo inteiro (item a item)
1. **Entrar:** `PlayerAdded`/`setupPlayer` cria leaderstats, carrega dados (pcall em tudo de DataStore), conecta `CharacterAdded` (que chama `hideNameAndHealthBar`), posiciona no lobby — definido ANTES do antigo ponto do erro e agora sem nada quebrado depois dele. ✔
2. **Lobby 30s:** o loop principal (agora alcançável) limpa o estado da rodada, expulsa quem estava no teste **em silêncio** (`sairTeste` corrigido), reseta e teleporta todos ao lobby, aguarda o mínimo de jogadores e roda `INTERMISSION = 30` com broadcast "PROXIMA RODADA EM Xs" a cada segundo (HUD grande no lobby). ✔
3. **Roleta:** sorteio no servidor, nomes + índice + tempo via `RoletaEvento`, participantes congelados (`setFrozen` + `rouletteActive`), giro e revelação com o tempo de espera correspondente no servidor. ✔
4. **Abertura:** `AberturaEvento` para todos, espera `OPENING_TIME` com todos ainda congelados, descongela junto e anuncia o assassino. ✔
5. **Partida 180s:** papéis, vida (900/100), estamina (120/100) e spawns aplicados (monstro no terraço, fugitivos nos spawns do chão); loop de `ROUND_TIME` com broadcast de tempo/vivos/caídos, checagem de vitória por segundo (assassino derrotado, monstro saiu, fugitivos acabaram) e missões de sobrevivência. ✔
6. **Resultado:** vencedor definido (tempo esgotado = fugitivos), recompensas e som de vitória/derrota por jogador, missões de fim de rodada. ✔
7. **Volta ao lobby:** espera de 5s, `resetPlayer` + teleporte ao lobby para todos, e o loop recomeça do item 2. ✔
8. **Sistemas paralelos:** roleta de prêmios (cooldown salvo, servidor sorteia), loja/inventário (handler do `powerEvent` agora conectado de verdade), área de teste (regras do servidor intactas), sons (tabela `CONFIG_SONS` segue sem IDs — o jogo roda silencioso e sem erros até o preenchimento na publicação). ✔

### Simulação fora do Roblox (Lune) — o que foi e o que não foi
- **Simulado de verdade** (script Lune com os valores reais copiados do servidor): a **roleta de prêmios** — soma dos pesos = 100; chances 30/25/18/12/8/4/2% de moedas e **Hacker X1 = 1%** (em 100 mil giros simulados, saiu 1,03%); valor esperado ≈ **189 moedas/giro**; cooldown 3600s = 1 giro/hora. Constantes conferidas: `INTERMISSION 30`, `ROUND_TIME 180`, 900 de vida ÷ 50 de dano = 18 rasteiras, estaminas 120/100/60, velocidades base ×1,05 (16,8 / 18,375 / 12,6). Formatação BR de números (1.500, 25.000, 1.234.567) conferida.
- **NÃO simulado (só confere no Studio):** tudo que depende da API do Roblox — física/colisão das paredes novas, a fluidez do Animate restaurado, os gestos em prioridade Last sobre a rig real, teleporte da rede de segurança, prompts e GUIs. **O jogo não foi executado nesta etapa.**

### Limitações e o que conferir no próximo teste (Studio)
- Andar/correr/pular **normais e fluidos** (Animate padrão) no lobby e na partida; os gestos (golpe da foice, especiais) aparecendo por cima sem travar.
- Contagem de **30s do lobby visível**, roleta, abertura e partida de 180s rodando **duas rodadas seguidas** (o loop completo).
- Tentar **sair do lobby** por todos os lados e por cima da cerca (não pode); idem arena e área de teste.
- Entrar e sair da **área de teste** pela loja (TESTAR → SAIR DO TESTE) e deixar uma rodada começar com alguém testando (a pessoa deve voltar ao lobby e a rodada deve rodar normal).
- Comprar/equipar pelo **inventário** e ver a lista atualizar na hora.
- Desempenho: as paredes invisíveis são 12 peças ancoradas e a rede de segurança é uma leitura de posição a cada 0,5s — impacto desprezível; conferir mesmo assim no celular.
- Sintaxe: `luau-compile --only-parse` **OK nos 10 arquivos .luau**; cabeçalhos em **VERSAO 1.0.2** (o `src/shared/Missoes.luau` segue com o cabeçalho histórico dele). Nada subiu ao GitHub nesta etapa.

## Versão 1.0.3 construída localmente em 06/12/2026 (ESCOLHA DE CÂMERA do jogador — pedido de Junior e do Theo)

Única novidade da versão, sobre a 1.0.2, sem tocar em mais nada: o jogador escolhe a câmera.

### Como funciona
- **Padrão continua terceira pessoa** (`CameraMode Classic`, zoom 0,5–400), como decidido na 0.9.4. A primeira pessoa forçada da 0.9 **não** voltou: agora ela é **opção do jogador**.
- **Botão na HUD** (`BotaoCamera`, script de Poderes): lateral direita, logo acima da pílula de MOEDAS (que fica acima do ESPELHO e dos botões de poder), mesmo estilo escuro dos demais botões, **sempre visível** (lobby e partida). O texto mostra o modo atual: **"📷 CÂMERA: 3ª"** ou **"📷 CÂMERA: 1ª"**. Clicar alterna na hora e pode voltar quando quiser.
- **Atalho no PC: tecla C** — conferido contra todas as teclas já usadas (Q poderes/rasteira, E correr/especial, R glitch, F atacar, Shift correr, clique atacar): a C estava livre, sem conflito.
- **Implementação:** variável local `cameraChoice` no cliente de Poderes (só da **sessão** — não salva em DataStore; entrou no jogo, começa em terceira). O `refreshCameraMode` que já existia passou a aplicar a escolha: `PRIMEIRA` → `LockFirstPerson` **só enquanto a escolha estiver ativa**; `TERCEIRA` → `Classic`. É o único ponto do código que escreve `CameraMode`.

### Convivência com quem mais mexe na câmera
- **ESPELHO (mochilas):** enquanto ligado, ele comanda a câmera em `Scriptable` a cada quadro, por cima de qualquer `CameraMode` — prioridade total dele. Ao desligar, o `stopMirror` devolve `CameraType Custom` com o Humanoid do próprio jogador, e quem volta a valer é o `CameraMode` = **a escolha salva do jogador** (se ele estava em 1ª, volta para 1ª; não cai num padrão fixo). Nenhuma mudança foi necessária no código do espelho; só um comentário registrando isso.
- **ASSISTIR (espectador):** assistir em 1ª grudaria a câmera na cabeça do jogador assistido, sem órbita. Então, ao começar a assistir, o script do Lobby liga o atributo **`Assistindo`** no jogador; o `refreshCameraMode` lê esse atributo e segura `Classic` **temporariamente**. Ao sair (botão SAIR, fim da rodada ou entrar na partida), o `stopSpectating` desliga o atributo e a escolha do jogador é reaplicada na hora, pelo sinal de mudança do atributo.
- **Roleta e abertura cinematográfica:** só desenham telas por cima (a tela preta da abertura); nenhum dos dois toca na câmera, então não brigam com a escolha — conferido no código da Roleta (nenhum uso de `CurrentCamera`/`CameraType` lá).

### Limitações e o que conferir no próximo teste (Studio)
- Trocar de câmera pelo botão e pela tecla C, no lobby e no meio da partida, nos dois sentidos.
- Em 1ª pessoa: ligar e desligar o ESPELHO na partida (tem que voltar para 1ª ao desligar) e entrar/sair do ASSISTIR no lobby (durante o assistir, órbita em 3ª em volta do assistido; ao sair, volta para 1ª).
- Em 1ª pessoa, o corpo do próprio personagem some da tela (comportamento normal do Roblox em `LockFirstPerson`) — conferir se o Theo gosta de jogar assim antes de divulgar a opção.
- Sintaxe: `luau-compile --only-parse` **OK nos 10 arquivos .luau**; cabeçalhos em **VERSAO 1.0.3** (o `src/shared/Missoes.luau` segue com o cabeçalho histórico dele). Nada subiu ao GitHub nesta etapa. O jogo não foi executado; a troca de câmera só se confirma no Studio.

## Versão 1.0.4 construída localmente em 06/12/2026 (correções do PRIMEIRO TESTE REAL no celular + áudio de correções da família)

A 1.0.3 foi publicada (privada) e a família jogou no celular de verdade. Vieram 20 prints (`~/workspace/user/files/1000017296_0_x0f2.jpg` e sequência; `1000017265_10_dm0l.jpg` e sequência), um áudio de correções do Theo/Junior e dois reforços depois (miniaturas da loja, missões refeitas, skins fiéis aos pôsteres e a diretriz TELA LIMPA). Esta versão responde item a item. **Nada subiu ao GitHub: é a próxima republicação que atualiza o jogo publicado.**

### Diretriz geral da versão: TELA LIMPA (Junior)
Menos texto fixo, mais ÍCONES que abrem painéis sob demanda. No lobby ficam visíveis só: pílula de MOEDAS, botão CÂMERA, os ícones 🎡 (roleta de prêmios) e 🎄 (evento) na esquerda, AFK no canto inferior esquerdo, e os botões LOJA / INVENTÁRIO / ASSISTIR / MISSÕES (compactos) na direita, além da pílula pequena de status no topo. Na partida: só vida/estamina, poderes e o essencial. Todo painel informativo (missões, roleta, evento, ranking — este é placa física no mapa) abre por ícone/botão e fecha no X, escondendo a HUD de fundo enquanto está aberto.

### Itens 1–8 (dos prints do teste real)
1. **Sobreposição na esquerda** — o painel da roleta nascia sobre o de missões. Com os itens 20 e a diretriz: o painel fixo de missões da esquerda foi REMOVIDO; a esquerda virou só dois ícones compactos empilhados (🎡 em y=52, 🎄 em y=132), cada um abrindo seu painel. Nada se sobrepõe.
2. **Missões cortadas na esquerda** — resolvido pela remoção do painel (item 20): o novo cartaz de missões é central, com UIScale que encolhe até caber na tela do celular com folga de 16px.
3. **Roleta de prêmios quebrada** — geometria refeita: arcos PROPORCIONAIS às chances desenhados com sub-lâminas ancoradas no centro do disco (disco inteiro preenchido, sem amontoar), rótulos radiais soltos com virada de +180° nos arcos do lado esquerdo (nunca de cabeça para baixo — rotação não espelha; o "espelhado" dos prints era texto virado). A animação do giro usa o centro real de cada segmento (não mais 360/quantidade).
4. **Título/faixa no meio da tela** — o `showStatus` do servidor só usa o título grande nos momentos de revelação da roleta do assassino e no resultado; espera e contagem do lobby viraram a pílula pequena no topo. E o `broadcast()` não alcança mais quem está na área de teste (item 7).
5. **Ícone da moeda quebrado** — o emoji 🪙 (glifo ausente no celular) saiu das duas pílulas: agora é um círculo dourado DESENHADO em UI (frame circular + miolo) ao lado do texto "MOEDAS".
6. **LOJA/INVENTÁRIO cortados e sobrepostos** — causa-raiz achada: os `UIScale` dos dois painéis existiam desde a 1.0 mas ninguém escrevia neles (Scale ficava 1). Agora uma função única encolhe os dois até caberem na tela (acompanha rotação/aparelho), e abrir LOJA ou INVENTÁRIO esconde a HUD de fundo (missões, roleta, status), restaurando ao fechar.
7. **Área de teste misturada com o lobby** — (a) o `broadcast()` de status pula quem tem `EmTeste`; (b) as barras coloridas e a chuva Matrix do erro falso do Glitch foram confinadas num painel interno centralizado (86%×66%, `ClipsDescendants`) — fora dele a tela só escurece.
8. **Câmera 1ª pessoa entrando nos objetos** — verificado por grep: nenhum código nosso usa `CameraOffset`. É o comportamento do Roblox em `LockFirstPerson` (câmera na cabeça; objeto do cenário encostando aparece gigante; a transparência padrão cobre só o próprio personagem). Limite do motor, registrado em comentário no cliente de Poderes; a mitigação é a existente: 3ª pessoa é o padrão e a troca é escolha do jogador (botão CÂMERA/tecla C).

### Itens 9–18 (do áudio da família)
9. **Roleta de prêmios como a do assassino** — mesmo padrão cassino (aro de madeira com filete dourado, miolo, ponteiro, segmentos em ordem ao redor do disco), **porcentagem escrita junto de cada prêmio no segmento** (arcos < 12° não têm rótulo legível — a porcentagem deles está na linha CHANCES sob a roda, como já era) e botão X (já existia, mantido). As duas roletas continuam separadas: a do assassino só no sorteio da partida; a de prêmios é painel do lobby.
10. **Neve no chão e cena clara** — Lighting para entardecer claro (ClockTime 17.9, Brightness 2.6, ambientes e fog levantados, Atmosphere mais leve); camadas de neve branca sobre o chão do lobby e da arena (material Snow, sem colisão); neve caindo reforçada (Rate 95, flocos maiores e mais visíveis); +5 postes (2 acesos de verdade na arena, 1 no lobby, 2 decorativos).
11. **Presentes e remoções** — a capinha de neve de cima dos presentes saiu (era ela que escondia o laço); o laço ganhou nó central e assenta direto na tampa; nos presentes-obstáculo da arena, laço grande proporcional. Os 6 bonecos de biscoito (gingerbread) foram removidos do mapa (função e chamadas). A "bola vermelha gigante" era o `SacoTreno` do trenó quebrado ao lado da barraca Mirror — removida (o trenó continua, sem a bola).
12. **Arma própria por assassino** — Mascarado: foice COMPLETA (anel de metal ligando lâmina e cabo, bico traseiro, lâminas sem vãos — a "incompleta" dos prints); Espantalho: a foice comprida dele (inalterada); Vampira: sem arma na mão — GARRAS nas duas mãos + presas (item 15); Palhaço: martelão de palhaço com faces brancas; Green: bengala doce gigante com listras e curva; Ogro: clava grossa com espinhos de pedra; Hacker X1: as duas espadas de energia (inalteradas). Todas as peças mantêm o prefixo "Foice" de propósito: é ele que o brilho do golpe procura, então a animação/efeito do ATACAR cobre qualquer arma.
13. **Poderes conferidos um a um** — Visão (5s, inocentes em verde vivo) e Correr (boost de velocidade) auditados e corretos. (a) **Ninja Neon**: a Fumaça agora é INVISIBILIDADE DE VERDADE — o servidor guarda a transparência original de cada peça do personagem, põe tudo em 1 por 3s (some para todo mundo) e restaura no fim ou em qualquer reset. (b) **Glitch do Hacker**: trava explícita `other ~= player` no servidor, remoção do disparo para o próprio hacker que existia no caminho da ÁREA DE TESTE, e guarda no cliente (quem é MONSTRO ignora `GlitchTela`). A tela de erro só aparece nas vítimas atingidas.
14. **Placa de boas-vindas** — portal físico na entrada da arena: dois postes, trave, luzinhas e a placa "PEGA-PEGA EXTREMO" dos DOIS lados (quem entra lê de frente; quem está na arena lê de costas), usando o mesmo helper de letreiros do mapa.
15. **Skins fiéis aos pôsteres** — ver a tabela por personagem abaixo.
16. **Área de teste completa** — 4 postes com PointLight de verdade, mini-árvore de Natal + presentes com laço, teto invisível a 22 de altura fechando a caixa (as paredes invisíveis da 1.0.2 já iam até 24) e nome sobre cada boneco (MONSTRO / SOBREVIVENTE / CAÍDO: resgate aqui) para achar os 3 de cara.
17. **Velocidade só na partida** — constantes novas de partida: inocente 18,5; monstro 20; ferido 13,5 (lobby continua 16,8/18,375/12,6). O `applySpeed` escolhe o conjunto pelo estado (participante com rodada ativa × lobby); corrida com Shift e bônus acompanharam (sprint 24/25/16, boost do monstro 28, prêmio do gerador 24). O monstro continua um pouco mais rápido que o inocente.
18. **Botão AFK** — canto inferior esquerdo do lobby, mostra AFK: DESLIGADO/LIGADO. O servidor alterna o atributo no `AlternarAFK` e o loop da rodada monta a lista de participantes SÓ com quem não está AFK nem testando (a espera por jogadores mínimos também conta só os elegíveis). Quem está AFK fica no lobby assistindo.

### Item 19 — Miniaturas da loja
A prévia 3D parecia um boneco cinza de teste: luz fraca, câmera longe de frente (FOV ~70, personagem ~53% do quadro). Agora: ambiente da viewport bem mais claro (208), luz quente mais frontal, câmera em 3/4 um pouco de cima com **FOV 40** (personagem enche o cartão), fundo da viewport e do cartão um tom mais claro com contorno suave — nos cartões da LOJA e nas linhas do INVENTÁRIO (mesmo componente).

### Item 20 — Missões refeitas (substitui o desenho dos itens 1–2)
- **Cliente**: botão MISSÕES com ícone desenhado (lista de três linhas) no lado DIREITO, abaixo da pílula de moedas (posição −204..−164, onde na partida ficam ESPELHO/poderes — o botão só aparece no lobby, sem conflito), com selinho vermelho contando resgates esperando. O clique abre o cartaz central (470×460 com UIScale de encaixe) com TODAS as missões, uma por linha espaçada: título, progresso/meta, recompensa, e o botão **RESGATAR** verde só nas concluídas (resgatadas mostram "RESGATADO ✓"). X fecha; abrir esconde roleta/status de fundo. O toast de conclusão agora avisa que a recompensa espera o resgate.
- **Servidor**: completar NÃO paga mais na hora — a missão fica `Concluida` aguardando; o novo handler `Resgatar` valida (concluída e não resgatada), marca `Resgatada` (trava de pagamento único), paga e devolve a lista. O estado `Resgatada` das diárias salva/carrega no DataStore junto do progresso; missões de partida vivem na rodada. O desbloqueio do Espantalho (5 missões concluídas no total) continua contando na CONCLUSÃO, como antes.

### Item 15 — Skins × pôsteres, personagem por personagem
Especificação: `CATALOGO.md` + artes solo/capa aprovadas. Tudo continua sendo peça de bloco soldada (limite do sistema); o que se aproxima é silhueta, cores e peças de assinatura.

| Personagem | O que foi aproximado nesta versão | O que continua limitado |
|---|---|---|
| Mascarado do Lago | Casaco escuro com golinha sobre o tronco (o pôster não é "só a máscara"); foice completada (item 12) | Máscara já era a da arte (grande, laterais, tira, boca costurada) |
| Espantalho da Colheita | Remendos de pano de outras cores no tronco (frente e costas), como a roupa velha do pôster | Já era o mais fiel: estopa, costura, chapéu pontudo torto, palha no chapéu/pescoço/mangas |
| Vampira da Lua | Rosto PÁLIDO, olhos vermelhos neon, duas PRESAS, cabelão escuro atrás; garras nas mãos | Capa e lua no peito já existiam |
| Palhaço da Neblina | SAPATÕES vermelhos compridos nos pés | Rosto branco, nariz, gola franzida e botões já existiam |
| Green | Faixa de pelúcia branca no peito do casaco | Gorro, pompom, cachecol e cinto com fivela já existiam |
| Ogro Sombrio | (sem mudança — já estava fiel: escala 1,3×, peitoral/ombreiras de metal, mandíbula, dentes, chifrinhos) | Clava nova é do item 12 |
| Hacker X1 (prioridade) | Tronco refeito: casca PRETA e QUADRADA (barriga preta, mais larga), filetes verdes neon nas laterais da barriga e cinto verde — o verde virou DETALHE, como no pôster; pixels, núcleo vermelho, cubinhos, olhos e coroa mantidos | A "barriga" é a casca do tronco R15/R6: quadrada dentro do que a peça permite |
| Inclusão TEA | (sem mudança — cordão de girassol, fone abafador e roupa calma já são o personagem da arte/campanha) | — |
| Atleta XR7 | (sem mudança — a 1.0.1 já refez o uniforme de futebol completo: camisa 7, calção, meião, chuteira e bola com drible) | O "7" é SurfaceGui; se aparecer nas costas no Studio, trocar `NormalId.Front` por `Back` |
| Militar Extremo | Colete tático escuro sobre a farda | Capacete, bolsos e fuzil nas costas já existiam |
| Skatista Neon | Boné virado (aba para trás) com barrinha neon | Skate com faixa neon e rodinhas já existia |
| Anjo Guerreiro Medieval | ESPADA medieval na mão direita (cabo, guarda dourada, lâmina) — visual, a defesa continua a rasteira | Asas em 2 segmentos, auréola, peitoral e cinto já existiam |
| Pirata | Faixa vermelha de capitão na cintura + brinco dourado | Chapéu, tapa-olho e fivela já existiam |
| Astronauta | (sem mudança — bolha de vidro, anel, mochila com 2 tanques e painel de botões já são os do pôster) | A bolha é vidro com transparência fixa do sistema de peças |
| Ninja Neon | Cinto neon cruzado no peito (faixa diagonal verde) | Máscara, faixa da testa com pontas neon e faixas nos braços já existiam |
| Guardião Branco | CAPA branca de cavaleiro com barrinha dourada | Escudo com cruz dourada e ombreiras já existiam |

### Limitações e o que conferir no próximo teste (Studio/celular)
- O jogo **não foi executado** nesta versão (só análise estática): conferir no aparelho — esquerda limpa (só 🎡/🎄), cartaz de MISSÕES abrindo com todas as linhas e o RESGATAR pagando UMA vez; roleta de prêmios com porcentagens; neve no chão e caindo; portal da arena; armas novas na mão de cada assassino; Ninja sumindo de verdade por 3s; Glitch sem aparecer na tela do hacker; velocidades novas só dentro da partida; AFK fora da rodada seguinte; área de teste iluminada, com os 3 bonecos nomeados e sem pular para fora; prévias da loja com o personagem reconhecível.
- Arcos da roleta menores que 12° (1.500 moedas 2% e Hacker X1 1%) não têm rótulo na roda — a porcentagem deles está na linha CHANCES.
- A invisibilidade do Ninja esconde o corpo, mas NÃO o prompt de resgate/barra de caído (ele só usa o especial em pé) nem o pisca-pisca de tensão dos outros.
- Sintaxe: `luau-compile --only-parse` **OK nos 10 arquivos .luau**; cabeçalhos em **VERSAO 1.0.4** (o `src/shared/Missoes.luau` segue com o cabeçalho histórico dele). **Nada subiu ao GitHub nesta etapa.**

## 1.0.5 — Correções do teste real da família (print do Studio + partida no celular)

A família testou a 1.0.4 no Studio (print `image-a28e7ea4.png`: jogador local como monstro na arena, VIDA 900/900, TEMPO 13s) e na arena real, e mandou as correções por áudio. Cada item abaixo liga a correção ao que apareceu no print/teste. **Nada subiu ao GitHub nesta etapa** (a subida é do agente principal, depois da revisão).

### Item 1 — Arena escura e sem neve no print
- No print, o chão da arena lia **azul-escuro**, não neve branca. A camada de neve da 1.0.4 existia sobre a arena, mas a peça do piso por baixo era **pedra Slate escura (52,58,72)**, que "vazava" o tom sob a atmosfera do entardecer.
- Correção em camadas: a **própria peça "Chao da Arena" virou neve** (cor 233,239,249 + material Snow); a camada fina de cima ficou **mais branca que o SNOW comum** (242,246,253) e mais grossa (0,18).
- A neve caindo existia na arena, mas espalhada numa área de 210×210 ficava rala demais para a câmera do celular: a chamada da arena agora é **densa** (`snowfall(..., true)`: Rate 170 e flocos de 0,9, contra 95/0,7 do lobby).

### Item 2 — Árvore de Natal na arena
- A família quer uma árvore grande e bonita **no meio da arena**, ponto de corrida e de foto (a grande era só do lobby).
- Adicionada em **(0, 40)** (metade sul do campo): fora do terraço (norte), longe dos 3 geradores e dos spawns de canto; o tronco (raio ~3) deixa a volta inteira livre para correr em círculo. **Colisão só no tronco** — os discos da copa da cópia da arena têm `CanCollide = false`.

### Item 10 — Árvore da arena = árvore do lobby (cópia, não versão menor)
- A construção da árvore gigante foi extraída para a função **`buildGiantTree(x, z, soTroncoColide)`** e as DUAS árvores (lobby em 300,-38 e arena em 0,40) nascem dela: mesmo tronco torto com raízes, 5 camadas de galhos em discos, neve por camada, pontas de galho, anel de luzinhas, enfeites pendurados e **estrela torta acesa com PointLight**. Não existe mais código de árvore duplicado/divergente.

### Item 3 — Iluminação da arena
- Luz ambiente subiu mais um degrau: `Ambient` (98,98,130) → **(118,118,148)** e `OutdoorAmbient` (124,120,152) → **(142,138,170)**, mantendo o clima de entardecer.
- Postes: os antigos estavam todos nas **bordas**; adicionados **4 postes Neon nos quadrantes do meio do campo** (±58,±58, só visual) + **1 poste com luz real** em (-30,62). Luzes reais novas na arena: essa + a da estrela da árvore = **2** (dentro do limite de 2–3 para não pesar no mobile).

### Item 4 — Boneco de biscoito que ainda aparecia
- Auditoria em TODO o `src/`: **nenhum código constrói biscoito/gingerbread** (a função saiu na 1.0.4; restavam só comentários e duas constantes mortas, `GINGER_BROWN`/`ICING_WHITE`, agora removidas).
- Hipótese registrada: o biscoito visto é **resto de versão antiga gravado no arquivo do lugar** (.rbxl salvo de sessões antigas do Studio, fora da pasta que a limpeza apaga). Defesa nova: **varredura na abertura do servidor** — antes de montar o mapa, qualquer peça/modelo do Workspace com "biscoito" ou "ginger" no nome é destruído (sobe até o filho direto do Workspace). Se mesmo assim aparecer, é peça colocada à mão no lugar e precisa ser apagada no Studio uma vez.

### Item 5 — Foice do Mascarado (o "palito" do print)
- No print, a foice lia como uma **linha fina atrás do monstro**: cabo de 0,18 de grossura e lâmina de 5 pedacinhos de 0,28.
- Refeita no padrão da foice grande do Espantalho: **cabo Ø0,26 × 3,6**, anel Ø0,42, bico 0,13×0,45×0,8 e **lâmina de 6 peças largas (0,13×0,5×1,35) em arco de raio 0,85** — silhueta legível de frente, de lado e de costas. Continua **soldada na mão direita**, inclinada em posição de uso, com o prefixo "Foice" em todas as peças (o brilho do golpe cobre a arma inteira).
- Mesmo padrão de legibilidade conferido nas demais armas: lâmina do Espantalho alargada (0,09→0,12 / 0,34→0,44 / 0,95→1,2) e cabo Ø0,24; garras da Vampira maiores (0,1×0,95×0,2 — a arma dela são as garras); cabo do martelo do Palhaço Ø0,17→0,22; bengala do Green Ø0,22→0,27. Cabeça do martelo, porrete do Ogro e espadas do Hacker já eram grandes e ficaram.

### Item 6 — Monstro sem a skin no print
- No print, o monstro aparece como **avatar comum escuro, sem máscara nem peças do Mascarado** (até o cabelo laranja do avatar aparece).
- Auditoria do fluxo: `applyMonsterSkin` era chamado **uma vez, no começo da rodada**. Se o personagem **renascia no meio da rodada** (reset no menu do Roblox, morte no Play Solo do Studio, respawn), o personagem novo nascia limpo e **ninguém reaplicava** — o `CharacterAdded` só tratava a skin de sobrevivente e o teleporte para o lobby.
- Correções: (a) o `CharacterAdded` agora **reaplica a skin do monstro** (visual + vida + velocidade + barras) quando um participante MONSTRO renasce durante a rodada; (b) **rede extra** logo após a abertura: se o personagem do assassino estiver sem a pasta `SkinMonstroVisual` quando a partida abre, reaplica na hora (com a pasta presente, não mexe — sem piscar).
- Nota honesta: a máscara é frontal — na câmera em 3ª pessoa do PRÓPRIO monstro, ele se vê de costas (capa/costas da skin); a máscara é para os OUTROS verem. Vale conferir no teste com dois jogadores.

### Item 7 — Botão MISSÕES: **decisão registrada**
- A família aprovou o botão pequeno e pediu ele **na direita, junto/abaixo das moedas**. No print ele aparecia no **topo esquerdo durante a partida** — esse comportamento NÃO existe no código da 1.0.4 (lá o botão já é do lobby, na direita): reforça que a sessão do print rodou uma sincronização antiga. 
- **Escolha:** manter o botão **só no lobby, na direita abaixo das moedas** (posição -204..-164), e **escondido na partida**. Motivo: na partida a coluna da direita pertence ao ESPELHO (-196..-156) e aos botões de poder — o slot do MISSÕES brigaria com o ESPELHO e abriria painel no meio da fuga. Como reforço, a visibilidade agora também escuta o atributo **`EmPartida`**: o botão não vaza para a partida nem se o Papel mudar antes.

### Itens 8 e 11 — Coluna da direita limpa (CÂMERA/MOEDAS/MISSÕES)
- No print, o botão azul **CÂMERA** estava **cortado na borda direita**, colado sobre a pílula de moedas.
- A coluna da direita foi **unificada** nos três clientes (Poderes, Lobby, Missoes): margem direita **-16** para todos e empilhamento fixo de cima para baixo — **CÂMERA -296..-256 (topo), MOEDAS -248..-210, MISSÕES -204..-164 (só lobby)**, sem sobreposição (folgas de 8 e 6 px). O botão CÂMERA ganhou `ClipsDescendants = true` para nada pintar fora dele.

### Item 9 — Jogador "saiu do cenário no meio do jogo" (celular)
- Auditoria das paredes e da rede achou **três furos**:
  1. **Paredes invisíveis de 2 studs**: correndo a ~28 studs/s com FPS baixo, o jogador anda quase 3 studs por quadro e podia **atravessar a parede num quadro só**. Todas as paredes invisíveis (arena, lobby e área de teste) engrossaram para **6 studs**, com a face de dentro no mesmo lugar (o campo não encolheu).
  2. **A rede só olhava a altura** (y < -25): quem escapava **de lado** e caía no chão do mundo fora da arena (ou ficava preso atrás das cercas) nunca voltava. Agora, participante de rodada ativa **fora do retângulo da arena (|x| ou |z| > 112)** volta para um **spawn válido da arena** na mesma checagem (monstro → terraço; fugitivo → spawn central), mesmo sem ter caído.
  3. **Caído era ignorado** pela rede ("caído não cai" — verdade só enquanto ancorado). Agora o caído devolvido tem a **pose reaplicada** (`lieDownOnGround`, extraída da derrubada): volta **CAIDO, deitado**, com o tempo de resgate correndo igual — o estado não muda.
- Terraço e escadas conferidos: o terraço está dentro do retângulo e coberto pelas paredes de 44 de altura; quem cair de lá cai DENTRO da arena (chão de neve), sem sair do mapa.

### Item 12 — Ver quem você vai virar (LOJA/INVENTÁRIO no lobby)
- Já existia: listas do INVENTÁRIO com prévia 3D e selo "✓ EQUIPADO", e cartões da LOJA com prévia + estado. O que faltava era enxergar o PAR equipado de uma vez.
- **LOJA**: faixa nova **SEUS PERSONAGENS** no topo do painel — prévia 3D + nome da skin **DE ASSASSINO** e da **DE SOBREVIVENTE** equipadas, atualizada a cada abertura/aba/compra/equipar (`refreshShopSummary` dentro do `buildList`). A lista desceu 46 px para caber a faixa.
- **INVENTÁRIO**: seção **SEUS PERSONAGENS** no topo, com as duas linhas em prévia 3D e "✓ EQUIPADO".
- Loja no meio da partida **não** foi aberta (continua só no lobby, como a família pediu).

### Limitações e o que conferir no próximo teste (Studio/celular)
- O jogo **não foi executado** nesta versão (só análise estática + parse): conferir no aparelho — chão da arena branco e neve caindo visível na partida; árvore da arena idêntica à do lobby, com a volta livre; arena mais clara sem estourar o clima; nenhum biscoito (se aparecer, é peça manual do .rbxl — apagar no Studio); foice do Mascarado grande na mão; monstro COM a máscara para os outros jogadores (testar com 2+ jogadores e com reset no meio da rodada); coluna da direita sem corte (CÂMERA/MOEDAS/MISSÕES); tentar sair do mapa correndo/pulando nas cercas e no terraço; cair de propósito e voltar ao spawn da arena; faixa SEUS PERSONAGENS na LOJA e no INVENTÁRIO mostrando as skins certas.
- Se o print/teste da família continuar mostrando o comportamento ANTIGO (MISSÕES no topo esquerdo, biscoito, sem neve), a causa provável é a sincronização de uma pasta antiga no Rojo — baixar o ZIP novo, abrir a pasta de DENTRO e reconectar antes de testar.
- Sintaxe: `luau-compile --only-parse` **OK nos 10 arquivos .luau**; cabeçalhos em **VERSAO 1.0.5** (o `src/shared/Missoes.luau` segue com o cabeçalho histórico dele). **Nada subiu ao GitHub nesta etapa.**

## 1.0.6 — Correção crítica: "Out of local registers" (o jogo não montava nada)

- **Sintoma (teste da família, 06/12/2026, ~16:56)**: no Play do Studio, só a baseplate vazia: sem mapa, sem HUD, sem entardecer. O Developer Console (aba Server) mostrou o erro real: `ServerScriptService.pegapegaextremo:8953: Out of local registers when trying to allocate _: exceeded limit 200`.
- **Causa**: o script do servidor cresceu até 330 variáveis/funções locais no nível principal; o Luau aceita no máximo **200 registros locais vivos** por função — e o script principal conta como uma função. Ao compilar, ele morria na linha ~8953 e **nada executava** (nem os RemoteEvents eram criados: os clientes ficavam em "Infinite yield" esperando PoderesEvento/MissoesEvento). As versões publicadas até a 1.0.3 rodavam porque o script ainda cabia; o crescimento 1.0.4/1.0.5 estourou o limite. O `--only-parse` das verificações anteriores **não** detecta esse erro (ele é de compilação completa, não de sintaxe).
- **Correção**: a construção do mapa (lobby + arena, linhas ~742–2367, 64 locais) foi envolvida num bloco `do ... end`: ela roda uma vez na abertura, monta tudo e as variáveis morrem no fim do bloco, liberando registros para o resto do jogo. Só três nomes precisavam continuar vivos e foram declarados FORA do bloco: `part` (usada depois nos armários), `SNOW` (cor usada depois) e `MONSTER_SPAWN` (teleporte da rodada). Nenhuma mecânica mudou.
- **Verificação**: `luau-compile` **completo** (não só parse) reproduziu o erro antes da correção (`8950: CompileError: Out of local registers... allocate i`) e compilou **sem nenhum erro** depois, nos 10 arquivos .luau. Cabeçalho do servidor em **VERSAO 1.0.6**.
- **Lição permanente**: toda versão nova passa por `luau-compile` completo no script do servidor antes de subir; parse sozinho não basta. Se o erro voltar um dia, a saída é envolver outra seção autônoma em `do ... end` ou mover blocos para ModuleScripts.
- **Confirmação (06/12/2026, 17:09)**: com a 1.0.6 no arquivo `.rbxl` pronto, o lobby montou inteiro no Studio (letreiro, login de Natal, MOEDAS/MISSÕES, LOJA/INVENTÁRIO/ASSISTIR/AFK) — a correção funcionou no jogo real.

## 1.0.7 — Tela limpa no lobby: fora o letrero do login de Natal

- **Pedido de Junior (06/12/2026, vendo o lobby montado)**: “tira esses textos da frente, ta bonito limpo” — o letrero grande no meio da tela (“🎄 LOGIN DIARIO DE NATAL: dia 1/12! +50 moedas | Partidas do evento: 0/3”) saía na frente de tudo ao entrar.
- **Mudança (só no servidor)**: o `showStatus` grande do login diário foi **removido** — as moedas do dia são creditadas em silêncio e o progresso (dias, partidas, recompensa de hoje, barrinha) continua no painelzinho que abre no ícone 🎄, como já era desde a 1.0.4. O aviso de **Mochila Câmera desbloqueada** continua, mas como pílula **pequena** no topo (sem o modo grande), uma vez só.
- Verificação: `luau-compile` completo sem erros; cabeçalho do servidor em **VERSAO 1.0.7**.

## 1.0.8 — Teste real em 2 celulares: árvore no centro, lojinhas com atendentes, música, timer e conferência da base

Pedidos da família no primeiro teste de verdade da 1.0.7 publicada (06/12/2026, ~17:21–17:36, Junior + Theo em 2 celulares). Nada de mecânica, preço, catálogo ou tempo mudou (lobby 30s, partida 180s, mínimo 2 jogadores).

- **Item 1 — Árvore de Natal do lobby NO CENTRO e muito decorada (Theo)**: a árvore gigante ficava no fundo da praça (300, −38); foi para o **centro (300, 6)**, sobre a praça de pedra, de frente para o spawn (300, 22). Ganhou a função própria `decorateLobbyTree` (só o lobby; a árvore da arena continua a padrão da `buildGiantTree`): guirlanda em espiral de 36 luzinhas coloridas subindo pela copa (1/3 pisca de verdade pelo sistema `flickerLights`), 28 bolas grandes em espiral defasada (metade pisca), anel de 14 luzinhas na base, **estrela maior** (duas placas Neon sobrepostas formando 8 pontas, piscando) e os presentes decorados reagrupados ao redor da base. Performance: ~80 peças Neon novas **sem luz real**; a única PointLight nova é a da estrela (1 no total). Meta do Theo: “a árvore mais bonita do Roblox”.
- **Item 2 — REVERSÃO registrada (Theo mudou de ideia no meio da tarefa)**: o pedido original (“casas no lugar das barracas”) foi **cancelado pelo Theo**. Vale o novo: **todas as casas da vila do lobby foram removidas** (a função `villageHouse` e as 6 chamadas saíram do código; grep confirma zero referências) e as **4 lojinhas ficaram** como estavam, com letreiros. Dentro de cada lojinha entrou um **NPC atendente** (“uns CLTs”, nas palavras do Theo): personagem de peças primitivas no estilo dos bonecos de treino, atrás do balcão, com camisa na cor da lojinha, boné e plaquinha **“ATENDENTE”** sobre a cabeça. Os 4 dividem **um único loop** de balanço de leve (onda senoidal, fases diferentes) — custo desprezível. São decorativos: sem colisão, sem toque, sem interação (quem vende é o painel da LOJA). **As casas da ARENA não foram tocadas** (lá são gameplay: esconderijo e rotas).
- **Item 3 — Neve do lobby DENSA**: a chamada do lobby usava a taxa fraca (Rate 95, floco 0,7 — invisível no celular); passou a usar a mesma neve densa da arena (`snowfall(..., true)`: Rate 170, floco 0,9).
- **Item 4 — Música ligada (Junior)**: o sistema de sons já estava cabeado com todos os IDs vazios; foram preenchidos **só os dois IDs de música** da biblioteca APM pública do Roblox (uso liberado em experiências): `MusicaLobby = 1836009626` (“Halloween Horrors Waltz”, valsa sombria) e `MusicaPartida = 1835337231` (“Fear Enhancer”, tensão). A troca lobby↔partida já era automática pelo atributo `EmPartida`. Volumes na tabela `VOLUMES` do cliente: **lobby 0.8** (o Junior pediu presente/alta, “barulhenta, terror”) e **partida 0.5**; loop já estava ligado. Os demais efeitos continuam vazios de propósito (nenhum ID inventado). Obs.: a chave da música de partida na tabela é `MusicaPartida` (o nome “MusicaTensao” do pedido não existe no código; `Tensao` é outra chave, do loop de proximidade, e continua vazia).
- **Item 5 — Timer que a família não viu (auditoria + correção mínima)**: o caminho do desenho estava **correto** (o loop de rodadas faz broadcast a cada 1–2s e o `showStatus` desenha a pílula pequena no topo). As causas prováveis de “não vi tempo nenhum”: (a) jogador **em teste (EmTeste) não recebe broadcast por design** e não conta como elegível — com só 2 celulares, um preso na área de teste = a contagem nunca começa e esse jogador não vê status nenhum; (b) com LOJA/INVENTÁRIO/MISSÕES/roleta abertos, a HUD inteira fica `Enabled=false` (fundo dos painéis) — a família passou boa parte do teste dentro de painéis; (c) quem entra **no meio** de uma fase sem broadcast (roleta, abertura, resultados) ficava sem nada até a fase virar. **Correção objetiva aplicada**: o servidor agora guarda o texto atual no atributo de jogo `StatusAtual` (nos três pontos de broadcast: aguardando, contagem e tempo de partida) e, **2s depois de entrar**, o jogador recebe esse status na pílula — sem mudar tempos, tamanho nem posição da pílula.
- **Item 6 — Área de teste e poderes (auditoria)**: o fluxo está **completo e íntegro no código**: o botão TESTAR existe nos cards da LOJA (abas Assassinos/Sobreviventes; todas as entradas têm `Pronto = true`), o servidor valida contra as tabelas de skins, teleporta para a área de teste em (0, 520) — que **existe e está construída** (chão, paredes, teto invisível, placa, 4 postes com luz, mini-árvore, presentes e **3 bonecos nomeados**: MONSTRO, SOBREVIVENTE e “CAIDO: resgate aqui”, este com prompt de resgate de 3s) —, os botões de poder **aparecem e funcionam no teste** (`effectiveRole` pelo atributo `TesteTipo`; o servidor roteia para o `testeAcao`, que dá reação nos bonecos: golpe derruba o boneco fugitivo, rasteira/investida atordoam o boneco monstro com estrelinhas, Bênção levanta o caído, Glitch mostra a Matrix no próprio Hacker, etc.), sem moedas e sem dano em jogador de verdade, e o botão **SAIR DO TESTE** devolve ao lobby restaurando as skins. O que a família provavelmente esbarrou: TESTAR **só existe na LOJA** (não no INVENTÁRIO, que é só equipar, nem nas abas Itens/Produtos — mochila/produto não é testável, por design), e os botões de poder **só existem em partida ou em teste** — no lobby comum eles não aparecem (também por design). Nada estava deletado.
- **Item 6A — Conferência de TODOS os personagens**: catálogo da LOJA × builder × caminho de aplicação, conferidos um a um no código. Resultado: **nenhum personagem desconectado** — todos têm entrada com `Pronto = true`, builder ligado e caminho de aplicação vivo.

  | Personagem | Catálogo (desbloqueio) | Builder no servidor | Aplicação | Status |
  |---|---|---|---|---|
  | Mascarado do Lago | Grátis | `applyMonsterSkin` (ramo padrão: máscara, foice completa) | `setMonster` + reaplicação no respawn (1.0.5) + teste | OK |
  | Espantalho da Colheita | Grátis — 5 missões | `applyMonsterSkin` (ramo próprio: chapéu, palha, foice longa) | idem | OK |
  | Vampira da Lua | 2.500 moedas | `applyMonsterSkin` (garras + presas) | idem + compra validada no servidor | OK |
  | Palhaço da Neblina | 4.000 moedas | `applyMonsterSkin` (marreta) | idem | OK |
  | Green (VerdeNatalino) | Premium Robux | `applyMonsterSkin` (bengala doce) | idem | OK |
  | Ogro Sombrio | Premium Robux | `applyMonsterSkin` (clava com espinhos, escala maior) | idem | OK |
  | Hacker X1 | Premium raro — 499 Robux (e 1% na roleta de prêmios) | `applyMonsterSkin` (coroa, 2 espadas de energia) | idem | OK |
  | Sobrevivente (normal) | Grátis | — (avatar próprio do jogador, por design) | — | OK |
  | Inclusão TEA | Grátis | `attachInclusionSkin` (cordão de girassol, fone, moletom) | `setupPlayer`/`resetPlayer`/equipar | OK |
  | Atleta XR7 | Grátis — 3 rodadas | `attachSurvivorSkin` (camisa 7, meião, chuteira, bola) | idem | OK |
  | Militar Extremo | Grátis — 1 resgate | `attachSurvivorSkin` (fuzil nas costas, capacete, colete) | idem | OK |
  | Skatista Neon | 1.200 moedas | `attachSurvivorSkin` (skate, boné virado, faixa neon) | idem | OK |
  | Anjo Guerreiro Medieval | 2.000 moedas | `attachSurvivorSkin` (asas, auréola) | idem | OK |
  | Pirata | 3.000 moedas | `attachSurvivorSkin` (chapéu, tapa-olho) | idem | OK |
  | Astronauta | Premium Robux | `attachSurvivorSkin` (bolha, mochila de tanques) | idem | OK |
  | Ninja Neon | Premium Robux | `attachSurvivorSkin` (máscara, faixas neon) | idem | OK |
  | Guardião Branco | Premium Robux | `attachSurvivorSkin` (escudo, capa) | idem | OK |

  Preços e desbloqueios batem com o CATALOGO.md. **Sobre a prévia 3D da loja**: ela **não** usa o builder do servidor (ele solda peças no personagem de verdade do jogador; um ViewportFrame precisa de um modelo estático próprio). A prévia usa o construtor espelho do cliente (`montarBoneco`), com as mesmas cores e peças de assinatura de cada skin — é o boneco “quadrado” conhecido, limitação documentada desde a 1.0 (ver item 8 abaixo para o passe de beleza desta versão).
- **Item 6B — Conferência de TODOS os poderes**: o despachante principal do servidor roteia os seis comandos para funções reais — `Visao`→`monsterVision`, `Correr`→`monsterRun`, `Atacar`→`monsterAttack` (validação completa: papel, recarga 1,2s, alcance 6,5, cone de frente; arma por skin via `getMonsterWeaponName`), `Glitch`→`monsterGlitch` (só Hacker X1), `Rasteira`→`victimTackle` (50 de dano + tontura de 2,5s) e `Especial`→`useSpecial`, que tem ramo implementado para **os 9 especiais** (Foco Calmo, Disparada com drible, Escudo Tático, Dash, Bênção, Mapa do Tesouro, Pulo Lunar, Fumaça/invisibilidade de verdade, Investida). No cliente, cada poder tem botão + tecla (Q/E/F/R/G, Shift). **Correção aplicada**: os botões de poder (VISÃO, CORRER, GLITCH, ESPECIAL, RASTEIRA, ATACAR) e o botão de CÂMERA só escutavam `MouseButton1Click` — o caminho mais fraco em tela de toque; ganharam também o evento **`Activated`** (sinal unificado de toque/clique). Disparo em dobro é absorvido pelas travas que já existiam (trava local de 0,75s nos poderes, 1,2s no ataque, recargas do servidor; a câmera ganhou trava própria de 0,3s). O botão de **segurar para correr** (estamina) continua com Down/Up, que é o gesto certo para “segurar”.
- **Item 6C — Botão AFK no celular (Junior)**: o caminho lógico estava íntegro (clique → `AlternarAFK` → servidor alterna o atributo → cliente atualiza o texto); o problema era a **zona do toque**: o botão morava no canto inferior esquerdo, exatamente onde o celular põe o **joystick virtual**. Correções: (a) também escuta **`Activated`**; (b) **subiu** para a coluna da esquerda em **(0, 12, 0, 204)** — abaixo do botão da roleta de prêmios (y 52–108) e do ícone 🎄 do login (y 132–188), fora da zona do joystick e longe dos botões de baixo (ASSISTIR/LOJA/INVENTÁRIO); (c) **ZIndex 10**, acima dos vizinhos.
- **Item 7 — Paisagismo do lobby (Theo)**: revisão das posições decorativas com as casas fora. Achado objetivo: os **pinheiros do sul (246, 58) e (356, 58) estavam plantados DENTRO das paredes laterais das lojinhas** MONSTROS e MIRROR BACKPACK (o tronco caía na faixa da parede) — era a “árvore dentro da lojinha no canto” do Theo; os dois foram **removidos**. As **bengalas dos 4 cantos** ficavam a 4–8 studs dos troncos dos pinheiros, **dentro das copas** (~9 studs de raio): desceram para o meio das laterais (244, −44), (356, −44), (236, 40), (364, 40), conferidas livres de lojinhas, cercas e caminhos. O par de bengalas que flanqueava a árvore antiga agora flanqueia a **árvore central** (276, −10) e (324, −10). Pinheiros do norte e as duas árvores mortas (tortas de propósito, clima de terror) não atravessam nada e ficaram.
- **Item 8 — Prévias da LOJA/INVENTÁRIO mais bonitas (Theo/Junior), mochilas primeiro**: as prévias são ViewportFrames com um boneco montado por um construtor próprio do cliente (`montarBoneco`) — **não** usam o builder do servidor (ver 6A). O passe desta versão: (a) as pecinhas ganharam **material** (antes era tudo plástico fosco — grande parte do “quadradão sem imagem”): **espelho de VIDRO** (`Glass`, com leve transparência) nas duas Mirror, **moldura NEON acesa** atrás do espelho (azul na branca, roxa na preta, para diferenciar na prateleira), **telinha do Retrovisor ACESA em Neon** com moldura de metal e risquinho de brilho, **lente da Mochila Câmera** redonda de vidro escuro com **anel Neon azul** e pontinho vermelho Neon de “gravando”; de quebra, espadas do Hacker, auréola do Anjo e faixas do Ninja viraram Neon e a coroa ganhou base de metal; (b) **luz do viewport** um tom mais clara e fundo do quadradinho um tom acima do cartão, para o item descolar do fundo; (c) **enquadramento com folga**: a câmera da 1.0.4 mostrava ~6,6 studs para um boneco de ~6,3 — coroa/chapéu/pé raspavam nas bordas; agora mostra ~8,1 (câmera a 9,8 studs, FOV 42), o item inteiro aparece e continua enchendo o cartão. As mochilas já eram mostradas **de costas** nos dois painéis (é onde elas vivem) e continuam. **Limite honesto**: dentro do Roblox tudo é montado de peças — a prévia não vira foto; o ganho é de luz, material, detalhe e enquadramento. O visual “de verdade” de cada skin continua sendo o do personagem no jogo (e o dos pôsteres de divulgação).
- **Bug pego pela verificação (não existia no jogo publicado)**: na primeira montagem desta versão, a expressão `if` da cor da camisa do NPC foi escrita com um `end` a mais (expressão `if` do Luau **não** leva `end` — diferente do comando `if`). Esse `end` fechava a função da lojinha antes da hora e quebrava a compilação do bloco do mapa. A compilação completa denunciou (`Expected <eof>, got 'end'`), o ponto foi localizado por bisseção com o próprio compilador e corrigido. Fica a segunda lição permanente, irmã da da 1.0.6: **toda versão passa por `luau-compile` COMPLETO em todos os arquivos antes de subir**.
- **Verificação**: `luau-compile` **completo** (não só parse) nos **10 arquivos .luau** (servidor, 6 clientes, 2 compartilhados + Animacoes): **todos sem nenhum CompileError** — inclusive sem o erro de 200 registros da 1.0.6 (tudo que a 1.0.8 criou de novo mora dentro do bloco `do/end` do mapa ou dentro de funções existentes). Cabeçalhos atualizados: servidor, Lobby, Poderes e Sons (cliente e compartilhado) em **1.0.8**. O jogo **não foi executado no Studio** nesta entrega — a confirmação final é o reteste da família (partida começando com 2 jogadores, pílula do tempo visível, música do lobby tocando, árvore no centro, NPCs nas lojinhas, neve densa, AFK alternando no celular e poderes respondendo ao toque).
