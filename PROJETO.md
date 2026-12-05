# PEGA-PEGA EXTREMO — documento do projeto

Projeto de Junior e do filho no Roblox Studio. Repositório: `influenciadordeia19-debug/PegaPegaextremoroblox` (criado em 05/12/2026, vazio na criação).

## Identidade
- Estilo: perseguição, TERROR de verdade, sobrevivência e poderes especiais.
- **Direção de arte (correção de Junior em 05/12/2026): NÃO é cartoon.** Clima de terror: escuro, vermelho contido, tipografia forte e legível (título/letreiros em fonte de terror, textos de jogo em fonte forte), interface limpa, bonita e com qualidade, letreiros bem feitos, sem cara genérica de IA e sem botão cinza sem graça. Motosserra e geradores gastos/enferrujados no clima de terror, sem gore/sangue excessivo. Manter legibilidade, tamanhos pequenos na tela e o vermelho fraquinho do monstro para não cansar a vista.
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

## Versão 0.5 construída localmente em 05/12/2026 (feedback do teste no Studio)
- Junior e o filho testaram a 0.4 com 2 personagens e apontaram: botão de poder gigante/ilegível, título e contagem grandes demais, texto demais na tela, máscara do Mascarado do Lago não visível (só silhueta vermelha forte) e lobby provisório feio (lobby temático fica para etapa própria, com tema de terror definido, sem cara genérica).
- **Interface limpa:** durante a partida fica só uma pílula pequena no topo (tempo/vivos/caídos, fonte 15); título grande só no lobby, contagem, revelação do monstro e resultado. Painel de missões menor (198px) e recolhível, fecha sozinho na partida e abre no lobby; aviso de missão virou toast curto "+moedas"; painel de skins discreto e menor.
- **Um poder por papel (pedido do filho):** monstro só tem a **rasteira** (botão/Q); inocente só tem o **Pulo Alto** (botão/E, impulso vertical 80 validado no servidor, só com pé no chão, recarga 7s). Removidos correr rápido e pulo duplo. Botão único de 88px com ícone + nome legível em tamanho fixo (sem TextScaled estourando) e barrinha de recarga. Missões "use seu poder" continuam contando os dois papéis.
- **Monstro:** destaque vermelho bem fraquinho (FillTransparency 0,88, contorno 0,65, Occluded — não enxerga através de parede), pensando em vista sensível. Máscara maior que a frente da cabeça, com laterais, tira vermelha atrás, olhos, faixa e boca torta costurada; posição calculada pelo tamanho real da cabeça (R6/R15). Gorro do Verde Natalino maior, acima da cabeça.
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
- **Verde Natalino** continua premium bloqueado na seleção, visual reforçado no tema: gorro torto, cachecol vermelho gasto e cinto escuro com fivela dourada (R6/R15).
- **Mecânicas da 0.5 intactas:** poderes dos dois papéis, recarga de 15s, vida 900/100, rasteira 50 de dano, stun de 2,5s, estamina, geradores, missões, moedas salvas, máscara visível, motosserra enferrujada e vermelho fraquinho do monstro.
- **Performance:** tudo de peças por código, sem assets externos; poucas PointLights de verdade (postes principais, estrela da árvore e geradores), resto é Neon; luzinhas falhando são trocadas por um loop leve; neve com 2 emissores de partículas.
- Sintaxe conferida com `luau-compile --only-parse` nos 4 arquivos .luau. Não executado no Studio nesta etapa; conferir visualmente lobby/letreiros, árvore, boneco, barracas, neve e performance no celular.
