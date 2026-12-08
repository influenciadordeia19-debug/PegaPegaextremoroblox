-- ==========================================
-- PEGA-PEGA EXTREMO
-- EXTREMO GAME BR SP
-- VERSAO 1.4.0
-- ServerScriptService
-- ==========================================
-- O que mudou na 0.3:
-- * Um jogador sorteado vira o MONSTRO. Os outros sao FUGITIVOS.
-- * Quando o monstro pega a primeira vez, a vitima CAI (nao vira pegador).
-- * Um companheiro pode RESGATAR segurando o botao por 3 segundos.
-- * Quem foi resgatado fica FERIDO: metade da vida, anda devagar,
--   nao pode salvar ninguem e, se for pego de novo, e ELIMINADO.
-- * Poderes: rasteira do monstro, correr rapido e pulo duplo das vitimas.
-- Os botoes dos poderes ficam no script do cliente: Poderes.client.luau
-- O que mudou na 0.4:
-- * MISSOES de partida e diarias que pagam moedas (lista em
--   src/shared/Missoes.luau) com painel na tela do jogador.
-- * MOEDAS SALVAS: o total fica guardado na DataStore do Roblox,
--   entao nao some quando o jogador sai e volta.
-- * Ambiente de terror divertido: noite, neblina, letreiros novos,
--   lapides, aboboras e tochas no lobby e na arena.
-- * Skins ORIGINAIS do monstro: "Mascarado do Lago" (gratis) e
--   "Green" (premium, bloqueado ate a loja existir).
--   Nada de copiar personagem de filme: nome e visual sao nossos.
-- O que mudou na 0.5 (feedback do teste de Junior e do filho):
-- * Interface limpa: HUD pequena durante a partida, titulo grande
--   so no lobby/contagem, menos texto tapando o jogo.
-- * UM poder por papel: monstro = rasteira; inocente = Pulo Alto.
--   Saem o correr rapido e o pulo duplo.
-- * Vermelho do monstro bem fraquinho (vista sensivel agradece)
--   e mascara do Mascarado do Lago visivel de verdade.
-- * Monstro segurando uma MOTOSSERRA gasta e enferrujada,
--   feita de pecas, clima de terror sem sangue/gore.
-- Revisao do filho ainda na 0.5:
-- * Assassino com DOIS poderes: ver inocentes atraves das
--   paredes por 5s (so na tela dele) e correr mais rapido
--   por 4s com rastro azul de velocidade. A rasteira saiu.
-- * Inocente continua com UM poder: Pulo Alto.
-- * Recarga de 15 segundos em todos os poderes.
-- * GERADORES na arena: inocente conserta segurando o botao
--   e ganha moedas, velocidade temporaria e ve o assassino
--   atraves das paredes por 5s (so na tela de quem consertou).
--   Gerador e objetivo BONUS: nao muda quem vence a rodada.
-- Novas mecanicas ainda na 0.5 (Junior e o filho):
-- * Inocente tambem tem RASTEIRA defensiva: se acertar o
--   assassino, causa 50 de dano e ele fica tonto por 2,5s.
-- * Vida: assassino 900, inocente 100. Se a vida do
--   assassino zerar, os inocentes vencem a rodada.
-- * ESTAMINA para os dois: segurar Shift corre mais rapido
--   gastando energia; acabou, anda normal e recarrega.
-- O que mudou na 0.6 (lancamento Natal de terror):
-- * Lobby refeito: praca/vila natalina sombria com arvore
--   gigante torta, neve caindo, presentes estranhos, treno
--   quebrado, boneco de neve assustador, guirlandas, postes,
--   cerca com portao e areas LOJA / MISSOES / MONSTROS /
--   MIRROR BACKPACK sinalizadas, mais placa de ranking com
--   as moedas de verdade de quem esta no servidor.
-- * Arena no mesmo clima: neve, presentes gigantes como
--   obstaculos, pinheiros sombrios, luzes falhando nas
--   paredes. Rotas, spawns e geradores nao mudaram.
-- * Mecanicas da 0.5 intactas: poderes, recarga 15s, vida
--   900/100, rasteira 50 de dano, stun 2,5s, estamina.
-- O que mudou na 0.7:
-- * Botao ASSISTIR no lobby: quem chegou depois assiste a
--   partida em andamento, trocando a camera entre os
--   jogadores vivos da arena (camera e so do cliente).
-- * Botao LOJA no lobby: painel com abas ASSASSINOS e
--   SOBREVIVENTES, categorias GRATIS / MOEDINHAS / ROBUX.
--   Comprar com moedas funciona para quem ja tem visual
--   pronto (Vampira da Lua); o resto fica "em breve" ou
--   bloqueado, sem cobrar nada.
-- * MIRROR BACKPACK modelada por pecas: versao BRANCA
--   futurista (principal) com espelho grande e neon azul,
--   e variante PRETA de mesma forma. Item lendario/premium:
--   botao ESPELHO na partida liga a visao traseira (camera
--   virada para tras, NAO e reflexo de verdade no espelho).
-- * Referencias da mochila: Junior mandou imagens com 3
--   variantes pretas (espelho, tela retrovisor e camera
--   traseira) e escolheu a BRANCA de espelho grande com
--   luzes neon azuis como a principal; a preta vira a
--   variante alternativa da mesma mochila.
-- * ESPANTALHO DA COLHEITA (ainda na 0.7): skin GRATIS que
--   desbloqueia ao completar 5 MISSOES no total (contador
--   salvo na DataStore). Visual original nosso inspirado
--   na foto de referencia de Junior: chapeu alto pontudo
--   gasto, cabelo de palha, roupa velha escura, rosto de
--   saco de estopa com boca costurada e FOICE na mao
--   (no lugar da motosserra, so nessa skin). Sem gore.
-- O que mudou na 0.8:
-- * EVENTO DE NATAL - LOGIN DIARIO: entrar no jogo em um
--   novo dia soma 1 dia de login no evento e paga moedas
--   do dia (50 no dia 1, +10 por dia, teto de 150). Com
--   12 dias de login (nao precisa ser seguidos) o jogador
--   ganha a MOCHILA CAMERA de graca. Tudo salvo na
--   DataStore; painel/calendario simples no lobby mostra
--   dias, recompensa de hoje e progresso da mochila.
-- * AS 3 MOCHILAS classificadas (LOJA, aba ITENS):
--   - GRATIS (evento de login): Mochila Camera (preta com
--     camera/lente azul nas costas).
--   - MOEDINHAS (5.000): Mochila Retrovisor com telinha
--     nas costas; compra igual a da Vampira da Lua.
--   - EXCLUSIVA ROBUX (lendaria): Mirror Backpack de
--     espelho BRANCA (principal) + variante PRETA, no
--     mesmo pacote premium (continua bloqueada/testadores).
-- * TODAS as mochilas tem a visao traseira: o botao
--   ESPELHO na partida vira a camera para tras. Equipar
--   uma mochila por vez; trocar guarda a anterior.
-- * INCLUSAO TEA (ainda na 0.8, pedido de Junior):
--   personagem de SOBREVIVENTE gratis para todo mundo,
--   feito com respeito: cordao de girassol (simbolo das
--   deficiencias ocultas), fone abafador e roupa de cores
--   calmas. Nunca e monstro e nunca e piada: e um
--   amiguinho jogando junto, igual a todo mundo. Placa
--   no lobby: "RESPEITE TODOS OS AMIGUINHOS. AQUI
--   TODO MUNDO JOGA."
-- O que mudou na 0.9 (Junior e o filho):
-- * ATAQUE DO ASSASSINO POR BOTAO: ACABOU a captura por
--   encostar. Encostar nao derruba mais ninguem. O assassino
--   aperta o botao ATACAR (tela, tecla F ou clique do mouse)
--   e bate com a arma da skin (motosserra; foice no
--   Espantalho). So derruba se o golpe acertar: vitima
--   perto, na frente dele, sem protecao. Recarga de 1,2s.
--   Assim a vitima pode usar a rasteira sem morrer encostando.
-- * QUEDA de 15 segundos (era 10). Resgate continua 3s
--   segurando e volta com metade da vida (50/100).
-- * MARCA VERDE no caido: os outros inocentes veem ele
--   atraves das paredes (so na tela deles); o assassino NAO ve.
-- * ANTI-CAMPER: o caido ganha uma bolha/escudo medio que
--   EMPURRA o assassino para fora. Inocente entra normal.
-- * EFEITOS leves: golpe da arma (brilho + som), brilho no
--   resgate, bolha do caido e a tontura refinada.
-- * VISUAIS DE TODOS os personagens do catalogo de
--   lancamento construidos: Palhaco da Neblina (4.000
--   moedas) e Ogro Sombrio (grandao, premium) nos monstros;
--   Atleta XR7, Militar Extremo, Skatista Neon, Anjo
--   Guerreiro Medieval, Pirata, Astronauta, Ninja Neon e
--   Guardiao Branco nos sobreviventes, cada um com seu
--   desbloqueio de verdade (progresso, moedas ou premium),
--   tudo validado no servidor e salvo na DataStore.
-- CORRECAO 0.9.1 (teste do filho de Junior):
-- * A 0.9 saiu com um ERRO nosso: o ataque por botao foi
--   ANUNCIADO nos comentarios e nas constantes, mas o botao
--   e o golpe NUNCA foram ligados, e a captura por toque
--   (connectMonsterTouch: Touched + conferencia de
--   distancia de 4,5 studs) continuou ativa. Resultado no
--   teste: "encostou, morreu", igual a antes.
-- * A 0.9.1 CORRIGE de verdade: connectMonsterTouch foi
--   REMOVIDA (funcao e chamada), nenhum caminho chama
--   capture() por contato nem por proximidade, e o golpe
--   existe de verdade: botao ATACAR no cliente (tela,
--   tecla F ou clique do mouse) manda o evento "Atacar"
--   e o servidor valida (monstro da rodada, rodada ativa,
--   sem tontura, recarga de 1,2s), balanca a arma com
--   brilho/faisca e so derruba a vitima valida MAIS PERTO
--   dentro do alcance (6,5) e do cone de frente (~75 graus
--   no total, ATTACK_CONE_DOT). Golpe no vazio: so efeito
--   e recarga, ninguem cai.
-- * Ainda na 0.9.1: lobby de 30s (era 15), doces de Natal
--   decorativos sem colisao (bengalas e biscoitos de
--   gengibre), 6 ARMARIOS para o inocente se esconder e o
--   assassino novo Hacker X1 (premium raro, 499 Robux).
--   Detalhes no PROJETO.md, secao 0.9.1.
-- O que mudou na 0.9.2 (Junior):
-- * ROLETA DO ASSASSINO: quando o lobby acaba, antes da
--   perseguicao comecar, todos os participantes veem uma
--   ROLETA animada com os nomes nos segmentos. Ela gira
--   desacelerando e, no fim, uma FACA crava no nome
--   sorteado e a tela anuncia "O ASSASSINO E: <nome>".
--   Quem sorteia e o SERVIDOR (math.random, como sempre);
--   a roleta e so a apresentacao: o servidor manda a lista
--   de nomes e o INDICE do sorteado, e cada cliente anima
--   a roda ate parar exatamente nele. Durante a roleta
--   todo mundo fica CONGELADO na arena (raiz ancorada e
--   poderes ignorados) e a contagem de 180s so comeca
--   DEPOIS da revelacao. Detalhes no PROJETO.md.
-- * TEMPORADAS DAS MOCHILAS (decisao de Junior): as
--   mochilas NAO lancam todas de uma vez. TEMPORADA 1
--   (Natal): so a Mochila Camera esta ativa, como
--   promocao gratuita do evento. Mochila Retrovisor e
--   Mirror Backpack ficam no painel como "TEMPORADA
--   QUE VEM", com cadeado, sem compra e sem equipar
--   para jogadores comuns (testadores da lista
--   TESTER_USER_IDS continuam usando como ja estava).
-- * MOCHILA CAMERA com requisito DUPLO: alem dos 12 dias
--   de login, precisa jogar 3 PARTIDAS durante o evento
--   (contador salvo na DataStore). O painel do evento
--   mostra os dois progressos e a mochila so libera com
--   os dois completos.
-- * PODER ESPECIAL POR PERSONAGEM (Junior e o filho):
--   o Pulo Alto SAIU do inocente generico: agora so o
--   ASTRONAUTA pula alto ("Pulo Lunar"). Cada skin de
--   sobrevivente EQUIPADA da UM poder especial proprio
--   (botao ESPECIAL, tecla E), com recarga propria
--   (padrao 20s; Pirata 30s), validado no servidor:
--   TEA = Foco Calmo, XR7 = Disparada, Militar = Escudo
--   Tatico, Skatista = Dash de Skate, Anjo = Bencao,
--   Pirata = Mapa do Tesouro, Astronauta = Pulo Lunar,
--   Ninja = Fumaca, Guardiao = Investida do Escudo.
--   Sobrevivente normal NAO tem especial (so a rasteira).
--   O poder vem JUNTO com o personagem (gratis, moedas
--   ou premium): nada de vender poder separado. Para
--   isso, TODAS as skins de sobrevivente agora equipam
--   de verdade (desbloqueio validado e salvo), com
--   visual simples de cores + pecas de assinatura.
--   Tabela completa no PROJETO.md e no CATALOGO.md.
-- O que mudou na 0.9.3 (feedback do teste do filho):
-- * MAPA MAIS FECHADO: a arena estava aberta demais.
--   Entraram 2 casinhas da vila DENTRO da arena, muros de
--   neve compacta, cercas altas de madeira e pinheiros
--   extras nas bordas, criando corredores e becos de fuga
--   sem fechar spawns, geradores nem armarios.
-- * FORA as plataformas flutuantes e a rampa: a
--   "Plataforma Alta" (que voava no ar) e a "Rampa" sem
--   sentido foram REMOVIDAS. A Plataforma Central virou
--   um palanque de pedra APOIADO no chao.
-- * SEGUNDA AREA ELEVADA de verdade: o TERRACO DA VILA,
--   um deck de madeira sobre PILARES apoiados no chao,
--   no fundo norte da arena, com DUAS ESCADAS de degraus
--   (oeste e leste, nada de rampa), guarda-corpo baixo e
--   area coberta embaixo para se esconder. O gerador 3
--   subiu para o terraco. Ajustes: spawn (0,-65) foi
--   para (0,-52), a arvore seca de (0,-94) foi para
--   (-58,-100) e o armario de (24,-100) foi para
--   (56,-100), para nada ficar embaixo do deck.
--   Desenho completo no PROJETO.md, secao 0.9.3.
-- O que mudou na 0.9.4 (feedback do teste do filho):
-- * TERCEIRA PESSOA EM TUDO: a trava de PRIMEIRA PESSOA
--   da partida (LockFirstPerson + zoom travado em 0,5,
--   que a 0.9 colocou) foi DESFEITA no cliente de
--   Poderes. Junior testou e achou a primeira pessoa
--   ruim de jogar. Agora lobby E partida usam a camera
--   padrao do Roblox (Classic, zoom liberado). ESPELHO
--   e ASSISTIR continuam com camera propria e devolvem
--   a terceira pessoa normal ao desligar; a vinheta de
--   tensao continua valendo igual.
-- * O MONSTRO NASCE NO TERRACO: o ponto de nascimento
--   dele agora e o MEIO do deck do Terraco da Vila
--   (MONSTER_SPAWN), em cima de um CIRCULO VULCANICO de
--   invocacao: chao escuro de pedra vulcanica rente ao
--   piso, anel de pedras e lava vermelha neon contida.
--   Tudo decorativo, sem colisao, sem atrapalhar andar.
--   Os inocentes continuam nascendo nos spawns normais
--   no chao, longe do terraco. Detalhes no PROJETO.md.
-- O que mudou na 0.9.5 (feedback do teste do filho):
-- * TELA DE ABERTURA DA PARTIDA: depois da roleta, a tela
--   de cada participante fica TODA PRETA por 2s com
--   "PEGA-PEGA EXTREMO", "COMECOU!" e o NOME do jogador
--   (cada um ve o seu). Todo mundo continua CONGELADO
--   durante a abertura: a perseguicao e a contagem so
--   valem quando a tela abre, para todos ao mesmo tempo.
-- * ARMA DO ASSASSINO: a MOTOSSERRA saiu (era grande
--   demais). A arma padrao agora e uma FOICE menor
--   (cabo + lamina curva), equilibrada na mao. O
--   Espantalho continua com a foice comprida dele.
--   (No caminho cogitou-se uma faca; o filho corrigiu:
--   e FOICE.) Golpe ATACAR/F e o brilho ficam iguais.
-- * MAPA MAIS CLARO: brilho e luz ambiente subiram e a
--   nevoa ficou menos densa (valores na secao CLIMA).
--   Continua noite de terror, mas da para enxergar
--   personagens e rotas sem forcar a vista.
-- * MARCA VERDE DO CAIDO reforcada no cliente de
--   Poderes: verde claro AlwaysOnTop, so na tela dos
--   inocentes, visivel de longe atraves das paredes.
-- O que mudou na 0.9.7 (feedback do teste do filho):
-- * CORRIMAO DAS ESCADAS DO TERRACO refeito: o filho
--   testou e achou facil cair das escadas, com o
--   corrimao TORTO e DO LADO CONTRARIO. Era verdade:
--   o angulo da barra estava com o sinal trocado (ela
--   inclinava ao contrario da subida), a barra ficava
--   FORA da largura dos degraus, flutuando ao lado da
--   escada, e o unico pe nem encostava nela. Agora o
--   trilho e RETO, montado por dois pontos sobre a
--   linha dos degraus (2,3 acima dela, do primeiro ao
--   ultimo degrau), com MOURÕES verticais apoiados nos
--   degraus dos DOIS lados de cada escada, e o topo
--   encosta no guarda-corpo do deck na mesma altura.
--   Detalhes na funcao buildStairs e no PROJETO.md.
-- O que mudou na 0.9.8 (foco do filho: EFEITOS + corrida):
-- * VELOCIDADE COM RAIOS AMARELOS: o rastro azul SAIU.
--   Quem esta com supervelocidade (poder Correr do
--   assassino, Disparada do Atleta e o premio de
--   velocidade do gerador, que antes nem tinha efeito)
--   solta RAIOS/FAISCAS AMARELOS com flashes curtos
--   em volta do corpo (funcao addLightningEffect).
-- * BOTAO DE CORRER unificado para os DOIS papeis
--   (cliente de Poderes): botao maior na tela, com
--   retorno visual ao segurar e texto de CANSADO;
--   Shift no PC continua valendo igual.
-- * ESTAMINA: assassino = 120, inocente = 100
--   (ferido continua com 60 = 60% da base do inocente).
--   As barras leem o maximo dos atributos, entao o
--   assassino ja comeca a partida com 120/120.
-- * ANDAR +5% PARA TODOS (decisao do filho): a
--   velocidade NORMAL de andar subiu 5% sobre a base
--   (inocente 16 -> 16,8; assassino 17,5 -> 18,375;
--   ferido 12 -> 12,6). Os bonus (estamina, poderes,
--   disparada, gerador) NAO mudaram de valor.
-- * ANIMACOES PROPRIAS DE LOCOMOCAO (cliente novo
--   Animacoes.client.luau): andar, correr e pular
--   procedurais por codigo, sem AnimationId externo,
--   no lobby e na partida, com o Animate padrao do
--   Roblox desligado no personagem do jogador. Corrida
--   inclinada para a frente, pulo de pernas encolhidas,
--   ferido mancando com braco quebrado (harmonizado
--   com o setLimp daqui) e corrida ESTILO NINJA para
--   quem esta de Ninja Neon. Detalhes no PROJETO.md.
-- * REVISAO GERAL DOS EFEITOS (leve, sem sistema novo):
--   faiscas no golpe da foice, estrelas da tontura um
--   pouco maiores e com contorno, explosaozinha de
--   faiscas verdes no RESGATE e na cura da BENCAO do
--   Anjo (dourada em quem ganhou tempo caido), fumaca
--   de verdade na FUMACA do Ninja (antes era so o
--   atributo, sem visual nenhum no servidor), faiscas
--   no DASH do Skatista e na INVESTIDA do Guardiao,
--   luz suave dentro da bolha do ESCUDO TATICO e
--   faiscas azuis quando o escudo BLOQUEIA um golpe.
--   Detalhes na secao 0.9.8 do PROJETO.md.
-- O que mudou na 0.9.9 (feedback do teste do filho):
-- * TENSAO SEM LUZ VERMELHA: a vinheta vermelha de
--   proximidade SAIU (cliente de Poderes). No lugar,
--   um PISCA-PISCA DE NATAL em volta da tela do
--   inocente: pisca devagar/fraco com o assassino
--   longe e rapido/forte com ele perto. Os sons de
--   tensao continuam como estavam (IDs vazios).
-- * NOME E BARRA DE VIDA FORA DA CABECA DE TODOS:
--   nenhum jogador mostra nome nem a barrinha de
--   vida padrao do Roblox (vermelha/laranja) sobre
--   a cabeca -- o assassino nao usa mais o nome
--   atraves da parede para achar inocentes. A UNICA
--   barra de vida do jogo e a da HUD. Quem aplica e
--   a funcao hideNameAndHealthBar, em todo personagem
--   que nasce (setupPlayer/CharacterAdded).
-- * ARMARIO MELHORADO: (a) quem entra fica DE FRENTE
--   para a porta, olhando reto (na 0.9.1 o alvo do
--   olhar ficava no chao e o personagem inclinava
--   de cara para baixo); (b) a porta ganhou uma
--   FRESTA com veneziana na altura dos olhos, para
--   espiar onde o assassino esta sem sair -- quem
--   esta fora continua sem ver quem esta dentro
--   (o escondido segue invisivel e sem nome);
--   (c) o ASSASSINO agora pode ABRIR armarios com
--   um prompt proprio ("Abrir", so ele ve): se tiver
--   alguem dentro, o escondido e EXPULSO para a
--   frente do armario e pode correr -- derrubar
--   continua sendo so com o ATACAR, sem captura
--   automatica na abertura. Detalhes no PROJETO.md.
-- O que mudou na 1.0.8 (teste real da familia em 2
-- celulares + pedidos do Theo):
-- * ARVORE DE NATAL DO LOBBY NO CENTRO da praca
--   (300, 6) e decoracao pesada so nela
--   (decorateLobbyTree: espiral de luzinhas, bolas
--   piscando, anel no chao e estrela maior com luz).
-- * LOBBY SEM CASAS (reversao do Theo): as casinhas
--   da vila do lobby sairam TODAS; as 4 LOJINHAS
--   ficam como estavam e ganharam um NPC ATENDENTE
--   ("CLT") atras do balcao, balancando de leve.
-- * PAISAGISMO: os pinheiros do sul estavam dentro
--   da parede das lojinhas MONSTROS/MIRROR e sairam;
--   as bengalas dos cantos sairam de dentro das
--   copas dos pinheiros do norte.
-- * NEVE do lobby DENSA, igual a da arena.
-- * MUSICA ligada: MusicaLobby e MusicaPartida com
--   IDs da biblioteca APM do Roblox (tabela em
--   Shared > Sons; volumes no Sons.client: lobby
--   0.8, partida 0.5).
-- * TIMER (auditoria): o status do loop agora fica
--   no atributo StatusAtual e quem entra recebe ele
--   direto em ~2s (setupPlayer), sem esperar o
--   proximo broadcast. Detalhes no PROJETO.md.
-- O que mudou na 1.2.3 (auditoria pos-jogo da familia:
-- caca aos bugs latentes, so correcoes COMPROVADAS;
-- nenhum preco, tempo, velocidade ou visual muda):
-- * FUMACA DO NINJA: fotografar as transparencias duas
--   vezes (possivel na AREA DE TESTE, onde o Especial
--   nao tem recarga no servidor) guardava Transparency
--   1 como "original" e o personagem ficava INVISIVEL
--   para sempre ao restaurar. Guarda de idempotencia
--   em setNinjaInvisibility, igual a do paintBody.
-- * ARMARIO: sair dele forcava Transparency 0 em TODAS
--   as pecas e apagava as transparencias de desenho
--   (HumanoidRootPart 1, tela do Retrovisor 0,15,
--   vidro da Mirror 0,25, bolha do Astronauta 0,45,
--   bolha do Escudo Tatico 0,55). Agora esconder tira
--   uma FOTO das transparencias no registro do armario
--   e sair restaura a foto.
-- * LOOP DE RODADAS: a limpeza de FIM de rodada nao
--   tinha o pcall por jogador que a do topo ganhou na
--   1.0.9 -- um erro no reset de um jogador matava o
--   while true e nenhuma partida nova comecava.
-- * SAIDA DO JOGO: PlayerRemoving nao limpava
--   ninjaHiddenParts, matrixEffectTokens e
--   speedEffectTokens (vazamento por jogador).
-- Detalhes e suspeitas nao mexidas no PROJETO.md 1.2.3.
-- O que mudou na 1.3.0 (pedidos do Junior de 07/12):
-- * BOTOES ATACAR x PODER separados de verdade: ATACAR
--   e so o golpe basico da arma (recarga de 1,2s, nunca
--   dispara poder); PODER e um botao NOVO e destacado
--   que dispara o poder especial do personagem. No
--   assassino, o PODER solta VISAO + CORRER juntos (e o
--   GLITCH junto no Hacker X1); no sobrevivente, o
--   PODER e o especial da skin. TODOS os poderes com
--   recarga UNICA de 15s (especiais de sobrevivente
--   eram 20s/30s; glitch era 25s). Na area de teste os
--   botoes individuais continuam, para testar um por um.
-- * GERADORES: fora o texto grandao flutuante
--   ("GERADOR"/"GERADOR LIGADO!"); fica a barrinha de
--   progresso, a luzinha de estado e o conserto igual.
-- * XR7 (auditoria): a bola do drible nunca era criada
--   em avatar R6 (o codigo procurava "RightFoot"/
--   "RightLeg"; no R6 a perna e "Right Leg"). Fallbacks
--   de nome R6 na bola, no meiao, na chuteira e na
--   calca de todas as skins. A Disparada em si (impulso
--   + raios) foi auditada elo por elo e esta integra.
-- * BOLA DE NEVE: a correcao e no CLIENTE (Lobby): o
--   toque no mundo entregava posicao de MUNDO e o
--   arremesso a tratava como coordenada de TELA -- no
--   celular a bola voava para o lugar errado e nunca
--   acertava o amiguinho. Detalhes no PROJETO.md 1.3.0.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local DataStoreService = game:GetService("DataStoreService")
local MarketplaceService = game:GetService("MarketplaceService")

-- ==========================================
-- CONFIGURACOES DO JOGO (mexa aqui para equilibrar)
-- ==========================================
local INTERMISSION = 30 -- segundos de espera no lobby (0.9.1: era 15; 30 da tempo de equipar skins/mochilas e mexer na LOJA)
local ROUND_TIME = 180 -- segundos de partida

-- ROLETA DO ASSASSINO (0.9.2): tempo da roda girando e
-- tempo do anuncio com a faca cravada. A contagem da
-- partida (ROUND_TIME) so comeca depois dos dois.
local ROULETTE_SPIN_TIME = 5 -- segundos girando e desacelerando
local ROULETTE_REVEAL_TIME = 2.6 -- segundos da faca + anuncio do nome
-- TELA DE ABERTURA (0.9.5): depois da roleta, a tela de
-- cada participante fica preta com o nome do jogo e o
-- nome dele por este tempo. Todos continuam congelados:
-- a perseguicao so comeca quando a tela abre.
local OPENING_TIME = 2 -- segundos da tela preta de abertura
local MIN_PLAYERS = 2 -- minimo para comecar (a partida ideal e com 8)

local DOWN_TIME = 15 -- segundos que a vitima caida aguenta esperando resgate (0.9: era 10)
local RESCUE_TIME = 3 -- segundos segurando para resgatar
local RESCUE_DISTANCE = 12 -- distancia maxima para resgatar

-- VELOCIDADE NORMAL (de andar) de TODOS: +5% na 0.9.8
-- (decisao do filho de Junior). Fator 1,05 sobre cada
-- base antiga: inocente 16 -> 16,8; assassino 17,5 ->
-- 18,375; ferido 12 -> 12,6. Os BONUS nao mudaram:
-- correr com estamina (22/23/15), poder de velocidade
-- (26), premio do gerador (22), Disparada (30), rasteira
-- e dashes continuam com os valores de sempre, aplicados
-- por cima desta base nova onde o codigo ja fazia isso.
local SPEED_NORMAL = 16.8 -- inocente andando (era 16)
local SPEED_MONSTER = 18.375 -- assassino andando (era 17,5)
local SPEED_INJURED = 12.6 -- ferido andando, mancando (era 12)
-- VELOCIDADES DA PARTIDA (1.0.4, audio da familia): o
-- jogo andava devagar demais na partida. As bases
-- SOBEM, mas SO durante a partida (quem esta no lobby,
-- eliminado ou assistindo continua nas velocidades de
-- cima -- o lobby nao muda). Quem aplica e o
-- applySpeed, que so usa estas constantes para quem e
-- participante da rodada em andamento. O monstro
-- continua um pouco mais rapido que o inocente
-- (20 contra 18,5), como a familia pediu.
local SPEED_MATCH_VICTIM = 18.5 -- inocente NA PARTIDA (era 16,8 fora dela)
local SPEED_MATCH_MONSTER = 20 -- assassino NA PARTIDA (era 18,375 fora dela)
local SPEED_MATCH_INJURED = 13.5 -- ferido NA PARTIDA (era 12,6 fora dela)

-- Poderes: recarga de 15s para todo mundo (pedido do filho).
local POWER_COOLDOWN = 15

-- ATAQUE GLITCH DO HACKER X1 (1.0): poder EXTRA so de
-- quem esta de Hacker X1 (alem de Visao e Correr, que
-- ele mantem). Numa area em volta dele, a tela dos
-- sobreviventes proximos e tomada por uma MENSAGEM DE
-- ERRO falsa/glitch por alguns segundos, atrapalhando
-- a visao (o efeito e so no cliente de cada vitima).
local GLITCH_COOLDOWN = 15 -- 1.3.0: recarga UNICA de 15s para TODO poder
local GLITCH_RADIUS = 18 -- studs em volta do assassino
local GLITCH_DURATION = 3.5 -- segundos de tela de erro
local VISION_TIME = 5 -- segundos vendo atraves das paredes
local MONSTER_BOOST_TIME = 4 -- segundos correndo mais rapido
local MONSTER_BOOST_SPEED = 28 -- velocidade durante o poder (1.0.4: proporcional a nova base do monstro na partida, 26 x 20/18,375)
local HIGH_JUMP_SPEED = 80 -- impulso para cima (pulo normal e ~50)
local TACKLE_SPEED = 55 -- velocidade do deslize da rasteira da vitima
local TACKLE_SPEED_INJURED = 42 -- ferido desliza um pouco menos
local TACKLE_TIME = 0.35 -- segundos deslizando
local TACKLE_HIT_DISTANCE = 7 -- distancia para acertar o assassino (1.0.11: era 5,5; familia achou a rasteira/investida dificil de acertar)
local TACKLE_DAMAGE = 50 -- dano de cada rasteira que acerta
local STUN_TIME = 2.5 -- segundos que o assassino fica tonto

-- ATAQUE DO ASSASSINO (0.9): nao e mais encostar, e apertar
-- o botao ATACAR. O golpe so vale com a vitima PERTO e na
-- FRENTE do assassino (cone), durante o balanco da arma.
local ATTACK_COOLDOWN = 1.2 -- segundos entre um golpe e outro
local ATTACK_RANGE = 8 -- alcance do golpe (1.0.11: era 6,5; familia relatou que o golpe "nao acertava muito")
local ATTACK_CONE_DOT = -0.17 -- 1 = so na frente exata; -0,17 = cone bem aberto (~100 graus; era 0,25, ~75 graus)
local ATTACK_SPAWN_PROTECT = 2.5 -- protecao do fugitivo ao nascer na arena
-- Som do balanco da arma (0.9.1): o projeto ainda nao tem
-- audio proprio, entao o ID fica VAZIO de proposito (mesma
-- regra da CONFIG_SONS do cliente: ID inventado pode tocar
-- coisa errada). Para ligar: pegue um som gratis de
-- "scythe swing"/"whoosh" no Marketplace de Criadores e
-- cole o numero aqui, ex. "rbxassetid://123456789".
local ATTACK_SOUND_ID = ""
local RESCUE_GRACE = 1.5 -- protecao curtinha de quem acabou de ser resgatado

-- ANTI-CAMPER (0.9): bolha em volta do caido que empurra
-- o assassino para fora. Tamanho medio: protege o resgate
-- sem virar uma fortaleza. Inocente entra e sai normal.
local SHIELD_RADIUS = 7 -- raio da bolha do caido
local SHIELD_PUSH_SPEED = 30 -- forca do empurrao no assassino

-- Vida de verdade da rodada. O servidor guarda os pontos e
-- espelha na barra da tela; assim a vida do Roblox nao mata
-- ninguem fora das regras (caido, resgate, eliminacao).
local HEALTH_MONSTER = 900
local HEALTH_VICTIM = 100

-- Estamina: segurar Shift (ou o botao CORRER da tela)
-- corre gastando energia.
-- Maximos por papel (0.9.8, pedido do filho): o
-- ASSASSINO aguenta mais (120) que o INOCENTE (100).
local STAMINA_MAX = 100 -- inocente
local STAMINA_MAX_MONSTER = 120 -- assassino
-- FERIDO: 60 = 60% da base do inocente (a regra sempre
-- foi proporcional a base dele; o assassino nao tem
-- estado ferido, entao nao precisa de versao dele).
local STAMINA_MAX_INJURED = 60 -- ferido cansa mais rapido
local STAMINA_DRAIN = 25 -- por segundo correndo (uns 4s de corrida)
local STAMINA_REGEN = 20 -- por segundo recuperando
local STAMINA_REGEN_DELAY = 0.8 -- pausa antes de comecar a voltar
-- 1.0.4: a corrida de estamina so existe NA partida
-- (o applySpeed exige rodada ativa + participante), e
-- subiu PROPORCIONAL as novas bases: vitima 22 x
-- 18,5/16,8 ~ 24; monstro 23 x 20/18,375 ~ 25; ferido
-- 15 x 13,5/12,6 ~ 16.
local SPEED_SPRINT_VICTIM = 24
local SPEED_SPRINT_MONSTER = 25
local SPEED_SPRINT_INJURED = 16

-- Geradores: objetivo bonus do inocente (nao muda a vitoria).
local GENERATOR_REPAIR_TIME = 6 -- segundos segurando para consertar
-- MINIGAME DO GERADOR (1.0): segurar o prompt ABRE o
-- quebra-cabeca de fios na tela do jogador (cliente de
-- Poderes). Completar o quebra-cabeca = gerador
-- consertado, com as recompensas de sempre. O tempo de
-- segurar o prompt virou so o "plugar" (0,5s); o que o
-- servidor exige e um TEMPO MINIMO plausivel entre
-- abrir o minigame e concluir, para ninguem "consertar"
-- por evento falso instantaneo.
local GENERATOR_MIN_TIME = 2.5 -- segundos minimos no minigame
local GENERATOR_DISTANCE = 12 -- distancia maxima para valer
local GENERATOR_COINS = 50 -- moedas para quem conserta
local GENERATOR_BOOST_TIME = 4 -- segundos de velocidade de premio
local GENERATOR_BOOST_SPEED = 24 -- 1.0.4: proporcional a nova base da vitima na partida (era 22)

local COINS_SURVIVOR = 100 -- fugitivo vivo no fim do tempo
local COINS_MONSTER_WIN = 150 -- monstro que elimina todo mundo
local COINS_RESCUE = 25 -- bonus para quem resgata um companheiro

-- ==========================================
-- TESTE DA MIRROR BACKPACK (item lendario/premium)
-- A mochila fica BLOQUEADA para todo mundo, menos para
-- quem estiver nesta lista de testadores. Para o Junior
-- testar com a conta dele, e so colocar o UserId dele
-- aqui dentro das chaves, ex.: { 123456789 }.
-- UserId NAO e o nome de exibicao: e o numero da conta,
-- que aparece no endereco (URL) do perfil no Roblox.
-- ==========================================
local TESTER_USER_IDS = {}

-- Catalogo com preco em moedas: SO entra aqui quem ja tem
-- visual pronto no jogo. O resto do LOJA e
-- "em breve" ou premium, e o servidor nao cobra nada.
local COIN_SHOP = {
	VampiraDaLua = 2500, -- moedas (ver CATALOGO.md)
	PalhacoDaNeblina = 4000, -- moedas: monstro de moedinhas (0.9)
	SkatistaNeon = 1200, -- moedas: sobrevivente (0.9)
	Anjo = 2000, -- moedas: Anjo Guerreiro Medieval (0.9)
	Pirata = 3000, -- moedas: sobrevivente (0.9)
	MochilaRetrovisor = 5000, -- moedas: mochila com telinha (0.8; venda fechada na Temporada 1, so testador)
}

-- Desbloqueio GRATIS por progresso (0.9), salvo na conta:
-- * Atleta XR7: jogar este total de rodadas (para sempre).
-- * Militar Extremo: salvar este total de companheiros.
local ATLETA_ROUNDS_NEEDED = 3
local MILITAR_RESCUES_NEEDED = 1

-- ==========================================
-- EVENTO DE NATAL: LOGIN DIARIO (0.8)
-- Entrar no jogo em um NOVO DIA conta 1 dia de login
-- no evento e paga as moedas daquele dia. Quem juntar
-- EVENTO_DIAS_META dias de login (nao precisa ser um
-- atras do outro) E jogar EVENTO_PARTIDAS_META partidas
-- durante o evento (0.9.2: requisito duplo, contador
-- salvo) ganha a MOCHILA CAMERA de graca.
-- * Datas do evento: edite EVENTO_INICIO/EVENTO_FIM
--   para testar em outra epoca ou repetir no ano que vem.
-- * Dia do evento no FUSO DE BRASILIA (UTC-3 fixo):
--   a virada do dia do evento e as 21h UTC (meia-noite
--   em Brasilia). As missoes diarias continuam em UTC.
-- * No Studio (teste), o evento conta SEMPRE, mesmo
--   fora das datas, para dar para testar o ano inteiro.
-- ==========================================
local EVENTO_INICIO = "2026-12-08" -- primeiro dia do evento (lancamento)
local EVENTO_FIM = "2026-12-25" -- ultimo dia do evento (Natal)
local EVENTO_DIAS_META = 12 -- dias de login para ganhar a mochila gratis
local EVENTO_PARTIDAS_META = 3 -- partidas no evento p/ ganhar a mochila (0.9.2: requisito duplo)
local EVENTO_MOEDAS_DIA_1 = 50 -- moedas do primeiro dia de login
local EVENTO_MOEDAS_POR_DIA = 10 -- moedas a mais a cada novo dia
local EVENTO_MOEDAS_TETO = 150 -- maximo de moedas por dia de login

-- Dia de hoje no evento (Brasilia, UTC-3): tira 3 horas
-- do relogio UTC e le a data como se fosse UTC.
local function eventDayKey()
	return os.date("!%Y-%m-%d", os.time() - 3 * 3600)
end

-- O evento esta valendo agora? No Studio, sempre (teste).
local function eventActive()
	if RunService:IsStudio() then return true end
	local today = eventDayKey()
	return today >= EVENTO_INICIO and today <= EVENTO_FIM
end

-- Moedas que o dia de login numero "days" paga.
local function eventDayReward(days)
	return math.min(
		EVENTO_MOEDAS_DIA_1 + (days - 1) * EVENTO_MOEDAS_POR_DIA,
		EVENTO_MOEDAS_TETO)
end

-- Espantalho da Colheita: skin GRATIS desbloqueada ao
-- completar este total de missoes (partida ou diarias).
-- O contador total fica salvo na DataStore do jogador.
local ESPANTALHO_MISSIONS_NEEDED = 5

local GREEN = Color3.fromRGB(38, 74, 48)
local BLUE = Color3.fromRGB(38, 54, 78)
local YELLOW = Color3.fromRGB(146, 112, 44)
local RED = Color3.fromRGB(128, 34, 40)
local PURPLE = Color3.fromRGB(72, 48, 96)
local DARK = Color3.fromRGB(35, 35, 45) -- cor escura do corpo do monstro
local ORANGE = Color3.fromRGB(255, 140, 40) -- destaque do ferido

-- ==========================================
-- EVENTO DOS PODERES
-- O cliente (botoes/teclas) avisa o servidor, e o SERVIDOR decide
-- se o poder pode ser usado. Assim ninguem trapaceia pelo cliente.
-- ==========================================
local powerEvent = ReplicatedStorage:FindFirstChild("PoderesEvento")
if not powerEvent then
	powerEvent = Instance.new("RemoteEvent")
	powerEvent.Name = "PoderesEvento"
	powerEvent.Parent = ReplicatedStorage
end

-- Evento das missoes: servidor manda a lista e os avisos de "+moedas".
local missionsEvent = ReplicatedStorage:FindFirstChild("MissoesEvento")
if not missionsEvent then
	missionsEvent = Instance.new("RemoteEvent")
	missionsEvent.Name = "MissoesEvento"
	missionsEvent.Parent = ReplicatedStorage
end

-- Evento da ROLETA DO ASSASSINO (0.9.2): o SERVIDOR manda
-- para cada participante a lista de nomes (na ordem da
-- roleta), o INDICE do sorteado e o tempo de giro. O
-- cliente (Roleta.client.luau) so ANIMA a roda ate parar
-- no indice recebido: quem decide o assassino e o
-- servidor, nunca o cliente.
local rouletteEvent = ReplicatedStorage:FindFirstChild("RoletaEvento")
if not rouletteEvent then
	rouletteEvent = Instance.new("RemoteEvent")
	rouletteEvent.Name = "RoletaEvento"
	rouletteEvent.Parent = ReplicatedStorage
end

-- Evento da TELA DE ABERTURA (0.9.5): depois da roleta,
-- o servidor avisa cada participante para mostrar a tela
-- preta "PEGA-PEGA EXTREMO / COMECOU!" com o nome dele
-- (o cliente usa o nome do proprio jogador). O servidor
-- manda so o TEMPO da tela; todos seguem congelados ate
-- ela acabar, entao ninguem sai na frente.
local aberturaEvent = ReplicatedStorage:FindFirstChild("AberturaEvento")
if not aberturaEvent then
	aberturaEvent = Instance.new("RemoteEvent")
	aberturaEvent.Name = "AberturaEvento"
	aberturaEvent.Parent = ReplicatedStorage
end

-- Evento de SOM (1.0): o servidor AVISA os clientes
-- para tocar um efeito ("GolpeFoice", "Queda",
-- "Resgate", "CompraOk", "Vitoria"...). Quem decide o
-- ID e o volume e o cliente (Sons.client.luau), a
-- partir da tabela unica CONFIG_SONS (Shared > Sons).
-- Sem ID configurado, nada toca e nada quebra.
local somEvent = ReplicatedStorage:FindFirstChild("SomEvento")
if not somEvent then
	somEvent = Instance.new("RemoteEvent")
	somEvent.Name = "SomEvento"
	somEvent.Parent = ReplicatedStorage
end

-- Evento da ROLETA DE PREMIOS do lobby (giro gratis
-- de 1 em 1 hora). 1.0.10: a criacao morava no fim do
-- arquivo (junto do handler, linha ~8575 da 1.0.9);
-- como o script morria nos armarios ANTES de chegar
-- la, o evento nunca nascia e o cliente da roleta
-- ficava esperando para sempre ("Infinite yield" no
-- console). Agora ele nasce AQUI, junto dos outros
-- eventos; o handler continua onde estava.
local prizeEvent = ReplicatedStorage:FindFirstChild("RoletaPremiosEvento")
if not prizeEvent then
	prizeEvent = Instance.new("RemoteEvent")
	prizeEvent.Name = "RoletaPremiosEvento"
	prizeEvent.Parent = ReplicatedStorage
end

-- 1.0.10: checkpoints de inicializacao. Se o script
-- parar de novo em algum ponto, o console do Studio
-- (Fn+F9 -> Server) mostra o ULTIMO checkpoint que
-- passou -- e o erro logo depois dele.
warn("PEGA-PEGA CHECKPOINT: eventos criados")

-- Manda UM jogador tocar um som no cliente dele.
local function emitSound(player, nome)
	if player and player.Parent == Players then
		somEvent:FireClient(player, nome)
	end
end

-- Manda TODOS os jogadores tocarem um som.
local function emitSoundAll(nome)
	somEvent:FireAllClients(nome)
end

local MISSION_DEFS = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Missoes"))

-- ==========================================
-- CLIMA NATAL DE TERROR (noite fria + neblina)
-- ==========================================
-- CLARIDADE (0.9.5): o filho achou o jogo ESCURO demais
-- no teste. Subimos o brilho e a luz ambiente e abrimos
-- a nevoa, SEM perder a noite de terror: continua
-- meia-noite, so que personagens e rotas aparecem bem.
-- Valores antigos (0.9.4): Brightness 1.4, Ambient
-- (42,48,78), OutdoorAmbient (55,55,95), FogColor
-- (30,36,58), Fog 60-220, Atmosphere Density 0.35.
-- CLARIDADE 2 (1.0.4, audio da familia no PRIMEIRO
-- TESTE REAL): mesmo com o ajuste da 0.9.5, no celular
-- a cena continuava um BREU. A familia pediu
-- entardecer/noite CLARA: o relogio saiu da meia-noite
-- para o fim de tarde de inverno (17.9h, ceu ainda
-- azul-arroxeado com luz morna baixa), brilho e luz
-- ambiente subiram de novo, a nevoa ficou mais leve e
-- mais longe, e o mapa ganhou MAIS POSTES ACESOS (ver
-- as chamadas de lampPost na arena e no lobby). O
-- clima de terror fica pelas cores frias, pelas
-- decoracoes e pelos personagens -- nao pela escuridao.
Lighting.ClockTime = 17.9 -- entardecer de inverno
Lighting.Brightness = 2.6
-- 1.0.5 (teste real da familia): a ARENA continuava
-- escura no aparelho, mesmo depois da CLARIDADE 2.
-- A luz ambiente subiu mais um degrau (o ceu do
-- entardecer clareia o chao de neve em vez de so
-- pintar de azul) e a arena ganhou postes no meio
-- do campo + a arvore de Natal dela (ver ARENA).
Lighting.Ambient = Color3.fromRGB(118, 118, 148)
Lighting.OutdoorAmbient = Color3.fromRGB(142, 138, 170)
Lighting.FogColor = Color3.fromRGB(70, 74, 104)
Lighting.FogStart = 120
Lighting.FogEnd = 380

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
if not atmosphere then
	atmosphere = Instance.new("Atmosphere")
	atmosphere.Parent = Lighting
end
atmosphere.Density = 0.18
atmosphere.Color = Color3.fromRGB(126, 122, 168)
atmosphere.Decay = Color3.fromRGB(52, 50, 84)

-- ==========================================
-- MAPA (lobby e arena refeitos na 0.6: Natal de terror)
-- ==========================================

-- LIMPAR MAPA ANTIGO
local oldMap = Workspace:FindFirstChild("PegaPegaExtremo")
if oldMap then oldMap:Destroy() end

local oldBase = Workspace:FindFirstChild("Baseplate")
if oldBase then oldBase:Destroy() end

local oldSpawn = Workspace:FindFirstChild("SpawnLocation")
if oldSpawn then oldSpawn:Destroy() end

-- VARREDURA ANTI-BISCOITO (1.0.5, item 4): a familia
-- AINDA viu um boneco de biscoito no teste, mas o
-- codigo atual nao constroi NENHUM (a funcao saiu na
-- 1.0.4). O que sobra so pode ser resto de versao
-- antiga GRAVADO no arquivo do lugar (quem ja rodou
-- o jogo no Studio com versoes velhas e salvou, o
-- mapa antigo ficou cozinhado no .rbxl, fora da pasta
-- que a limpeza acima apaga). Entao, antes de montar
-- o mapa novo, varremos o Workspace inteiro: qualquer
-- peca/modelo com "biscoito" ou "ginger" no nome e
-- destruido (sobe ate o filho direto do Workspace e
-- apaga ele inteiro). Personagens de jogadores nao
-- tem esses nomes; o mapa novo ainda nem existe aqui.
for _, inst in ipairs(Workspace:GetDescendants()) do
	local nomeBaixo = string.lower(inst.Name)
	if string.find(nomeBaixo, "biscoito", 1, true)
		or string.find(nomeBaixo, "ginger", 1, true) then
		local alvo = inst
		while alvo.Parent and alvo.Parent ~= Workspace do
			alvo = alvo.Parent
		end
		if alvo.Parent == Workspace then
			alvo:Destroy()
		end
	end
end

local map = Instance.new("Folder")
map.Name = "PegaPegaExtremo"
map.Parent = Workspace

-- CORRECAO 1.0.6: o script passou do limite de 200
-- variaveis locais do Luau ("Out of local registers").
-- A construcao do mapa (lobby + arena) roda UMA vez e
-- as variaveis dela agora vivem dentro deste bloco
-- do/end: nascem, constroem tudo e morrem, liberando
-- espaco para o resto do jogo. Quatro nomes precisam
-- continuar vivos depois (part, SNOW, MONSTER_SPAWN,
-- GOLD_DULL), por isso sao declarados FORA do bloco.
-- 1.0.10: o GOLD_DULL ficou de fora desta lista na
-- 1.0.6 e era usado pelos armarios (buildLocker, fora
-- do bloco): virava nil, o part() quebrava com "Unable
-- to assign property Color. Color3 expected, got nil"
-- e o script MORRIA na construcao do primeiro armario
-- (erro real do console do Studio, 06/12/2026).
local part
local SNOW
local MONSTER_SPAWN
local GOLD_DULL
do
-- CRIAR PECAS
-- 1.0.10 (blindagem): cor nil NUNCA mais derruba o
-- script. O part() e o ajudante mais chamado do jogo;
-- se alguma cor vier nil (variavel fora de escopo,
-- tabela furada), ele usa branco, avisa UMA vez e
-- segue construindo -- em vez de matar o servidor
-- inteiro como aconteceu na 1.0.9 (armarios).
local partColorWarned = false
part = function(name, size, pos, color, material, shape)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Position = pos
	p.Anchored = true
	if color == nil then
		if not partColorWarned then
			partColorWarned = true
			warn("PegaPega: part() recebeu cor nil em \""
				.. tostring(name) .. "\"; usando branco.")
		end
		color = Color3.fromRGB(255, 255, 255)
	end
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if shape then p.Shape = shape end
	p.Parent = map
	return p
end

-- PLACA / LETREIRO: tabua escura de terror, letra forte cor
-- de osso e uma linha vermelha contida em cima. Legivel de
-- longe, sem cor berrante e sem cara generica.
local function sign(message, pos, color, size, yaw)
	local p = part("Placa", size or Vector3.new(28, 10, 2), pos, color,
		Enum.Material.WoodPlanks)
	if yaw then
		p.CFrame = CFrame.new(pos) * CFrame.Angles(0, math.rad(yaw), 0)
	end

	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.CanvasSize = Vector2.new(800, 300)
	gui.Parent = p

	local line = Instance.new("Frame")
	line.Size = UDim2.new(0.92, 0, 0, 7)
	line.Position = UDim2.new(0.04, 0, 0.08, 0)
	line.BackgroundColor3 = Color3.fromRGB(150, 44, 52)
	line.BorderSizePixel = 0
	line.Parent = gui

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.94, 0, 0.78, 0)
	label.Position = UDim2.new(0.03, 0, 0.16, 0)
	label.BackgroundTransparency = 1
	label.Text = message
	label.TextColor3 = Color3.fromRGB(238, 232, 222)
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.TextStrokeTransparency = 0.25
	label.Font = Enum.Font.Creepster
	label.TextScaled = true
	label.Parent = gui
	return label
end

-- ==========================================
-- MAPA 0.6: NATAL DE TERROR
-- Lobby = praca/vila natalina sombria. Arena = o mesmo clima,
-- com neve, presentes e luzes falhando, sem mudar as rotas
-- de fuga, os spawns nem os geradores da 0.5.
-- Tudo feito de pecas por codigo, sem baixar nada de fora.
-- Performance: poucas luzes de verdade (PointLight); o resto
-- e Neon fraquinho. Neve caindo com 2 emissores de particula.
-- ==========================================

local WOOD_DARK = Color3.fromRGB(52, 38, 30)
local WOOD_OLD = Color3.fromRGB(74, 56, 42)
local STONE_DARK = Color3.fromRGB(46, 48, 58)
SNOW = Color3.fromRGB(214, 224, 238)
local SNOW_SHADOW = Color3.fromRGB(168, 182, 205)
local PINE = Color3.fromRGB(24, 52, 36)
local PINE_DARK = Color3.fromRGB(16, 38, 27)
local BLOOD_RED = Color3.fromRGB(122, 32, 40)
local BONE = Color3.fromRGB(238, 232, 222)
GOLD_DULL = Color3.fromRGB(168, 132, 62) -- 1.0.10: sem "local" -- declarado FORA do bloco (ver nota na abertura do bloco)

-- Luzinhas de Natal que piscam com falha. A lista guarda a
-- pecinha e a cor acesa; um loop troca entre acesa e apagada.
local flickerLights = {}

local function bulb(pos, color, flickers)
	local b = part("Luzinha", Vector3.new(0.85, 0.85, 0.85), pos, color,
		Enum.Material.Neon, Enum.PartType.Ball)
	b.CanCollide = false
	b.CanTouch = false
	if flickers then
		table.insert(flickerLights, { Part = b, Color = color })
	end
	return b
end

local BULB_COLORS = {
	Color3.fromRGB(255, 92, 84),
	Color3.fromRGB(255, 196, 96),
	Color3.fromRGB(110, 220, 170),
	Color3.fromRGB(120, 180, 255),
}

-- Fileira de luzinhas entre dois pontos, com barriga no meio
-- (fio caido, clima de vila abandonada).
local function stringLights(from, to, count, sag)
	for i = 0, count do
		local t = i / count
		local pos = from:Lerp(to, t)
		pos = pos - Vector3.new(0, math.sin(t * math.pi) * (sag or 1.6), 0)
		bulb(pos, BULB_COLORS[(i % #BULB_COLORS) + 1], i % 3 == 0)
	end
end

-- ==========================================
-- DOCES DE NATAL DECORATIVOS (0.9.1, pedido de Junior)
-- Bengalas de doce (candy cane) gigantes e medias
-- enfeitando a vila e a arena. (Os bonecos de biscoito
-- de gengibre que nasciam aqui SAIRAM na 1.0.4, a
-- pedido da familia; a varredura da 1.0.5 apaga os
-- restos gravados em arquivos de lugar antigos.)
-- SO decoracao: TODAS as pecas nascem com CanCollide e
-- CanTouch desligados (ninguem trava, ninguem sobe e
-- nada captura ninguem) e ficam nas bordas e cantos,
-- FORA dos caminhos em cruz e das rotas principais de
-- fuga. O clima continua de terror natalino: vermelho
-- gasto, branco osso, neve no pe e uma luzinha falhando
-- pendurada em cada bengala.
-- ==========================================
local CANDY_RED = Color3.fromRGB(168, 44, 52) -- vermelho gasto
local CANDY_WHITE = Color3.fromRGB(230, 224, 214) -- branco osso
-- 1.0.5: as constantes GINGER_BROWN e ICING_WHITE
-- sairam junto: eram das pecas dos bonecos de
-- biscoito (removidos na 1.0.4) e nao tinham mais
-- nenhum uso no codigo.

local function candyCane(x, z, height, yaw)
	local radius = math.max(0.5, height * 0.07)
	local segmentHeight = 1.1
	local segments = math.max(3, math.floor(height / segmentHeight))
	local cf = CFrame.new(x, 0, z) * CFrame.Angles(0, math.rad(yaw or 0), 0)

	-- Poste: cilindros empilhados com listras alternadas.
	-- (No cilindro do Roblox a altura e o eixo X; girar
	-- 90 graus no Z deixa ele em pe.)
	for i = 0, segments - 1 do
		local color = (i % 2 == 0) and CANDY_WHITE or CANDY_RED
		local piece = part("BengalaDoce",
			Vector3.new(segmentHeight + 0.06, radius * 2, radius * 2),
			Vector3.new(x, segmentHeight * (i + 0.5), z), color,
			Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
		piece.CFrame = cf * CFrame.new(0, segmentHeight * (i + 0.5), 0)
			* CFrame.Angles(0, 0, math.rad(90))
		piece.CanCollide = false
		piece.CanTouch = false
	end

	-- Gancho da ponta: bolinhas seguindo um arco para a
	-- frente (-Z local), como bengala de verdade.
	local topY = segments * segmentHeight
	local hookRadius = radius * 2.4
	for i = 1, 5 do
		local angle = (i / 5) * math.pi * 0.95
		local color = ((i + segments) % 2 == 0) and CANDY_WHITE or CANDY_RED
		local ball = part("BengalaGancho",
			Vector3.new(radius * 2, radius * 2, radius * 2),
			Vector3.new(x, topY, z), color,
			Enum.Material.SmoothPlastic, Enum.PartType.Ball)
		ball.CFrame = cf * CFrame.new(0,
			topY + math.sin(angle) * hookRadius,
			-(1 - math.cos(angle)) * hookRadius)
		ball.CanCollide = false
		ball.CanTouch = false
	end

	-- Neve no pe e uma luzinha falhando no gancho.
	local base = part("NeveBengala",
		Vector3.new(radius * 4.6, 0.6, radius * 4.6),
		Vector3.new(x, 0.3, z), SNOW, Enum.Material.Snow,
		Enum.PartType.Ball)
	base.CanCollide = false
	base.CanTouch = false
	bulb((cf * CFrame.new(0, topY + hookRadius * 0.5,
		-hookRadius * 1.9)).Position,
		Color3.fromRGB(255, 92, 84), true)
end


-- Caixa de presente estranha: caixa escura + fita cruzada.
local function giftBox(x, z, size, color, yaw)
	local y = size / 2
	local box = part("Presente", Vector3.new(size, size, size),
		Vector3.new(x, y, z), color, Enum.Material.WoodPlanks)
	box.CFrame = CFrame.new(x, y, z) * CFrame.Angles(0, math.rad(yaw or 0), 0)
	local ribbon = part("FitaPresente", Vector3.new(size + 0.15, size + 0.15, size * 0.24),
		Vector3.new(x, y, z), GOLD_DULL, Enum.Material.SmoothPlastic)
	ribbon.CFrame = box.CFrame
	ribbon.CanCollide = false
	local ribbon2 = part("FitaPresente", Vector3.new(size * 0.24, size + 0.15, size + 0.15),
		Vector3.new(x, y, z), GOLD_DULL, Enum.Material.SmoothPlastic)
	ribbon2.CFrame = box.CFrame
	ribbon2.CanCollide = false
	-- 1.0.4 (audio da familia): NADA de neve em cima dos
	-- presentes. A tampa de neve da 0.6 escondia o laco
	-- e deixava o presente com cara de caixa branca; ela
	-- SAIU. Quem coroa o presente agora e o LACO, bem
	-- visivel, sentado direto no topo da caixa (duas
	-- folhinhas cruzadas + um nozinho no meio).
	for _, ang in ipairs({ 35, -35 }) do
		local bow = part("LacoPresente",
			Vector3.new(size * 0.42, 0.3, size * 0.2),
			Vector3.new(x, size + 0.22, z), GOLD_DULL,
			Enum.Material.SmoothPlastic)
		bow.CFrame = CFrame.new(x, size + 0.22, z)
			* CFrame.Angles(0, math.rad((yaw or 0) + ang), 0)
		bow.CanCollide = false
	end
	local knot = part("LacoNo", Vector3.new(size * 0.18, 0.34, size * 0.18),
		Vector3.new(x, size + 0.24, z), GOLD_DULL,
		Enum.Material.SmoothPlastic)
	knot.CFrame = CFrame.new(x, size + 0.24, z)
		* CFrame.Angles(0, math.rad(yaw or 0), 0)
	knot.CanCollide = false
	return box
end

-- Pinheiro de Natal sombrio.
-- 1.0 (QUALIDADE GRAFICA): ate a 0.9.9 cada camada era
-- uma BOLA verde empilhada -- a "bola verde com
-- bolinhas" criticada em casa. Agora e uma ARVORE:
-- tronco visivel + 4 CAMADAS DE GALHOS em discos
-- achatados que vao estreitando (a silhueta classica
-- do pinheiro), um disco de neve menor sobre cada
-- camada e pontinhas de galho saindo das bordas das
-- duas camadas de baixo. Custo: ~13 pecas por pinheiro
-- (antes ~9); o aumento e pequeno e nao cria nenhuma
-- luz nova (desempenho no celular preservado).
local function pineTree(x, z, scale, ornaments)
	scale = scale or 1
	part("TroncoPinheiro", Vector3.new(2.2 * scale, 7 * scale, 2.2 * scale),
		Vector3.new(x, 3.5 * scale, z), WOOD_DARK, Enum.Material.Wood)
	-- { diametro, altura do centro, espessura }
	local layers = {
		{ 16, 6.5, 2.6 }, { 13, 10, 2.3 },
		{ 9.5, 13.5, 2.0 }, { 6, 17, 1.7 },
	}
	for i, layer in ipairs(layers) do
		local d = layer[1] * scale
		local y = layer[2] * scale
		local th = layer[3] * scale
		local disc = part("CopaPinheiro", Vector3.new(th, d, d),
			Vector3.new(x, y, z), i % 2 == 0 and PINE or PINE_DARK,
			Enum.Material.Grass, Enum.PartType.Cylinder)
		disc.CFrame = CFrame.new(x, y, z)
			* CFrame.Angles(0, 0, math.rad(90))
		local snow = part("NevePinheiro",
			Vector3.new(th * 0.45, d * 0.78, d * 0.78),
			Vector3.new(x, y + th * 0.55, z), SNOW,
			Enum.Material.Snow, Enum.PartType.Cylinder)
		snow.CFrame = CFrame.new(x, y + th * 0.55, z)
			* CFrame.Angles(0, 0, math.rad(90))
		snow.CanCollide = false
		if i <= 2 then
			-- Pontinhas de galho espetando para fora.
			for k = 1, 4 do
				local a = (k / 4) * math.pi * 2 + i * 0.6
				local tipPos = Vector3.new(
					x + math.cos(a) * d * 0.52, y - th * 0.3,
					z + math.sin(a) * d * 0.52)
				local tip = part("GalhoPinheiro",
					Vector3.new(2.6 * scale, 0.5 * scale, 0.8 * scale),
					tipPos, PINE_DARK, Enum.Material.Grass)
				tip.CFrame = CFrame.new(tipPos)
					* CFrame.Angles(0, -a, math.rad(-10))
				tip.CanCollide = false
			end
		end
	end
	if ornaments then
		for i = 1, 10 do
			local angle = (i / 10) * math.pi * 2
			local radius = (7.2 - (i % 4) * 1.5) * scale
			local y = (5.6 + (i % 4) * 3.6) * scale
			bulb(Vector3.new(x + math.cos(angle) * radius, y,
				z + math.sin(angle) * radius),
				BULB_COLORS[(i % #BULB_COLORS) + 1], i % 4 == 0)
		end
	end
end

-- Arvore seca com enfeites escuros pendurados.
local function deadTree(x, z)
	local trunk = part("ArvoreSeca", Vector3.new(2.4, 15, 2.4),
		Vector3.new(x, 7.5, z), Color3.fromRGB(48, 36, 32), Enum.Material.Wood)
	trunk.CFrame = CFrame.new(x, 7.5, z) * CFrame.Angles(0, 0, math.rad(4))
	for i, side in ipairs({ -1, 1 }) do
		local branch = part("GalhoSeco", Vector3.new(10, 1.3, 1.3),
			Vector3.new(x + side * 3.6, 12 + i * 1.6, z),
			Color3.fromRGB(48, 36, 32), Enum.Material.Wood)
		branch.CFrame = CFrame.new(x + side * 3.6, 12 + i * 1.6, z)
			* CFrame.Angles(0, math.rad(side * 18), math.rad(side * 30))
		-- Bolinha escura pendurada na ponta do galho.
		bulb(Vector3.new(x + side * 7.6, 13.4 + i * 1.6, z + side * 1.4),
			i == 1 and BLOOD_RED or GOLD_DULL, false)
	end
	local snowCap = part("NeveGalho", Vector3.new(4, 0.7, 4),
		Vector3.new(x, 15.2, z), SNOW, Enum.Material.Snow, Enum.PartType.Ball)
	snowCap.CanCollide = false
end

-- Poste de luz de vila: luz fraca e amarelada. So alguns tem
-- PointLight de verdade, para nao pesar no celular.
local function lampPost(x, z, realLight)
	part("Poste", Vector3.new(0.9, 10, 0.9), Vector3.new(x, 5, z),
		Color3.fromRGB(30, 30, 38), Enum.Material.Metal)
	part("BracoPoste", Vector3.new(0.6, 0.6, 3), Vector3.new(x, 10, z),
		Color3.fromRGB(30, 30, 38), Enum.Material.Metal)
	local lamp = part("Lampada", Vector3.new(1.7, 2.1, 1.7),
		Vector3.new(x, 9, z), Color3.fromRGB(255, 205, 140),
		Enum.Material.Neon)
	lamp.CanCollide = false
	-- 1.0: globo de vidro fosco em volta da lampada (o
	-- poste antigo era uma caixa neon flutuando no braco).
	local globe = part("GloboPoste", Vector3.new(2.3, 2.3, 2.3),
		Vector3.new(x, 9.1, z), Color3.fromRGB(255, 226, 170),
		Enum.Material.Glass, Enum.PartType.Ball)
	globe.Transparency = 0.35
	globe.CanCollide = false
	local cap = part("NevePoste", Vector3.new(2.2, 0.6, 2.2),
		Vector3.new(x, 10.3, z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
	if realLight then
		local light = Instance.new("PointLight")
		light.Color = Color3.fromRGB(255, 190, 120)
		light.Brightness = 1.1
		light.Range = 30
		light.Parent = lamp
	end
end

-- Guirlanda escura: anel de folhinhas com frutinhas vermelhas.
local function wreath(center, yaw)
	local cf = CFrame.new(center) * CFrame.Angles(0, math.rad(yaw or 0), 0)
	for i = 1, 10 do
		local angle = (i / 10) * math.pi * 2
		local leaf = part("Guirlanda", Vector3.new(1.15, 1.15, 0.7),
			center, PINE_DARK, Enum.Material.Grass, Enum.PartType.Ball)
		leaf.CFrame = cf * CFrame.new(math.cos(angle) * 2.1, math.sin(angle) * 2.1, 0)
		leaf.CanCollide = false
		if i % 3 == 0 then
			local berry = part("Frutinha", Vector3.new(0.55, 0.55, 0.55),
				center, BLOOD_RED, Enum.Material.Neon, Enum.PartType.Ball)
			berry.CFrame = cf * CFrame.new(math.cos(angle) * 2.1,
				math.sin(angle) * 2.1, -0.55)
			berry.CanCollide = false
		end
	end
end

-- Neve acumulada no chao: montinhos achatados, sem colisao.
local function snowPatch(x, z, size)
	local patch = part("NeveChao", Vector3.new(size, 0.7, size * 0.8),
		Vector3.new(x, 0.25, z), SNOW, Enum.Material.Snow, Enum.PartType.Ball)
	patch.CanCollide = false
	patch.CanTouch = false
	return patch
end

-- Neve caindo: um emissor invisivel bem alto sobre a area.
local function snowfall(center, area, densa)
	local emitterPart = part("NeveCaindo", Vector3.new(area, 1, area),
		center, SNOW, Enum.Material.SmoothPlastic)
	emitterPart.Transparency = 1
	emitterPart.CanCollide = false
	emitterPart.CanTouch = false
	emitterPart.CanQuery = false
	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = "rbxasset://textures/particles/snowflake_main.dds"
	-- 1.0.4: a neve caindo existia desde a 0.6, mas era
	-- fraquinha demais para aparecer no celular (poucos
	-- flocos, pequenos e quase transparentes no escuro).
	-- A familia pediu NEVE CAINDO DE VERDADE: mais
	-- flocos, maiores, mais opacos e com brilho proprio
	-- para ler contra o ceu do entardecer.
	-- 1.0.5 (item 1): no print do teste real a neve
	-- caindo NAO aparecia DENTRO da arena (o emissor
	-- existia, mas espalhado numa area de 210x210 os
	-- flocos ficavam ralos demais para a camera do
	-- celular). A chamada da arena agora passa
	-- "densa = true": taxa e tamanho maiores, para a
	-- neve ser visivel no meio da partida.
	emitter.Rate = if densa then 170 else 95
	emitter.Lifetime = NumberRange.new(7, 10)
	emitter.Speed = NumberRange.new(5, 8)
	emitter.SpreadAngle = Vector2.new(12, 12)
	emitter.Size = NumberSequence.new(if densa then 0.9 else 0.7)
	emitter.Transparency = NumberSequence.new(0.12)
	emitter.LightEmission = 0.45
	emitter.EmissionDirection = Enum.NormalId.Bottom
	emitter.Shape = Enum.ParticleEmitterShape.Box
	emitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
	emitter.Parent = emitterPart
end

-- ==========================================
-- ARVORE DE NATAL GIGANTE (funcao, 1.0.5 itens 2 e 10)
-- A construcao e a MESMA da arvore do lobby (tronco
-- grosso torto com raizes, 5 camadas de galhos em
-- discos estreitando, neve em disco por camada,
-- pontas de galho, anel de luzinhas, enfeites
-- pendurados e estrela torta acesa com PointLight).
-- A familia pediu a arvore da ARENA como COPIA da do
-- lobby -- entao as duas nascem DESTA funcao, com a
-- mesma beleza; nao existe "arvore menor" separada.
-- "soTroncoColide": na arena (campo de corrida), so o
-- TRONCO tem colisao -- os discos da copa ficam sem,
-- para ninguem travar correndo em volta dela. No
-- lobby o comportamento antigo fica como estava.
-- ==========================================
-- 1.0.9 (item 3, pedido da familia): o parametro "reta"
-- endireita a arvore (tronco sem inclinacao, camadas
-- SEM o desvio progressivo e estrela centrada). So o
-- LOBBY usa reta = true: a familia reclamou duas vezes
-- da arvore torta ("arruma certinho"). A da ARENA
-- continua torta de proposito (clima de terror), como
-- sempre foi -- as duas seguem nascendo desta funcao.
local function buildGiantTree(treeX, treeZ, soTroncoColide, reta)
	local trunk = part("TroncoArvoreGigante", Vector3.new(5.5, 18, 5.5),
		Vector3.new(treeX, 9, treeZ), WOOD_DARK, Enum.Material.Wood)
	trunk.CFrame = CFrame.new(treeX, 9, treeZ)
		* CFrame.Angles(0, 0, if reta then 0 else math.rad(3))
	for k = 1, 3 do
		local a = (k / 3) * math.pi * 2 + 0.5
		local rootPos = Vector3.new(treeX + math.cos(a) * 3.6, 0.9,
			treeZ + math.sin(a) * 3.6)
		local rootPart = part("RaizArvoreGigante",
			Vector3.new(6.5, 1.8, 2.2), rootPos, WOOD_DARK,
			Enum.Material.Wood)
		rootPart.CFrame = CFrame.new(rootPos) * CFrame.Angles(0, -a, 0)
		rootPart.CanCollide = false
	end
	local giantLayers = {
		{ 34, 14, 4.6, 0 }, { 28, 21, 4.0, 1.6 }, { 22, 28, 3.4, 3.2 },
		{ 16, 35, 2.8, 4.8 }, { 10.5, 41, 2.2, 6.2 },
	}
	for i, layer in ipairs(giantLayers) do
		local w, y, th, lean = layer[1], layer[2], layer[3], layer[4]
		if reta then lean = 0 end -- 1.0.9: lobby reto, sem desvio
		local disc = part("CopaArvoreGigante", Vector3.new(th, w, w),
			Vector3.new(treeX + lean, y, treeZ),
			i % 2 == 0 and PINE or PINE_DARK, Enum.Material.Grass,
			Enum.PartType.Cylinder)
		disc.CFrame = CFrame.new(treeX + lean, y, treeZ)
			* CFrame.Angles(0, 0, math.rad(90))
		if soTroncoColide then
			disc.CanCollide = false
		end
		local cap = part("NeveArvoreGigante",
			Vector3.new(th * 0.45, w * 0.8, w * 0.8),
			Vector3.new(treeX + lean, y + th * 0.55, treeZ), SNOW,
			Enum.Material.Snow, Enum.PartType.Cylinder)
		cap.CFrame = CFrame.new(treeX + lean, y + th * 0.55, treeZ)
			* CFrame.Angles(0, 0, math.rad(90))
		cap.CanCollide = false
		if i <= 3 then
			for k = 1, 4 do
				local a = (k / 4) * math.pi * 2 + i * 0.8
				local tipPos = Vector3.new(
					treeX + lean + math.cos(a) * w * 0.52, y - th * 0.3,
					treeZ + math.sin(a) * w * 0.52)
				local tip = part("GalhoArvoreGigante",
					Vector3.new(5, 0.8, 1.4), tipPos, PINE_DARK,
					Enum.Material.Grass)
				tip.CFrame = CFrame.new(tipPos)
					* CFrame.Angles(0, -a, math.rad(-10))
				tip.CanCollide = false
			end
		end
		-- Anel de luzinhas em cada camada.
		local bulbs = 11 - i
		for j = 1, bulbs do
			local angle = (j / bulbs) * math.pi * 2 + i * 0.7
			local radius = w * 0.46
			bulb(Vector3.new(treeX + lean + math.cos(angle) * radius,
				y - th * 0.4, treeZ + math.sin(angle) * radius),
				BULB_COLORS[(j % #BULB_COLORS) + 1], j % 3 == 0)
		end
		-- Enfeites pendurados nas camadas 2 e 4.
		if i == 2 or i == 4 then
			for k = 1, 3 do
				local a = (k / 3) * math.pi * 2 + i * 1.1
				bulb(Vector3.new(treeX + lean + math.cos(a) * w * 0.4,
					y - th - 1.1, treeZ + math.sin(a) * w * 0.4),
					BULB_COLORS[(k % #BULB_COLORS) + 1], k == 1)
			end
		end
	end
	-- Estrela no topo (com a luz dela: na arena, esta
	-- PointLight conta como uma das luzes reais novas
	-- do item 3 da 1.0.5). Na arvore RETA (lobby, 1.0.9)
	-- ela nasce CENTRADA no topo e virada a 45 graus
	-- (losango); na torta (arena), segue deslocada e
	-- inclinada como sempre.
	local starX = if reta then treeX else treeX + 7.4
	local star = part("EstrelaArvore", Vector3.new(4.6, 4.6, 1),
		Vector3.new(starX, 49, treeZ),
		Color3.fromRGB(255, 214, 120), Enum.Material.Neon)
	star.CFrame = CFrame.new(starX, 49, treeZ)
		* CFrame.Angles(0, 0, if reta then math.rad(45) else math.rad(24))
	star.CanCollide = false
	table.insert(flickerLights, { Part = star,
		Color = Color3.fromRGB(255, 214, 120) })
	local treeLight = Instance.new("PointLight")
	treeLight.Color = Color3.fromRGB(255, 190, 130)
	treeLight.Brightness = 1.3
	treeLight.Range = 46
	treeLight.Parent = star
end

-- ==========================================
-- ARENA: vila nevada sombria (0.9.3: mapa mais fechado,
-- com corredores/becos e o TERRACO elevado no norte;
-- ate a 0.9.2 valiam as rotas abertas da 0.5)
-- ==========================================
-- 1.0.5 (item 1, print do teste): o chao da arena
-- aparecia AZUL-ESCURO no celular, nao neve branca --
-- a pedra Slate escura por baixo "vazava" o tom da
-- cena. Agora a PROPRIA peca do chao e neve (cor
-- branca viva + material Snow): mesmo se a camada
-- fina de cima falhar em algum aparelho, o piso
-- continua branco.
part("Chao da Arena", Vector3.new(220, 4, 220),
	Vector3.new(0, -2, 0), Color3.fromRGB(233, 239, 249),
	Enum.Material.Snow)

-- CHAO COM NEVE (1.0.4, audio da familia): uma camada
-- fina de neve sobre o chao da arena inteira (e outra
-- no lobby, mais abaixo). Sem colisao: o pe afunda
-- ~0,1 stud nela, que e o visual de pisar em neve. Os
-- caminhos de pedra (y maior) continuam aparecendo
-- por cima, marcando as rotas.
-- 1.0.5: a camada ficou MAIS BRANCA que o SNOW comum
-- e um pouco mais grossa -- no print do teste real ela
-- ainda lia como azul sob a atmosfera do entardecer.
local snowArena = part("NeveChaoArena", Vector3.new(218, 0.18, 218),
	Vector3.new(0, 0.07, 0), Color3.fromRGB(242, 246, 253),
	Enum.Material.Snow)
snowArena.CanCollide = false
snowArena.CanTouch = false

-- Caminho de pedra cruzando a arena (so visual, sem tropecar).
for _, strip in ipairs({
	{ Vector3.new(16, 0.3, 220), Vector3.new(0, 0.12, 0) },
	{ Vector3.new(220, 0.3, 16), Vector3.new(0, 0.12, 0) },
}) do
	local path = part("CaminhoArena", strip[1], strip[2],
		Color3.fromRGB(38, 40, 52), Enum.Material.Cobblestone)
	path.CanCollide = false
	path.CanTouch = false
end

for _, pos in ipairs({
	{-60,-70,26},{62,-58,30},{-58,64,28},{66,70,24},{-25,25,20},
	{28,-28,22},{-88,-15,20},{88,20,20},{15,95,26},{-15,-98,24},
}) do
	snowPatch(pos[1], pos[2], pos[3])
end

-- PAREDES de madeira escura com neve em cima e luzinhas falhando
local function arenaWall(name, size, pos, horizontal)
	part(name, size, pos, WOOD_DARK, Enum.Material.WoodPlanks)
	local capSize = horizontal and Vector3.new(size.X, 1.2, size.Z + 1.6)
		or Vector3.new(size.X + 1.6, 1.2, size.Z)
	local cap = part("NeveParede", capSize,
		Vector3.new(pos.X, pos.Y + size.Y / 2 + 0.5, pos.Z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

arenaWall("Parede Norte", Vector3.new(220, 20, 4), Vector3.new(0, 10, -112), true)
arenaWall("Parede Sul", Vector3.new(220, 20, 4), Vector3.new(0, 10, 112), true)
arenaWall("Parede Leste", Vector3.new(4, 20, 220), Vector3.new(112, 10, 0), false)
arenaWall("Parede Oeste", Vector3.new(4, 20, 220), Vector3.new(-112, 10, 0), false)

-- PAREDES INVISIVEIS DA ARENA (1.0.2, ordem do Junior:
-- ninguem cai do mapa em lugar nenhum). As paredes de
-- madeira tem 20 de altura; empilhando em presentes e
-- obstaculos altos perto da borda, um pulo bem dado
-- poderia passar por cima e cair fora do piso (o chao
-- vai de -110 a 110, topo em y = 0). Estas quatro pecas
-- invisiveis ficam JUSTO DENTRO das visiveis, com 44 de
-- altura: fecham a arena inteira, inclusive a saida por
-- cima do TERRACO (o deck fica em z -100..-64, encostado
-- na parede norte). Nada aparece na camera.
-- 1.0.5 (item 9): as paredes engrossaram de 2 para 6
-- studs. No celular com FPS baixo, um jogador correndo
-- a ~28 studs/s anda quase 3 studs por quadro -- com
-- parede de 2, a fisica podia ATRAVESSAR a parede num
-- quadro so (foi assim que um jogador "saiu do
-- cenario no meio do jogo"). Com 6 de espessura, nem
-- no pior quadro ele cruza. A face de dentro continua
-- em +-109: o campo jogavel nao encolheu.
for _, wall in ipairs({
	part("ParedeInvisivelArenaN", Vector3.new(234, 44, 6),
		Vector3.new(0, 22, -112), Color3.fromRGB(255, 255, 255)),
	part("ParedeInvisivelArenaS", Vector3.new(234, 44, 6),
		Vector3.new(0, 22, 112), Color3.fromRGB(255, 255, 255)),
	part("ParedeInvisivelArenaO", Vector3.new(6, 44, 234),
		Vector3.new(-112, 22, 0), Color3.fromRGB(255, 255, 255)),
	part("ParedeInvisivelArenaL", Vector3.new(6, 44, 234),
		Vector3.new(112, 22, 0), Color3.fromRGB(255, 255, 255)),
}) do
	wall.Transparency = 1
	wall.CanTouch = false
	wall.CanQuery = false
	-- CanCollide continua TRUE de proposito: e a parede.
end

stringLights(Vector3.new(-108, 18.5, -109), Vector3.new(108, 18.5, -109), 26, 2.2)
stringLights(Vector3.new(-108, 18.5, 109), Vector3.new(108, 18.5, 109), 26, 2.2)
stringLights(Vector3.new(-109, 18.5, -108), Vector3.new(-109, 18.5, 108), 26, 2.2)
stringLights(Vector3.new(109, 18.5, -108), Vector3.new(109, 18.5, 108), 26, 2.2)

-- ==========================================
-- PLACA DE BOAS-VINDAS DA ARENA (1.0.4, audio da
-- familia): letreiro FISICO "PEGA-PEGA EXTREMO" sobre
-- a ENTRADA da arena -- o portao do lado leste, de
-- frente para o lobby (quem vem da praca ve a placa
-- antes de entrar; quem esta dentro ve as costas
-- dela, com o mesmo letreiro). Nao e texto de HUD:
-- e tabua de madeira com dois postes, no mesmo estilo
-- das placas da vila (a funcao sign), com fileira de
-- luzinhas por cima do portao.
-- ==========================================
for _, postZ in ipairs({ -14, 14 }) do
	local post = part("PostePortaoArena", Vector3.new(1.6, 17, 1.6),
		Vector3.new(113, 8.5, postZ), WOOD_DARK, Enum.Material.Wood)
	post.CanTouch = false
end
local beam = part("TravePortaoArena", Vector3.new(1.2, 1.6, 31),
	Vector3.new(113, 16.6, 0), WOOD_DARK, Enum.Material.Wood)
beam.CanTouch = false
-- Frente (para quem chega do lobby, +X): yaw 90 vira a
-- face Front da placa para o leste. O tamanho e o da
-- placa comum (largura x altura x espessura): quem
-- gira junto e o CFrame, entao ela fica com 29 de
-- largura ao longo do portao e 2 de espessura.
sign("PEGA-PEGA EXTREMO", Vector3.new(113, 12.6, 0),
	Color3.fromRGB(30, 26, 34), Vector3.new(29, 7.5, 2), 90)
-- Costas (para quem esta dentro da arena, -X).
sign("PEGA-PEGA EXTREMO", Vector3.new(113, 12.6, 0),
	Color3.fromRGB(30, 26, 34), Vector3.new(29, 7.5, 2), -90)
stringLights(Vector3.new(113, 18.2, -14), Vector3.new(113, 18.2, 14), 9, 1.2)

-- OBSTACULOS viram presentes gigantes estranhos, nos MESMOS
-- lugares e tamanhos da 0.5 (rotas de fuga nao mudam).
local function giftObstacle(x, z, size, color)
	local box = part("PresenteGigante", size, Vector3.new(x, size.Y / 2, z),
		color, Enum.Material.WoodPlanks)
	local ribbon = part("FitaGigante",
		Vector3.new(size.X + 0.2, size.Y + 0.2, size.Z * 0.22),
		Vector3.new(x, size.Y / 2, z), GOLD_DULL)
	ribbon.CanCollide = false
	local ribbon2 = part("FitaGigante",
		Vector3.new(size.X * 0.22, size.Y + 0.2, size.Z + 0.2),
		Vector3.new(x, size.Y / 2, z), GOLD_DULL)
	ribbon2.CanCollide = false
	-- 1.0.4: os presentes gigantes da arena seguem a
	-- mesma regra dos do lobby -- NADA de neve em cima;
	-- quem coroa e o LACO (versao grande, proporcional).
	for _, ang in ipairs({ 35, -35 }) do
		local bow = part("LacoPresenteGigante",
			Vector3.new(size.X * 0.34, 0.5, size.Z * 0.16),
			Vector3.new(x, size.Y + 0.3, z), GOLD_DULL)
		bow.CFrame = CFrame.new(x, size.Y + 0.3, z)
			* CFrame.Angles(0, math.rad(ang), 0)
		bow.CanCollide = false
	end
	return box
end

giftObstacle(-45, -40, Vector3.new(18, 12, 18), Color3.fromRGB(88, 44, 52))
giftObstacle(45, -40, Vector3.new(18, 16, 18), Color3.fromRGB(34, 62, 52))
giftObstacle(-45, 45, Vector3.new(22, 10, 16), Color3.fromRGB(52, 44, 84))
giftObstacle(45, 45, Vector3.new(18, 14, 18), Color3.fromRGB(96, 58, 34))

-- ==========================================
-- FECHAMENTO DO MAPA (0.9.3): a arena estava aberta
-- demais, tudo reto e sem esconderijo. Entram casinhas
-- da vila DENTRO da arena, muros de neve compacta, cercas
-- altas de madeira e pinheiros extras nas bordas. Juntos
-- eles quebram as retas e criam CORREDORES e BECOS de
-- fuga entre os obstaculos que ja existiam.
-- Regras do desenho: tudo APOIADO no chao, nada flutua;
-- nenhum fechamento em cima de spawn (folga de ~8 studs),
-- gerador ou armario; os caminhos em cruz continuam
-- passando (so ficam mais estreitos em alguns trechos).
-- ==========================================

-- Casinha da vila dentro da arena: parede escura, telhado
-- inclinado com neve e uma janelinha acesa falhando.
-- Obstaculo solido: da para dar a volta nela, e o beco
-- entre a casa e a parede da arena vira rota de fuga.
local function arenaHouse(x, z, yaw)
	local cf = CFrame.new(x, 0, z) * CFrame.Angles(0, math.rad(yaw), 0)
	local base = part("CasaArena", Vector3.new(20, 12, 16),
		Vector3.new(x, 6, z), Color3.fromRGB(40, 38, 52),
		Enum.Material.WoodPlanks)
	base.CFrame = cf
	local roof = Instance.new("WedgePart")
	roof.Name = "TelhadoCasaArena"
	roof.Size = Vector3.new(16, 7, 23)
	roof.Anchored = true
	roof.Color = Color3.fromRGB(30, 28, 42)
	roof.Material = Enum.Material.Slate
	roof.TopSurface = Enum.SurfaceType.Smooth
	roof.BottomSurface = Enum.SurfaceType.Smooth
	roof.CFrame = cf * CFrame.new(0, 15.5, 0)
		* CFrame.Angles(0, math.rad(90), 0)
	roof.Parent = map
	for _, offset in ipairs({ -5, 5 }) do
		local window = part("JanelaCasaArena", Vector3.new(3.2, 4, 0.4),
			Vector3.new(x, 7, z), Color3.fromRGB(255, 196, 110),
			Enum.Material.Neon)
		window.CFrame = cf * CFrame.new(offset, 7, -8.2)
		window.CanCollide = false
		-- 1.0: moldura em cruz da janela (a janela antiga
		-- era um retangulo neon liso).
		for _, cross in ipairs({
			{ Vector3.new(0.35, 4, 0.2), CFrame.new(offset, 7, -8.45) },
			{ Vector3.new(3.2, 0.35, 0.2), CFrame.new(offset, 7, -8.45) },
		}) do
			local bar = part("MolduraJanelaArena", cross[1],
				Vector3.new(x, 7, z), Color3.fromRGB(24, 22, 30),
				Enum.Material.Wood)
			bar.CFrame = cf * cross[2]
			bar.CanCollide = false
		end
		table.insert(flickerLights,
			{ Part = window, Color = Color3.fromRGB(255, 196, 110) })
	end
	-- 1.0: porta da casa (antes a casa nao tinha porta).
	local door = part("PortaCasaArena", Vector3.new(4.2, 6.8, 0.4),
		Vector3.new(x, 3.4, z), Color3.fromRGB(52, 38, 26),
		Enum.Material.WoodPlanks)
	door.CFrame = cf * CFrame.new(0, 3.4, -8.25)
	door.CanCollide = false
	local knob = part("MacanetaArena", Vector3.new(0.45, 0.45, 0.45),
		Vector3.new(x, 3.4, z), Color3.fromRGB(196, 158, 74),
		Enum.Material.Metal, Enum.PartType.Ball)
	knob.CFrame = cf * CFrame.new(1.5, 3.4, -8.55)
	knob.CanCollide = false
end

arenaHouse(-72, -58, 0) -- noroeste: beco entre ela e a parede oeste
arenaHouse(74, 58, 180) -- sudeste: beco entre ela e a parede leste

-- Muros de neve compacta: blocos baixos (5 de altura) que
-- quebram a visao e as retas, sem fechar a passagem:
-- sempre da para contornar pelas pontas.
local function snowWall(name, size, pos)
	part(name, size, pos, SNOW_SHADOW, Enum.Material.Snow)
	local cap = part("NeveMuro",
		Vector3.new(size.X == 3 and 3.8 or size.X, 0.7,
			size.Z == 3 and 3.8 or size.Z),
		Vector3.new(pos.X, pos.Y + size.Y / 2 + 0.3, pos.Z),
		SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

snowWall("MuroNeve", Vector3.new(26, 5, 3), Vector3.new(-20, 2.5, -20))
snowWall("MuroNeve", Vector3.new(3, 5, 26), Vector3.new(22, 2.5, 18))
snowWall("MuroNeve", Vector3.new(30, 5, 3), Vector3.new(8, 2.5, 58))
snowWall("MuroNeve", Vector3.new(24, 5, 3), Vector3.new(58, 2.5, -64))

-- Cercas altas de madeira (trilhos + mourões com neve):
-- fecham a visao como as casinhas, mas sao fininhas e
-- criam corredores estreitos com os presentes gigantes.
local function arenaFence(x, z, length, horizontal)
	for _, y in ipairs({ 2, 4.2 }) do
		part("CercaArena",
			horizontal and Vector3.new(length, 0.7, 0.5)
				or Vector3.new(0.5, 0.7, length),
			Vector3.new(x, y, z), WOOD_DARK, Enum.Material.Wood)
	end
	local posts = math.floor(length / 8)
	for i = 0, posts do
		local t = posts > 0 and (i / posts - 0.5) * length or 0
		local px = horizontal and (x + t) or x
		local pz = horizontal and z or (z + t)
		part("MouraoCercaArena", Vector3.new(0.9, 6.4, 0.9),
			Vector3.new(px, 3.2, pz), WOOD_OLD, Enum.Material.Wood)
		local cap = part("NeveMouraoArena", Vector3.new(1.3, 0.5, 1.3),
			Vector3.new(px, 6.6, pz), SNOW, Enum.Material.Snow)
		cap.CanCollide = false
	end
end

arenaFence(-55, 30, 30, true) -- corredor com o presente gigante de (-45, 45)
arenaFence(62, -20, 26, false) -- beco entre ela e o presente gigante de (45, -40); termina em z=-7 para nao apertar o spawn (65, 0)

-- Pinheiros extras encostados nas bordas: sombra e
-- esconderijo visual perto das paredes, longe dos spawns.
pineTree(-102, -44, 0.9, false)
pineTree(102, 48, 0.9, false)
pineTree(-40, 103, 0.9, false)
pineTree(48, -105, 0.9, false)

-- Palanque central de pedra com neve. Na 0.9.3 ele foi
-- APOIADO no chao (antes flutuava 1,5 stud acima do piso):
-- agora e um bloco de pedra baixo, de subir pulando.
local function stonePlatform(name, size, pos)
	part(name, size, pos, STONE_DARK, Enum.Material.Slate)
	local cap = part("NevePlataforma",
		Vector3.new(size.X * 0.96, 0.6, size.Z * 0.96),
		Vector3.new(pos.X, pos.Y + size.Y / 2 + 0.25, pos.Z),
		SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

stonePlatform("Plataforma Central", Vector3.new(30, 3, 30), Vector3.new(0, 1.5, 0))

-- A "Plataforma Alta" (que voava no ar, em (0, 12, -70)) e
-- a "Rampa" inclinada que nao levava a lugar nenhum foram
-- REMOVIDAS na 0.9.3, a pedido do filho de Junior: nada de
-- plataforma suspensa sem apoio visual nem rampa sem
-- sentido. No lugar entra o TERRACO DA VILA, aqui embaixo.

-- ==========================================
-- TERRACO DA VILA (0.9.3): a segunda area da arena,
-- ELEVADA de verdade e APOIADA no chao.
-- Um deck de madeira de 80x36 no fundo norte da arena
-- (x de -40 a 40, z de -100 a -64), com o piso a 9 studs
-- de altura, sustentado por 9 PILARES de madeira que
-- nascem no chao: nada flutua. Embaixo do deck fica uma
-- area coberta e escura, boa para se esconder.
-- Acesso por DUAS ESCADAS de degraus de verdade (nada de
-- rampa): uma a oeste (x=-30) e outra a leste (x=30),
-- descendo da borda sul do deck (z=-64) ate o chao
-- (z=-46). Quem sobe por uma pode descer pela outra ou
-- pular das bordas: o terraco NAO e beco sem saida.
-- Guarda-corpo baixo (1 trilho + mourões) nas 4 bordas,
-- aberto so nas bocas das duas escadas.
-- O GERADOR 3 fica em cima do terraco (ver createGenerator
-- mais abaixo): quem conserta la em cima ve a arena toda,
-- mas o assassino precisa subir a escada para atrapalhar.
-- ==========================================
local DECK_TOP = 9 -- altura do piso do terraco
local DECK_FRONT_Z = -64 -- borda sul do deck (lado das escadas)

-- Pilares apoiados no chao (grade 3x3 sob o deck).
for _, px in ipairs({ -34, 0, 34 }) do
	for _, pz in ipairs({ -94, -82, -70 }) do
		part("PilarTerraco", Vector3.new(3.5, DECK_TOP - 2, 3.5),
			Vector3.new(px, (DECK_TOP - 2) / 2, pz),
			WOOD_DARK, Enum.Material.Wood)
	end
end

-- Tabuado do deck (topo em y = DECK_TOP).
part("TerracoDeck", Vector3.new(80, 2, 36), Vector3.new(0, DECK_TOP - 1, -82),
	WOOD_OLD, Enum.Material.WoodPlanks)
-- Faixa de neve na beirada sul do deck (so visual).
local deckSnow = part("NeveTerraco", Vector3.new(80, 0.5, 2.4),
	Vector3.new(0, DECK_TOP + 0.2, DECK_FRONT_Z + 1.2), SNOW, Enum.Material.Snow)
deckSnow.CanCollide = false

-- Guarda-corpo baixo: mourões + trilho de cima a 2,2 do piso.
local function deckRail(x1, z1, x2, z2)
	local length = math.sqrt((x2 - x1) ^ 2 + (z2 - z1) ^ 2)
	local midX, midZ = (x1 + x2) / 2, (z1 + z2) / 2
	local yaw = math.atan2(-(z2 - z1), x2 - x1)
	local rail = part("TrilhoTerraco", Vector3.new(length, 0.5, 0.5),
		Vector3.new(midX, DECK_TOP + 2.2, midZ), WOOD_DARK, Enum.Material.Wood)
	rail.CFrame = CFrame.new(midX, DECK_TOP + 2.2, midZ)
		* CFrame.Angles(0, yaw, 0)
	local posts = math.max(1, math.floor(length / 9))
	for i = 0, posts do
		local t = i / posts
		part("MouraoTerraco", Vector3.new(0.6, 2.2, 0.6),
			Vector3.new(x1 + (x2 - x1) * t, DECK_TOP + 1.1,
				z1 + (z2 - z1) * t),
			WOOD_DARK, Enum.Material.Wood)
	end
end

-- Borda sul (frente): 3 trechos, com as bocas das escadas
-- abertas em x de -34 a -26 (oeste) e de 26 a 34 (leste).
deckRail(-40, DECK_FRONT_Z, -34, DECK_FRONT_Z)
deckRail(-26, DECK_FRONT_Z, 26, DECK_FRONT_Z)
deckRail(34, DECK_FRONT_Z, 40, DECK_FRONT_Z)
-- Bordas laterais e fundo (encostado na parede norte).
deckRail(-40, -100, -40, DECK_FRONT_Z)
deckRail(40, -100, 40, DECK_FRONT_Z)
deckRail(-40, -100, 40, -100)

-- ESCADAS de degraus (9 degraus de 1 de altura x 2 de
-- fundo): o degrau de cima fica nivelado com o piso do
-- deck e o de baixo quase no chao.
-- CORRIMAO refeito na 0.9.7 (feedback do teste do filho:
-- "esta facil cair das escadas, o corrimao esta TORTO e
-- do lado contrario"). O que estava errado na 0.9.3:
-- * O angulo da barra tinha o SINAL trocado: com
--   Angles(-26,57 graus) ela SUBIA para o lado do chao
--   (ponta a ~11,8 em z=-46) e DESCIA para o lado do
--   deck (ponta a ~2,8 em z=-64) — inclinada ao
--   CONTRARIO da escada, que desce para o chao.
-- * A barra ficava em x = centro +/- 4,3, FORA dos
--   degraus (que vao ate +/- 4,0): flutuava ao lado da
--   escada, sem nenhum apoio embaixo.
-- * So existia UM pe ("PeCorrimao", 3,4 de altura em
--   z=-46,5) e ele nem encostava na barra, que passava
--   a ~11,6 de altura naquele ponto: o corrimao inteiro
--   ficava solto no ar, torto de verdade.
-- Agora: trilho RETO montado por DOIS PONTOS (pe e topo
-- da linha dos degraus), sempre a 2,3 studs acima dessa
-- linha, do primeiro ao ultimo degrau, com MOURÕES
-- verticais apoiados nos degraus 1, 3, 5, 7 e 9, dos
-- DOIS lados de cada escada. O topo do trilho termina a
-- 11,3 de altura em z=-62, encostando no guarda-corpo
-- do deck (trilho dele a 11,2, mourões da boca em
-- z=-64): a juncao fica continua, sem degrau de altura.
local STAIR_RAIL_H = 2.3 -- altura do corrimao acima da linha dos degraus
local function buildStairs(centerX)
	for i = 1, 9 do
		local topY = DECK_TOP - (i - 1) -- degrau 1 = topo (y 9)
		local z = DECK_FRONT_Z + 1 + (i - 1) * 2
		part("DegrauEscada", Vector3.new(8, 1, 2),
			Vector3.new(centerX, topY - 0.5, z),
			WOOD_OLD, Enum.Material.WoodPlanks)
	end
	-- Linha dos degraus (a linha dos bicos): passa por
	-- (z=-62, y=9) e (z=-46, y=1) — cada degrau desce 1
	-- a cada 2 de fundo, o mesmo ritmo dos DegrauEscada.
	local function nosingY(z)
		return DECK_TOP - (z - (DECK_FRONT_Z + 2)) / 2
	end
	for _, side in ipairs({ -1, 1 }) do
		-- Trilho e mourões DENTRO da largura da escada
		-- (degraus ate +/- 4,0): a +/- 3,7 as pecas de
		-- 0,5 vao de 3,45 a 3,95, apoiadas no degrau, e
		-- sobram ~6,9 studs livres de passagem no meio.
		local railX = centerX + side * 3.7
		-- Os DOIS PONTOS do trilho: pe da escada (bico do
		-- ultimo degrau, z=-46, linha a y=1) e topo (bico
		-- do primeiro degrau, z=-62, linha a y=9), sempre
		-- a STAIR_RAIL_H acima da linha dos degraus.
		local bottomPoint = Vector3.new(railX,
			nosingY(DECK_FRONT_Z + 18) + STAIR_RAIL_H, DECK_FRONT_Z + 18)
		local topPoint = Vector3.new(railX,
			nosingY(DECK_FRONT_Z + 2) + STAIR_RAIL_H, DECK_FRONT_Z + 2)
		local railDir = topPoint - bottomPoint
		local railMid = (bottomPoint + topPoint) / 2
		local rail = part("CorrimaoEscada",
			Vector3.new(0.5, 0.5, railDir.Magnitude), railMid,
			WOOD_DARK, Enum.Material.Wood)
		-- CFrame do meio OLHANDO para o ponto do topo: o
		-- eixo Z da barra fica exatamente sobre a linha
		-- dos dois pontos. Sem angulo chutado e sem sinal
		-- para trocar: o trilho acompanha a subida real
		-- dos degraus, reto do comeco ao fim.
		rail.CFrame = CFrame.new(railMid, topPoint)
		-- Mourões verticais apoiados nos degraus: nascem
		-- no piso do degrau (topY) e sobem 2,9, entrando
		-- um pouco no trilho (a linha dele passa a
		-- topY + 2,8 sobre o centro do degrau) — sem
		-- folga, sem flutuar e sem bloquear a passagem,
		-- porque ficam na borda do degrau (x = railX).
		for _, i in ipairs({ 1, 3, 5, 7, 9 }) do
			local topY = DECK_TOP - (i - 1)
			local z = DECK_FRONT_Z + 1 + (i - 1) * 2
			part("MouraoEscada", Vector3.new(0.5, 2.9, 0.5),
				Vector3.new(railX, topY + 1.45, z),
				WOOD_DARK, Enum.Material.Wood)
		end
	end
end

buildStairs(-30) -- escada oeste
buildStairs(30) -- escada leste

-- Luzinhas falhando nos cantos do guarda-corpo do terraco
-- (so Neon, sem PointLight nova, para nao pesar).
bulb(Vector3.new(-40, DECK_TOP + 2.9, -100), BULB_COLORS[2], true)
bulb(Vector3.new(40, DECK_TOP + 2.9, -100), BULB_COLORS[1], true)
bulb(Vector3.new(0, DECK_TOP + 2.9, DECK_FRONT_Z), BULB_COLORS[3], true)

-- ==========================================
-- NASCIMENTO DO MONSTRO NO TERRACO (0.9.4): o monstro
-- nasce no MEIO do deck, em cima de um CIRCULO
-- VULCANICO de invocacao: um disco de pedra vulcanica
-- escura RENTE ao piso do deck, com rachaduras de lava
-- vermelha neon (contida, sem exagero) e um anel de
-- pedrinhas escuras com brilho vermelho em volta.
-- Clima de ritual/summon para a revelacao da roleta.
-- TUDO decorativo: sem colisao e sem toque, para nao
-- atrapalhar o monstro andando ao sair do circulo.
-- MONSTER_SPAWN e o ponto que o teleporte inicial da
-- rodada usa para o monstro (ver o comeco da rodada).
-- Os inocentes NAO usam este ponto: eles continuam nos
-- spawns normais no chao (arenaPositions), longe daqui.
-- ==========================================
MONSTER_SPAWN = Vector3.new(0, DECK_TOP + 4, -82)

-- Disco vulcanico achatado sobre o piso do deck.
local volcanoDisc = part("CirculoVulcanico", Vector3.new(0.4, 15, 15),
	Vector3.new(0, DECK_TOP + 0.2, -82),
	Color3.fromRGB(26, 20, 24), Enum.Material.Basalt,
	Enum.PartType.Cylinder)
volcanoDisc.CFrame = CFrame.new(0, DECK_TOP + 0.2, -82)
	* CFrame.Angles(0, 0, math.rad(90))
volcanoDisc.CanCollide = false
volcanoDisc.CanTouch = false
-- Um brilho vermelho contido no centro do circulo.
local volcanoLight = Instance.new("PointLight")
volcanoLight.Color = Color3.fromRGB(255, 84, 48)
volcanoLight.Brightness = 1.1
volcanoLight.Range = 17
volcanoLight.Parent = volcanoDisc

-- Rachaduras de lava: tirinhas finas de neon vermelho/
-- laranja saindo do centro para as bordas do disco.
for i, crack in ipairs({
	{ 4.6, 0.8, 20 }, { 5.4, 0.7, 95 }, { 4.2, 0.9, 160 },
	{ 5.8, 0.7, 225 }, { 4.8, 0.8, 290 }, { 5.2, 0.7, 335 },
}) do
	local length, width, angle = crack[1], crack[2], math.rad(crack[3])
	local offset = (length / 2) + 0.7
	local cx = math.cos(angle) * offset
	local cz = -82 + math.sin(angle) * offset
	local lava = part("LavaCirculo", Vector3.new(length, 0.14, width),
		Vector3.new(cx, DECK_TOP + 0.32, cz),
		if i % 2 == 0 then Color3.fromRGB(255, 96, 44)
		else Color3.fromRGB(224, 52, 34),
		Enum.Material.Neon)
	lava.CFrame = CFrame.new(cx, DECK_TOP + 0.32, cz)
		* CFrame.Angles(0, -angle, 0)
	lava.CanCollide = false
	lava.CanTouch = false
end

-- Anel de pedras vulcanicas em volta do disco, com uma
-- luzinha vermelha falhando entre algumas delas.
for i = 1, 10 do
	local angle = math.rad((i - 1) * 36 + 12)
	local rx = math.cos(angle) * 8.6
	local rz = -82 + math.sin(angle) * 8.6
	local rockH = 0.8 + (i % 3) * 0.25
	local rock = part("PedraVulcanica", Vector3.new(1.5, rockH, 1.3),
		Vector3.new(rx, DECK_TOP + rockH / 2 - 0.1, rz),
		Color3.fromRGB(34, 28, 32), Enum.Material.Basalt)
	rock.CFrame = CFrame.new(rx, DECK_TOP + rockH / 2 - 0.1, rz)
		* CFrame.Angles(0, angle, math.rad((i % 2 == 0) and 8 or -8))
	rock.CanCollide = false
	rock.CanTouch = false
	if i % 3 == 1 then
		bulb(Vector3.new(math.cos(angle) * 7.6, DECK_TOP + 0.55,
			-82 + math.sin(angle) * 7.6),
			Color3.fromRGB(255, 70, 40), true)
	end
end

-- Pinheiros sombrios nos cantos e arvores secas com enfeites.
for _, pos in ipairs({ {-88,-88}, {-88,88}, {88,-88}, {88,88} }) do
	pineTree(pos[1], pos[2], 1.05, true)
end
-- A arvore seca que ficava em (0,-94) foi para (-58,-100)
-- na 0.9.3: o lugar antigo ficou embaixo do TERRACO.
for _, pos in ipairs({ {-92,0}, {92,0}, {0,94}, {-58,-100} }) do
	deadTree(pos[1], pos[2])
end

-- Lapides com neve (o terror continua), presentes menores e postes.
local function gravestone(x, z, tilt)
	-- 1.0: base enterrada + TOPO ARREDONDADO (a lapide
	-- antiga era um retangulo seco com neve em cima).
	local baseStone = part("BaseLapide", Vector3.new(3.8, 1, 1.8),
		Vector3.new(x, 0.5, z), Color3.fromRGB(88, 90, 104),
		Enum.Material.Slate)
	baseStone.CFrame = CFrame.new(x, 0.5, z)
		* CFrame.Angles(0, math.rad(tilt * 7), 0)
	local stone = part("Lapide", Vector3.new(3, 5, 1), Vector3.new(x, 2, z),
		Color3.fromRGB(105, 108, 122), Enum.Material.Slate)
	stone.CFrame = CFrame.new(x, 2, z)
		* CFrame.Angles(0, math.rad(tilt * 7), math.rad(tilt))
	local top = part("TopoLapide", Vector3.new(3, 1.7, 1.05),
		Vector3.new(x, 4.5, z), Color3.fromRGB(105, 108, 122),
		Enum.Material.Slate, Enum.PartType.Ball)
	top.CFrame = CFrame.new(x, 4.5, z)
		* CFrame.Angles(0, math.rad(tilt * 7), math.rad(tilt))
	top.CanCollide = false
	local cap = part("NeveLapide", Vector3.new(3.2, 0.6, 1.3),
		Vector3.new(x, 5.25, z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

for _, pos in ipairs({ {-95,-60,2}, {95,60,-3}, {-60,95,1} }) do
	gravestone(pos[1], pos[2], pos[3])
end
giftBox(-30, -85, 4.5, Color3.fromRGB(88, 44, 52), 14)
giftBox(30, 85, 5, Color3.fromRGB(34, 62, 52), -10)
giftBox(-85, 25, 4, Color3.fromRGB(52, 44, 84), 22)
giftBox(85, -25, 4.5, Color3.fromRGB(96, 58, 34), -18)
lampPost(-100, -100, true)
lampPost(100, 100, true)
lampPost(-100, 100, false)
lampPost(100, -100, false)
-- 1.0.4: MAIS POSTES ACESOS na arena (pedido da
-- familia: clarear a cena). Dois novos com luz de
-- verdade no meio das bordas norte e sul; os cantos
-- que eram so Neon ganharam companhia visual.
lampPost(0, -100, true)
lampPost(0, 100, true)
lampPost(-100, 0, false)
lampPost(100, 0, false)
-- 1.0.5 (item 3): a arena CONTINUAVA escura no teste
-- real -- os postes estavam todos nas BORDAS e o meio
-- do campo ficava no escuro. Agora: 4 postes Neon nos
-- quadrantes do meio do campo (so visual, sem luz
-- nova) + 1 poste com luz de verdade perto do spawn
-- sul. Luzes reais novas na arena: esta + a da
-- estrela da arvore (abaixo) = 2, dentro do limite
-- combinado para nao pesar no celular.
lampPost(-58, -58, false)
lampPost(58, -58, false)
lampPost(-58, 58, false)
lampPost(58, 58, false)
lampPost(-30, 62, true)

-- ARVORE DE NATAL DA ARENA (1.0.5, itens 2 e 10):
-- a familia pediu uma arvore grande e bonita NO MEIO
-- da arena, ponto de corrida e de foto -- e que ela
-- fosse a COPIA da arvore do lobby, nao uma versao
-- menor. Ela nasce da MESMA funcao buildGiantTree.
-- Posicao (0, 40): metade sul do campo, fora do
-- terraco (norte), longe dos 3 geradores e dos spawns
-- de canto; o tronco (raio ~3) deixa a volta inteira
-- livre para correr em circulo, e so o TRONCO colide.
buildGiantTree(0, 40, true)

-- 1.0.5: neve caindo DENSA dentro da arena (item 1).
snowfall(Vector3.new(0, 55, 0), 210, true)

-- Doces decorativos da ARENA (0.9.1): bengalas nos cantos
-- e encostadas nas paredes, longe dos spawns (+-75),
-- dos presentes gigantes e dos caminhos em cruz (que
-- passam pelos eixos).
-- Tudo sem colisao: enfeite nao muda nenhuma rota.
candyCane(100, -100, 13, 35)
candyCane(-100, -100, 13, -35)
candyCane(100, 100, 13, 145)
candyCane(-100, 100, 13, -145)
candyCane(-102, 42, 8, 90)
candyCane(102, -42, 8, -90)
candyCane(42, 102, 8, 180)
candyCane(-42, -102, 8, 0)
-- 1.0.4 (audio da familia): os BONECOS DE BISCOITO
-- (gingerbread) SAIRAM do mapa inteiro -- a funcao que
-- os montava foi removida junto. As bengalas ficam.

-- ==========================================
-- LOBBY: praca da vila natalina sombria
-- Centro em (300, 0). Spawn olhando para a arvore gigante.
-- Areas nas laterais: LOJA, MISSOES, MONSTROS, MIRROR BACKPACK.
-- ==========================================
part("Chao do Lobby", Vector3.new(140, 4, 140),
	Vector3.new(300, -2, 0), Color3.fromRGB(56, 60, 76), Enum.Material.Slate)

-- CHAO COM NEVE no lobby tambem (1.0.4): mesma camada
-- fina da arena; a praca de pedra fica por cima dela.
local snowLobby = part("NeveChaoLobby", Vector3.new(138, 0.12, 138),
	Vector3.new(300, 0.05, 0), SNOW, Enum.Material.Snow)
snowLobby.CanCollide = false
snowLobby.CanTouch = false

-- Praca central de pedra + caminhos em cruz.
local plaza = part("Praca", Vector3.new(52, 0.4, 52), Vector3.new(300, 0.15, 6),
	Color3.fromRGB(42, 44, 58), Enum.Material.Cobblestone)
plaza.CanCollide = false
plaza.CanTouch = false
for _, strip in ipairs({
	{ Vector3.new(14, 0.35, 140), Vector3.new(300, 0.12, 0) },
	{ Vector3.new(140, 0.35, 14), Vector3.new(300, 0.12, 6) },
}) do
	local path = part("CaminhoLobby", strip[1], strip[2],
		Color3.fromRGB(40, 42, 56), Enum.Material.Cobblestone)
	path.CanCollide = false
	path.CanTouch = false
end

for _, pos in ipairs({
	{258,-52,30},{342,-50,28},{256,52,26},{344,54,30},{300,58,24},
	{262,14,20},{340,-12,20},{282,-60,22},{320,38,18},
}) do
	snowPatch(pos[1], pos[2], pos[3])
end

-- Cerca de madeira em volta da praca, com portao ao sul.
local function fenceRun(from, to)
	local length = (to - from).Magnitude
	local mid = (from + to) / 2
	local yaw = math.atan2(-(to.Z - from.Z), to.X - from.X)
	for _, y in ipairs({ 2.2, 4.4 }) do
		local rail = part("Cerca", Vector3.new(length, 0.7, 0.5),
			Vector3.new(mid.X, y, mid.Z), WOOD_DARK, Enum.Material.Wood)
		rail.CFrame = CFrame.new(mid.X, y, mid.Z) * CFrame.Angles(0, yaw, 0)
	end
	local posts = math.floor(length / 9)
	for i = 0, posts do
		local pos = from:Lerp(to, i / posts)
		part("MouraoCerca", Vector3.new(0.9, 6.4, 0.9),
			Vector3.new(pos.X, 3.2, pos.Z), WOOD_OLD, Enum.Material.Wood)
		local cap = part("NeveMourao", Vector3.new(1.3, 0.5, 1.3),
			Vector3.new(pos.X, 6.6, pos.Z), SNOW, Enum.Material.Snow)
		cap.CanCollide = false
	end
end

fenceRun(Vector3.new(232, 0, -68), Vector3.new(368, 0, -68))
fenceRun(Vector3.new(232, 0, -68), Vector3.new(232, 0, 68))
fenceRun(Vector3.new(368, 0, -68), Vector3.new(368, 0, 68))
fenceRun(Vector3.new(232, 0, 68), Vector3.new(286, 0, 68))
fenceRun(Vector3.new(314, 0, 68), Vector3.new(368, 0, 68))

-- Portao de entrada ao sul, com arco e letreiro do jogo.
for _, x in ipairs({ 288, 312 }) do
	part("PilarPortao", Vector3.new(3, 17, 3), Vector3.new(x, 8.5, 68),
		STONE_DARK, Enum.Material.Slate)
	local cap = part("NevePilar", Vector3.new(3.8, 0.9, 3.8),
		Vector3.new(x, 17.4, 68), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end
part("ArcoPortao", Vector3.new(30, 3, 3.4), Vector3.new(300, 17, 68),
	WOOD_DARK, Enum.Material.WoodPlanks)
sign("PEGA-PEGA EXTREMO", Vector3.new(300, 13.2, 69.8),
	Color3.fromRGB(40, 26, 30), Vector3.new(30, 5.4, 1.2), 180)
sign("NATAL DE TERROR", Vector3.new(300, 8.6, 69.8),
	Color3.fromRGB(26, 40, 32), Vector3.new(20, 3.6, 1.2), 180)
-- Mesmo letreiro virado para dentro, para quem ja esta na praca.
sign("PEGA-PEGA EXTREMO", Vector3.new(300, 13.2, 66.2),
	Color3.fromRGB(40, 26, 30), Vector3.new(30, 5.4, 1.2), 0)
wreath(Vector3.new(288, 11, 66.2), 0)
wreath(Vector3.new(312, 11, 66.2), 0)
stringLights(Vector3.new(288, 18.8, 68), Vector3.new(312, 18.8, 68), 12, 2)

-- ==========================================
-- PAREDES INVISIVEIS DO LOBBY (1.0.2, pedido do Theo)
-- A cerca de madeira e decorativa: baixa (topo ~6,6) e
-- com o vao do portao ao sul. Da para pular por cima
-- dela, passar pelo portao e CAIR para fora do piso do
-- lobby (o chao vai de x 230..370 e z -70..70, topo em
-- y = 0). Estas quatro pecas invisiveis fecham o
-- perimetro inteiro na borda do piso, com 30 de altura:
-- ninguem cai, ninguem pula para fora, e nada aparece
-- na camera. O portao continua la como visual -- a ida
-- para a arena sempre foi por teleporte do servidor,
-- ninguem atravessa o portao andando.
-- ==========================================
-- 1.0.5 (item 9): paredes do lobby tambem de 2 para 6
-- de espessura (mesma protecao contra atravessar em
-- FPS baixo); as faces de dentro nao mudaram.
for _, wall in ipairs({
	part("ParedeInvisivelLobbyN", Vector3.new(156, 30, 6),
		Vector3.new(300, 15, -73), Color3.fromRGB(255, 255, 255)),
	part("ParedeInvisivelLobbyS", Vector3.new(156, 30, 6),
		Vector3.new(300, 15, 73), Color3.fromRGB(255, 255, 255)),
	part("ParedeInvisivelLobbyO", Vector3.new(6, 30, 156),
		Vector3.new(227, 15, 0), Color3.fromRGB(255, 255, 255)),
	part("ParedeInvisivelLobbyL", Vector3.new(6, 30, 156),
		Vector3.new(373, 15, 0), Color3.fromRGB(255, 255, 255)),
}) do
	wall.Transparency = 1
	wall.CanTouch = false
	wall.CanQuery = false
	-- CanCollide continua TRUE de proposito: e a parede.
end

-- 1.0.8 (item 2 NOVO, REVERSAO do Theo): as casinhas
-- da vila do lobby SAIRAM TODAS -- as de fora do mapa
-- (atras da cerca) e qualquer uma de dentro. O Theo
-- preferiu a praca limpa so com as LOJINHAS (que ja
-- tinham letreiro e balcao) e pediu gente trabalhando
-- nelas: os NPCs atendentes estao na funcao booth.
-- As casas da ARENA nao mudaram: la elas fazem parte
-- do gameplay (esconderijo e rotas).

-- ARVORE DE NATAL GIGANTE DO LOBBY.
-- 1.0.9 (item 3, familia): a do LOBBY agora e RETA
-- (reta = true na chamada): tronco alinhado, camadas
-- sem desvio e estrela centrada -- a familia reclamou
-- da torta duas vezes. A gemea da ARENA continua
-- torta de proposito (la o clima e de terror).
-- 1.0.8 (item 1, pedido do Theo): a arvore SAIU do fundo
-- da praca e foi para o CENTRO dela (300, 6) -- bem no
-- meio do cruzamento dos caminhos, sobre a praca de
-- pedra, de frente para quem nasce no spawn (300, 22).
-- E ganhou a decoracao extra da decorateLobbyTree
-- (logo abaixo): o Theo quer "a arvore mais bonita do
-- Roblox".
local treeX, treeZ = 300, 6
-- 1.0 (QUALIDADE GRAFICA): a arvore gigante tambem era
-- feita de BOLAS empilhadas. Agora: tronco mais grosso
-- com RAIZES saindo da base + 5 CAMADAS DE GALHOS em
-- discos achatados estreitando (com o mesmo desvio
-- torto de antes), neve em disco sobre cada camada,
-- pontas de galho nas 3 camadas de baixo e enfeites
-- PENDURADOS nas camadas 2 e 4. O anel de luzinhas
-- ficou um pouco menor por camada (11 - i em vez de
-- 12 - i) para compensar as pecas novas: o total de
-- pecas da arvore sobe pouco e NENHUMA luz nova foi
-- criada (a PointLight continua sendo so a da estrela).
-- 1.0.5: a construcao inteira mora agora na funcao
-- buildGiantTree (acima da ARENA) -- a arvore da ARENA
-- e uma COPIA desta, feita pela mesma funcao.
buildGiantTree(treeX, treeZ, false, true)

-- ==========================================
-- DECORACAO EXTRA DA ARVORE DO LOBBY (1.0.8, item 1)
-- So o LOBBY recebe esta funcao (a da arena continua
-- a arvore padrao da buildGiantTree, sem custo extra):
-- * GUIRLANDA em espiral subindo pela copa (3 voltas)
--   -- 1.0.9: reta, junto com a arvore endireitada;
-- * BOLAS grandes em espiral defasada, metade piscando;
-- * ANEL de luzinhas no chao em volta do tronco;
-- * ESTRELA MAIOR no topo: duas placas Neon giradas a
--   45 graus uma da outra (silhueta de estrela de 8
--   pontas) por cima da estrela original, piscando pelo
--   loop das luzinhas + UMA PointLight nova.
-- Pisca-pisca de verdade: as pecas entram na lista
-- flickerLights, a mesma do PiscaPisca das luzinhas --
-- o loop que ja existe acende/apaga elas sem parar.
-- Performance: ~80 pecas Neon a mais, SEM colisao, e
-- uma unica luz real nova (a da estrela maior).
-- ==========================================
local function decorateLobbyTree(cx, cz)
	-- 1.0.9: a arvore do lobby ficou RETA, entao as
	-- espirais NAO seguem mais inclinacao nenhuma
	-- (leanX era o desvio torto das camadas antigas).
	local leanX = 0
	-- Guirlanda em espiral (luzinhas comuns da vila).
	for i = 0, 35 do
		local t = i / 35
		local y = 13 + t * 30
		local radius = 16.2 - t * 11.4
		local ang = t * math.pi * 2 * 3 + 0.6
		bulb(Vector3.new(cx + leanX + math.cos(ang) * radius, y,
			cz + math.sin(ang) * radius),
			BULB_COLORS[(i % #BULB_COLORS) + 1], i % 3 == 0)
	end
	-- Bolas grandes em espiral, defasadas da guirlanda.
	for i = 0, 27 do
		local t = i / 27
		local y = 12 + t * 30
		local radius = 17 - t * 11.6
		local ang = t * math.pi * 2 * 2.5 + 2.4
		local cor = BULB_COLORS[(i % #BULB_COLORS) + 1]
		local ball = part("BolaArvore", Vector3.new(1.25, 1.25, 1.25),
			Vector3.new(cx + leanX + math.cos(ang) * radius, y,
				cz + math.sin(ang) * radius),
			cor, Enum.Material.Neon, Enum.PartType.Ball)
		ball.CanCollide = false
		ball.CanTouch = false
		if i % 2 == 0 then
			table.insert(flickerLights, { Part = ball, Color = cor })
		end
	end
	-- Anel de luzinhas no chao, em volta do tronco.
	for i = 0, 13 do
		local ang = (i / 14) * math.pi * 2
		bulb(Vector3.new(cx + math.cos(ang) * 11, 0.7,
			cz + math.sin(ang) * 11),
			BULB_COLORS[(i % #BULB_COLORS) + 1], i % 3 == 0)
	end
	-- Estrela maior: duas placas giradas (24 e 69 graus)
	-- no mesmo centro da estrela original (que fica por
	-- baixo, como camada do brilho).
	-- 1.0.9: centrada na arvore reta (era cx + 7,4,
	-- seguindo o topo torto antigo).
	local starCenter = Vector3.new(cx, 50.6, cz)
	local starA = part("EstrelaMaiorArvore",
		Vector3.new(7.2, 7.2, 0.9), starCenter,
		Color3.fromRGB(255, 214, 120), Enum.Material.Neon)
	starA.CFrame = CFrame.new(starCenter)
		* CFrame.Angles(0, 0, math.rad(24))
	starA.CanCollide = false
	starA.CanTouch = false
	local starB = part("EstrelaMaiorArvore",
		Vector3.new(7.2, 7.2, 0.9), starCenter,
		Color3.fromRGB(255, 196, 90), Enum.Material.Neon)
	starB.CFrame = CFrame.new(starCenter)
		* CFrame.Angles(0, 0, math.rad(69))
	starB.CanCollide = false
	starB.CanTouch = false
	table.insert(flickerLights, { Part = starA,
		Color = Color3.fromRGB(255, 214, 120) })
	table.insert(flickerLights, { Part = starB,
		Color = Color3.fromRGB(255, 196, 90) })
	local starLight = Instance.new("PointLight")
	starLight.Color = Color3.fromRGB(255, 190, 130)
	starLight.Brightness = 1.6
	starLight.Range = 55
	starLight.Parent = starA
end
decorateLobbyTree(treeX, treeZ)

-- Presentes estranhos em volta da arvore.
-- 1.0.8: reposicionados junto com a arvore (agora no
-- CENTRO da praca) e com 3 presentes novos na base.
giftBox(284, 20, 6, Color3.fromRGB(88, 44, 52), 12)
giftBox(317, 22, 5, Color3.fromRGB(34, 62, 52), -16)
giftBox(292, 26, 4, Color3.fromRGB(52, 44, 84), 26)
giftBox(310, -8, 5.5, Color3.fromRGB(96, 58, 34), 8)
giftBox(282, -6, 4.5, Color3.fromRGB(40, 70, 78), -22)
giftBox(288, -14, 4, Color3.fromRGB(120, 44, 60), -8)
giftBox(314, 14, 3.6, Color3.fromRGB(44, 84, 110), 18)
giftBox(296, 30, 3.2, Color3.fromRGB(140, 108, 40), 40)
-- 1.0.9 (acrescimo B, familia): o DOBRO de presentes
-- na base da arvore -- mais 8, de tamanhos variados,
-- espalhados em volta do tronco (raio ~10-17 do
-- centro 300, 6), sem tapar o spawn (300, 22) nem os
-- caminhos em cruz.
giftBox(286, 12, 4.6, Color3.fromRGB(150, 60, 70), -30)
giftBox(314, 2, 5.2, Color3.fromRGB(60, 110, 70), 22)
giftBox(290, -2, 3.4, Color3.fromRGB(70, 60, 130), 48)
giftBox(308, 16, 3.8, Color3.fromRGB(120, 90, 40), -12)
giftBox(296, -16, 5.6, Color3.fromRGB(44, 84, 110), 34)
giftBox(318, -12, 4.2, Color3.fromRGB(96, 44, 84), -40)
giftBox(284, -18, 3.1, Color3.fromRGB(150, 120, 50), 15)
giftBox(312, 28, 4.8, Color3.fromRGB(52, 44, 84), -25)

-- Treno quebrado a leste da praca: patins, ripas tortas e saco.
local sledX, sledZ = 338, 34
for _, side in ipairs({ -1, 1 }) do
	local runner = part("PatimTreno", Vector3.new(1, 1, 15),
		Vector3.new(sledX + side * 3.4, 0.8, sledZ),
		Color3.fromRGB(90, 92, 105), Enum.Material.Metal)
	runner.CFrame = CFrame.new(sledX + side * 3.4, 0.8, sledZ)
		* CFrame.Angles(0, math.rad(-18), 0)
end
for i = 1, 5 do
	local slat = part("RipaTreno", Vector3.new(8.6, 0.7, 2),
		Vector3.new(sledX, 2.1, sledZ - 6 + i * 2.6), WOOD_OLD,
		Enum.Material.WoodPlanks)
	slat.CFrame = CFrame.new(sledX, 2.1, sledZ - 6 + i * 2.6)
		* CFrame.Angles(math.rad(i == 4 and 14 or 2), math.rad(-18), 0)
end
-- 1.0.4 (audio da familia): o SACO do treno SAIU. Ele
-- era uma esfera de tecido vinho de 6,5 studs que, de
-- perto, virava uma BOLA VERMELHA GIGANTE tampando a
-- camera de quem passava pela barraca MIRROR. O treno
-- continua (patins, ripas e o presente ao lado).
giftBox(sledX + 6, sledZ - 6, 4, Color3.fromRGB(34, 62, 52), 30)

-- 1.0.9 (item 2, pedido do Theo): o BONECO DE NEVE
-- gigante do lobby SAIU -- a familia achou ele muito
-- grande e torto. (Nunca existiu boneco de neve na
-- arena; era so este, a oeste da praca.)

-- Pinheiros e arvores secas espalhados pela praca.
-- 1.0.8 (item 7, paisagismo do Theo: "arvore plantada
-- dentro de casa no canto"): os dois pinheiros do SUL
-- (246, 58) e (356, 58) estavam PLANTADOS DENTRO da
-- parede lateral das lojinhas MONSTROS e MIRROR
-- BACKPACK (a parede lateral fica em z = 57..59 e os
-- troncos estavam em z = 58, no meio dela). SAIRAM:
-- os cantos do sul ficam limpos, so com o portao, as
-- placas e as bengalas. Os pinheiros do norte e as
-- arvores secas nao encostam em nada e ficam.
pineTree(248, -56, 0.95, true)
pineTree(354, -56, 0.95, true)
deadTree(276, -60)
deadTree(328, -60)

-- Postes da praca (4 com luz de verdade, resto so Neon).
lampPost(272, -14, true)
lampPost(328, -14, true)
lampPost(272, 26, true)
lampPost(328, 26, false)
lampPost(252, -38, false)
lampPost(350, -38, false)
-- 1.0.4: mais um poste com luz de verdade no lobby,
-- perto do portao, para a entrada da praca nao ficar
-- no breu.
lampPost(300, 52, true)

-- Barraca/area sinalizada: parede de madeira, telhadinho com
-- neve, balcao, letreiro grande e guirlanda. A placa aponta
-- para o centro da praca (yaw diz para onde ela olha).
-- 1.0.8: boothNPCs guarda as pecas dos NPCs atendentes
-- (um por lojinha, montados dentro da booth) para o loop
-- de balanco que vem depois das 4 chamadas.
local boothNPCs = {}
local function booth(x, z, yaw, title, subtitle, accent)
	local cf = CFrame.new(x, 0, z) * CFrame.Angles(0, math.rad(yaw), 0)
	local function localPart(name, size, offset, color, material)
		local p = part(name, size, Vector3.new(x, offset.Y, z), color, material)
		p.CFrame = cf * CFrame.new(offset)
		return p
	end
	-- Fundo e laterais
	localPart("BarracaFundo", Vector3.new(30, 17, 2), Vector3.new(0, 8.5, 7),
		WOOD_DARK, Enum.Material.WoodPlanks)
	for _, side in ipairs({ -1, 1 }) do
		localPart("BarracaLateral", Vector3.new(2, 15, 15),
			Vector3.new(side * 14, 7.5, 0), WOOD_OLD, Enum.Material.WoodPlanks)
	end
	-- Telhado inclinado com neve
	local roof = localPart("BarracaTelhado", Vector3.new(34, 1.4, 20),
		Vector3.new(0, 18.4, 0), Color3.fromRGB(66, 34, 40),
		Enum.Material.WoodPlanks)
	roof.CFrame = cf * CFrame.new(0, 18.4, 0)
		* CFrame.Angles(math.rad(-11), 0, 0)
	local roofSnow = localPart("BarracaNeveTelhado", Vector3.new(33, 0.8, 19),
		Vector3.new(0, 19.4, 0), SNOW, Enum.Material.Snow)
	roofSnow.CFrame = cf * CFrame.new(0, 19.4, 0)
		* CFrame.Angles(math.rad(-11), 0, 0)
	roofSnow.CanCollide = false
	-- Balcao
	localPart("BarracaBalcao", Vector3.new(26, 4.6, 3.4),
		Vector3.new(0, 2.3, -5.5), WOOD_OLD, Enum.Material.WoodPlanks)
	local counterTop = localPart("BarracaBalcaoTopo", Vector3.new(27, 0.7, 4.4),
		Vector3.new(0, 4.9, -5.5), WOOD_DARK, Enum.Material.Wood)
	counterTop.CanCollide = false
	-- Letreiro principal + subtitulo, virados para a praca.
	-- A frente local da placa e -Z; o yaw da barraca ja aponta
	-- esse -Z para o centro, entao a placa usa o mesmo yaw.
	local signPos = (cf * CFrame.new(0, 14.6, -7.6)).Position
	sign(title, signPos, accent, Vector3.new(27, 5.6, 1.1), yaw)
	local subPos = (cf * CFrame.new(0, 10.9, -7.6)).Position
	sign(subtitle, subPos, Color3.fromRGB(30, 30, 42),
		Vector3.new(23, 3.1, 1.1), yaw)
	-- Guirlandas nos cantos e luzinhas no telhado.
	local wreathPos = (cf * CFrame.new(-11.5, 8.6, -7.4)).Position
	wreath(wreathPos, yaw)
	local wreathPos2 = (cf * CFrame.new(11.5, 8.6, -7.4)).Position
	wreath(wreathPos2, yaw)
	local lightFrom = (cf * CFrame.new(-15, 17.2, -8.6)).Position
	local lightTo = (cf * CFrame.new(15, 17.2, -8.6)).Position
	stringLights(lightFrom, lightTo, 13, 1.5)

	-- ==========================================
	-- NPC ATENDENTE da lojinha (1.0.8, item 2 NOVO --
	-- pedido do Theo: "uns CLTs" trabalhando). Um
	-- funcionario de pecas (mesmo estilo dos bonecos
	-- de treino) ATRAS do balcao (balcao em z local
	-- -5,5; ele fica em -2,2, de frente para a praca),
	-- com camisa na cor da loja e bone. So decoracao:
	-- nenhuma peca colide nem toca, ninguem conversa
	-- com ele e ele nao vende nada -- quem vende e o
	-- painel da LOJA, como sempre. O balanco de leve
	-- dele roda no loop unico depois das 4 lojinhas
	-- (a lista boothNPCs guarda as pecas e a CFrame
	-- base de cada um).
	-- 1.0.9 (itens 1 e A, familia): a PLAQUINHA
	-- "ATENDENTE" sobre a cabeca SAIU ("ninguem quer
	-- saber que e atendente") e o NPC CRESCEU: do
	-- tamanho antigo (~5,3 studs) ele ficava ESCONDIDO
	-- atras do balcao, que tem 5,25 de altura com o
	-- tampo -- so aparecia o bone, e a familia leu
	-- "muito baixinho". Agora ele e montado com escala
	-- 1,25 sobre um CAIXOTE de 1 stud (o truque classico
	-- do lojista): cabeca e ombros bem acima do balcao,
	-- altura total ~7,6 studs no cenario (as lojinhas
	-- tem 17-19 de altura; na cena ele le como um
	-- personagem normal atras do balcao).
	-- ==========================================
	local shirt = if title == "LOJA"
			then Color3.fromRGB(216, 144, 60)
		elseif title == "MISSOES"
			then Color3.fromRGB(96, 186, 120)
		elseif title == "MONSTROS"
			then Color3.fromRGB(176, 116, 224)
		else Color3.fromRGB(110, 190, 230)
	-- Caixote onde o atendente fica de pe (estatico:
	-- nao entra no balanco, que e de 0,07 stud).
	local crate = localPart("NPCCaixote", Vector3.new(3, 1, 3),
		Vector3.new(0, 0.5, -2.2), WOOD_OLD, Enum.Material.WoodPlanks)
	crate.CanCollide = false
	crate.CanTouch = false
	local npcParts = {}
	local NPC_ESCALA = 1.25 -- 1.0.9: ver a nota acima
	local NPC_BASE = 1 -- altura do caixote
	local function npcPart(name, size, offset, color, material)
		local scaledSize = size * NPC_ESCALA
		local scaledOffset = Vector3.new(
			offset.X * NPC_ESCALA,
			offset.Y * NPC_ESCALA + NPC_BASE,
			-2.2 + (offset.Z + 2.2) * NPC_ESCALA)
		local p = localPart(name, scaledSize, scaledOffset, color, material)
		p.CanCollide = false
		p.CanTouch = false
		npcParts[#npcParts + 1] = { Part = p, Base = p.CFrame }
		return p
	end
	local pants = Color3.fromRGB(40, 40, 52)
	local skinTone = Color3.fromRGB(240, 205, 160)
	for _, side in ipairs({ -1, 1 }) do
		npcPart("NPCPerna", Vector3.new(0.58, 2, 0.58),
			Vector3.new(side * 0.32, 1, -2.2), pants,
			Enum.Material.SmoothPlastic)
		npcPart("NPCBraco", Vector3.new(0.55, 2, 0.55),
			Vector3.new(side * 1.3, 3, -2.2), shirt,
			Enum.Material.SmoothPlastic)
	end
	npcPart("NPCTorso", Vector3.new(2, 2, 1),
		Vector3.new(0, 3, -2.2), shirt, Enum.Material.SmoothPlastic)
	local npcHead = npcPart("NPCCabeca", Vector3.new(1.3, 1.3, 1.3),
		Vector3.new(0, 4.65, -2.2), skinTone,
		Enum.Material.SmoothPlastic)
	npcPart("NPCRosto", Vector3.new(0.95, 0.6, 0.1),
		Vector3.new(0, 4.6, -2.92), Color3.fromRGB(40, 36, 40),
		Enum.Material.SmoothPlastic)
	npcPart("NPCBoneAba", Vector3.new(1.8, 0.28, 1.8),
		Vector3.new(0, 5.42, -2.2), shirt, Enum.Material.SmoothPlastic)
	npcPart("NPCBoneTopo", Vector3.new(1.2, 0.5, 1.2),
		Vector3.new(0, 5.75, -2.2), shirt, Enum.Material.SmoothPlastic)
	-- 1.0.9 (item 1): SEM plaquinha sobre a cabeca --
	-- a familia mandou tirar o nome "ATENDENTE".
	boothNPCs[#boothNPCs + 1] = { Parts = npcParts, Phase = (x + z) % 6 }
	return cf
end

-- Oeste olhando para leste (yaw -90), leste olhando para oeste.
booth(248, -16, -90, "LOJA", "SKINS E ITENS", Color3.fromRGB(52, 34, 26))
booth(352, -16, 90, "MISSOES", "GANHE MOEDAS", Color3.fromRGB(26, 44, 34))
booth(248, 44, -90, "MONSTROS", "ESCOLHA NO LOBBY", Color3.fromRGB(44, 28, 48))
booth(352, 44, 90, "MIRROR BACKPACK", "ITEM LENDARIO", Color3.fromRGB(24, 44, 52))

-- Balanco de leve dos NPCs atendentes (1.0.8): um loop
-- so para os 4, subindo/descendo cada pecinha ~0,07
-- stud em onda senoidal, cada lojinha numa fase. As
-- pecas sao ancoradas e sem colisao: e so o "respirar"
-- de quem esta trabalhando atras do balcao.
task.spawn(function()
	while true do
		task.wait(0.12)
		local t = os.clock()
		for _, npc in ipairs(boothNPCs) do
			local off = math.sin(t * 2.2 + npc.Phase) * 0.07
			for _, rec in ipairs(npc.Parts) do
				if rec.Part.Parent then
					rec.Part.CFrame = rec.Base
						* CFrame.new(0, off, 0)
				end
			end
		end
	end
end)

-- Vitrines simples nas barracas: presentes na loja, espelho
-- brilhante na Mirror Backpack (so visual, sem compra ainda).
giftBox(252, -24, 3.6, Color3.fromRGB(88, 44, 52), 10)
giftBox(252, -9, 3, Color3.fromRGB(34, 62, 52), -14)
-- 1.0.9 (item 6, familia: "tem um espelho cobrindo o
-- atendente"): o espelho de vitrine antigo era um
-- painel de vidro de 8,5 x 6 plantado ENTRE o balcao
-- e o NPC da lojinha MIRROR -- de frente, ele tampava
-- o atendente inteiro. Agora ele e um espelho de
-- mostruario MENOR (5,6 x 3,4), de pe na praca ao
-- lado da lojinha (340, 36), sem cobrir ninguem.
local mirror = part("EspelhoVitrine", Vector3.new(0.6, 5.6, 3.4),
	Vector3.new(340, 3.1, 36), Color3.fromRGB(196, 224, 238),
	Enum.Material.Glass)
mirror.CanCollide = false
local mirrorFrame = part("MolduraEspelho", Vector3.new(0.5, 6.4, 4),
	Vector3.new(340.6, 3.4, 36), GOLD_DULL, Enum.Material.Metal)
mirrorFrame.CanCollide = false

-- Placa de RANKING perto do portao, com moedas de verdade dos
-- jogadores que estao no servidor (sem nome inventado).
-- 1.0.9 (item 4, familia: "a patente esta muito baixo"):
-- o quadro SUBIU -- o corpo ia de 3,6 a 10 studs (a
-- parte de baixo na altura do joelho); agora vai de
-- 5,4 a 11,8 (centro 8,6, altura de leitura), o titulo
-- foi para 14,6 e os postes cresceram junto (17).
part("PosteRanking1", Vector3.new(1.1, 17, 1.1), Vector3.new(322, 8.5, 60),
	WOOD_DARK, Enum.Material.Wood)
part("PosteRanking2", Vector3.new(1.1, 17, 1.1), Vector3.new(342, 8.5, 60),
	WOOD_DARK, Enum.Material.Wood)
local rankingLabel = sign("RANKING", Vector3.new(332, 14.6, 60),
	Color3.fromRGB(36, 30, 24), Vector3.new(24, 4.6, 1.1), 0)
local rankingBody = sign("AGUARDANDO JOGADORES", Vector3.new(332, 8.6, 60),
	Color3.fromRGB(28, 28, 40), Vector3.new(24, 6.4, 1.1), 0)
rankingBody.Font = Enum.Font.GothamBold
rankingBody.TextScaled = false
rankingBody.TextSize = 30
rankingBody.TextYAlignment = Enum.TextYAlignment.Top

-- Placa de INCLUSAO perto do portao (pedido de Junior):
-- mesmo com o jogo sendo de terror, aqui todo mundo e
-- respeitado e joga junto. Tabua em cor calma (azul
-- esverdeado), letra forte e legivel, virada para dentro
-- da praca, para quem entra ler.
part("PosteInclusao1", Vector3.new(1.1, 11, 1.1), Vector3.new(248, 5.5, 60),
	WOOD_DARK, Enum.Material.Wood)
part("PosteInclusao2", Vector3.new(1.1, 11, 1.1), Vector3.new(276, 5.5, 60),
	WOOD_DARK, Enum.Material.Wood)
local inclusaoLabel = sign("RESPEITE TODOS OS AMIGUINHOS. AQUI TODO MUNDO JOGA.",
	Vector3.new(262, 8.2, 58.5), Color3.fromRGB(30, 58, 64),
	Vector3.new(30, 6.2, 1.1), 0)
inclusaoLabel.Font = Enum.Font.GothamBold

task.spawn(function()
	while true do
		task.wait(5)
		local rows = {}
		for _, player in ipairs(Players:GetPlayers()) do
			local stats = player:FindFirstChild("leaderstats")
			local coins = stats and stats:FindFirstChild("Moedas")
			table.insert(rows, {
				Name = player.DisplayName,
				Coins = coins and coins.Value or 0,
			})
		end
		table.sort(rows, function(a, b) return a.Coins > b.Coins end)
		if #rows == 0 then
			rankingBody.Text = "AGUARDANDO JOGADORES"
		else
			local lines = {}
			for i = 1, math.min(#rows, 5) do
				table.insert(lines, string.format("%d. %s - %d moedas",
					i, rows[i].Name, rows[i].Coins))
			end
			rankingBody.Text = table.concat(lines, "\n")
		end
	end
end)

-- Luzinhas falhando: loop leve trocando poucas pecinhas.
task.spawn(function()
	while true do
		task.wait(0.14)
		for _, entry in ipairs(flickerLights) do
			if entry.Part.Parent then
				if math.random() < 0.22 then
					entry.Part.Material = Enum.Material.SmoothPlastic
					entry.Part.Color = Color3.fromRGB(70, 64, 60)
				else
					entry.Part.Material = Enum.Material.Neon
					entry.Part.Color = entry.Color
				end
			end
		end
	end
end)

-- 1.0.8 (item 3): a neve do LOBBY agora e DENSA, igual
-- a da arena (Rate 170, floco 0.9) -- no teste real a
-- familia NAO viu neve caindo no lobby no celular,
-- porque a chamada daqui usava a taxa fraca (95).
snowfall(Vector3.new(300, 55, 0), 135, true)

-- Doces decorativos do LOBBY (0.9.1): bengalas gigantes
-- nos quatro cantos da praca, medias flanqueando a
-- arvore gigante e as barracas.
-- Fora dos caminhos em cruz (x=300 e z=6), do spawn
-- (300, 22) e da frente das barracas. Tudo sem colisao.
-- 1.0.8 (item 7, paisagismo): as bengalas dos cantos
-- estavam PLANTADAS DENTRO dos pinheiros dos cantos
-- (as copas alcancam ~9 studs e as bengalas ficavam a
-- 4-8 studs do tronco). Desceram para o meio das
-- laterais norte/sul, longe das copas e das lojinhas.
candyCane(244, -44, 13, 35)
candyCane(356, -44, 13, -35)
candyCane(236, 40, 13, 145)
candyCane(364, 40, 13, -145)
-- 1.0.8: o par medio agora flanqueia a ARVORE CENTRAL.
candyCane(276, -10, 8, 15)
candyCane(324, -10, 8, -15)
candyCane(264, -32, 8, 70)
candyCane(336, -32, 8, -70)
candyCane(292, 50, 8, 160) -- 1.0.10: era (270, 56), bem na frente do texto da placa de inclusao (z=60, x 248-276); mudou para o lado, fora da leitura
candyCane(338, 54, 8, -160)
-- (Os biscoitos de gengibre que ficavam aqui perto da
-- arvore e das barracas sairam na 1.0.4 -- ver a nota
-- na arena.)

-- Lua cheia atras da vila.
local moon = part("Lua", Vector3.new(40, 40, 40), Vector3.new(40, 200, -340),
	Color3.fromRGB(238, 240, 228), Enum.Material.Neon, Enum.PartType.Ball)
moon.CanCollide = false
moon.CanTouch = false


end

warn("PEGA-PEGA CHECKPOINT: mapa pronto") -- 1.0.10

-- POSICOES
local lobbyPosition = Vector3.new(300, 4, 22)

local arenaPositions = {
	Vector3.new(-75, 4, -75),
	Vector3.new(75, 4, -75),
	Vector3.new(-75, 4, 75),
	Vector3.new(75, 4, 75),
	Vector3.new(0, 4, 65),
	Vector3.new(0, 4, -52), -- 0.9.3: era (0,4,-65), que ficou embaixo do TERRACO; agora nasce na frente dele, entre as escadas
	Vector3.new(-65, 4, 0),
	Vector3.new(65, 4, 0)
}

-- ==========================================
-- INTERFACE (HUD) - pilula pequena na partida, titulo so no lobby
-- ==========================================
-- HUD limpa de terror (0.5): escura, vermelho contido, letra
-- forte e legivel. Durante a partida fica so uma
-- pilulazinha pequena no topo com tempo/vivos/caidos.
-- "big" = true mostra titulo + faixa maior; sem ele, so a pilula.
-- 1.0.4 (PRIMEIRO TESTE REAL no celular, jogo publicado):
-- a familia reclamou do titulo grande + faixa FIXOS no
-- meio da visao durante o LOBBY ("nome no meio da tela").
-- Agora o titulo grande aparece SO nos momentos de
-- verdade: a REVELACAO do assassino, a ROLETA girando e
-- o RESULTADO da rodada. No lobby (aguardando jogadores
-- e na contagem regressiva) o status e a PILULA PEQUENA
-- no topo, igual a da partida: nada cobre o centro.
local function showStatus(player, message, big)
	local gui = player:FindFirstChild("PlayerGui")
	if not gui then return end

	local screen = gui:FindFirstChild("PegaPegaHUD")
	if not screen then
		screen = Instance.new("ScreenGui")
		screen.Name = "PegaPegaHUD"
		screen.ResetOnSpawn = false
		screen.Parent = gui

		local title = Instance.new("TextLabel")
		title.Name = "GameTitle"
		title.AnchorPoint = Vector2.new(0.5, 0)
		title.BackgroundTransparency = 1
		title.Text = "PEGA-PEGA EXTREMO"
		title.TextColor3 = Color3.fromRGB(238, 232, 222)
		title.TextStrokeColor3 = Color3.fromRGB(92, 18, 24)
		title.TextStrokeTransparency = 0.25
		title.Font = Enum.Font.Creepster
		title.Parent = screen

		local label = Instance.new("TextLabel")
		label.Name = "Status"
		label.AnchorPoint = Vector2.new(0.5, 0)
		label.BackgroundColor3 = Color3.fromRGB(14, 13, 18)
		label.BackgroundTransparency = 0.12
		label.TextColor3 = Color3.new(1, 1, 1)
		label.Font = Enum.Font.GothamBlack
		label.TextTruncate = Enum.TextTruncate.AtEnd
		label.Parent = screen

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = label

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(150, 44, 52)
		stroke.Thickness = 2
		stroke.Parent = label
	end

	local title = screen:FindFirstChild("GameTitle")
	local label = screen:FindFirstChild("Status")
	if not title or not label then return end

	if big then
		-- Lobby/contagem/resultado: titulo grande, faixa maior.
		title.Visible = true
		title.Size = UDim2.new(0.85, 0, 0, 42)
		title.Position = UDim2.new(0.5, 0, 0, 8)
		title.TextSize = 34
		label.Size = UDim2.new(0.7, 0, 0, 38)
		label.Position = UDim2.new(0.5, 0, 0, 54)
		label.TextSize = 19
	else
		-- Partida: sem titulo, so a pilula pequena no topo.
		title.Visible = false
		label.Size = UDim2.new(0.62, 0, 0, 32)
		label.Position = UDim2.new(0.5, 0, 0, 8)
		label.TextSize = 15
	end
	label.Text = message
end

local function broadcast(message, big)
	for _, player in ipairs(Players:GetPlayers()) do
		-- 1.0.4: quem esta na AREA DE TESTE NAO recebe os
		-- avisos do lobby/partida. No primeiro teste real
		-- a faixa "AGUARDANDO 2 JOGADORES..." ficava
		-- atravessada na tela de quem estava testando
		-- skin, misturando o estado do lobby com o do
		-- teste. O teste tem os avisos proprios dele
		-- (showStatus direto, que continua valendo).
		if player:GetAttribute("EmTeste") ~= true then
			showStatus(player, message, big)
		end
	end
end

-- ==========================================
-- ESTADO DA RODADA
-- Papel: "MONSTRO", "FUGITIVO" ou "NENHUM" (no lobby)
-- Estado: "NORMAL", "CAIDO", "FERIDO" ou "ELIMINADO"
-- Esses tres valores tambem ficam como Atributos no Player,
-- assim o script do cliente sabe quais botoes mostrar.
-- ==========================================
local roundActive = false
local rouletteActive = false -- true enquanto a roleta gira (0.9.2): ninguem usa poder
local monster = nil
local participants = {} -- [player] = true, quem esta na rodada
local roles = {} -- [player] = "MONSTRO" / "FUGITIVO"
local states = {} -- [player] = "NORMAL" / "CAIDO" / "FERIDO" / "ELIMINADO"
local rescuedOnce = {} -- [player] = true se ja foi resgatado nesta rodada
local downTokens = {} -- numero que muda a cada queda (cancela contagem antiga)
local bolaNeveCooldowns = {} -- [player] = ultimo arremesso da bolinha de neve do lobby (1.0.9)
local downBonus = {} -- [player] = segundos extras na contagem do caido (Bencao do Anjo, 0.9.2)
local tacticalShield = {} -- [player] = true: Escudo Tatico do Militar armado (0.9.2)
local downYaw = {} -- direcao que a vitima olhava ao cair (para levantar certo)
local powerCooldowns = {} -- [player] = { Visao, Correr, Rasteira, EspecialUso/EspecialDuracao }
local speedBoosts = {} -- [player] = { Ate = tempo, Velocidade = numero }
local healthPoints = {} -- [player] = vida atual guardada pelo servidor
local healthMax = {} -- [player] = vida maxima (900 assassino, 100 inocente)
local stamina = {} -- [player] = { Valor, Maximo, Cansado, UltimoGasto }
local sprintHeld = {} -- [player] = true se esta segurando Shift/botao
local sprintActive = {} -- [player] = true se a corrida vale agora
local stunnedUntil = {} -- [player] = tempo em que acaba a tontura
local tacklingUntil = {} -- [player] = tempo em que acaba a rasteira
local tackleGraceUntil = {} -- protecao curtinha apos acertar, para fugir
local attackReadyAt = {} -- [player] = tempo do proximo golpe do assassino (0.9)
local hiddenIn = {} -- [player] = armario onde o inocente esta escondido (0.9.1)
local forceUnhide -- definido na secao dos armarios; resetPlayer usa
local setNinjaInvisibility -- 1.0.4: idem; definido junto dos especiais
local ninjaHiddenParts = {} -- [player] = {[peca] = Transparency de antes}
local spawnProtectUntil = {} -- [player] = protecao ao nascer na arena (0.9)
local monsterDefeated = false -- vida do assassino zerou: inocentes vencem
local originalColors = {} -- [player] = cores originais do corpo (para restaurar)
local roundConnections = {} -- conexoes de toque/morte da rodada
local missionState = {} -- [player] = { Partida = {[id]={Progresso,Concluida}}, Diaria = {...} }
local playerData = {} -- [player] = dados salvos (moedas, dia, missoes diarias, skin)
local dataDirty = {} -- [player] = true quando precisa salvar na DataStore

local function setRole(player, role)
	roles[player] = role
	player:SetAttribute("Papel", role)
end

local function setState(player, state)
	states[player] = state
	player:SetAttribute("Estado", state)
end

local function getHumanoid(player)
	local character = player.Character
	if not character then return nil, nil end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	return humanoid, root
end

-- Espelha vida e estamina nos atributos: e daqui que a tela
-- do jogador desenha as barrinhas embaixo.
local function syncBars(player)
	player:SetAttribute("VidaAtual", math.max(0, math.floor(healthPoints[player] or HEALTH_VICTIM)))
	player:SetAttribute("VidaMaxima", healthMax[player] or HEALTH_VICTIM)
	local energy = stamina[player]
	player:SetAttribute("Estamina", energy and math.floor(energy.Valor) or STAMINA_MAX)
	player:SetAttribute("EstaminaMaxima", energy and energy.Maximo or STAMINA_MAX)
	player:SetAttribute("Cansado", energy and energy.Cansado or false)
	player:SetAttribute("Tonto", (stunnedUntil[player] or 0) > os.clock())
end

-- Coloca a vida do servidor no personagem sem deixar zerar o
-- Humanoid: com 0 o Roblox mataria e renasceria o personagem,
-- quebrando os estados do jogo. A barra mostra o valor real
-- (inclusive 0 do assassino derrotado) pelo atributo.
local function applyHealth(player)
	local humanoid = getHumanoid(player)
	if humanoid then
		humanoid.MaxHealth = healthMax[player] or HEALTH_VICTIM
		humanoid.Health = math.max(1, healthPoints[player] or HEALTH_VICTIM)
	end
	syncBars(player)
end

local function setHealth(player, points, maximum)
	if maximum then healthMax[player] = maximum end
	healthPoints[player] = math.clamp(points, 0, healthMax[player] or HEALTH_VICTIM)
	applyHealth(player)
end

local function resetStamina(player, maximum)
	stamina[player] = {
		Valor = maximum or STAMINA_MAX,
		Maximo = maximum or STAMINA_MAX,
		Cansado = false,
		UltimoGasto = 0,
	}
	sprintHeld[player] = false
	sprintActive[player] = false
	syncBars(player)
end

local function isStunned(player)
	return (stunnedUntil[player] or 0) > os.clock()
end

local function reward(player, amount)
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	if coins then
		coins.Value += amount
		dataDirty[player] = true -- salvar o novo total depois
	end
end

-- ==========================================
-- MOEDAS E MISSOES
-- Moeda e dinheiro de mentirinha criado pelo codigo: o servidor
-- soma quando o jogador faz algo bom (sobreviver, salvar, missao)
-- e guarda o total na DataStore, que e o "cofrinho" do Roblox.
-- Ninguem paga moeda de verdade; quem quiser gastar Robux de
-- verdade usa a loja depois (gamepass), que e outra coisa.
-- ==========================================
local function todayKey()
	-- Dia em UTC. Quando muda o dia, as missoes diarias zeram.
	return os.date("!%Y-%m-%d")
end

local function freshMissionState()
	local state = { Partida = {}, Diaria = {} }
	for _, def in ipairs(MISSION_DEFS) do
		state[def.Tipo][def.Id] = { Progresso = 0, Concluida = false,
			Resgatada = false }
	end
	return state
end

-- 1.0.4 (item 20): manda a lista INTEIRA de missoes,
-- com Id e Resgatada: o painel novo (botao MISSOES no
-- lado direito) mostra TODAS, espacadas, e cada
-- concluida espera o RESGATE MANUAL do jogador.
-- Ordem: em andamento primeiro, depois as concluidas
-- esperando resgate, por ultimo as ja resgatadas.
local function sendMissions(player)
	local state = missionState[player]
	if not state then return end

	local list = {}
	for _, def in ipairs(MISSION_DEFS) do
		local entry = state[def.Tipo][def.Id]
		table.insert(list, {
			Id = def.Id,
			Titulo = def.Titulo,
			Tipo = def.Tipo,
			Progresso = math.min(entry.Progresso, def.Meta),
			Meta = def.Meta,
			Recompensa = def.Recompensa,
			Concluida = entry.Concluida,
			Resgatada = entry.Resgatada == true,
		})
	end
	table.sort(list, function(a, b)
		local function grupo(m)
			if not m.Concluida then return 0 end
			return if m.Resgatada then 2 else 1
		end
		local ga, gb = grupo(a), grupo(b)
		if ga ~= gb then return ga < gb end
		return (a.Progresso / a.Meta) > (b.Progresso / b.Meta)
	end)

	missionsEvent:FireClient(player, "Lista", list)
end

-- Avisa que algo aconteceu ("Resgate", "Derrubou", ...) e soma
-- progresso em todas as missoes daquele evento. 1.0.4 (item
-- 20): completar NAO paga na hora -- a missao fica Concluida
-- ESPERANDO o jogador tocar em RESGATAR no painel (o handler
-- de resgate abaixo paga uma vez so, com a trava Resgatada).
local function addMissionProgress(player, eventName, amount)
	local state = missionState[player]
	if not state or player.Parent ~= Players then return end
	amount = amount or 1
	local changed = false
	local completedAny = false

	for _, def in ipairs(MISSION_DEFS) do
		if def.Evento == eventName then
			local entry = state[def.Tipo][def.Id]
			if entry and not entry.Concluida then
				entry.Progresso += amount
				changed = true
				if entry.Progresso >= def.Meta then
					entry.Progresso = def.Meta
					entry.Concluida = true
					completedAny = true
					-- Contador total de missoes (para sempre):
					-- e ele que desbloqueia o Espantalho.
					local total = (player:GetAttribute("MissoesConcluidasTotal") or 0) + 1
					player:SetAttribute("MissoesConcluidasTotal", total)
					if total >= ESPANTALHO_MISSIONS_NEEDED
						and player:GetAttribute("SkinEspantalhoDesbloqueada") ~= true then
						player:SetAttribute("SkinEspantalhoDesbloqueada", true)
						showStatus(player,
							"Espantalho da Colheita DESBLOQUEADO! Escolhe ele na LOJA!")
					end
					missionsEvent:FireClient(player, "Completou", {
						Titulo = def.Titulo,
						Recompensa = def.Recompensa,
					})
				end
			end
		end
	end

	if changed then
		dataDirty[player] = true
		-- Sobreviver soma a cada segundo: atualiza a tela de 5 em 5
		-- para nao ficar mandando mensagem sem parar.
		if eventName ~= "SobreviveuSegundo" or completedAny then
			sendMissions(player)
		end
	end
end

-- RESGATE MANUAL das missoes (1.0.4, item 20): o cliente
-- manda ("Resgatar", Tipo, Id); o servidor confere se a
-- missao esta Concluida e ainda nao Resgatada, marca
-- Resgatada (trava de pagamento unico), paga e devolve
-- a lista atualizada + o aviso "Resgatado" para o toast.
missionsEvent.OnServerEvent:Connect(function(player, action, tipo, id)
	if action ~= "Resgatar" then return end
	if type(tipo) ~= "string" or type(id) ~= "string" then return end
	local state = missionState[player]
	if not state or not state[tipo] then return end
	local entry = state[tipo][id]
	if not entry or not entry.Concluida or entry.Resgatada then return end
	local def = nil
	for _, candidate in ipairs(MISSION_DEFS) do
		if candidate.Tipo == tipo and candidate.Id == id then
			def = candidate
			break
		end
	end
	if not def then return end
	entry.Resgatada = true
	dataDirty[player] = true
	reward(player, def.Recompensa)
	missionsEvent:FireClient(player, "Resgatado", {
		Titulo = def.Titulo,
		Recompensa = def.Recompensa,
	})
	sendMissions(player)
end)

local function teleport(player, position)
	local character = player.Character
	if not character then
		character = player.CharacterAdded:Wait()
	end

	local root = character:WaitForChild("HumanoidRootPart", 10)
	if root then
		root.Anchored = false
		character:PivotTo(CFrame.new(position))
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
end

-- Congela/descongela o jogador ancorando a raiz do
-- personagem (0.9.2): usado durante a ROLETA DO
-- ASSASSINO, para ninguem sair do lugar nem quebrar o
-- comeco da rodada enquanto a roda gira.
local function setFrozen(player, frozen)
	local _, root = getHumanoid(player)
	if root then
		root.Anchored = frozen
		if frozen then
			root.AssemblyLinearVelocity = Vector3.zero
			root.AssemblyAngularVelocity = Vector3.zero
		end
	end
end

-- Velocidade certa para cada situacao. Toda mudanca de velocidade
-- passa por aqui, para nao ficar velocidade errada esquecida.
local function applySpeed(player)
	local humanoid = getHumanoid(player)
	if not humanoid then return end

	local state = states[player]
	if hiddenIn[player] then
		-- Escondido no armario: travado, nao anda nem pula.
		humanoid.WalkSpeed = 0
		humanoid.JumpPower = 0
		humanoid.JumpHeight = 0
		return
	end
	if state == "CAIDO" or isStunned(player) then
		-- Caido nao anda; assassino tonto fica parado sem pular.
		humanoid.WalkSpeed = 0
		humanoid.JumpPower = 0
		humanoid.JumpHeight = 0
		return
	end
	-- ELIMINADO fica no lobby e pode andar normalmente por la.

	humanoid.JumpPower = 50
	humanoid.JumpHeight = 7.2

	-- 1.0.4: participante da rodada usa as velocidades
	-- DA PARTIDA (mais rapidas); todo o resto (lobby,
	-- eliminado, espectador) fica nas de sempre.
	local emPartida = roundActive and participants[player] == true
	if roles[player] == "MONSTRO" then
		humanoid.WalkSpeed = if emPartida
			then SPEED_MATCH_MONSTER else SPEED_MONSTER
	elseif state == "FERIDO" then
		humanoid.WalkSpeed = if emPartida
			then SPEED_MATCH_INJURED else SPEED_INJURED
	elseif emPartida then
		humanoid.WalkSpeed = SPEED_MATCH_VICTIM
	else
		humanoid.WalkSpeed = SPEED_NORMAL
	end

	-- Corrida com Shift gastando estamina (o servidor decide
	-- se vale: sprintActive so liga com energia e sem tontura).
	if sprintActive[player] and roundActive and participants[player] then
		if roles[player] == "MONSTRO" then
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, SPEED_SPRINT_MONSTER)
		elseif state == "FERIDO" then
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, SPEED_SPRINT_INJURED)
		else
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, SPEED_SPRINT_VICTIM)
		end
	end

	-- Poder de correr / premio do gerador: velocidade maior
	-- enquanto o relogio do impulso nao acaba. Esse impulso
	-- especial NAO gasta estamina; quando ele acaba, se o
	-- jogador continuar segurando Shift, a corrida comum volta.
	local boost = speedBoosts[player]
	if boost then
		if os.clock() < boost.Ate then
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, boost.Velocidade)
		else
			speedBoosts[player] = nil
		end
	end
end

-- ==========================================
-- EFEITO MATRIX DO HACKER X1 (1.0.1)
-- O brilho do Hacker X1 e DIFERENTE de todos os
-- outros assassinos (pedido do Theo): nada de raios
-- amarelos nem faiscas comuns -- quando ELE usa
-- poderes (Visao, Correr, Glitch) e no brilho do
-- golpe, sao NUMEROS VERDES estilo Matrix caindo e
-- flutuando em volta dele. Implementacao leve, na
-- mesma linha do efeito de raios: pecinhas
-- transparentes com um SurfaceGui de UM digito verde
-- (Font.Code) que nascem em volta do tronco, caem
-- ~1,6 studs e somem em ~0,55s, mais uma PointLight
-- verde pulsando ("FlashMatrix"). No maximo ~10
-- pecinhas vivas por vez (1 a cada 0,09s). O efeito e
-- do MUNDO (todo mundo ve os numeros em volta dele);
-- a chuva de numeros na TELA da vitima do glitch e
-- outra coisa: fica no cliente de Poderes dela.
-- clearSpeedEffect tambem limpa este efeito (a
-- tontura/reset cortam qualquer brilho do assassino).
-- ==========================================
local matrixEffectTokens = {} -- [player] = token do efeito ativo

local MATRIX_DIGITS = { "0", "1", "2", "3", "4", "5", "6", "7", "8", "9" }

local function clearMatrixEffect(player)
	matrixEffectTokens[player] = nil
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if root then
		local flash = root:FindFirstChild("FlashMatrix")
		if flash then flash:Destroy() end
	end
	for _, object in ipairs(character:GetChildren()) do
		if object.Name == "NumeroMatrix" then
			object:Destroy()
		end
	end
end

local function addMatrixEffect(player, duration)
	local _, root = getHumanoid(player)
	if not root then return end
	clearMatrixEffect(player)

	local token = {}
	matrixEffectTokens[player] = token

	-- Flash verde que pulsa junto com os numeros.
	local flash = Instance.new("PointLight")
	flash.Name = "FlashMatrix"
	flash.Color = Color3.fromRGB(70, 255, 120)
	flash.Brightness = 0
	flash.Range = 8
	flash.Parent = root

	local endsAt = os.clock() + duration
	task.spawn(function()
		local pulse = false
		while os.clock() < endsAt
			and matrixEffectTokens[player] == token do
			local character = player.Character
			local charRoot = character
				and character:FindFirstChild("HumanoidRootPart")
			if not charRoot or not flash.Parent then break end

			pulse = not pulse
			flash.Brightness = if pulse then 1.4 else 0.25

			-- Um numero por pulso: pecinha invisivel com
			-- o digito verde na frente E atras (SurfaceGui
			-- dos dois lados, para ler de qualquer angulo).
			local piece = Instance.new("Part")
			piece.Name = "NumeroMatrix"
			piece.Size = Vector3.new(0.55, 0.75, 0.06)
			piece.Transparency = 1
			piece.Anchored = true
			piece.CanCollide = false
			piece.CanTouch = false
			piece.CanQuery = false
			piece.Massless = true
			local startPos = charRoot.Position + Vector3.new(
				math.random(-16, 16) / 10,
				math.random(14, 26) / 10,
				math.random(-16, 16) / 10)
			piece.CFrame = CFrame.new(startPos)
			piece.Parent = character
			for _, face in ipairs({ Enum.NormalId.Front,
				Enum.NormalId.Back }) do
				local gui = Instance.new("SurfaceGui")
				gui.Face = face
				gui.Parent = piece
				local label = Instance.new("TextLabel")
				label.Size = UDim2.fromScale(1, 1)
				label.BackgroundTransparency = 1
				label.Text = MATRIX_DIGITS[math.random(#MATRIX_DIGITS)]
				label.TextColor3 = Color3.fromRGB(90, 255, 140)
				label.Font = Enum.Font.Code
				label.TextScaled = true
				label.Parent = gui
			end
			-- O numero CAI devagar e some (a chuva Matrix).
			task.spawn(function()
				local t0 = os.clock()
				while piece.Parent and os.clock() - t0 < 0.55 do
					local k = (os.clock() - t0) / 0.55
					piece.CFrame = CFrame.new(startPos
						- Vector3.new(0, 1.6 * k, 0))
					task.wait()
				end
				if piece.Parent then piece:Destroy() end
			end)
			task.wait(0.09)
		end
		-- Acabou o tempo (ou foi cancelado): limpa o flash
		-- e os numeros que sobraram, se este efeito ainda
		-- for o atual do jogador.
		if matrixEffectTokens[player] == token then
			clearMatrixEffect(player)
		elseif flash.Parent then
			flash:Destroy()
		end
	end)
end

-- ==========================================
-- EFEITO DE SUPERVELOCIDADE: RAIOS AMARELOS (0.9.8)
-- O rastro azul SAIU (pedido do filho): quem esta com
-- supervelocidade (poder Correr do assassino, Disparada
-- do Atleta, premio de velocidade do gerador) solta
-- RAIOS/FAISCAS AMARELOS em volta do corpo, com flashes
-- curtos de luz. Sem asset externo e sem Trail: sao
-- pecinhas Neon fininhas e tortinhas (cara de raio) que
-- nascem em volta do tronco e somem em ~0,18s, mais uma
-- PointLight amarela PULSANDO no corpo. Um loop so por
-- jogador, com token: efeito novo cancela o anterior e
-- o clear apaga tudo na hora (reset, queda, tontura).
-- Leve no celular: no maximo ~6 pecinhas vivas por vez.
-- ==========================================
local speedEffectTokens = {} -- [player] = token do efeito ativo

local function clearSpeedEffect(player)
	speedEffectTokens[player] = nil
	-- 1.0.1: o efeito Matrix do Hacker X1 e cortado
	-- junto (tontura/reset cortam todo brilho dele).
	clearMatrixEffect(player)
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if root then
		local flash = root:FindFirstChild("FlashAmarelo")
		if flash then flash:Destroy() end
		-- Limpeza de seguranca do efeito antigo (pre-0.9.8).
		for _, name in ipairs({ "RastroAzul", "RastroAzulA", "RastroAzulB" }) do
			local object = root:FindFirstChild(name)
			if object then object:Destroy() end
		end
	end
	for _, object in ipairs(character:GetChildren()) do
		if object.Name == "FaiscaAmarela" then
			object:Destroy()
		end
	end
end

local function addLightningEffect(player, duration)
	local _, root = getHumanoid(player)
	if not root then return end
	clearSpeedEffect(player)

	local token = {}
	speedEffectTokens[player] = token

	-- Flash amarelo que pulsa junto com as faiscas.
	local flash = Instance.new("PointLight")
	flash.Name = "FlashAmarelo"
	flash.Color = Color3.fromRGB(255, 225, 90)
	flash.Brightness = 0
	flash.Range = 7
	flash.Parent = root

	local endsAt = os.clock() + duration
	task.spawn(function()
		local pulse = false
		while os.clock() < endsAt
			and speedEffectTokens[player] == token do
			local character = player.Character
			local charRoot = character
				and character:FindFirstChild("HumanoidRootPart")
			if not charRoot or not flash.Parent then break end

			-- Flash curto: acende e apaga a cada pulso.
			pulse = not pulse
			flash.Brightness = if pulse then 1.5 else 0.3

			-- Duas faiscas por pulso: pecinhas finas e
			-- tortas (rotacao aleatoria), cara de raio.
			for _ = 1, 2 do
				local bolt = Instance.new("Part")
				bolt.Name = "FaiscaAmarela"
				bolt.Size = Vector3.new(0.14,
					math.random(9, 22) / 10, 0.14)
				bolt.Color = if math.random(1, 2) == 1
					then Color3.fromRGB(255, 216, 60)
					else Color3.fromRGB(255, 242, 160)
				bolt.Material = Enum.Material.Neon
				bolt.Anchored = true
				bolt.CanCollide = false
				bolt.CanTouch = false
				bolt.CanQuery = false
				bolt.Massless = true
				local base = charRoot.Position + Vector3.new(
					math.random(-13, 13) / 10,
					math.random(-10, 15) / 10,
					math.random(-13, 13) / 10)
				bolt.CFrame = CFrame.new(base)
					* CFrame.Angles(math.random(-50, 50) / 100,
						math.random(0, 314) / 100,
						math.random(-50, 50) / 100)
				bolt.Parent = character
				task.delay(0.18, function()
					if bolt.Parent then bolt:Destroy() end
				end)
			end
			task.wait(0.07)
		end
		-- Acabou o tempo (ou foi cancelado): limpa o flash
		-- e as faiscas que sobraram, se este efeito ainda
		-- for o atual do jogador.
		if speedEffectTokens[player] == token then
			clearSpeedEffect(player)
		elseif flash.Parent then
			flash:Destroy()
		end
	end)
end

-- ==========================================
-- FAISCAS GENERICAS (0.9.8) - ajudante dos efeitos
-- Explosaozinha curta de pecinhas que sobem um pouco,
-- desvanecem e somem. UMA funcao so, reusada pela cura
-- do Anjo, pelo resgate, pela fumaca do Ninja, pelos
-- dashes e pelo bloqueio do escudo: nada de sistema
-- novo para cada efeito. Opcoes (todas opcionais):
-- Material, Size (tamanho base), Life (duracao),
-- Rise (quanto sobe), StartTransparency.
-- ==========================================
local function spawnSparkBurst(player, color, count, options)
	options = options or {}
	local character = player.Character
	local _, root = getHumanoid(player)
	if not character or not root then return end

	local life = options.Life or 0.5
	local baseSize = options.Size or 0.32
	local rise = options.Rise or 2.2
	local material = options.Material or Enum.Material.Neon
	local startTransparency = options.StartTransparency or 0

	for _ = 1, count do
		local spark = Instance.new("Part")
		spark.Name = "FaiscaEfeito"
		local size = baseSize * (math.random(70, 130) / 100)
		spark.Size = Vector3.new(size, size, size)
		spark.Color = color
		spark.Material = material
		spark.Transparency = startTransparency
		spark.Anchored = true
		spark.CanCollide = false
		spark.CanTouch = false
		spark.CanQuery = false
		spark.Massless = true
		local startPosition = root.Position + Vector3.new(
			math.random(-14, 14) / 10,
			math.random(-5, 15) / 10,
			math.random(-14, 14) / 10)
		spark.Position = startPosition
		spark.Parent = character

		task.spawn(function()
			-- Sobe desvanecendo em passos curtos e some.
			local steps = 5
			for step = 1, steps do
				task.wait(life / steps)
				if not spark.Parent then return end
				spark.Position = startPosition + Vector3.new(
					0, rise * (step / steps), 0)
				spark.Transparency = startTransparency
					+ (1 - startTransparency) * (step / steps)
			end
			if spark.Parent then spark:Destroy() end
		end)
	end
end

-- Da velocidade temporaria e volta ao normal sozinho no fim.
local function grantSpeedBoost(player, duration, speed)
	local untilTime = os.clock() + duration
	speedBoosts[player] = { Ate = untilTime, Velocidade = speed }
	applySpeed(player)
	task.delay(duration, function()
		local boost = speedBoosts[player]
		if boost and boost.Ate == untilTime then
			speedBoosts[player] = nil
			if player.Parent == Players then
				applySpeed(player)
			end
		end
	end)
end

-- ==========================================
-- ESTAMINA (servidor manda)
-- O cliente so avisa "estou segurando Shift". Quem gasta,
-- recarrega e decide a velocidade e o servidor, conferindo
-- estado, tontura, movimento e energia a cada 0,1 segundo.
-- Acabou a energia: anda na velocidade normal, fica "cansado"
-- e so corre de novo depois de recuperar metade da barra.
-- ==========================================
task.spawn(function()
	local lastTick = os.clock()
	while true do
		task.wait(0.1)
		local now = os.clock()
		local delta = math.min(0.25, now - lastTick)
		lastTick = now
		if not roundActive then continue end

		for player in pairs(participants) do
			if player.Parent ~= Players then continue end
			local energy = stamina[player]
			if not energy then
				-- Maximo conforme o papel (0.9.8): assassino
				-- 120, ferido 60, inocente 100.
				resetStamina(player, if roles[player] == "MONSTRO"
					then STAMINA_MAX_MONSTER
					elseif states[player] == "FERIDO"
					then STAMINA_MAX_INJURED
					else STAMINA_MAX)
				energy = stamina[player]
			end

			local humanoid = getHumanoid(player)
			local boost = speedBoosts[player]
			local boosted = boost and now < boost.Ate
			local canSprint = sprintHeld[player]
				and (states[player] == "NORMAL" or states[player] == "FERIDO")
				and not isStunned(player)
				and not energy.Cansado
				and energy.Valor > 0
			local moving = humanoid
				and humanoid.MoveDirection.Magnitude > 0.1

			-- Impulso especial (poder/gerador) e rasteira nao
			-- gastam estamina.
			local draining = canSprint and moving and not boosted
				and (tacklingUntil[player] or 0) <= now
			if draining then
				energy.Valor = math.max(0, energy.Valor - STAMINA_DRAIN * delta)
				energy.UltimoGasto = now
				if energy.Valor <= 0 then
					energy.Cansado = true
				end
			elseif now - energy.UltimoGasto >= STAMINA_REGEN_DELAY then
				energy.Valor = math.min(energy.Maximo,
					energy.Valor + STAMINA_REGEN * delta)
				if energy.Cansado and energy.Valor >= energy.Maximo * 0.5 then
					energy.Cansado = false
				end
			end

			local wasActive = sprintActive[player]
			sprintActive[player] = canSprint and energy.Valor > 0 or false
			syncBars(player)
			-- Reaplica a velocidade sempre: corrige qualquer
			-- tentativa de mudar WalkSpeed pelo cliente.
			applySpeed(player)
			-- Vida tambem fica travada no valor do servidor.
			if humanoid then
				local expected = math.max(1, healthPoints[player] or HEALTH_VICTIM)
				if math.abs(humanoid.Health - expected) > 0.5
					or humanoid.MaxHealth ~= (healthMax[player] or HEALTH_VICTIM) then
					applyHealth(player)
				end
			end
			if wasActive ~= sprintActive[player] then
				applySpeed(player)
			end
		end
	end
end)

-- ==========================================
-- VISUAL: destaque colorido e corpo escuro do monstro
-- ==========================================
local function setHighlight(player, color)
	local character = player.Character
	if not character then return end

	local old = character:FindFirstChild("DestaquePegaPega")
	if old then old:Destroy() end

	if not color then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "DestaquePegaPega"
	-- Bem fraquinho de proposito (feedback do filho): so um
	-- toque de cor, sem silhueta vermelha forte e sem enxergar
	-- atraves de parede (Occluded). Quem tem vista sensivel
	-- joga tranquilo e a mascara continua visivel.
	highlight.FillColor = color
	highlight.FillTransparency = 0.88
	highlight.OutlineColor = color
	highlight.OutlineTransparency = 0.65
	highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	highlight.Parent = character
end

-- Pinta o corpo guardando as cores originais, para devolver o
-- avatar do jeitinho que estava depois da rodada.
local function paintBody(player, color)
	local character = player.Character
	if not character then return end

	local saved = {}
	local skinFolder = character:FindFirstChild("SkinMonstroVisual")
	for _, object in ipairs(character:GetDescendants()) do
		if object:IsA("BasePart") and object.Name ~= "HumanoidRootPart"
			and not (skinFolder and object:IsDescendantOf(skinFolder)) then
			if not originalColors[player] or not originalColors[player][object] then
				saved[object] = object.Color
			end
			object.Color = color
		end
	end
	if originalColors[player] then
		for object, original in pairs(saved) do
			originalColors[player][object] = original
		end
	else
		originalColors[player] = saved
	end
end

-- Pecinha grudada no personagem (mascara, gorro...) com WeldConstraint.
local function skinPart(folder, name, size, color, shape)
	local piece = Instance.new("Part")
	piece.Name = name
	piece.Size = size
	piece.Color = color
	piece.Material = Enum.Material.SmoothPlastic
	piece.CanCollide = false
	piece.CanQuery = false
	piece.CanTouch = false -- visual nao captura: captura e corpo + distancia
	piece.Massless = true
	if shape then piece.Shape = shape end
	piece.Parent = folder
	return piece
end

local function weldTo(piece, target, offset)
	piece.CFrame = target.CFrame * offset
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = target
	weld.Part1 = piece
	weld.Parent = piece
end

-- SKINS ORIGINAIS do monstro (nome e visual criados por nos,
-- sem copiar personagem de filme):
-- * MascaradoDoLago (gratis): corpo escuro + mascara clara simples.
-- * VerdeNatalino (premium/bloqueado): corpo verde + gorro vermelho.
-- FOICE DO ASSASSINO (0.9.5): a arma PADRAO das skins que
-- usavam a motosserra. O filho achou a motosserra GRANDE
-- demais no teste e pediu foice: cabo de madeira gasto +
-- lamina curva de metal, num tamanho EQUILIBRADO (menor
-- que a motosserra antiga e menor que a foice comprida
-- do Espantalho, que e so dele). As pecas se chamam
-- "Foice..." de proposito: o brilho do golpe (ATACAR)
-- procura esse nome, igual ja fazia com a foice do
-- Espantalho. Fica na pasta SkinMonstroVisual, entao
-- some junto na limpeza da rodada. CanTouch desligado
-- (skinPart): ela NAO captura ninguem; quem derruba e
-- o golpe do botao, validado no servidor.
local function attachAssassinScythe(folder, character)
	local hand = character:FindFirstChild("RightHand") -- R15
		or character:FindFirstChild("Right Arm") -- R6
		or character:FindFirstChild("RightLowerArm")
	if not hand then return end

	local wood = Color3.fromRGB(92, 66, 40) -- madeira gasta
	local bladeColor = Color3.fromRGB(158, 162, 168) -- metal gasto

	-- 1.0.5 (item 5, print do teste): a foice antiga era
	-- um PALITO FINO -- cabo de 0,18 de grossura e
	-- lamina de 5 pedacinhos de 0,28; de costas, no
	-- print, ela lia como uma LINHA atras do monstro.
	-- Refeita MAIOR E LEGIVEL, no mesmo padrao da foice
	-- grande do Espantalho: cabo grosso de 3,6, anel e
	-- bico maiores e lamina de 6 pedacos LARGOS (0,5 de
	-- altura x 1,35 de comprimento) num arco de raio
	-- 0,85. Continua soldada NA MAO DIREITA, inclinada
	-- em posicao de uso, e todas as pecas mantem o
	-- prefixo "Foice" (o brilho do golpe cobre a arma
	-- inteira, como sempre).
	-- Cabo atravessando a mao, inclinado para frente.
	local handle = skinPart(folder, "FoiceCabo",
		Vector3.new(0.26, 3.6, 0.26), wood, Enum.PartType.Cylinder)
	handle.Material = Enum.Material.Wood
	weldTo(handle, hand, CFrame.new(0, 0.75, -0.45)
		* CFrame.Angles(math.rad(55), 0, math.rad(90)))

	-- ANEL de metal abracando o cabo bem embaixo da
	-- lamina e BICO traseiro na base dela (a "cabeca"
	-- completa da foice, da 1.0.4) -- agora maiores,
	-- acompanhando o cabo novo.
	local ring = skinPart(folder, "FoiceAnel",
		Vector3.new(0.42, 0.44, 0.42), bladeColor, Enum.PartType.Cylinder)
	ring.Material = Enum.Material.Metal
	weldTo(ring, hand, CFrame.new(0, 2.02, -0.45)
		* CFrame.Angles(math.rad(55), 0, math.rad(90)))
	local spike = skinPart(folder, "FoiceBico",
		Vector3.new(0.13, 0.45, 0.8), bladeColor)
	spike.Material = Enum.Material.Metal
	weldTo(spike, hand, CFrame.new(0, 2.22, 0.14)
		* CFrame.Angles(math.rad(35), 0, 0))

	-- Lamina curva: 6 pecas LARGAS em arco na ponta de
	-- cima do cabo -- silhueta de foice de verdade,
	-- legivel de frente, de lado e de costas.
	for i = 0, 5 do
		local angle = i * 20 -- graus de curva de cada pedaco
		local piece = skinPart(folder, "FoiceLamina",
			Vector3.new(0.13, 0.5, 1.35), bladeColor)
		piece.Material = Enum.Material.Metal
		weldTo(piece, hand, CFrame.new(
			0,
			2.08 + math.sin(math.rad(angle)) * 0.85,
			-0.45 - (1 - math.cos(math.rad(angle))) * 0.85 - i * 0.24
		) * CFrame.Angles(math.rad(55 + angle), 0, 0))
	end
end

-- FOICE COMPRIDA do Espantalho da Colheita (so nessa
-- skin; as outras usam a foice padrao, mais curta):
-- cabo comprido de madeira gasto segurado
-- na mao direita, inclinado, com lamina curva de metal
-- feita de pecinhas em arco na ponta. Terror sem gore.
-- Tambem fica na pasta SkinMonstroVisual: some na limpeza.
local function attachScythe(folder, character)
	local hand = character:FindFirstChild("RightHand") -- R15
		or character:FindFirstChild("Right Arm") -- R6
		or character:FindFirstChild("RightLowerArm")
	if not hand then return end

	local wood = Color3.fromRGB(92, 66, 40) -- madeira gasta
	local bladeColor = Color3.fromRGB(158, 162, 168) -- metal gasto

	-- Cabo comprido atravessando a mao, inclinado para frente.
	-- 1.0.5 (item 5): lamina um pouco mais larga/comprida
	-- para acompanhar o novo padrao de legibilidade da
	-- foice padrao (a do Espantalho continua a maior).
	local handle = skinPart(folder, "FoiceCabo",
		Vector3.new(0.24, 4.4, 0.24), wood, Enum.PartType.Cylinder)
	handle.Material = Enum.Material.Wood
	weldTo(handle, hand, CFrame.new(0, 0.9, -0.5)
		* CFrame.Angles(math.rad(55), 0, math.rad(90)))

	-- Lamina curva: 5 pecinhas em arco na ponta de cima do cabo.
	for i = 0, 4 do
		local angle = i * 24 -- graus de curva de cada pedaco
		local piece = skinPart(folder, "FoiceLamina",
			Vector3.new(0.12, 0.44, 1.2), bladeColor)
		piece.Material = Enum.Material.Metal
		weldTo(piece, hand, CFrame.new(
			0,
			2.55 + math.sin(math.rad(angle)) * 0.85,
			-0.5 - (1 - math.cos(math.rad(angle))) * 0.85 - i * 0.28
		) * CFrame.Angles(math.rad(55 + angle), 0, 0))
	end
end

-- ESPADAS DO HACKER X1 (1.0, refeito a pedido do filho):
-- o Hacker NAO usa mais a foice padrao: ele luta com
-- DUAS ESPADAS VERDES de energia glitch, UMA EM CADA
-- MAO, e o golpe dele (ATACAR) balanca as espadas.
-- As pecas comecam com "Foice" DE PROPOSITO (ex.:
-- "FoiceEspadaLamina"): o brilho do golpe procura esse
-- comeco de nome, entao o flash do ATACAR cobre as
-- espadas sem mudar a funcao do efeito. CanTouch
-- desligado (skinPart): quem derruba e o golpe do
-- botao, validado no servidor, nunca o encostar da
-- lamina.
local function attachHackerSwords(folder, character)
	local bladeGreen = Color3.fromRGB(64, 255, 130) -- verde neon glitch
	local darkGrip = Color3.fromRGB(12, 14, 16) -- cabo preto

	local function buildSword(hand, sideSign)
		if not hand then return end
		-- Cabo atravessando a mao, inclinado para a frente.
		local grip = skinPart(folder, "FoiceEspadaCabo",
			Vector3.new(0.16, 1.1, 0.16), darkGrip)
		grip.Material = Enum.Material.Metal
		weldTo(grip, hand, CFrame.new(0, 0.3, -0.25)
			* CFrame.Angles(math.rad(70), 0, 0))
		-- Guarda da espada (travessao curto).
		local guard = skinPart(folder, "FoiceEspadaGuarda",
			Vector3.new(0.62, 0.14, 0.14), Color3.fromRGB(30, 90, 48))
		guard.Material = Enum.Material.Metal
		weldTo(guard, hand, CFrame.new(0, 0.82, -0.62)
			* CFrame.Angles(math.rad(70), 0, 0))
		-- Lamina de energia: 3 segmentos verdes neon
		-- subindo da guarda, com um "pixel" falhado no
		-- meio (o glitch da lamina).
		for i = 0, 2 do
			local segment = skinPart(folder, "FoiceEspadaLamina",
				Vector3.new(0.1, 0.85, 0.3), bladeGreen)
			segment.Material = Enum.Material.Neon
			local glitchOffset = if i == 1 then 0.09 * sideSign else 0
			weldTo(segment, hand, CFrame.new(
				glitchOffset,
				1.15 + i * 0.78,
				-0.62 - i * 0.28
			) * CFrame.Angles(math.rad(70), 0, 0))
		end
		-- Ponta da espada.
		local tip = skinPart(folder, "FoiceEspadaPonta",
			Vector3.new(0.1, 0.5, 0.22), bladeGreen)
		tip.Material = Enum.Material.Neon
		weldTo(tip, hand, CFrame.new(0, 3.55, -1.48)
			* CFrame.Angles(math.rad(70), 0, 0))
	end

	buildSword(character:FindFirstChild("RightHand")
		or character:FindFirstChild("Right Arm")
		or character:FindFirstChild("RightLowerArm"), 1)
	buildSword(character:FindFirstChild("LeftHand")
		or character:FindFirstChild("Left Arm")
		or character:FindFirstChild("LeftLowerArm"), -1)
end

-- ==========================================
-- ARMAS PROPRIAS DE CADA ASSASSINO (1.0.4, item 12)
-- Fim da "foice para todo mundo": cada assassino tem
-- o item DELE na mao, como nos posteres. TODAS as
-- pecas comecam com "Foice" DE PROPOSITO: o brilho do
-- golpe (ATACAR) procura esse comeco de nome, entao o
-- flash cobre qualquer arma sem mudar o efeito. Quem
-- derruba e o golpe do botao validado no servidor,
-- nunca o encostar da arma (CanTouch desligado).
-- ==========================================
local function monsterHand(character, side)
	return character:FindFirstChild(side .. "Hand")
		or character:FindFirstChild(side .. " Arm")
		or character:FindFirstChild(side .. "LowerArm")
end

-- MARTELO DO PALHACO DA NEBLINA: cabo gasto + cabecao
-- de brinquedo de terror com as duas faces brancas.
local function attachClownHammer(folder, character)
	local hand = monsterHand(character, "Right")
	if not hand then return end
	local handle = skinPart(folder, "FoiceMarteloCabo",
		Vector3.new(0.22, 2.3, 0.22), Color3.fromRGB(70, 52, 34),
		Enum.PartType.Cylinder)
	handle.Material = Enum.Material.Wood
	weldTo(handle, hand, CFrame.new(0, 0.45, -0.3)
		* CFrame.Angles(math.rad(55), 0, math.rad(90)))
	local headH = skinPart(folder, "FoiceMarteloCabeca",
		Vector3.new(0.95, 0.95, 2.0), Color3.fromRGB(168, 44, 54))
	headH.Material = Enum.Material.SmoothPlastic
	weldTo(headH, hand, CFrame.new(0, 1.62, -0.88)
		* CFrame.Angles(math.rad(55), 0, 0))
	for _, dz in ipairs({ -1.02, 1.02 }) do
		local face = skinPart(folder, "FoiceMarteloFace",
			Vector3.new(0.8, 0.8, 0.12), Color3.fromRGB(232, 228, 220),
			Enum.PartType.Cylinder)
		weldTo(face, hand, CFrame.new(0, 1.62, -0.88 + dz)
			* CFrame.Angles(math.rad(55) + math.rad(90), 0, 0))
	end
end

-- BENGALA DOCE DO GREEN: bengala gigante branca com
-- listras vermelhas e a curva no topo, item natalino.
local function attachCandyCane(folder, character)
	local hand = monsterHand(character, "Right")
	if not hand then return end
	local white = Color3.fromRGB(245, 245, 245)
	local red = Color3.fromRGB(200, 40, 50)
	-- 1.0.5 (item 5): cabo da bengala um pouco mais
	-- grosso, no mesmo padrao de legibilidade das
	-- outras armas (a cabeca do martelo do Palhaco e o
	-- porrete do Ogro ja eram grandes e ficaram).
	local shaft = skinPart(folder, "FoiceBengalaCabo",
		Vector3.new(0.27, 2.7, 0.27), white, Enum.PartType.Cylinder)
	weldTo(shaft, hand, CFrame.new(0, 0.5, -0.3)
		* CFrame.Angles(math.rad(55), 0, math.rad(90)))
	for i = 0, 3 do
		local stripe = skinPart(folder, "FoiceBengalaListra",
			Vector3.new(0.26, 0.3, 0.26), red, Enum.PartType.Cylinder)
		weldTo(stripe, hand, CFrame.new(0, -0.35 + i * 0.62, 0.02 - i * 0.35)
			* CFrame.Angles(math.rad(55), 0, math.rad(90)))
	end
	-- A curva do topo: 4 pecinhas em arco, igual a
	-- tecnica da lamina da foice.
	for i = 0, 3 do
		local angle = i * 32
		local piece = skinPart(folder, "FoiceBengalaCurva",
			Vector3.new(0.22, 0.5, 0.22),
			if i % 2 == 0 then white else red, Enum.PartType.Cylinder)
		weldTo(piece, hand, CFrame.new(
			0,
			1.95 + math.sin(math.rad(angle)) * 0.42,
			-0.95 - (1 - math.cos(math.rad(angle))) * 0.42 - i * 0.1
		) * CFrame.Angles(math.rad(55 + angle), 0, math.rad(90)))
	end
end

-- CLAVA DO OGRO SOMBRO: porrete grosso de madeira com
-- nos e espinhos de pedra, do tamanho do grandao.
local function attachOgreClub(folder, character)
	local hand = monsterHand(character, "Right")
	if not hand then return end
	local wood = Color3.fromRGB(84, 62, 38)
	for i = 0, 2 do
		local seg = skinPart(folder, "FoiceClava",
			Vector3.new(0.34 + i * 0.16, 1.05, 0.34 + i * 0.16),
			wood, Enum.PartType.Cylinder)
		seg.Material = Enum.Material.Wood
		weldTo(seg, hand, CFrame.new(0, 0.35 + i * 0.85, -0.2 - i * 0.48)
			* CFrame.Angles(math.rad(55), 0, math.rad(90)))
	end
	for i, off in ipairs({ { 0.3, 2.2, -1.15 }, { -0.28, 1.7, -0.85 },
		{ 0.05, 2.55, -1.35 } }) do
		local spikeC = skinPart(folder, "FoiceClavaEspinho",
			Vector3.new(0.2, 0.42, 0.2), Color3.fromRGB(120, 112, 96))
		spikeC.Material = Enum.Material.Slate
		weldTo(spikeC, hand, CFrame.new(off[1], off[2], off[3])
			* CFrame.Angles(math.rad(20 * i), 0, math.rad(15 * i)))
	end
end

-- GARRAS DA VAMPIRA DA LUA: ela NAO segura arma -- o
-- ataque dela e com as garras (3 lamininhas em leque
-- em cada mao) e as presas na boca.
local function attachVampireClaws(folder, character)
	for _, side in ipairs({ "Left", "Right" }) do
		local hand = monsterHand(character, side)
		if hand then
			for i = -1, 1 do
				-- 1.0.5 (item 5): garras um pouco maiores
				-- para lerem na mao mesmo de longe (a
				-- Vampira nao tem arma de mao: a arma
				-- DELA sao as garras e as presas).
				local claw = skinPart(folder, "FoiceGarra",
					Vector3.new(0.1, 0.95, 0.2),
					Color3.fromRGB(226, 220, 200))
				claw.Material = Enum.Material.Metal
				weldTo(claw, hand, CFrame.new(i * 0.22, -0.35, -0.3)
					* CFrame.Angles(math.rad(115), 0, math.rad(i * 14)))
			end
		end
	end
end

-- ==========================================
-- MOCHILAS (0.7, classificadas na 0.8)
-- Mochila modelada por pecas e soldada nas costas.
-- Sao 4 modelos, UM equipado por vez (atributo
-- MochilaEquipada):
-- * "MirrorBranca" / "MirrorPreta": Mirror Backpack de
--   ESPELHO, a lendaria EXCLUSIVA ROBUX. Corpo rigido,
--   espelho grande de vidro atras e neon azul. A BRANCA
--   e a principal (referencia de Junior); a PRETA e a
--   variante do mesmo pacote premium.
-- * "MochilaRetrovisor" (MOEDINHAS, 5.000): corpo preto
--   com uma TELINHA nas costas, tipo retrovisor digital.
-- * "MochilaCamera" (GRATIS, evento de login diario):
--   corpo preto com CAMERA/LENTE azul nas costas.
-- A funcao "ver atras" das tres NAO e reflexo de verdade
-- (reflexo em tempo real pesa demais no Roblox): quem
-- esta com QUALQUER mochila equipada ganha o botao
-- ESPELHO na partida, que vira a camera para tras.
-- ==========================================
local function removeBackpack(player)
	local character = player.Character
	if not character then return end
	local old = character:FindFirstChild("MirrorBackpackVisual")
	if old then old:Destroy() end
end

local function attachBackpack(player)
	removeBackpack(player)
	local character = player.Character
	if not character then return end
	local torso = character:FindFirstChild("UpperTorso")
		or character:FindFirstChild("Torso")
	if not torso then return end

	local variant = player:GetAttribute("MochilaEquipada")
	-- So a Mirror BRANCA e clara; camera, retrovisor e a
	-- variante PRETA da Mirror usam o corpo preto.
	local isBlack = variant ~= "MirrorBranca"
	local bodyColor = if isBlack
		then Color3.fromRGB(24, 24, 32) else Color3.fromRGB(238, 240, 244)
	local trimColor = if isBlack
		then Color3.fromRGB(10, 10, 14) else Color3.fromRGB(198, 204, 214)
	local neonBlue = Color3.fromRGB(70, 170, 255)

	local folder = Instance.new("Folder")
	folder.Name = "MirrorBackpackVisual"
	folder.Parent = character

	local backZ = torso.Size.Z / 2

	-- Corpo rigido da mochila, grudado nas costas (+Z = costas).
	local body = skinPart(folder, "MochilaCorpo",
		Vector3.new(1.7, 2.0, 0.65), bodyColor)
	weldTo(body, torso, CFrame.new(0, 0.05, backZ + 0.4))

	if variant == "MochilaCamera" then
		-- CAMERA: placa escura atras, lente redonda de
		-- vidro azul no alto e anel de neon em volta dela.
		local plate = skinPart(folder, "MochilaPlacaCamera",
			Vector3.new(1.28, 1.62, 0.08), trimColor)
		weldTo(plate, torso, CFrame.new(0, 0.12, backZ + 0.74))
		local ring = skinPart(folder, "MochilaCameraAnel",
			Vector3.new(0.78, 0.1, 0.78), neonBlue, Enum.PartType.Cylinder)
		ring.Material = Enum.Material.Neon
		weldTo(ring, torso, CFrame.new(0, 0.52, backZ + 0.8)
			* CFrame.Angles(math.rad(90), 0, 0))
		local lens = skinPart(folder, "MochilaCameraLente",
			Vector3.new(0.58, 0.16, 0.58), Color3.fromRGB(30, 60, 110),
			Enum.PartType.Cylinder)
		lens.Material = Enum.Material.Glass
		weldTo(lens, torso, CFrame.new(0, 0.52, backZ + 0.82)
			* CFrame.Angles(math.rad(90), 0, 0))
		local dot = skinPart(folder, "MochilaCameraPonto",
			Vector3.new(0.16, 0.16, 0.16), Color3.fromRGB(200, 40, 50),
			Enum.PartType.Ball)
		dot.Material = Enum.Material.Neon
		weldTo(dot, torso, CFrame.new(0.45, -0.45, backZ + 0.8))
	elseif variant == "MochilaRetrovisor" then
		-- RETROVISOR: TELINHA acesa nas costas com moldura
		-- de neon azul e uma camerazinha no topo.
		local screen = skinPart(folder, "MochilaTela",
			Vector3.new(1.2, 1.0, 0.1), Color3.fromRGB(150, 205, 255))
		screen.Material = Enum.Material.Glass
		screen.Transparency = 0.15
		weldTo(screen, torso, CFrame.new(0, 0.05, backZ + 0.76))
		for _, y in ipairs({ 0.6, -0.5 }) do
			local strip = skinPart(folder, "MochilaNeon",
				Vector3.new(1.32, 0.09, 0.12), neonBlue)
			strip.Material = Enum.Material.Neon
			weldTo(strip, torso, CFrame.new(0, y, backZ + 0.76))
		end
		for _, x in ipairs({ -0.66, 0.66 }) do
			local strip = skinPart(folder, "MochilaNeon",
				Vector3.new(0.09, 1.02, 0.12), neonBlue)
			strip.Material = Enum.Material.Neon
			weldTo(strip, torso, CFrame.new(x, 0.05, backZ + 0.76))
		end
		local cam = skinPart(folder, "MochilaRetrovisorCamera",
			Vector3.new(0.3, 0.22, 0.3), trimColor, Enum.PartType.Cylinder)
		weldTo(cam, torso, CFrame.new(0, 0.88, backZ + 0.72)
			* CFrame.Angles(math.rad(90), 0, 0))
	else
		-- MIRROR (branca ou preta): o ESPELHO grande, placa
		-- de vidro claro na parte de tras.
		local mirror = skinPart(folder, "MochilaEspelho",
			Vector3.new(1.28, 1.62, 0.1), Color3.fromRGB(178, 222, 255))
		mirror.Material = Enum.Material.Glass
		mirror.Transparency = 0.25
		weldTo(mirror, torso, CFrame.new(0, 0.12, backZ + 0.76))

		-- Moldura de neon azul em volta do espelho.
		for _, y in ipairs({ 0.95, -0.71 }) do
			local strip = skinPart(folder, "MochilaNeon",
				Vector3.new(1.4, 0.1, 0.12), neonBlue)
			strip.Material = Enum.Material.Neon
			weldTo(strip, torso, CFrame.new(0, y, backZ + 0.76))
		end
		for _, x in ipairs({ -0.7, 0.7 }) do
			local strip = skinPart(folder, "MochilaNeon",
				Vector3.new(0.1, 1.56, 0.12), neonBlue)
			strip.Material = Enum.Material.Neon
			weldTo(strip, torso, CFrame.new(x, 0.12, backZ + 0.76))
		end
	end

	-- Bolsinhos laterais e alcinha de cima.
	for _, x in ipairs({ -0.98, 0.98 }) do
		local pocket = skinPart(folder, "MochilaBolso",
			Vector3.new(0.36, 0.95, 0.55), trimColor)
		weldTo(pocket, torso, CFrame.new(x, -0.25, backZ + 0.4))
	end
	local handle = skinPart(folder, "MochilaAlca",
		Vector3.new(0.7, 0.18, 0.3), trimColor)
	weldTo(handle, torso, CFrame.new(0, 1.22, backZ + 0.4))

	-- Alcas nos ombros, na frente do peito.
	for _, x in ipairs({ -0.55, 0.55 }) do
		local strap = skinPart(folder, "MochilaAlcaOmbro",
			Vector3.new(0.3, 1.7, 0.12), trimColor)
		weldTo(strap, torso, CFrame.new(x, 0.1, -(backZ + 0.08)))
	end
end

-- ==========================================
-- PERSONAGEM DE INCLUSAO: "Inclusao TEA" (0.8)
-- Sobrevivente GRATIS para todo mundo, criado a pedido
-- de Junior para falar de inclusao e respeito dentro do
-- jogo. Tratamento serio: ele e um amiguinho jogando
-- junto, NUNCA monstro e NUNCA piada.
-- Visual por pecinhas, na pasta SkinVitimaVisual:
-- * Cordao de GIRASSOL no pescoco/peito: cordao verde
--   com florzinhas amarelas e um cartaozinho (cracha).
--   O girassol e o simbolo das deficiencias ocultas.
-- * FONE ABAFADOR sobre as orelhas: duas conchas com
--   arco, em cor calma (verde-agua).
-- * ROUPA de cores calmas: moletom azul claro por cima
--   do tronco e calca neutra nas pernas, sem exagero.
-- A pasta e destruida ao desequipar, ao virar monstro
-- e na limpeza entre rodadas (e recolocada no lobby se
-- continuar equipada). Nao mexe no sistema de monstro.
-- ==========================================
local function removeInclusionSkin(player)
	local character = player.Character
	if not character then return end
	local old = character:FindFirstChild("SkinVitimaVisual")
	if old then old:Destroy() end
end

local function attachInclusionSkin(player)
	removeInclusionSkin(player)
	local character = player.Character
	if not character then return end
	local head = character:FindFirstChild("Head")
	local torso = character:FindFirstChild("UpperTorso")
		or character:FindFirstChild("Torso")
	if not head or not torso then return end

	local folder = Instance.new("Folder")
	folder.Name = "SkinVitimaVisual"
	folder.Parent = character

	local calmBlue = Color3.fromRGB(140, 190, 225) -- moletom azul claro
	local calmTeal = Color3.fromRGB(110, 200, 185) -- verde-agua do fone
	local pantsColor = Color3.fromRGB(105, 110, 120) -- calca neutra
	local cordGreen = Color3.fromRGB(52, 148, 66) -- cordao verde
	local flowerYellow = Color3.fromRGB(250, 205, 50) -- girassol
	local flowerCenter = Color3.fromRGB(110, 74, 34)

	-- MOLETOM: caixinha um pouco maior que o tronco,
	-- vestida por cima dele.
	local hoodie = skinPart(folder, "MoletomCalmo",
		Vector3.new(torso.Size.X + 0.28, torso.Size.Y + 0.18, torso.Size.Z + 0.28),
		calmBlue)
	hoodie.Material = Enum.Material.Fabric
	weldTo(hoodie, torso, CFrame.new(0, 0, 0))

	-- CALCA NEUTRA: caixinha em cada perna (R6 e R15).
	for _, legName in ipairs({
		"LeftLeg", "RightLeg", -- R6
		"LeftUpperLeg", "RightUpperLeg", -- R15
	}) do
		local leg = character:FindFirstChild(legName)
		if leg then
			local pants = skinPart(folder, "CalcaNeutra",
				Vector3.new(leg.Size.X + 0.2, leg.Size.Y + 0.08, leg.Size.Z + 0.2),
				pantsColor)
			pants.Material = Enum.Material.Fabric
			weldTo(pants, leg, CFrame.new(0, 0, 0))
		end
	end

	-- FONE ABAFADOR: arco por cima da cabeca e uma
	-- concha em cada orelha, em verde-agua tranquilo.
	local band = skinPart(folder, "FoneArco",
		Vector3.new(head.Size.X + 0.55, 0.24, 0.55), calmTeal)
	weldTo(band, head, CFrame.new(0, head.Size.Y / 2 + 0.14, 0))
	for _, side in ipairs({ -1, 1 }) do
		-- Cilindro no Roblox tem o eixo no X: sem girar,
		-- o disco ja fica de lado, tampando a orelha.
		local shell = skinPart(folder, "FoneConcha",
			Vector3.new(0.3, 0.9, 0.9), calmTeal, Enum.PartType.Cylinder)
		weldTo(shell, head, CFrame.new(side * (head.Size.X / 2 + 0.14), 0.05, 0))
		local cushion = skinPart(folder, "FoneAlmofada",
			Vector3.new(0.16, 0.66, 0.66), Color3.fromRGB(70, 130, 122),
			Enum.PartType.Cylinder)
		weldTo(cushion, head, CFrame.new(side * (head.Size.X / 2 + 0.02), 0.05, 0))
	end

	-- CORDAO DE GIRASSOL: faixa verde atravessada na
	-- frente do peito (a frente do tronco e o lado -Z).
	local frontZ = -(torso.Size.Z / 2 + 0.2)
	local strap = skinPart(folder, "CordaoGirassol",
		Vector3.new(0.3, torso.Size.Y * 1.02, 0.1), cordGreen)
	strap.Material = Enum.Material.Fabric
	weldTo(strap, torso, CFrame.new(0, 0, frontZ)
		* CFrame.Angles(0, 0, math.rad(28)))

	-- Florzinhas amarelas ao longo do cordao: disquinho
	-- amarelo com miolinho marrom, tudo simples.
	for i = -2, 2 do
		local t = i * 0.22 -- posicao ao longo da faixa
		local flowerPos = CFrame.new(
			-math.sin(math.rad(28)) * t * torso.Size.Y,
			math.cos(math.rad(28)) * t * torso.Size.Y,
			frontZ - 0.06)
		-- Girar no Y poe o eixo do cilindro no Z:
		-- o disquinho fica de frente, como uma flor.
		local petals = skinPart(folder, "GirassolFlor",
			Vector3.new(0.07, 0.34, 0.34), flowerYellow, Enum.PartType.Cylinder)
		weldTo(petals, torso, flowerPos * CFrame.Angles(0, math.rad(90), 0))
		local center = skinPart(folder, "GirassolMiolo",
			Vector3.new(0.09, 0.17, 0.17), flowerCenter, Enum.PartType.Cylinder)
		weldTo(center, torso, flowerPos * CFrame.Angles(0, math.rad(90), 0))
	end

	-- CRACHA/cartaozinho pendurado na ponta do cordao.
	local badge = skinPart(folder, "CrachaInclusao",
		Vector3.new(0.58, 0.78, 0.07), Color3.fromRGB(245, 245, 240))
	weldTo(badge, torso, CFrame.new(0.42, -torso.Size.Y / 2 + 0.42, frontZ - 0.05)
		* CFrame.Angles(0, 0, math.rad(-6)))
	local badgeStripe = skinPart(folder, "CrachaFaixa",
		Vector3.new(0.58, 0.2, 0.08), flowerYellow)
	weldTo(badgeStripe, torso, CFrame.new(0.42, -torso.Size.Y / 2 + 0.68, frontZ - 0.05)
		* CFrame.Angles(0, 0, math.rad(-6)))
end

-- ==========================================
-- SKINS DE SOBREVIVENTE + PODER ESPECIAL (0.9.2)
-- Cada skin de sobrevivente equipada da UM poder
-- especial proprio (ver SURVIVOR_SKINS). O poder vem
-- JUNTO com o personagem: gratis = poder gratis,
-- moedinhas = poder vem ao comprar, premium = poder
-- vem com o premium. NADA de vender poder separado.
-- Desbloqueios:
-- * InclusaoTEA: gratis para todos.
-- * Atleta: jogar ATLETA_ROUNDS_NEEDED rodadas (total
--   salvo em RodadasJogadasTotal).
-- * Militar: salvar MILITAR_RESCUES_NEEDED companheiro
--   (total salvo em ResgatesTotal).
-- * SkatistaNeon/Anjo/Pirata: moedinhas (COIN_SHOP).
-- * Astronauta/NinjaNeon/GuardiaoBranco: premium
--   (atributo Skin<Id>Desbloqueada, como os monstros).
-- Visual: paleta de cores (camisa/calca) + pecas de
-- assinatura simples (fuzil do Militar, asas do Anjo,
-- capacete do Astronauta), tudo na pasta
-- SkinVitimaVisual, com a mesma limpeza do TEA.
-- ==========================================
local SURVIVOR_SKINS = {
	InclusaoTEA = { Nome = "Inclusão TEA", Poder = "Foco Calmo", Recarga = 15,
		Dica = "grátis para todos" },
	Atleta = { Nome = "Atleta XR7", Poder = "Disparada", Recarga = 15,
		Dica = "jogue 3 rodadas para desbloquear" },
	Militar = { Nome = "Militar Extremo", Poder = "Escudo Tático", Recarga = 15,
		Dica = "salve 1 companheiro para desbloquear" },
	SkatistaNeon = { Nome = "Skatista Neon", Poder = "Dash de Skate", Recarga = 15,
		Dica = "compra com moedinhas na LOJA" },
	Anjo = { Nome = "Anjo Guerreiro Medieval", Poder = "Bênção", Recarga = 15,
		Dica = "compra com moedinhas na LOJA" },
	Pirata = { Nome = "Pirata", Poder = "Mapa do Tesouro", Recarga = 15,
		Dica = "compra com moedinhas na LOJA" },
	Astronauta = { Nome = "Astronauta", Poder = "Pulo Lunar", Recarga = 15,
		Dica = "é PREMIUM: compra com Robux na LOJA" },
	NinjaNeon = { Nome = "Ninja Neon", Poder = "Fumaça", Recarga = 15,
		Dica = "é PREMIUM: compra com Robux na LOJA" },
	GuardiaoBranco = { Nome = "Guardião Branco", Poder = "Investida do Escudo", Recarga = 15,
		Dica = "é PREMIUM: compra com Robux na LOJA" },
}

local function survivorUnlocked(player, skinId)
	if skinId == "InclusaoTEA" then return true end
	if skinId == "Atleta" then
		return (player:GetAttribute("RodadasJogadasTotal") or 0)
			>= ATLETA_ROUNDS_NEEDED
	end
	if skinId == "Militar" then
		return (player:GetAttribute("ResgatesTotal") or 0)
			>= MILITAR_RESCUES_NEEDED
	end
	return player:GetAttribute("Skin" .. skinId .. "Desbloqueada") == true
end

-- Paleta de cores de cada skin (camisa, calca e um
-- detalhe neon/dourado quando combina com o personagem).
local SURVIVOR_PALETTES = {
	Atleta = { Torso = Color3.fromRGB(196, 30, 42),
		Pernas = Color3.fromRGB(245, 245, 240) },
	Militar = { Torso = Color3.fromRGB(74, 84, 52),
		Pernas = Color3.fromRGB(88, 78, 58) },
	SkatistaNeon = { Torso = Color3.fromRGB(30, 28, 40),
		Pernas = Color3.fromRGB(96, 52, 140),
		Faixa = Color3.fromRGB(64, 224, 208) },
	Anjo = { Torso = Color3.fromRGB(232, 228, 218),
		Pernas = Color3.fromRGB(210, 205, 195),
		Faixa = Color3.fromRGB(255, 205, 80) },
	Pirata = { Torso = Color3.fromRGB(52, 62, 92),
		Pernas = Color3.fromRGB(96, 70, 46) },
	Astronauta = { Torso = Color3.fromRGB(238, 240, 244),
		Pernas = Color3.fromRGB(220, 224, 230) },
	NinjaNeon = { Torso = Color3.fromRGB(22, 22, 30),
		Pernas = Color3.fromRGB(18, 18, 24),
		Faixa = Color3.fromRGB(80, 255, 140) },
	GuardiaoBranco = { Torso = Color3.fromRGB(240, 240, 238),
		Pernas = Color3.fromRGB(198, 200, 205),
		Faixa = Color3.fromRGB(255, 196, 64) },
}

-- Aplica o visual da skin de sobrevivente equipada
-- (SkinVitima). TEA usa o visual completo dele; as
-- outras usam a paleta + pecas de assinatura. Sem
-- skin (NENHUMA), so limpa a pasta e nao poe nada.
local function attachSurvivorSkin(player)
	local skinId = player:GetAttribute("SkinVitima") or "NENHUMA"
	if skinId == "InclusaoTEA" then
		attachInclusionSkin(player)
		return
	end
	removeInclusionSkin(player) -- a pasta SkinVitimaVisual e a mesma
	if skinId == "NENHUMA" then return end
	local palette = SURVIVOR_PALETTES[skinId]
	if not palette then return end

	local character = player.Character
	if not character then return end
	local torso = character:FindFirstChild("UpperTorso")
		or character:FindFirstChild("Torso")
	if not torso then return end

	local folder = Instance.new("Folder")
	folder.Name = "SkinVitimaVisual"
	folder.Parent = character

	-- CAMISA: caixinha vestida por cima do tronco.
	local shirt = skinPart(folder, "CamisaSkin",
		Vector3.new(torso.Size.X + 0.26, torso.Size.Y + 0.16,
			torso.Size.Z + 0.26), palette.Torso)
	shirt.Material = Enum.Material.Fabric
	weldTo(shirt, torso, CFrame.new(0, 0, 0))

	-- FAIXA de destaque no peito (neon ou dourada).
	if palette.Faixa then
		local stripe = skinPart(folder, "FaixaSkin",
			Vector3.new(torso.Size.X + 0.3, 0.34, 0.1), palette.Faixa)
		stripe.Material = Enum.Material.Neon
		weldTo(stripe, torso,
			CFrame.new(0, 0.22, -(torso.Size.Z / 2 + 0.1)))
	end

	-- CALCA: caixinha em cada perna (R6 e R15).
	-- 1.3.0: no R6 as pernas chamam "Left Leg"/"Right Leg"
	-- (COM espaco) -- sem esses nomes na lista, avatar R6
	-- ficava sem a calca da skin.
	for _, legName in ipairs({
		"LeftLeg", "RightLeg",
		"LeftUpperLeg", "RightUpperLeg",
		"Left Leg", "Right Leg",
	}) do
		local leg = character:FindFirstChild(legName)
		if leg then
			local pants = skinPart(folder, "CalcaSkin",
				Vector3.new(leg.Size.X + 0.2, leg.Size.Y + 0.08,
					leg.Size.Z + 0.2), palette.Pernas)
			pants.Material = Enum.Material.Fabric
			weldTo(pants, leg, CFrame.new(0, 0, 0))
		end
	end

	-- PECAS DE ASSINATURA (nas costas = lado +Z; a
	-- frente do personagem e o lado -Z).
	-- 1.0 (aparencia fiel as artes de divulgacao): cada
	-- skin ganhou as pecas que aparecem na capa/posteres
	-- -- asas grandes e aureola do Anjo, mochila de
	-- tanques do Astronauta, escudo do Guardiao, chapeu
	-- do Pirata, skate do Skatista, faixa do Ninja, o "7"
	-- do Atleta e o capacete do Militar. LIMITE honesto:
	-- tudo continua sendo PECA DE BLOCO soldada (o
	-- Roblox nao deixa importar a arte 2D como roupa 3D
	-- neste sistema); o que da para prometer e a
	-- silhueta e as cores certas de cada personagem.
	local backZ = torso.Size.Z / 2
	local frontZ = -(torso.Size.Z / 2)
	local head = character:FindFirstChild("Head")
	if skinId == "Atleta" then
		-- O NUMERO 7 no peito da camisa vermelha, como na
		-- arte: um SurfaceGui com o algarismo na frente da
		-- camisa. Se no Studio o 7 aparecer nas costas,
		-- troque NormalId.Front por NormalId.Back aqui.
		local numberGui = Instance.new("SurfaceGui")
		numberGui.Name = "NumeroSete"
		numberGui.Face = Enum.NormalId.Front
		numberGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		numberGui.PixelsPerStud = 60
		numberGui.Parent = shirt
		local numberLabel = Instance.new("TextLabel")
		numberLabel.Size = UDim2.fromScale(1, 1)
		numberLabel.BackgroundTransparency = 1
		numberLabel.Text = "7"
		numberLabel.TextColor3 = Color3.fromRGB(250, 250, 250)
		numberLabel.Font = Enum.Font.GothamBlack
		numberLabel.TextScaled = true
		numberLabel.Parent = numberGui
		-- FUTEBOL NORMAL (1.0.1, correcao da familia): o
		-- XR7 NAO e de futebol americano -- nada de
		-- capacete, ombreira ou bola oval. O uniforme e
		-- de FUTEBOL: camisa vermelha 7 (paleta + numero
		-- acima), CALCAO branco (a "calca" branca da
		-- paleta cobre a coxa), MEIAO vermelho na canela
		-- e CHUTEIRA preta no pe.
		for _, side in ipairs({ "Left", "Right" }) do
			local lower = character:FindFirstChild(side .. "LowerLeg")
			-- 1.3.0: R6 usa "Left Leg"/"Right Leg" (com
			-- espaco) e nao tem pe separado: sem o fallback,
			-- meiao e chuteira nao apareciam no avatar R6.
			local leg = character:FindFirstChild(side .. "Leg")
				or character:FindFirstChild(side .. " Leg")
			local foot = character:FindFirstChild(side .. "Foot")
			-- MEIAO: R15 cobre a perna de baixo inteira;
			-- R6 cobre a metade de baixo da perna unica.
			if lower then
				local sock = skinPart(folder, "MeiaoSkin",
					Vector3.new(lower.Size.X + 0.22,
						lower.Size.Y + 0.06, lower.Size.Z + 0.22),
					Color3.fromRGB(178, 24, 34))
				sock.Material = Enum.Material.Fabric
				weldTo(sock, lower, CFrame.new(0, 0, 0))
			elseif leg then
				local sock = skinPart(folder, "MeiaoSkin",
					Vector3.new(leg.Size.X + 0.22,
						leg.Size.Y * 0.45, leg.Size.Z + 0.22),
					Color3.fromRGB(178, 24, 34))
				sock.Material = Enum.Material.Fabric
				weldTo(sock, leg,
					CFrame.new(0, -leg.Size.Y * 0.26, 0))
			end
			-- CHUTEIRA: caixinha preta no pe, um pouco
			-- comprida para a frente (a frente e o -Z).
			if foot then
				local cleat = skinPart(folder, "ChuteiraSkin",
					Vector3.new(foot.Size.X + 0.16,
						foot.Size.Y + 0.1, foot.Size.Z + 0.34),
					Color3.fromRGB(18, 18, 20))
				weldTo(cleat, foot, CFrame.new(0, -0.02, -0.1))
			elseif leg then
				local cleat = skinPart(folder, "ChuteiraSkin",
					Vector3.new(leg.Size.X + 0.14, 0.36,
						leg.Size.Z + 0.3),
					Color3.fromRGB(18, 18, 20))
				weldTo(cleat, leg, CFrame.new(0,
					-leg.Size.Y / 2 + 0.17, -0.08))
			end
		end
		-- BOLA DE FUTEBOL normal ao lado do pe direito:
		-- bola branca redonda com manchinhas pretas,
		-- soldada com Weld COMUM (e nao WeldConstraint)
		-- de proposito: a Disparada anima o C0 dessa
		-- solda para a bola QUICAR e GIRAR no drible
		-- (ver animateDribbleBall). Some junto com a
		-- pasta SkinVitimaVisual, como tudo da skin.
		-- 1.3.0 (XR7 "nao funcionava"): no avatar R6 nao
		-- existe "RightFoot" nem "RightLeg" -- a perna
		-- chama "Right Leg". Sem o fallback, a BOLA nunca
		-- era criada no R6 e a Disparada perdia o drible
		-- (a familia testou e achou o poder quebrado).
		local ballAnchor = character:FindFirstChild("RightFoot")
			or character:FindFirstChild("RightLeg")
			or character:FindFirstChild("Right Leg")
		if ballAnchor then
			local ball = skinPart(folder, "BolaFutebol",
				Vector3.new(1.05, 1.05, 1.05),
				Color3.fromRGB(245, 245, 245), Enum.PartType.Ball)
			local ballOffset = CFrame.new(1.0,
				0.52 - ballAnchor.Size.Y / 2, 0.05)
			ball.CFrame = ballAnchor.CFrame * ballOffset
			local ballWeld = Instance.new("Weld")
			ballWeld.Name = "BolaFutebolSolda"
			ballWeld.Part0 = ballAnchor
			ballWeld.Part1 = ball
			ballWeld.C0 = ballOffset
			ballWeld.Parent = ball
			-- Manchinhas pretas (os pentagonos da bola,
			-- em bolinhas pretas na superficie).
			for _, dir in ipairs({
				Vector3.new(1, 0.3, 0), Vector3.new(-0.8, 0.5, 0.4),
				Vector3.new(0.2, 1, -0.3), Vector3.new(0.3, -0.4, 1),
				Vector3.new(-0.3, -0.6, -0.8), Vector3.new(0, 0.2, -1),
			}) do
				local spot = skinPart(folder, "BolaMancha",
					Vector3.new(0.3, 0.3, 0.3),
					Color3.fromRGB(20, 20, 22), Enum.PartType.Ball)
				weldTo(spot, ball, CFrame.new(dir.Unit * 0.46))
			end
		end
	elseif skinId == "Militar" then
		-- Fuzil atravessado nas costas (so visual).
		local rifle = skinPart(folder, "FuzilCostas",
			Vector3.new(0.34, 2.7, 0.34), Color3.fromRGB(28, 28, 32))
		weldTo(rifle, torso, CFrame.new(0.25, 0, backZ + 0.24)
			* CFrame.Angles(0, 0, math.rad(24)))
		-- Capacete militar (meia-bola verde por cima da cabeca).
		if head then
			local helmet = skinPart(folder, "CapaceteMilitar",
				Vector3.new(head.Size.X + 0.34, head.Size.Y * 0.72,
					head.Size.Z + 0.34),
				Color3.fromRGB(64, 74, 44), Enum.PartType.Ball)
			helmet.Material = Enum.Material.Metal
			weldTo(helmet, head, CFrame.new(0, 0.22, 0))
		end
		-- Bolsinhos de peito (dois quadradinhos de farda).
		for _, x in ipairs({ -0.45, 0.45 }) do
			local pouch = skinPart(folder, "BolsoMilitar",
				Vector3.new(0.5, 0.55, 0.14), Color3.fromRGB(64, 72, 44))
			pouch.Material = Enum.Material.Fabric
			weldTo(pouch, torso, CFrame.new(x, -0.15, frontZ - 0.12))
		end
		-- 1.0.4 (item 15): o COLETE tatico escuro do
		-- poster, por cima da farda.
		local vest = skinPart(folder, "ColeteMilitar",
			Vector3.new(torso.Size.X * 0.82, torso.Size.Y * 0.7, 0.14),
			Color3.fromRGB(44, 48, 36))
		vest.Material = Enum.Material.Fabric
		weldTo(vest, torso, CFrame.new(0, 0.05, frontZ - 0.1))
	elseif skinId == "SkatistaNeon" then
		-- 1.0.4 (item 15): o BONE virado do poster (aba
		-- para tras), com a barrinha neon da roupa dele.
		if head then
			local capTop = skinPart(folder, "BoneSkatista",
				Vector3.new(head.Size.X + 0.24, head.Size.Y * 0.5,
					head.Size.Z + 0.24), Color3.fromRGB(24, 22, 32),
				Enum.PartType.Ball)
			weldTo(capTop, head, CFrame.new(0, 0.3, 0))
			local capBrim = skinPart(folder, "BoneSkatistaAba",
				Vector3.new(0.95, 0.1, 0.8),
				Color3.fromRGB(64, 224, 208))
			capBrim.Material = Enum.Material.Neon
			weldTo(capBrim, head, CFrame.new(0, 0.28,
				head.Size.Z / 2 + 0.3))
		end
		-- Skate embaixo do pe direito (prancha fina +
		-- rodinhas), como na arte dele.
		local foot = character:FindFirstChild("RightFoot")
			or character:FindFirstChild("RightLeg")
			or character:FindFirstChild("RightLowerLeg")
		if foot then
			local board = skinPart(folder, "SkatePrancha",
				Vector3.new(0.85, 0.12, 2.3), Color3.fromRGB(24, 22, 30))
			weldTo(board, foot, CFrame.new(0, -foot.Size.Y / 2 - 0.1, -0.2))
			local stripeB = skinPart(folder, "SkateFaixa",
				Vector3.new(0.87, 0.13, 0.5),
				Color3.fromRGB(64, 224, 208))
			stripeB.Material = Enum.Material.Neon
			weldTo(stripeB, foot, CFrame.new(0, -foot.Size.Y / 2 - 0.1, -0.2))
			for _, dz in ipairs({ -0.75, 0.4 }) do
				local wheel = skinPart(folder, "SkateRoda",
					Vector3.new(0.2, 0.34, 0.34),
					Color3.fromRGB(240, 120, 200), Enum.PartType.Cylinder)
				weldTo(wheel, foot, CFrame.new(0,
					-foot.Size.Y / 2 - 0.3, dz))
			end
		end
	elseif skinId == "Anjo" then
		-- Asas GRANDES em dois segmentos por lado (a arte
		-- mostra o Anjo de asas bem abertas).
		for _, side in ipairs({ -1, 1 }) do
			local wingIn = skinPart(folder, "AsaAnjo",
				Vector3.new(0.16, 2.5, 1.25),
				Color3.fromRGB(245, 245, 248))
			wingIn.Material = Enum.Material.SmoothPlastic
			weldTo(wingIn, torso, CFrame.new(side * 0.8, 0.35, backZ + 0.16)
				* CFrame.Angles(0, math.rad(side * -18), math.rad(side * 12)))
			local wingOut = skinPart(folder, "AsaAnjoPonta",
				Vector3.new(0.14, 1.9, 0.95),
				Color3.fromRGB(236, 234, 240))
			wingOut.Material = Enum.Material.SmoothPlastic
			weldTo(wingOut, torso, CFrame.new(side * 1.55, 0.75, backZ + 0.3)
				* CFrame.Angles(0, math.rad(side * -30), math.rad(side * 26)))
		end
		-- Aureola dourada flutuando sobre a cabeca.
		if head then
			local halo = skinPart(folder, "AureolaAnjo",
				Vector3.new(0.12, 1.05, 1.05),
				Color3.fromRGB(255, 205, 80), Enum.PartType.Cylinder)
			halo.Material = Enum.Material.Neon
			weldTo(halo, head, CFrame.new(0, head.Size.Y / 2 + 0.42, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
		end
		-- Peitoral de armadura medieval + cinto dourado.
		local armorPlate = skinPart(folder, "ArmaduraAnjo",
			Vector3.new(torso.Size.X * 0.78, torso.Size.Y * 0.66, 0.16),
			Color3.fromRGB(196, 198, 205))
		armorPlate.Material = Enum.Material.Metal
		weldTo(armorPlate, torso, CFrame.new(0, 0.1, frontZ - 0.14))
		local belt = skinPart(folder, "CintoAnjo",
			Vector3.new(torso.Size.X + 0.3, 0.3, torso.Size.Z + 0.3),
			Color3.fromRGB(255, 205, 80))
		belt.Material = Enum.Material.Metal
		weldTo(belt, torso, CFrame.new(0, -torso.Size.Y / 2 + 0.22, 0))
		-- 1.0.4 (item 15): a ESPADA medieval do poster na
		-- mao direita (so visual: sobrevivente nao ataca
		-- com ela; a defesa continua sendo a rasteira).
		local handA = character:FindFirstChild("RightHand")
			or character:FindFirstChild("Right Arm")
			or character:FindFirstChild("RightLowerArm")
		if handA then
			local gripA = skinPart(folder, "EspadaAnjoCabo",
				Vector3.new(0.14, 0.8, 0.14), Color3.fromRGB(70, 50, 30))
			weldTo(gripA, handA, CFrame.new(0, 0.2, -0.2)
				* CFrame.Angles(math.rad(70), 0, 0))
			local guardA = skinPart(folder, "EspadaAnjoGuarda",
				Vector3.new(0.7, 0.12, 0.12), Color3.fromRGB(255, 205, 80))
			guardA.Material = Enum.Material.Metal
			weldTo(guardA, handA, CFrame.new(0, 0.62, -0.5)
				* CFrame.Angles(math.rad(70), 0, 0))
			local bladeA = skinPart(folder, "EspadaAnjoLamina",
				Vector3.new(0.09, 1.9, 0.26), Color3.fromRGB(205, 208, 215))
			bladeA.Material = Enum.Material.Metal
			weldTo(bladeA, handA, CFrame.new(0, 1.6, -0.95)
				* CFrame.Angles(math.rad(70), 0, 0))
		end
	elseif skinId == "Pirata" then
		if head then
			-- Chapeu de capitao: aba larga + topo.
			local brim = skinPart(folder, "ChapeuPirataAba",
				Vector3.new(0.16, 1.95, 1.95),
				Color3.fromRGB(30, 26, 30), Enum.PartType.Cylinder)
			weldTo(brim, head, CFrame.new(0, head.Size.Y / 2 + 0.14, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
			local top = skinPart(folder, "ChapeuPirata",
				Vector3.new(1.3, 0.62, 1.3), Color3.fromRGB(36, 30, 34))
			weldTo(top, head, CFrame.new(0, head.Size.Y / 2 + 0.5, 0))
			-- Tapa-olho do olho esquerdo + tirinha.
			local patch = skinPart(folder, "TapaOlhoPirata",
				Vector3.new(0.42, 0.42, 0.1), Color3.fromRGB(12, 12, 14),
				Enum.PartType.Cylinder)
			weldTo(patch, head, CFrame.new(-0.32, 0.18,
				-(head.Size.Z / 2 + 0.1))
				* CFrame.Angles(0, math.rad(90), 0))
			local strap = skinPart(folder, "TapaOlhoTira",
				Vector3.new(1.36, 0.12, 0.08), Color3.fromRGB(12, 12, 14))
			weldTo(strap, head, CFrame.new(0, 0.34,
				-(head.Size.Z / 2 + 0.08))
				* CFrame.Angles(0, 0, math.rad(-16)))
		end
		-- Cinto largo de capitao com fivela.
		local belt = skinPart(folder, "CintoPirata",
			Vector3.new(torso.Size.X + 0.3, 0.42, torso.Size.Z + 0.3),
			Color3.fromRGB(52, 36, 24))
		weldTo(belt, torso, CFrame.new(0, -torso.Size.Y / 2 + 0.3, 0))
		local buckle = skinPart(folder, "FivelaPirata",
			Vector3.new(0.56, 0.44, 0.14), Color3.fromRGB(196, 158, 74))
		buckle.Material = Enum.Material.Metal
		weldTo(buckle, torso, CFrame.new(0, -torso.Size.Y / 2 + 0.3,
			frontZ - 0.12))
		-- 1.0.4 (item 15): a FAIXA vermelha de capitao na
		-- cintura e o BRINCO dourado do poster.
		local sash = skinPart(folder, "FaixaPirata",
			Vector3.new(torso.Size.X + 0.32, 0.26, torso.Size.Z + 0.32),
			Color3.fromRGB(168, 40, 48))
		sash.Material = Enum.Material.Fabric
		weldTo(sash, torso, CFrame.new(0, -torso.Size.Y / 2 + 0.62, 0)
			* CFrame.Angles(0, 0, math.rad(4)))
		if head then
			local earring = skinPart(folder, "BrincoPirata",
				Vector3.new(0.16, 0.3, 0.16),
				Color3.fromRGB(255, 205, 80), Enum.PartType.Cylinder)
			earring.Material = Enum.Material.Neon
			weldTo(earring, head, CFrame.new(
				head.Size.X / 2 + 0.08, -0.25, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
			-- 1.2.0 (auditoria personagens): a BARBA do
			-- poster -- a previa da loja (1.1.0) tinha e o
			-- modelo em jogo nao; entrou para os dois
			-- baterem.
			local beard = skinPart(folder, "BarbaPirata",
				Vector3.new(1.05, 0.6, 0.22),
				Color3.fromRGB(40, 32, 26))
			beard.Material = Enum.Material.Fabric
			weldTo(beard, head, CFrame.new(0, -head.Size.Y / 2 + 0.18,
				-(head.Size.Z / 2 + 0.1)))
		end
		-- 1.2.0 (auditoria personagens): o GANCHO de
		-- metal no lugar da mao ESQUERDA -- a assinatura
		-- do Pirata. A previa da loja tinha (1.1.0) e o
		-- modelo em jogo NAO tinha gancho nenhum: quem
		-- comprava pelo card recebia um pirata sem a
		-- peca mais famosa dele. Copo + haste + ponta
		-- curvada, tudo Metal, espelhando a previa.
		local hookHand = character:FindFirstChild("LeftHand")
			or character:FindFirstChild("Left Arm")
			or character:FindFirstChild("LeftLowerArm")
		if hookHand then
			local hookBase = skinPart(folder, "GanchoPirataBase",
				Vector3.new(0.56, 0.3, 0.56),
				Color3.fromRGB(90, 92, 98))
			hookBase.Material = Enum.Material.Metal
			weldTo(hookBase, hookHand, CFrame.new(0, -0.1, 0))
			local hookStem = skinPart(folder, "GanchoPirata",
				Vector3.new(0.12, 0.5, 0.12),
				Color3.fromRGB(170, 174, 180))
			hookStem.Material = Enum.Material.Metal
			weldTo(hookStem, hookHand, CFrame.new(0, -0.45, 0))
			local hookTip = skinPart(folder, "GanchoPirataPonta",
				Vector3.new(0.12, 0.34, 0.12),
				Color3.fromRGB(170, 174, 180))
			hookTip.Material = Enum.Material.Metal
			weldTo(hookTip, hookHand, CFrame.new(0.14, -0.72, 0)
				* CFrame.Angles(0, 0, math.rad(40)))
		end
	elseif skinId == "Astronauta" then
		-- Capacete: bolha de vidro sobre a cabeca + anel
		-- da base (o "colar" do traje).
		if head then
			local helmet = skinPart(folder, "CapaceteAstronauta",
				Vector3.new(head.Size.X + 0.55, head.Size.Y + 0.55,
					head.Size.Z + 0.55),
				Color3.fromRGB(225, 235, 245), Enum.PartType.Ball)
			helmet.Transparency = 0.45
			helmet.Material = Enum.Material.Glass
			weldTo(helmet, head, CFrame.new(0, 0.08, 0))
			local ring = skinPart(folder, "AnelCapacete",
				Vector3.new(0.3, 1.5, 1.5),
				Color3.fromRGB(200, 60, 60), Enum.PartType.Cylinder)
			ring.Material = Enum.Material.Metal
			weldTo(ring, head, CFrame.new(0, -head.Size.Y / 2 - 0.05, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
		end
		-- MOCHILA DO TRAJE (a arte mostra bem): caixa
		-- branca nas costas + DOIS TANQUES de oxigenio +
		-- faixinha vermelha.
		local pack = skinPart(folder, "MochilaAstronauta",
			Vector3.new(1.7, 2.1, 0.6), Color3.fromRGB(238, 240, 244))
		pack.Material = Enum.Material.Metal
		weldTo(pack, torso, CFrame.new(0, 0.1, backZ + 0.42))
		for _, x in ipairs({ -0.45, 0.45 }) do
			local tank = skinPart(folder, "TanqueAstronauta",
				Vector3.new(1.7, 0.52, 0.52),
				Color3.fromRGB(206, 212, 220), Enum.PartType.Cylinder)
			tank.Material = Enum.Material.Metal
			weldTo(tank, torso, CFrame.new(x, 0.2, backZ + 0.85)
				* CFrame.Angles(0, 0, math.rad(90)))
		end
		local packStripe = skinPart(folder, "FaixaMochilaAstro",
			Vector3.new(1.72, 0.3, 0.62), Color3.fromRGB(200, 60, 60))
		weldTo(packStripe, torso, CFrame.new(0, 0.75, backZ + 0.42))
		-- Painel de controle no peito com botoezinhos.
		local panelAstro = skinPart(folder, "PainelAstronauta",
			Vector3.new(0.95, 0.7, 0.14), Color3.fromRGB(40, 44, 52))
		weldTo(panelAstro, torso, CFrame.new(0.3, 0.25, frontZ - 0.12))
		local buttonColors = { Color3.fromRGB(255, 80, 80),
			Color3.fromRGB(90, 220, 120), Color3.fromRGB(90, 160, 255) }
		for i, bx in ipairs({ 0.05, 0.3, 0.55 }) do
			local btn = skinPart(folder, "BotaoAstronauta",
				Vector3.new(0.16, 0.16, 0.08), buttonColors[i],
				Enum.PartType.Cylinder)
			btn.Material = Enum.Material.Neon
			weldTo(btn, torso, CFrame.new(bx, 0.32, frontZ - 0.22)
				* CFrame.Angles(0, math.rad(90), 0))
		end
	elseif skinId == "NinjaNeon" then
		if head then
			-- Mascara cobrindo a parte de baixo do rosto.
			local mask = skinPart(folder, "MascaraNinja",
				Vector3.new(1.34, 0.62, 0.2), Color3.fromRGB(16, 16, 22))
			weldTo(mask, head, CFrame.new(0, -0.32,
				-(head.Size.Z / 2 + 0.1)))
			-- Faixa da testa com as duas pontas caindo atras.
			local band = skinPart(folder, "FaixaNinja",
				Vector3.new(1.4, 0.3, 1.42), Color3.fromRGB(24, 24, 32))
			weldTo(band, head, CFrame.new(0, 0.34, 0))
			for _, x in ipairs({ -0.3, 0.25 }) do
				local tail = skinPart(folder, "FaixaNinjaPonta",
					Vector3.new(0.22, 1.0, 0.08),
					Color3.fromRGB(80, 255, 140))
				tail.Material = Enum.Material.Neon
				weldTo(tail, head, CFrame.new(x, -0.35,
					head.Size.Z / 2 + 0.12)
					* CFrame.Angles(math.rad(14), 0, math.rad(x * 20)))
			end
		end
		-- Faixas neon nos bracos (a assinatura dele).
		for _, armName in ipairs({ "LeftUpperArm", "RightUpperArm",
			"Left Arm", "Right Arm" }) do
			local arm = character:FindFirstChild(armName)
			if arm then
				local bandArm = skinPart(folder, "FaixaBracoNinja",
					Vector3.new(arm.Size.X + 0.16, 0.3, arm.Size.Z + 0.16),
					Color3.fromRGB(80, 255, 140))
				bandArm.Material = Enum.Material.Neon
				weldTo(bandArm, arm, CFrame.new(0, 0.25, 0))
			end
		end
		-- 1.0.4 (item 15): o CINTO neon cruzado no peito
		-- do poster (faixa diagonal verde sobre o torso).
		local strapN = skinPart(folder, "CintoNinja",
			Vector3.new(torso.Size.X + 0.3, 0.3, 0.1),
			Color3.fromRGB(80, 255, 140))
		strapN.Material = Enum.Material.Neon
		weldTo(strapN, torso, CFrame.new(0, 0.1, frontZ - 0.1)
			* CFrame.Angles(0, 0, math.rad(28)))
	elseif skinId == "GuardiaoBranco" then
		-- ESCUDO no braco esquerdo (a assinatura dele):
		-- placa branca com cruz dourada.
		local arm = character:FindFirstChild("LeftUpperArm")
			or character:FindFirstChild("Left Arm")
			or character:FindFirstChild("LeftLowerArm")
		if arm then
			local shield = skinPart(folder, "EscudoGuardiao",
				Vector3.new(0.18, 2.1, 1.5),
				Color3.fromRGB(240, 240, 238))
			shield.Material = Enum.Material.Metal
			weldTo(shield, arm, CFrame.new(-(arm.Size.X / 2 + 0.32), -0.2, 0))
			local crossV = skinPart(folder, "CruzGuardiao",
				Vector3.new(0.1, 1.2, 0.3), Color3.fromRGB(255, 196, 64))
			crossV.Material = Enum.Material.Neon
			weldTo(crossV, arm, CFrame.new(-(arm.Size.X / 2 + 0.44), -0.2, 0))
			local crossH = skinPart(folder, "CruzGuardiao",
				Vector3.new(0.1, 0.3, 0.9), Color3.fromRGB(255, 196, 64))
			crossH.Material = Enum.Material.Neon
			weldTo(crossH, arm, CFrame.new(-(arm.Size.X / 2 + 0.44), -0.05, 0))
		end
		-- Ombreiras brancas de cavaleiro.
		for _, side in ipairs({ -1, 1 }) do
			local pad = skinPart(folder, "OmbreiraGuardiao",
				Vector3.new(0.9, 0.42, 1.05),
				Color3.fromRGB(232, 232, 230))
			pad.Material = Enum.Material.Metal
			weldTo(pad, torso, CFrame.new(
				side * (torso.Size.X / 2 + 0.22),
				torso.Size.Y / 2 + 0.04, 0))
		end
		-- 1.0.4 (item 15): a CAPA branca de cavaleiro do
		-- poster, atras do tronco, com barrinha dourada.
		local capeG = skinPart(folder, "CapaGuardiao",
			Vector3.new(1.85, 2.6, 0.12), Color3.fromRGB(238, 238, 236))
		capeG.Material = Enum.Material.Fabric
		weldTo(capeG, torso, CFrame.new(0, -0.3, backZ + 0.14))
		local capeTrim = skinPart(folder, "CapaGuardiaoBarra",
			Vector3.new(1.85, 0.22, 0.13), Color3.fromRGB(255, 196, 64))
		capeTrim.Material = Enum.Material.Neon
		weldTo(capeTrim, torso, CFrame.new(0, -1.55, backZ + 0.14))
		-- 1.2.0 (auditoria personagens): a ESPADA do
		-- Guardiao na mao DIREITA -- o personagem e
		-- ESCUDO + ESPADA (a previa da loja mostra os
		-- dois desde a 1.1.0), mas o modelo em jogo so
		-- tinha o escudo: a espada nunca foi montada
		-- aqui. Mesmo desenho da espada do Anjo, na
		-- paleta branca/dourada dele. So visual:
		-- sobrevivente nao ataca com ela.
		local handG = character:FindFirstChild("RightHand")
			or character:FindFirstChild("Right Arm")
			or character:FindFirstChild("RightLowerArm")
		if handG then
			local gripG = skinPart(folder, "EspadaGuardiaoCabo",
				Vector3.new(0.14, 0.8, 0.14), Color3.fromRGB(52, 44, 34))
			weldTo(gripG, handG, CFrame.new(0, 0.2, -0.2)
				* CFrame.Angles(math.rad(70), 0, 0))
			local guardG = skinPart(folder, "EspadaGuardiaoGuarda",
				Vector3.new(0.7, 0.12, 0.12), Color3.fromRGB(255, 196, 64))
			guardG.Material = Enum.Material.Metal
			weldTo(guardG, handG, CFrame.new(0, 0.62, -0.5)
				* CFrame.Angles(math.rad(70), 0, 0))
			local bladeG = skinPart(folder, "EspadaGuardiaoLamina",
				Vector3.new(0.09, 1.9, 0.26), Color3.fromRGB(228, 230, 235))
			bladeG.Material = Enum.Material.Metal
			weldTo(bladeG, handG, CFrame.new(0, 1.6, -0.95)
				* CFrame.Angles(math.rad(70), 0, 0))
		end
	end
end

-- ==========================================
-- ESCUDO TATICO (especial do Militar): bolha visual
-- enquanto o bloqueio esta armado. Some quando o
-- golpe bate nela, no fim da rodada ou no reset.
-- ==========================================
local function removeShieldVisual(player)
	local character = player.Character
	if not character then return end
	local old = character:FindFirstChild("EscudoTaticoVisual")
	if old then old:Destroy() end
end

local function attachShieldVisual(player)
	removeShieldVisual(player)
	local character = player.Character
	if not character then return end
	local torso = character:FindFirstChild("UpperTorso")
		or character:FindFirstChild("Torso")
	if not torso then return end

	local folder = Instance.new("Folder")
	folder.Name = "EscudoTaticoVisual"
	folder.Parent = character

	local bubble = skinPart(folder, "BolhaEscudo",
		Vector3.new(torso.Size.X + 1.7, torso.Size.Y + 1.7,
			torso.Size.Z + 1.7),
		Color3.fromRGB(110, 200, 255), Enum.PartType.Ball)
	bubble.Transparency = 0.55
	bubble.Material = Enum.Material.ForceField
	weldTo(bubble, torso, CFrame.new(0, 0, 0))

	-- 0.9.8: luzinha azul suave dentro da bolha. A noite
	-- da arena e escura e a bolha sozinha (ForceField a
	-- 0,55) quase sumia; com a luz, o escudo armado le
	-- de longe sem precisar de efeito pesado.
	local glow = Instance.new("PointLight")
	glow.Name = "BrilhoEscudo"
	glow.Color = Color3.fromRGB(110, 200, 255)
	glow.Brightness = 0.7
	glow.Range = 7
	glow.Parent = bubble
end

-- TEMPORADAS DAS MOCHILAS (0.9.2, decisao de Junior):
-- as mochilas NAO lancam todas de uma vez.
-- * TEMPORADA 1 (Natal, a atual): so a Mochila Camera
--   esta ativa, gratis no evento (login + partidas).
-- * Mochila Retrovisor e Mirror Backpack aparecem no
--   painel como "TEMPORADA QUE VEM", com cadeado: jogador
--   comum NAO compra e NAO equipa nesta temporada.
-- * TESTADORES (lista TESTER_USER_IDS, no topo) continuam
--   usando Retrovisor/Mirror como ja estava, para testar.
-- Quando a Temporada 2 abrir, e so liberar aqui e no
-- handler de compra: os visuais ja estao prontos.
local TEMPORADA_ATUAL = 1

-- O jogador esta na lista de testadores do topo do script?
local function isTester(player)
	for _, testerId in ipairs(TESTER_USER_IDS) do
		if player.UserId == testerId then return true end
	end
	return false
end

-- Desbloqueio de CADA modelo de mochila:
-- * Mirror (branca/preta): pacote lendario premium
--   (atributo MirrorDesbloqueada; testadores incluidos).
--   1.2.1: o passe dela foi CRIADO e ela VENDE por Robux
--   -- o cadeado de temporada dela ACABOU (o da
--   Retrovisor continua, ver abaixo).
-- * MochilaCamera: evento de Natal (login + partidas).
-- * MochilaRetrovisor: compra com moedinhas.
--   TEMPORADA 1: fechada para jogadores comuns.
local BACKPACK_NAMES = {
	MirrorBranca = "Mirror Backpack BRANCA",
	MirrorPreta = "Mirror Backpack PRETA",
	MochilaCamera = "Mochila Câmera",
	MochilaRetrovisor = "Mochila Retrovisor",
}

local function backpackVariantUnlocked(player, variant)
	if variant == "MirrorBranca" or variant == "MirrorPreta" then
		-- 1.2.1: a Mirror SAIU da temporada futura -- o
		-- passe lendario dela existe e esta a venda, entao
		-- o desbloqueio e SO o atributo (a posse do passe
		-- concede na entrada e na compra; testador ja
		-- entra com ele ligado, como antes).
		return player:GetAttribute("MirrorDesbloqueada") == true
	elseif variant == "MochilaCamera" then
		return player:GetAttribute("MochilaCameraDesbloqueada") == true
	elseif variant == "MochilaRetrovisor" then
		-- TEMPORADA 1 (0.9.2): Retrovisor fechada para
		-- jogador comum (nem equipa); testador usa normal.
		if TEMPORADA_ATUAL == 1 and not isTester(player) then
			return false
		end
		return player:GetAttribute("MochilaRetrovisorDesbloqueada") == true
	end
	return false
end

-- Verdade se a mochila EQUIPADA agora pode aparecer/usar:
-- confere o desbloqueio do modelo que esta nas costas.
local function backpackUnlocked(player)
	local variant = player:GetAttribute("MochilaEquipada") or "NENHUMA"
	return backpackVariantUnlocked(player, variant)
end

local function applyMonsterSkin(player)
	local character = player.Character
	if not character then return end
	removeBackpack(player)
	-- Quem vira monstro tira o visual de sobrevivente
	-- (o Inclusao TEA nunca aparece como monstro).
	removeInclusionSkin(player)

	local oldFolder = character:FindFirstChild("SkinMonstroVisual")
	if oldFolder then oldFolder:Destroy() end

	local folder = Instance.new("Folder")
	folder.Name = "SkinMonstroVisual"
	folder.Parent = character

	local head = character:FindFirstChild("Head")
	local skin = player:GetAttribute("SkinMonstro") or "MascaradoDoLago"
	-- TRAVAS DE DESBLOQUEIO (1.0, pente-fino): ate a 0.9.9
	-- so Espantalho e Hacker tinham trava aqui dentro; as
	-- outras skins confiavam no caminho do equipar. Agora
	-- TODA skin bloqueada confere o desbloqueio dela aqui
	-- tambem: se algo vier errado (atributo mexido, save
	-- antigo), cai no gratis. Na AREA DE TESTE o bypass e
	-- proposital: testar nao e possuir (nada salva).
	local testeBypass = player:GetAttribute("EmTeste") == true
	local function trava(attr)
		return not testeBypass
			and player:GetAttribute(attr) ~= true
	end
	if skin == "EspantalhoDaColheita"
		and trava("SkinEspantalhoDesbloqueada") then
		skin = "MascaradoDoLago"
	end
	if skin == "HackerX1"
		and trava("SkinHackerX1Desbloqueada") then
		skin = "MascaradoDoLago"
	end
	if skin == "VerdeNatalino"
		and trava("SkinVerdeDesbloqueada") then
		skin = "MascaradoDoLago"
	end
	if skin == "VampiraDaLua"
		and trava("SkinVampiraDesbloqueada") then
		skin = "MascaradoDoLago"
	end
	if skin == "PalhacoDaNeblina"
		and trava("SkinPalhacoDaNeblinaDesbloqueada") then
		skin = "MascaradoDoLago"
	end
	if skin == "OgroSombrio"
		and trava("SkinOgroSombrioDesbloqueada") then
		skin = "MascaradoDoLago"
	end

	if skin == "VerdeNatalino" then
		paintBody(player, Color3.fromRGB(38, 92, 48))
		setHighlight(player, Color3.fromRGB(72, 150, 92))
		if head then
			-- Gorro maior que a cabeca, para aparecer de verdade.
			local headHalf = head.Size.Y / 2
			local hat = skinPart(folder, "Gorro", Vector3.new(1.7, 1.25, 1.7),
				Color3.fromRGB(200, 40, 50), Enum.PartType.Cylinder)
			weldTo(hat, head, CFrame.new(0, headHalf + 0.45, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
			local pompom = skinPart(folder, "Pompom", Vector3.new(0.7, 0.7, 0.7),
				Color3.fromRGB(250, 250, 250), Enum.PartType.Ball)
			weldTo(pompom, head, CFrame.new(0.5, headHalf + 1.1, 0))
			local brim = skinPart(folder, "BarraGorro", Vector3.new(1.75, 0.38, 1.75),
				Color3.fromRGB(250, 250, 250))
			weldTo(brim, head, CFrame.new(0, headHalf - 0.05, 0)
				* CFrame.Angles(0, 0, math.rad(8)))
			-- Cachecol vermelho gasto no pescoco (tema Natal de
			-- terror da 0.6, visual original nosso).
			local scarf = skinPart(folder, "CachecolVerde",
				Vector3.new(1.65, 0.55, 1.65), Color3.fromRGB(150, 38, 46))
			weldTo(scarf, head, CFrame.new(0, -headHalf - 0.18, 0))
			local scarfTail = skinPart(folder, "CachecolVerdePonta",
				Vector3.new(0.55, 1.5, 0.28), Color3.fromRGB(150, 38, 46))
			weldTo(scarfTail, head, CFrame.new(0.45, -headHalf - 1.05, -0.72)
				* CFrame.Angles(0, 0, math.rad(-9)))
		end
		-- Cinto escuro com fivela dourada no tronco (R6 e R15).
		local torso = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torso then
			local belt = skinPart(folder, "CintoVerde",
				Vector3.new(torso.Size.X + 0.18, 0.5, torso.Size.Z + 0.18),
				Color3.fromRGB(26, 24, 30))
			weldTo(belt, torso, CFrame.new(0, -torso.Size.Y / 2 + 0.42, 0))
			local buckle = skinPart(folder, "FivelaVerde",
				Vector3.new(0.72, 0.52, 0.2), Color3.fromRGB(196, 158, 74))
			weldTo(buckle, torso,
				CFrame.new(0, -torso.Size.Y / 2 + 0.42, -(torso.Size.Z / 2 + 0.14)))
			-- 1.0.4 (item 15): a faixa de PELUCIA branca no
			-- peito do casaco de Natal do poster.
			local fur = skinPart(folder, "PeloVerde",
				Vector3.new(0.8, torso.Size.Y * 0.8, 0.14),
				Color3.fromRGB(245, 245, 245))
			fur.Material = Enum.Material.Fabric
			weldTo(fur, torso, CFrame.new(0, 0.05,
				-(torso.Size.Z / 2 + 0.12)))
		end
	elseif skin == "VampiraDaLua" then
		-- Vampira da Lua (moedinhas, visual pronto na 0.7):
		-- corpo roxo escuro, capa atras e uma luazinha neon
		-- no peito. Visual original nosso, sem copiar filme.
		paintBody(player, Color3.fromRGB(58, 44, 74))
		setHighlight(player, Color3.fromRGB(150, 110, 190))
		local torsoV = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torsoV then
			local cape = skinPart(folder, "CapaVampira",
				Vector3.new(1.9, 2.7, 0.12), Color3.fromRGB(30, 24, 44))
			weldTo(cape, torsoV, CFrame.new(0, -0.25, torsoV.Size.Z / 2 + 0.14))
			local moon = skinPart(folder, "LuaVampira",
				Vector3.new(0.5, 0.5, 0.5), Color3.fromRGB(220, 224, 255),
				Enum.PartType.Ball)
			moon.Material = Enum.Material.Neon
			weldTo(moon, torsoV,
				CFrame.new(0, 0.55, -(torsoV.Size.Z / 2 + 0.2)))
		end
		if head then
			for _, x in ipairs({ -0.42, 0.42 }) do
				local horn = skinPart(folder, "ChifreVampira",
					Vector3.new(0.22, 0.55, 0.22), Color3.fromRGB(24, 20, 34))
				weldTo(horn, head, CFrame.new(x, head.Size.Y / 2 + 0.22, 0)
					* CFrame.Angles(0, 0, math.rad(if x < 0 then -18 else 18)))
			end
			-- 1.0.4 (itens 12/15): o rosto do POSTER dela --
			-- pele PALIDA, olhos vermelhos, as duas PRESAS
			-- aparecendo e o cabelao escuro atras. O ataque
			-- dela e com presas e garras (ver as garras).
			local faceVZ = -(head.Size.Z / 2 + 0.12)
			local faceV = skinPart(folder, "VampiraRosto",
				Vector3.new(1.3, 1.42, 0.22), Color3.fromRGB(233, 226, 235))
			weldTo(faceV, head, CFrame.new(0, 0.02, faceVZ))
			for _, x in ipairs({ -0.3, 0.3 }) do
				local eyeV = skinPart(folder, "VampiraOlho",
					Vector3.new(0.26, 0.15, 0.08), Color3.fromRGB(230, 40, 60))
				eyeV.Material = Enum.Material.Neon
				weldTo(eyeV, head, CFrame.new(x, 0.2, faceVZ - 0.13))
				local fang = skinPart(folder, "VampiraPresa",
					Vector3.new(0.13, 0.36, 0.08), Color3.fromRGB(250, 250, 250))
				weldTo(fang, head, CFrame.new(x * 0.6, -0.5, faceVZ - 0.13))
			end
			local hairV = skinPart(folder, "VampiraCabelo",
				Vector3.new(1.38, 1.95, 0.24), Color3.fromRGB(20, 16, 28))
			weldTo(hairV, head, CFrame.new(0, -0.25, head.Size.Z / 2 + 0.1))
		end
	elseif skin == "EspantalhoDaColheita" then
		-- Espantalho da Colheita (GRATIS por 5 missoes no
		-- total): visual ORIGINAL nosso inspirado na foto
		-- de referencia do Junior (espantalho de milharal):
		-- roupa velha marrom escura, rosto de saco de
		-- estopa, chapeu alto pontudo gasto, palha saindo
		-- do chapeu, do pescoco e das mangas. Sem gore.
		paintBody(player, Color3.fromRGB(74, 58, 40)) -- roupa velha
		setHighlight(player, Color3.fromRGB(196, 164, 92)) -- toque de palha, fraquinho
		if head then
			local burlap = Color3.fromRGB(186, 164, 120) -- saco de estopa
			local straw = Color3.fromRGB(216, 178, 88) -- palha seca
			local darkCloth = Color3.fromRGB(52, 42, 32) -- pano gasto do chapeu
			local headHalfY = head.Size.Y / 2
			local frontZ = -(head.Size.Z / 2 + 0.13)

			-- Rosto de estopa: placa na frente + laterais.
			local face = skinPart(folder, "EspantalhoRosto",
				Vector3.new(1.34, 1.46, 0.24), burlap)
			face.Material = Enum.Material.Fabric
			weldTo(face, head, CFrame.new(0, 0.02, frontZ))
			for _, side in ipairs({ -1, 1 }) do
				local cheek = skinPart(folder, "EspantalhoRostoLateral",
					Vector3.new(0.22, 1.38, 0.9), burlap)
				cheek.Material = Enum.Material.Fabric
				weldTo(cheek, head, CFrame.new(
					side * (head.Size.X / 2 + 0.07), 0.02, -0.16))
			end

			-- Olhos escuros fundos.
			for _, x in ipairs({ -0.32, 0.32 }) do
				local eye = skinPart(folder, "EspantalhoOlho",
					Vector3.new(0.27, 0.3, 0.08), Color3.fromRGB(16, 13, 10))
				weldTo(eye, head, CFrame.new(x, 0.2, frontZ - 0.15))
			end

			-- Boca COSTURADA simples: linha escura + risquinhos
			-- cruzando (os pontos da costura). Sem gore.
			local mouth = skinPart(folder, "EspantalhoBoca",
				Vector3.new(0.66, 0.1, 0.08), Color3.fromRGB(30, 24, 18))
			weldTo(mouth, head, CFrame.new(0, -0.38, frontZ - 0.15))
			for _, x in ipairs({ -0.22, 0, 0.22 }) do
				local stitch = skinPart(folder, "EspantalhoPonto",
					Vector3.new(0.09, 0.26, 0.08), Color3.fromRGB(30, 24, 18))
				weldTo(stitch, head, CFrame.new(x, -0.38, frontZ - 0.16))
			end

			-- CHAPEU ALTO PONTUDO gasto: aba larga + cone
			-- feito de aneis empilhados cada vez menores,
			-- torto para o lado igual foto de referencia.
			local brim = skinPart(folder, "EspantalhoChapeuAba",
				Vector3.new(2.15, 0.16, 2.15), darkCloth, Enum.PartType.Cylinder)
			weldTo(brim, head, CFrame.new(0.06, headHalfY + 0.16, 0)
				* CFrame.Angles(0, 0, math.rad(94)))
			local coneY = headHalfY + 0.24
			for i = 0, 3 do
				local diameter = 1.25 - i * 0.27
				local ring = skinPart(folder, "EspantalhoChapeu",
					Vector3.new(diameter, 0.55, diameter), darkCloth,
					Enum.PartType.Cylinder)
				weldTo(ring, head, CFrame.new(0.06 + i * 0.11, coneY + i * 0.48, 0)
					* CFrame.Angles(0, 0, math.rad(90)))
			end
			local tip = skinPart(folder, "EspantalhoChapeuPonta",
				Vector3.new(0.34, 0.34, 0.34), darkCloth, Enum.PartType.Ball)
			weldTo(tip, head, CFrame.new(0.5, coneY + 4 * 0.48, 0))

			-- CABELO DE PALHA caindo do chapeu dos dois lados
			-- e atras: tirinhas finas de palha inclinadas.
			for _, side in ipairs({ -1, 1 }) do
				for i = 0, 2 do
					local strand = skinPart(folder, "EspantalhoPalhaCabelo",
						Vector3.new(0.11, 1.15, 0.11), straw)
					weldTo(strand, head, CFrame.new(
						side * (head.Size.X / 2 + 0.05),
						headHalfY - 0.45 - i * 0.08,
						-0.3 + i * 0.3
					) * CFrame.Angles(math.rad(i * 4), 0, math.rad(side * 7)))
				end
			end
			for i = 0, 2 do
				local strand = skinPart(folder, "EspantalhoPalhaCabelo",
					Vector3.new(0.11, 1.0, 0.11), straw)
				weldTo(strand, head, CFrame.new(
					-0.3 + i * 0.3, headHalfY - 0.4, head.Size.Z / 2 + 0.06
				) * CFrame.Angles(math.rad(-6), 0, 0))
			end

			-- Palha saindo do PESCOCO (entre a cabeca e o tronco).
			for i = 0, 5 do
				local angle = math.rad(i * 60)
				local tuft = skinPart(folder, "EspantalhoPalhaPescoco",
					Vector3.new(0.1, 0.55, 0.1), straw)
				weldTo(tuft, head, CFrame.new(
					math.sin(angle) * 0.5, -headHalfY - 0.18, math.cos(angle) * 0.5
				) * CFrame.Angles(math.cos(angle) * 0.5, 0, -math.sin(angle) * 0.5))
			end
		end

		-- 1.0.4 (item 15): REMENDOS da roupa velha do
		-- poster: quadrados de pano de outra cor costurados
		-- no tronco (um na frente, um nas costas).
		local torsoE = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torsoE then
			local patch1 = skinPart(folder, "EspantalhoRemendo",
				Vector3.new(0.62, 0.62, 0.1), Color3.fromRGB(96, 74, 50))
			patch1.Material = Enum.Material.Fabric
			weldTo(patch1, torsoE, CFrame.new(-0.4, -0.2,
				-(torsoE.Size.Z / 2 + 0.1)) * CFrame.Angles(0, 0, math.rad(8)))
			local patch2 = skinPart(folder, "EspantalhoRemendo",
				Vector3.new(0.55, 0.55, 0.1), Color3.fromRGB(60, 66, 52))
			patch2.Material = Enum.Material.Fabric
			weldTo(patch2, torsoE, CFrame.new(0.42, 0.25,
				torsoE.Size.Z / 2 + 0.1) * CFrame.Angles(0, 0, math.rad(-6)))
		end

		-- Palha saindo das MANGAS, perto das duas maos
		-- (R15 usa a mao; R6 cai para o braco inteiro).
		for _, sideName in ipairs({ "Left", "Right" }) do
			local handPart = character:FindFirstChild(sideName .. "Hand")
				or character:FindFirstChild(sideName .. "LowerArm")
				or character:FindFirstChild(sideName .. " Arm")
			if handPart then
				for i = 0, 2 do
					local tuft = skinPart(folder, "EspantalhoPalhaManga",
						Vector3.new(0.09, 0.5, 0.09), Color3.fromRGB(216, 178, 88))
					weldTo(tuft, handPart, CFrame.new(-0.18 + i * 0.18, -0.28, 0)
						* CFrame.Angles(math.rad(18), 0, math.rad(-14 + i * 14)))
				end
			end
		end
	elseif skin == "HackerX1" then
		-- Hacker X1 (PREMIUM raro, 499 Robux — ver
		-- CATALOGO.md): criacao ORIGINAL nossa, inspirada
		-- no ARQUETIPO do hacker sombrio de lendas de
		-- internet. NAO copia nome nem visual de nenhum
		-- personagem existente: o nosso e corpo preto,
		-- tronco verde neon com falhas de glitch em
		-- pixel, nucleo vermelho no peito e olhos
		-- vermelhos simples. Clima digital sombrio.
		local glitchGreen = Color3.fromRGB(46, 230, 110)
		local darkGreen = Color3.fromRGB(16, 90, 44)
		paintBody(player, Color3.fromRGB(10, 10, 14)) -- corpo preto
		setHighlight(player, Color3.fromRGB(70, 220, 130)) -- verde fraquinho
		local torsoH = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torsoH then
			-- 1.0.4 (item 15, REFORCO do Junior): o tronco
			-- do POSTER e PRETO e QUADRADO (barriga preta),
			-- com os detalhes em verde -- nao a casca verde
			-- inteira da 0.9.1/1.0. Casca preta mais larga
			-- (silhueta quadrada) + filetes verdes neon.
			local shell = skinPart(folder, "HackerTronco",
				Vector3.new(torsoH.Size.X + 0.36, torsoH.Size.Y + 0.12,
					torsoH.Size.Z + 0.3), Color3.fromRGB(10, 10, 14))
			weldTo(shell, torsoH, CFrame.new(0, 0, 0))
			local frontZ = -(torsoH.Size.Z / 2 + 0.27)
			for _, fx in ipairs({ -0.62, 0.62 }) do
				local trim = skinPart(folder, "HackerFilete",
					Vector3.new(0.13, torsoH.Size.Y * 0.78, 0.08), glitchGreen)
				trim.Material = Enum.Material.Neon
				weldTo(trim, torsoH, CFrame.new(fx, 0, frontZ))
			end
			local beltH = skinPart(folder, "HackerCinto",
				Vector3.new(torsoH.Size.X + 0.38, 0.16, 0.08), darkGreen)
			weldTo(beltH, torsoH, CFrame.new(0,
				-torsoH.Size.Y / 2 + 0.18, frontZ))
			-- Padrao de GLITCH: quadradinhos de pixel em
			-- verde neon e preto, espalhados sem simetria
			-- (falha digital, diferente de qualquer desenho
			-- conhecido).
			local pixels = {
				{ -0.55, 0.62, 0.34, glitchGreen }, { -0.18, 0.66, 0.22, glitchGreen },
				{ 0.42, 0.7, 0.28, glitchGreen }, { 0.68, 0.4, 0.2, glitchGreen },
				{ -0.66, 0.18, 0.24, glitchGreen }, { 0.6, -0.05, 0.3, glitchGreen },
				{ -0.4, -0.42, 0.26, glitchGreen }, { 0.3, -0.55, 0.22, glitchGreen },
				{ -0.05, 0.3, 0.18, Color3.fromRGB(8, 8, 10) },
				{ 0.15, -0.25, 0.16, Color3.fromRGB(8, 8, 10) },
				{ -0.62, -0.62, 0.18, Color3.fromRGB(8, 8, 10) },
			}
			for _, px in ipairs(pixels) do
				local pixel = skinPart(folder, "HackerPixel",
					Vector3.new(px[3], px[3], 0.1), px[4])
				if px[4] == glitchGreen then
					pixel.Material = Enum.Material.Neon
				end
				weldTo(pixel, torsoH, CFrame.new(px[1], px[2], frontZ))
			end
			-- NUCLEO vermelho no centro do peito.
			local core = skinPart(folder, "HackerNucleo",
				Vector3.new(0.52, 0.52, 0.52),
				Color3.fromRGB(255, 52, 60), Enum.PartType.Ball)
			core.Material = Enum.Material.Neon
			weldTo(core, torsoH, CFrame.new(0, 0.05, frontZ - 0.12))
			-- Cubinhos de glitch "flutuando" ao redor do
			-- tronco e dos ombros (soldados com folga: vao
			-- junto com o corpo, como pedacos de falha
			-- digital orbitando o assassino).
			local cubes = {
				{ -1.45, 0.75, -0.3, 0.3 }, { 1.5, 0.35, 0.25, 0.24 },
				{ -1.35, -0.3, 0.45, 0.2 }, { 1.4, -0.65, -0.4, 0.34 },
				{ 0.9, 1.05, -0.5, 0.18 }, { -0.95, 1.1, 0.35, 0.22 },
			}
			for i, cb in ipairs(cubes) do
				local cube = skinPart(folder, "HackerCuboGlitch",
					Vector3.new(cb[4], cb[4], cb[4]),
					(i % 2 == 0) and glitchGreen or Color3.fromRGB(10, 30, 18))
				if i % 2 == 0 then cube.Material = Enum.Material.Neon end
				weldTo(cube, torsoH, CFrame.new(cb[1], cb[2], cb[3])
					* CFrame.Angles(math.rad(i * 23), math.rad(i * 37), 0))
			end
		end
		if head then
			-- Olhos vermelhos simples (dois quadradinhos
			-- neon) e uma faixa de glitch na testa.
			local frontZ = -(head.Size.Z / 2 + 0.1)
			for _, x in ipairs({ -0.3, 0.3 }) do
				local eye = skinPart(folder, "HackerOlho",
					Vector3.new(0.3, 0.16, 0.08),
					Color3.fromRGB(255, 52, 60))
				eye.Material = Enum.Material.Neon
				weldTo(eye, head, CFrame.new(x, 0.18, frontZ))
			end
			for i, x in ipairs({ -0.45, 0.05, 0.5 }) do
				local strip = skinPart(folder, "HackerGlitchTesta",
					Vector3.new(0.34 - i * 0.06, 0.13, 0.08),
					(i % 2 == 0) and glitchGreen or darkGreen)
				if i % 2 == 0 then strip.Material = Enum.Material.Neon end
				weldTo(strip, head, CFrame.new(x, 0.52, frontZ))
			end

			-- COROA DO REI GLITCH (1.0, Hacker refeito a
			-- pedido do filho): faixa dourada gasta em volta
			-- da cabeca + 5 pontas + uma "gema" verde neon
			-- na frente, combinando com as espadas. Visual
			-- ORIGINAL nosso, sem copiar coroa de ninguem.
			local crownGold = Color3.fromRGB(196, 158, 74)
			local band = skinPart(folder, "HackerCoroaFaixa",
				Vector3.new(1.62, 0.42, 1.62), crownGold,
				Enum.PartType.Cylinder)
			band.Material = Enum.Material.Metal
			weldTo(band, head, CFrame.new(0, head.Size.Y / 2 + 0.28, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
			for i = -2, 2 do
				local spike = skinPart(folder, "HackerCoroaPonta",
					Vector3.new(0.26, 0.62, 0.26), crownGold)
				spike.Material = Enum.Material.Metal
				local angle = math.rad(i * 38)
				weldTo(spike, head, CFrame.new(
					math.sin(angle) * 0.72,
					head.Size.Y / 2 + 0.72,
					-math.cos(angle) * 0.72)
					* CFrame.Angles(math.cos(angle) * 0.35, 0,
						-math.sin(angle) * 0.35))
			end
			local gem = skinPart(folder, "HackerCoroaGema",
				Vector3.new(0.34, 0.34, 0.34), glitchGreen,
				Enum.PartType.Ball)
			gem.Material = Enum.Material.Neon
			weldTo(gem, head, CFrame.new(0, head.Size.Y / 2 + 0.28,
				-(head.Size.Z / 2 + 0.22)))
		end
	elseif skin == "PalhacoDaNeblina" then
		-- PALHACO DA NEBLINA (1.0: o visual dele NAO
		-- existia ate a 0.9.9 -- quem equipasse cairia no
		-- visual do Mascarado; bug corrigido na 1.0):
		-- rosto branco gasto, nariz vermelho, tufos de
		-- cabelo desbotado, gola franzida e sorriso torto
		-- costurado. Terror de circo abandonado na nevoa,
		-- criacao ORIGINAL nossa.
		paintBody(player, Color3.fromRGB(88, 76, 104)) -- roxo-cinza gasto
		setHighlight(player, Color3.fromRGB(178, 168, 200)) -- lavanda fraquinho
		if head then
			local frontZ = -(head.Size.Z / 2 + 0.13)
			local faceWhite = Color3.fromRGB(232, 228, 220)
			local face = skinPart(folder, "PalhacoRosto",
				Vector3.new(1.36, 1.48, 0.24), faceWhite)
			face.Material = Enum.Material.SmoothPlastic
			weldTo(face, head, CFrame.new(0, 0.02, frontZ))
			-- Nariz vermelho redondo (a unica cor viva dele).
			local nose = skinPart(folder, "PalhacoNariz",
				Vector3.new(0.44, 0.44, 0.44),
				Color3.fromRGB(200, 40, 48), Enum.PartType.Ball)
			nose.Material = Enum.Material.Neon
			weldTo(nose, head, CFrame.new(0, -0.05, frontZ - 0.2))
			-- Olhos escuros fundos com sobrancelha torta.
			for _, x in ipairs({ -0.32, 0.32 }) do
				local eye = skinPart(folder, "PalhacoOlho",
					Vector3.new(0.24, 0.3, 0.08), Color3.fromRGB(14, 12, 18))
				weldTo(eye, head, CFrame.new(x, 0.22, frontZ - 0.14))
				local brow = skinPart(folder, "PalhacoSobrancelha",
					Vector3.new(0.4, 0.09, 0.08), Color3.fromRGB(60, 40, 70))
				weldTo(brow, head, CFrame.new(x, 0.48, frontZ - 0.14)
					* CFrame.Angles(0, 0, math.rad(if x < 0 then 18 else -18)))
			end
			-- Sorriso largo demais, torto (sem gore).
			local mouth = skinPart(folder, "PalhacoSorriso",
				Vector3.new(0.78, 0.11, 0.08), Color3.fromRGB(30, 16, 22))
			weldTo(mouth, head, CFrame.new(0, -0.42, frontZ - 0.14)
				* CFrame.Angles(0, 0, math.rad(6)))
			for _, side in ipairs({ -1, 1 }) do
				local corner = skinPart(folder, "PalhacoSorrisoCanto",
					Vector3.new(0.1, 0.3, 0.08), Color3.fromRGB(30, 16, 22))
				weldTo(corner, head, CFrame.new(side * 0.42, -0.34, frontZ - 0.14)
					* CFrame.Angles(0, 0, math.rad(side * -22)))
			end
			-- Tufos de cabelo desbotado dos lados e no topo.
			local hairColors = { Color3.fromRGB(122, 84, 138),
				Color3.fromRGB(96, 96, 108), Color3.fromRGB(140, 96, 96) }
			for i, side in ipairs({ -1, 1 }) do
				for j = 0, 2 do
					local tuft = skinPart(folder, "PalhacoCabelo",
						Vector3.new(0.52, 0.52, 0.52), hairColors[((i + j) % 3) + 1],
						Enum.PartType.Ball)
					weldTo(tuft, head, CFrame.new(
						side * (head.Size.X / 2 + 0.12),
						0.42 - j * 0.34, -0.2 + j * 0.22))
				end
			end
			-- Gola franzida de palhaco (cilindro curto gasto).
			local collar = skinPart(folder, "PalhacoGola",
				Vector3.new(1.8, 0.55, 1.8),
				Color3.fromRGB(168, 158, 148), Enum.PartType.Cylinder)
			collar.Material = Enum.Material.Fabric
			weldTo(collar, head, CFrame.new(0, -head.Size.Y / 2 - 0.16, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
		end
		local torsoP = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torsoP then
			-- Botoes grandes desbotados no peito.
			for i, y in ipairs({ 0.42, -0.28 }) do
				local button = skinPart(folder, "PalhacoBotao",
					Vector3.new(0.4, 0.4, 0.4),
					i == 1 and Color3.fromRGB(168, 60, 66)
						or Color3.fromRGB(84, 96, 140),
					Enum.PartType.Ball)
				weldTo(button, torsoP, CFrame.new(0, y,
					-(torsoP.Size.Z / 2 + 0.16)))
			end
		end
		-- 1.0.4 (item 15): os SAPATOES vermelhos do poster:
		-- caixas compridas na ponta dos pes.
		for _, side in ipairs({ "Left", "Right" }) do
			local footP = character:FindFirstChild(side .. "Foot")
				or character:FindFirstChild(side .. "Leg")
			if footP then
				local shoe = skinPart(folder, "PalhacoSapatao",
					Vector3.new(footP.Size.X + 0.2, 0.42,
						footP.Size.Z + 0.55),
					Color3.fromRGB(178, 44, 52))
				weldTo(shoe, footP, CFrame.new(0,
					-footP.Size.Y / 2 + 0.2, -0.18))
			end
		end
	elseif skin == "OgroSombrio" then
		-- OGRO SOMBRO (1.0: visual que faltava, igual ao
		-- Palhaco -- ate a 0.9.9 ele cairia no Mascarado):
		-- GRANDAO de verdade (o personagem cresce 1,3x,
		-- via ScaleTo; o restoreBody volta para 1), corpo
		-- cinza-esverdeado de pedra, armadura escura
		-- enferrujada, mandibula pesada e chifrinhos.
		pcall(function() character:ScaleTo(1.3) end)
		paintBody(player, Color3.fromRGB(56, 64, 54))
		setHighlight(player, Color3.fromRGB(150, 62, 58)) -- vermelho bem fraco
		local armor = Color3.fromRGB(34, 34, 40)
		local torsoO = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torsoO then
			local chest = skinPart(folder, "OgroPeitoral",
				Vector3.new(torsoO.Size.X + 0.34, torsoO.Size.Y * 0.62,
					torsoO.Size.Z + 0.3), armor)
			chest.Material = Enum.Material.Metal
			weldTo(chest, torsoO, CFrame.new(0, 0.18, 0))
			for _, side in ipairs({ -1, 1 }) do
				local pad = skinPart(folder, "OgroOmbreira",
					Vector3.new(0.95, 0.5, 1.15), armor)
				pad.Material = Enum.Material.Metal
				weldTo(pad, torsoO, CFrame.new(
					side * (torsoO.Size.X / 2 + 0.28),
					torsoO.Size.Y / 2 + 0.08, 0))
			end
			local belt = skinPart(folder, "OgroCinto",
				Vector3.new(torsoO.Size.X + 0.3, 0.44, torsoO.Size.Z + 0.3),
				Color3.fromRGB(24, 22, 26))
			weldTo(belt, torsoO, CFrame.new(0, -torsoO.Size.Y / 2 + 0.3, 0))
		end
		if head then
			-- Mandibula pesada projetada para a frente.
			local jaw = skinPart(folder, "OgroMandibula",
				Vector3.new(1.15, 0.5, 0.9), Color3.fromRGB(66, 74, 62))
			weldTo(jaw, head, CFrame.new(0, -head.Size.Y / 2 + 0.12,
				-(head.Size.Z / 2 + 0.12)))
			for _, x in ipairs({ -0.3, 0.3 }) do
				-- Dentinhos de baixo para cima (sem gore).
				local tooth = skinPart(folder, "OgroDente",
					Vector3.new(0.16, 0.3, 0.16),
					Color3.fromRGB(226, 220, 200))
				weldTo(tooth, head, CFrame.new(x, -head.Size.Y / 2 + 0.42,
					-(head.Size.Z / 2 + 0.3)))
				-- Chifrinhos curtos dos lados da cabeca.
				local horn = skinPart(folder, "OgroChifre",
					Vector3.new(0.24, 0.6, 0.24),
					Color3.fromRGB(120, 112, 96))
				weldTo(horn, head, CFrame.new(
					math.sign(x) * (head.Size.X / 2 + 0.14),
					head.Size.Y / 2 - 0.1, 0)
					* CFrame.Angles(0, 0, math.rad(if x < 0 then -24 else 24)))
			end
			-- Sobrancelha pesada: um bloco escuro sobre os olhos.
			local brow = skinPart(folder, "OgroSobrancelha",
				Vector3.new(1.3, 0.3, 0.24), Color3.fromRGB(30, 30, 34))
			weldTo(brow, head, CFrame.new(0, 0.3,
				-(head.Size.Z / 2 + 0.14)))
		end
	else
		paintBody(player, DARK)
		-- Vermelho bem fraquinho, so um toque (pedido do filho).
		setHighlight(player, Color3.fromRGB(220, 110, 115))
		-- 1.0.4 (item 15): o CASACO escuro do poster --
		-- casca sobre o tronco + golinha, para o corpo
		-- nao ficar "so a mascara" num corpo liso.
		local torsoM = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torsoM then
			local coat = skinPart(folder, "CasacoMascarado",
				Vector3.new(torsoM.Size.X + 0.22, torsoM.Size.Y + 0.12,
					torsoM.Size.Z + 0.22), Color3.fromRGB(26, 28, 38))
			weldTo(coat, torsoM, CFrame.new(0, 0, 0))
			local collarM = skinPart(folder, "GolaMascarado",
				Vector3.new(torsoM.Size.X + 0.3, 0.4, torsoM.Size.Z + 0.3),
				Color3.fromRGB(36, 38, 50))
			weldTo(collarM, torsoM,
				CFrame.new(0, torsoM.Size.Y / 2 - 0.05, 0))
		end
		if head then
			-- Mascara GRANDE e clara, maior que a frente da cabeca,
			-- com laterais e tira atras: aparece de frente, de
			-- lado e de costas. Posicao calculada pelo tamanho
			-- real da cabeca (vale para R6 e R15).
			local frontZ = -(head.Size.Z / 2 + 0.14)
			local maskColor = Color3.fromRGB(240, 236, 224)

			local mask = skinPart(folder, "Mascara", Vector3.new(1.38, 1.5, 0.26), maskColor)
			weldTo(mask, head, CFrame.new(0, 0.02, frontZ))

			for _, side in ipairs({ -1, 1 }) do
				local cheek = skinPart(folder, "MascaraLateral",
					Vector3.new(0.24, 1.42, 0.95), maskColor)
				weldTo(cheek, head, CFrame.new(side * (head.Size.X / 2 + 0.08), 0.02, -0.18))
			end

			local strap = skinPart(folder, "MascaraTira", Vector3.new(1.34, 0.34, 0.22),
				Color3.fromRGB(180, 35, 45))
			weldTo(strap, head, CFrame.new(0, 0.42, head.Size.Z / 2 + 0.1))

			for _, x in ipairs({ -0.32, 0.32 }) do
				local eye = skinPart(folder, "Olho", Vector3.new(0.26, 0.34, 0.08),
					Color3.fromRGB(18, 18, 26))
				weldTo(eye, head, CFrame.new(x, 0.22, frontZ - 0.16))
			end

			local stripe = skinPart(folder, "Faixa", Vector3.new(1.4, 0.26, 0.28),
				Color3.fromRGB(180, 35, 45))
			weldTo(stripe, head, CFrame.new(0, 0.58, frontZ))

			-- Boca torta costurada (pecinhas escuras), sem gore.
			local mouth = skinPart(folder, "Boca", Vector3.new(0.62, 0.13, 0.08),
				Color3.fromRGB(18, 18, 26))
			weldTo(mouth, head, CFrame.new(0, -0.42, frontZ - 0.16))
			for _, side in ipairs({ -1, 1 }) do
				local corner = skinPart(folder, "BocaCanto", Vector3.new(0.13, 0.26, 0.08),
					Color3.fromRGB(18, 18, 26))
				weldTo(corner, head, CFrame.new(side * 0.36, -0.34, frontZ - 0.16)
					* CFrame.Angles(0, 0, math.rad(side * 25)))
			end
		end
	end

	-- Arma na mao: o Espantalho segura a FOICE comprida
	-- dele; os outros monstros seguram a FOICE padrao
	-- do assassino (0.9.5, no lugar da motosserra).
	-- 1.0.4 (item 12): CADA assassino com a arma DELE.
	if skin == "EspantalhoDaColheita" then
		attachScythe(folder, character) -- a foice comprida dele
	elseif skin == "HackerX1" then
		-- 1.0: o Hacker luta com as DUAS ESPADAS VERDES
		-- dele (uma em cada mao), nao com a foice padrao.
		attachHackerSwords(folder, character)
	elseif skin == "PalhacoDaNeblina" then
		attachClownHammer(folder, character)
	elseif skin == "VerdeNatalino" then
		attachCandyCane(folder, character)
	elseif skin == "OgroSombrio" then
		attachOgreClub(folder, character)
	elseif skin == "VampiraDaLua" then
		attachVampireClaws(folder, character)
	else
		attachAssassinScythe(folder, character) -- Mascarado: foice completa
	end
end

local function restoreBody(player)
	local character = player.Character
	if character then
		local folder = character:FindFirstChild("SkinMonstroVisual")
		if folder then folder:Destroy() end
		-- 1.0: o Ogro Sombrio cresce o personagem (1,3x);
		-- ao limpar o visual, a escala volta para 1.
		pcall(function() character:ScaleTo(1) end)
	end
	local saved = originalColors[player]
	if saved then
		for object, color in pairs(saved) do
			if object.Parent then
				object.Color = color
			end
		end
		originalColors[player] = nil
	end
end

-- Mancada simples: inclina um pouquinho o corpo do ferido para o lado.
-- Funciona em R6 e R15 porque mexe no HumanoidRootPart, nao nos bracos.
-- (0.9.8) HARMONIZADO com as animacoes proprias do cliente
-- (Animacoes.client.luau): la, o ferido manca de verdade -
-- mesma inclinacao de 8 graus na cintura, com oscilacao por
-- passo, perna direita balancando menos e o braco direito
-- parado junto ao corpo (o "braco quebrado"). A pose do
-- cliente e escrita quadro a quadro e prevalece na tela;
-- este setLimp continua como a inclinacao base do servidor
-- (mesmo angulo e mesmo sentido, para nao brigarem).
local function setLimp(player, limping)
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local waist = character:FindFirstChild("Waist", true)
	if waist and waist:IsA("Motor6D") then
		-- R15: inclina a cintura
		waist.Transform = if limping
			then CFrame.Angles(0, 0, math.rad(8))
			else CFrame.new()
	end
end

-- ==========================================
-- BOLA DE NEVE DO LOBBY (1.0.10 -- redesenho do
-- pedido da familia: SEM botao de HUD)
-- ==========================================
-- Na 1.0.9 a bolinha era um BOTAO na tela: tocar
-- armava e o proximo toque jogava. A familia pediu
-- do jeito "de verdade": montinhos de neve ESPALHADOS
-- pelo chao da praca; o jogador chega perto, segura o
-- prompt PEGAR e fica com a bola NA MAO (visual
-- soldado na mao direita); ai toca/clica no mundo e
-- arremessa (o cliente manda o destino; o servidor
-- valida e dispara o "BolaDeNeveFx" para todos --
-- o mesmo efeito em arco + espirro da 1.0.9).
-- Sem dano, sem efeito em jogabilidade.
local function removeSnowballHand(player)
	local character = player.Character
	if not character then return end
	local ball = character:FindFirstChild("BolaNeveMao")
	if ball then ball:Destroy() end
end

local function giveSnowball(player)
	local character = player.Character
	if not character then return end
	local hand = character:FindFirstChild("RightHand") -- R15
		or character:FindFirstChild("Right Arm") -- R6
		or character:FindFirstChild("RightLowerArm")
	if not hand then return end
	removeSnowballHand(player)
	local ball = skinPart(character, "BolaNeveMao",
		Vector3.new(0.9, 0.9, 0.9), SNOW, Enum.PartType.Ball)
	ball.Material = Enum.Material.Snow
	weldTo(ball, hand, CFrame.new(0, -0.5, -0.35))
end

-- Seis montinhos espalhados pela praca do lobby.
do
	local pileSpots = {
		{ 262, -40 }, { 338, -40 },
		{ 252, 8 }, { 348, 8 },
		{ 284, 48 }, { 316, 48 },
	}
	for _, spot in ipairs(pileSpots) do
		local x, z = spot[1], spot[2]
		local base = part("MontinhoDeNeve",
			Vector3.new(2.3, 1.1, 2.3),
			Vector3.new(x, 0.55, z), SNOW,
			Enum.Material.Snow, Enum.PartType.Ball)
		base.CanCollide = false -- nao bloqueia o caminho
		local topo = part("MontinhoDeNeveTopo",
			Vector3.new(1.4, 0.9, 1.4),
			Vector3.new(x, 1.35, z), SNOW,
			Enum.Material.Snow, Enum.PartType.Ball)
		topo.CanCollide = false
		local prompt = Instance.new("ProximityPrompt")
		prompt.Name = "PegarBolaNevePrompt"
		prompt.ActionText = "PEGAR"
		prompt.ObjectText = "Bola de neve"
		prompt.HoldDuration = 0
		prompt.MaxActivationDistance = 10
		prompt.RequiresLineOfSight = false
		prompt.Parent = base
		prompt.Triggered:Connect(function(player)
			-- So no lobby: sem partida, sem area de
			-- teste e sem bola na mao (o prompt nao
			-- desliga por jogador; quem ja tem, o
			-- servidor simplesmente ignora).
			if player:GetAttribute("ComBola") == true then return end
			if player:GetAttribute("EmPartida") == true then return end
			if player:GetAttribute("EmTeste") == true then return end
			if roles[player] == "MONSTRO"
				or roles[player] == "FUGITIVO" then return end
			player:SetAttribute("ComBola", true)
			giveSnowball(player)
			-- 1.0.11: pegar era SILENCIOSO (so a bolinha
			-- na mao, facil de nao perceber no celular) e
			-- a familia achou que "nao pegava". Avisa na
			-- tela que pegou e como arremessa.
			showStatus(player, "Pegou a bola de neve! "
				.. "Toque no mundo para arremessar!")
		end)
	end
end

-- ==========================================
-- LIMPEZA DE UM JOGADOR (volta ao normal, sem apagar moedas)
-- ==========================================
local function clearDownEffects(player)
	local character = player.Character
	if not character then return end

	for _, name in ipairs({ "ResgatePrompt", "BarraDeVida", "DestaquePegaPega", "EfeitoTontura" }) do
		local object = character:FindFirstChild(name, true)
		if object then object:Destroy() end
	end
end

local function resetPlayer(player)
	-- Escondido no armario? Sai e restaura tudo antes do reset.
	if forceUnhide then forceUnhide(player) end
	downTokens[player] = (downTokens[player] or 0) + 1
	rescuedOnce[player] = nil
	speedBoosts[player] = nil
	stunnedUntil[player] = nil
	tacklingUntil[player] = nil
	tackleGraceUntil[player] = nil
	clearSpeedEffect(player)
	player:SetAttribute("JaResgatado", false)

	clearDownEffects(player)
	restoreBody(player)
	-- 1.0.10: entrou na partida/teste, a bolinha de
	-- neve do lobby some da mao e o atributo limpa.
	player:SetAttribute("ComBola", false)
	removeSnowballHand(player)
	removeBackpack(player)
	removeInclusionSkin(player)
	-- Especiais da rodada anterior nao vazam (0.9.2).
	tacticalShield[player] = nil
	downBonus[player] = nil
	removeShieldVisual(player)
	player:SetAttribute("EscudoTatico", false)
	player:SetAttribute("FocoCalmo", false)
	player:SetAttribute("FumacaAtiva", false)
	setNinjaInvisibility(player, false)
	player:SetAttribute("EmPartida", false)
	setLimp(player, false)

	local humanoid, root = getHumanoid(player)
	if humanoid then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
	end
	if root then
		root.Anchored = false
	end
	setHealth(player, HEALTH_VICTIM, HEALTH_VICTIM)
	resetStamina(player, STAMINA_MAX)

	setRole(player, "NENHUM")
	setState(player, "NORMAL")
	applySpeed(player)

	-- De volta ao lobby: quem esta com uma skin de
	-- sobrevivente equipada ja aparece com ela no lobby.
	attachSurvivorSkin(player)
end

-- ==========================================
-- MOEDAS SALVAS (DataStore) E ENTRADA DO JOGADOR
-- DataStore e o cofrinho do Roblox: guarda moedas, missoes
-- diarias e skin escolhida mesmo depois que o jogador sai.
-- No Studio, sem acesso a API ligado, salvar pode falhar:
-- por isso tudo usa pcall e o jogo continua com o valor da sessao.
-- ==========================================
local dataStore = nil
do
	local ok, store = pcall(function()
		return DataStoreService:GetDataStore("PegaPegaExtremo_v1")
	end)
	if ok then dataStore = store end
end

local function savePlayerData(player)
	if not dataStore or not dataDirty[player] then return end
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	local state = missionState[player]
	if not coins or not state then return end

	local daily = {}
	for id, entry in pairs(state.Diaria) do
		daily[id] = { Progresso = entry.Progresso,
			Concluida = entry.Concluida,
			Resgatada = entry.Resgatada == true }
	end

	-- AREA DE TESTE (1.0): quem esta testando uma skin
	-- NAO salva a skin do teste como se fosse a dele:
	-- para o save vale a skin ORIGINAL, guardada ao
	-- entrar no teste. Testar nunca vira posse.
	local skinMonstroSave = player:GetAttribute("SkinMonstro")
		or "MascaradoDoLago"
	local skinVitimaSave = player:GetAttribute("SkinVitima")
		or "NENHUMA"
	if player:GetAttribute("EmTeste") == true then
		skinMonstroSave = player:GetAttribute("TesteOriginalMonstro")
			or skinMonstroSave
		skinVitimaSave = player:GetAttribute("TesteOriginalVitima")
			or skinVitimaSave
		if skinMonstroSave == "" then skinMonstroSave = "MascaradoDoLago" end
		if skinVitimaSave == "" then skinVitimaSave = "NENHUMA" end
	end

	local data = {
		Moedas = coins.Value,
		Dia = todayKey(),
		Diarias = daily,
		SkinMonstro = skinMonstroSave,
		SkinVerdeDesbloqueada = player:GetAttribute("SkinVerdeDesbloqueada") == true,
		SkinVampiraDesbloqueada = player:GetAttribute("SkinVampiraDesbloqueada") == true,
		SkinEspantalhoDesbloqueada = player:GetAttribute("SkinEspantalhoDesbloqueada") == true,
		SkinHackerX1Desbloqueada = player:GetAttribute("SkinHackerX1Desbloqueada") == true,
		-- 1.0: desbloqueios do Palhaco/Ogro + o cooldown
		-- da roleta de premios do lobby (1 giro gratis
		-- por hora, salvo para valer entre sessoes).
		SkinPalhacoDaNeblinaDesbloqueada = player:GetAttribute("SkinPalhacoDaNeblinaDesbloqueada") == true,
		SkinOgroSombrioDesbloqueada = player:GetAttribute("SkinOgroSombrioDesbloqueada") == true,
		RoletaPremiosProximo = player:GetAttribute("RoletaPremiosProximo") or 0,
		MissoesConcluidasTotal = player:GetAttribute("MissoesConcluidasTotal") or 0,
		MirrorDesbloqueada = player:GetAttribute("MirrorDesbloqueada") == true,
		MochilaEquipada = player:GetAttribute("MochilaEquipada") or "NENHUMA",
		-- Evento de login diario de Natal (0.8).
		EventoDiasLogin = player:GetAttribute("LoginEventoDias") or 0,
		EventoUltimoDia = player:GetAttribute("LoginEventoUltimoDia") or "",
		EventoPartidas = player:GetAttribute("LoginEventoPartidas") or 0,
		MochilaCameraDesbloqueada = player:GetAttribute("MochilaCameraDesbloqueada") == true,
		MochilaRetrovisorDesbloqueada = player:GetAttribute("MochilaRetrovisorDesbloqueada") == true,
		-- Personagem de sobrevivente escolhido (inclusao).
		SkinVitima = skinVitimaSave,
		-- Skins de sobrevivente e totais de progresso (0.9.2).
		SkinSkatistaNeonDesbloqueada = player:GetAttribute("SkinSkatistaNeonDesbloqueada") == true,
		SkinAnjoDesbloqueada = player:GetAttribute("SkinAnjoDesbloqueada") == true,
		SkinPirataDesbloqueada = player:GetAttribute("SkinPirataDesbloqueada") == true,
		SkinAstronautaDesbloqueada = player:GetAttribute("SkinAstronautaDesbloqueada") == true,
		SkinNinjaNeonDesbloqueada = player:GetAttribute("SkinNinjaNeonDesbloqueada") == true,
		SkinGuardiaoBrancoDesbloqueada = player:GetAttribute("SkinGuardiaoBrancoDesbloqueada") == true,
		RodadasJogadasTotal = player:GetAttribute("RodadasJogadasTotal") or 0,
		ResgatesTotal = player:GetAttribute("ResgatesTotal") or 0,
	}

	local ok = pcall(function()
		dataStore:SetAsync("jogador_" .. player.UserId, data)
	end)
	if ok then
		dataDirty[player] = nil
	end
end

-- Salva todo mundo de tempos em tempos e quando o servidor fecha.
task.spawn(function()
	while true do
		task.wait(60)
		for _, player in ipairs(Players:GetPlayers()) do
			savePlayerData(player)
		end
	end
end)

game:BindToClose(function()
	for _, player in ipairs(Players:GetPlayers()) do
		dataDirty[player] = true
		savePlayerData(player)
	end
end)

-- ==========================================
-- MOCHILA CAMERA: confere o requisito DUPLO do evento
-- (0.9.2): EVENTO_DIAS_META dias de login E
-- EVENTO_PARTIDAS_META partidas jogadas no evento.
-- Os dois contadores ficam em atributos e salvos na
-- DataStore. Libera UMA vez so; devolve true se
-- liberou agora.
-- ==========================================
local function checkCameraUnlock(player)
	if player:GetAttribute("MochilaCameraDesbloqueada") == true then
		return false
	end
	local dias = player:GetAttribute("LoginEventoDias") or 0
	local partidas = player:GetAttribute("LoginEventoPartidas") or 0
	if dias >= EVENTO_DIAS_META and partidas >= EVENTO_PARTIDAS_META then
		player:SetAttribute("MochilaCameraDesbloqueada", true)
		dataDirty[player] = true
		return true
	end
	return false
end

-- ==========================================
-- LOGIN DIARIO DO EVENTO DE NATAL (0.8)
-- Chamado quando o jogador entra, DEPOIS de carregar os
-- dados salvos. Se hoje (Brasilia) ainda nao contou,
-- soma 1 dia de login, paga as moedas daquele dia e
-- confere a meta da Mochila Camera. Um dia so conta
-- UMA vez: sair e voltar no mesmo dia nao adianta.
-- ==========================================
local function processDailyLogin(player, saved)
	local dias = 0
	local ultimoDia = ""
	local partidas = 0
	if type(saved) == "table" then
		if type(saved.EventoDiasLogin) == "number" then
			dias = math.max(0, math.floor(saved.EventoDiasLogin))
		end
		if type(saved.EventoUltimoDia) == "string" then
			ultimoDia = saved.EventoUltimoDia
		end
		if type(saved.EventoPartidas) == "number" then
			partidas = math.max(0, math.floor(saved.EventoPartidas))
		end
		if saved.MochilaCameraDesbloqueada == true then
			player:SetAttribute("MochilaCameraDesbloqueada", true)
		end
		if saved.MochilaRetrovisorDesbloqueada == true then
			player:SetAttribute("MochilaRetrovisorDesbloqueada", true)
		end
	end

	local ativo = eventActive()
	local hoje = eventDayKey()
	player:SetAttribute("LoginEventoDias", dias)
	player:SetAttribute("LoginEventoUltimoDia", ultimoDia)
	player:SetAttribute("LoginEventoPartidas", partidas)
	player:SetAttribute("LoginEventoAtivo", ativo)
	player:SetAttribute("LoginRecompensaHoje", 0)
	player:SetAttribute("LoginHojeColetado", ultimoDia == hoje)

	if not ativo then return end

	local contouAgora = false
	local ganhou = 0
	if ultimoDia == hoje then
		-- Ja contou hoje: o painel mostra quanto ele ganhou.
		player:SetAttribute("LoginRecompensaHoje",
			eventDayReward(math.max(dias, 1)))
	else
		dias += 1
		ganhou = eventDayReward(dias)
		reward(player, ganhou)
		player:SetAttribute("LoginEventoDias", dias)
		player:SetAttribute("LoginEventoUltimoDia", hoje)
		player:SetAttribute("LoginRecompensaHoje", ganhou)
		player:SetAttribute("LoginHojeColetado", true)
		dataDirty[player] = true
		contouAgora = true
	end

	-- Requisito DUPLO batido (login + partidas) e a
	-- mochila ainda nao liberou? Libera agora, UMA vez
	-- so (a funcao confere os dois contadores).
	local desbloqueouAgora = checkCameraUnlock(player)

	-- 1.0.7 (pedido de Junior: "tira esses textos da
	-- frente, ta bonito limpo"): NADA de letrero grande
	-- no meio da tela ao entrar. As moedas do dia sao
	-- creditadas em silencio e o progresso do evento
	-- mora onde sempre morou: no painelzinho que abre
	-- no icone 🎄. So o desbloqueio da Mochila Camera
	-- ainda avisa, e como pílula PEQUENA no topo (sem
	-- o "big"), uma vez so, porque e a recompensa
	-- maior do evento.
	if desbloqueouAgora then
		task.delay(3, function()
			if player.Parent ~= Players then return end
			showStatus(player, "🎒 MOCHILA CAMERA DESBLOQUEADA! "
				.. "Equipa na aba ITENS da LOJA!")
		end)
	end
end

-- ==========================================
-- NOME E BARRA DE VIDA FORA DA CABECA (0.9.9)
-- Pedido do filho: nada de nome de jogador flutuando
-- sobre a cabeca (o assassino usava o nome visivel
-- atraves das paredes para achar os inocentes) e
-- nada da barrinha de vida padrao do Roblox
-- (aquela que fica verde/amarela/vermelha) sobre a
-- cabeca. A UNICA barra de vida do jogo e a da HUD,
-- embaixo na tela. DisplayDistanceType.None apaga
-- nome e barra para quem olha, de perto e de longe;
-- HealthDisplayType.AlwaysOff e as distancias em 0
-- sao o reforco, caso algo tente religar a barra.
-- Aplicado em TODO personagem que nasce (lobby e
-- partida, assassino e inocente), via CharacterAdded
-- no setupPlayer, e reaplicado no setPlayerHiddenVisual.
-- ==========================================
local function hideNameAndHealthBar(character)
	local humanoid = character
		and character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
	humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
	humanoid.NameDisplayDistance = 0
	humanoid.HealthDisplayDistance = 0
end

-- ==========================================
-- GAME PASSES REAIS (1.2.1): os itens premium (Robux)
-- agora VENDEM de verdade. Os 7 passes foram criados
-- no Creator Dashboard em 06/12/2026 e estao a venda.
-- A POSSE do passe (MarketplaceService) e a fonte da
-- verdade:
-- * na ENTRADA, quem tem o passe ganha o item
--   (Passes.conferir, chamado no setupPlayer);
-- * na COMPRA pelo botao da LOJA, o prompt oficial do
--   Roblox abre (comando "ComprarPasse:<Id>" no handler
--   de poderes) e a concessao e IMEDIATA quando a
--   compra conclui (PromptGamePassPurchaseFinished).
-- Os atributos de desbloqueio sao os MESMOS que o
-- resto do codigo ja usa (e que o save grava): a
-- concessao so LIGA o atributo e marca dataDirty --
-- quem ganhou o Hacker X1 na roleta de premios, por
-- exemplo, continua dono pelo save, sem passe.
-- NOTA TECNICA: tabelas e funcoes vivem numa tabela
-- local UNICA (Passes) de proposito -- o script
-- principal vive no limite de 200 variaveis locais do
-- Luau (o erro corrigido na 1.0.6); uma tabela so
-- gasta UM registro em vez de cinco.
-- ==========================================
local Passes = {}

-- Item -> ID do passe (o preco esta no Dashboard).
Passes.IDS = {
	-- Sobreviventes premium
	Astronauta = 2109062837, -- 99 Robux
	NinjaNeon = 2107569772, -- 149 Robux
	GuardiaoBranco = 2108936840, -- 199 Robux
	-- Assassinos premium
	VerdeNatalino = 2110719554, -- 199 Robux (nome de exibicao: "Green")
	OgroSombrio = 2110613722, -- 299 Robux
	HackerX1 = 2107228118, -- 499 Robux (raro)
	-- Mochila lendaria: UM passe cobre as DUAS variantes
	-- (MirrorBranca e MirrorPreta equipam pelo mesmo
	-- atributo MirrorDesbloqueada).
	Mirror = 2105746168, -- 1.499 Robux
}

-- Item -> atributo de desbloqueio que o codigo ja usa.
-- ATENCAO: o Green e a EXCECAO do padrao "Skin<Id>":
-- o atributo dele e SkinVerdeDesbloqueada (sem o
-- "Natalino"), como o cliente do Lobby tambem le.
Passes.ATTR = {
	Astronauta = "SkinAstronautaDesbloqueada",
	NinjaNeon = "SkinNinjaNeonDesbloqueada",
	GuardiaoBranco = "SkinGuardiaoBrancoDesbloqueada",
	VerdeNatalino = "SkinVerdeDesbloqueada",
	OgroSombrio = "SkinOgroSombrioDesbloqueada",
	HackerX1 = "SkinHackerX1Desbloqueada",
	Mirror = "MirrorDesbloqueada",
}

-- Item -> nome bonito, para as mensagens ao jogador.
Passes.NOMES = {
	Astronauta = "Astronauta",
	NinjaNeon = "Ninja Neon",
	GuardiaoBranco = "Guardião Branco",
	VerdeNatalino = "Green",
	OgroSombrio = "Ogro Sombrio",
	HackerX1 = "Hacker X1",
	Mirror = "Mirror Backpack",
}

-- Concede o item de um passe: liga o atributo de
-- desbloqueio e marca para salvar. Devolve true se
-- concedeu AGORA (o atributo estava desligado).
Passes.conceder = function(player, itemId)
	local attr = Passes.ATTR[itemId]
	if not attr then return false end
	if player:GetAttribute(attr) == true then return false end
	player:SetAttribute(attr, true)
	dataDirty[player] = true
	return true
end

-- Confere a posse de cada passe e concede o que for
-- do jogador. Roda em task separada, com pcall em
-- CADA chamada: se a API do Roblox falhar ou demorar,
-- a entrada do jogador NAO trava (o save antigo
-- continua valendo e a compra na LOJA concede na hora).
Passes.conferir = function(player)
	task.spawn(function()
		for itemId, passId in pairs(Passes.IDS) do
			if player.Parent ~= Players then return end
			local ok, owns = pcall(function()
				return MarketplaceService:UserOwnsGamePassAsync(
					player.UserId, passId)
			end)
			if ok and owns then
				Passes.conceder(player, itemId)
			end
		end
	end)
end

-- Compra concluida pelo prompt oficial do Roblox:
-- concede NA HORA, sem esperar a proxima entrada.
MarketplaceService.PromptGamePassPurchaseFinished:Connect(
	function(player, gamePassId, purchased)
		if purchased ~= true then return end
		for itemId, passId in pairs(Passes.IDS) do
			if passId == gamePassId then
				Passes.conceder(player, itemId)
				emitSound(player, "CompraOk")
				showStatus(player, "Compra feita! "
					.. (Passes.NOMES[itemId] or itemId)
					.. " e seu para sempre: equipa na LOJA ou no INVENTARIO!")
				return
			end
		end
	end)

local function setupPlayer(player)
	if not player:FindFirstChild("leaderstats") then
		local stats = Instance.new("Folder")
		stats.Name = "leaderstats"
		stats.Parent = player

		local coins = Instance.new("IntValue")
		coins.Name = "Moedas"
		coins.Value = 0
		coins.Parent = stats
	end

	player:SetAttribute("Papel", "NENHUM")
	player:SetAttribute("Estado", "NORMAL")
	player:SetAttribute("JaResgatado", false)
	player:SetAttribute("SkinMonstro", "MascaradoDoLago")
	player:SetAttribute("SkinVerdeDesbloqueada", false)
	player:SetAttribute("SkinVampiraDesbloqueada", false)
	player:SetAttribute("SkinEspantalhoDesbloqueada", false)
	player:SetAttribute("SkinHackerX1Desbloqueada", false)
	-- 1.0: desbloqueios que faltavam como atributo
	-- (Palhaco/Ogro nao tinham nem atributo) + o horario
	-- do proximo giro gratis da ROLETA DE PREMIOS do
	-- lobby (os.time; 0 = pode girar agora) + o estado
	-- da AREA DE TESTE.
	player:SetAttribute("SkinPalhacoDaNeblinaDesbloqueada", false)
	player:SetAttribute("SkinOgroSombrioDesbloqueada", false)
	player:SetAttribute("RoletaPremiosProximo", 0)
	player:SetAttribute("EmTeste", false)
	player:SetAttribute("ComBola", false) -- 1.0.10: bolinha de neve do lobby
	player:SetAttribute("TesteOriginalVitima", "")
	player:SetAttribute("TesteOriginalMonstro", "")
	-- Skins de sobrevivente (0.9.2): desbloqueios e totais.
	player:SetAttribute("SkinSkatistaNeonDesbloqueada", false)
	player:SetAttribute("SkinAnjoDesbloqueada", false)
	player:SetAttribute("SkinPirataDesbloqueada", false)
	player:SetAttribute("SkinAstronautaDesbloqueada", false)
	player:SetAttribute("SkinNinjaNeonDesbloqueada", false)
	player:SetAttribute("SkinGuardiaoBrancoDesbloqueada", false)
	player:SetAttribute("RodadasJogadasTotal", 0)
	player:SetAttribute("ResgatesTotal", 0)
	player:SetAttribute("EscudoTatico", false)
	player:SetAttribute("FocoCalmo", false)
	player:SetAttribute("FumacaAtiva", false)
	player:SetAttribute("MissoesConcluidasTotal", 0)
	player:SetAttribute("MirrorDesbloqueada", false)
	player:SetAttribute("SkinVitima", "NENHUMA")
	player:SetAttribute("MochilaEquipada", "NENHUMA")
	player:SetAttribute("MochilaCameraDesbloqueada", false)
	player:SetAttribute("MochilaRetrovisorDesbloqueada", false)
	player:SetAttribute("LoginEventoDias", 0)
	player:SetAttribute("LoginEventoUltimoDia", "")
	player:SetAttribute("LoginEventoAtivo", false)
	player:SetAttribute("LoginRecompensaHoje", 0)
	player:SetAttribute("LoginHojeColetado", false)
	player:SetAttribute("LoginEventoPartidas", 0)
	player:SetAttribute("EmPartida", false)
	player:SetAttribute("Testador", false)
	-- Testador da Mirror Backpack: quem esta na lista do topo
	-- do script ja entra com a mochila lendaria liberada.
	-- O atributo Testador (0.9.2) e quem libera Retrovisor e
	-- Mirror na Temporada 1 (o painel do cliente le ele).
	for _, testerId in ipairs(TESTER_USER_IDS) do
		if player.UserId == testerId then
			player:SetAttribute("MirrorDesbloqueada", true)
			player:SetAttribute("Testador", true)
		end
	end
	healthPoints[player] = HEALTH_VICTIM
	healthMax[player] = HEALTH_VICTIM
	resetStamina(player, STAMINA_MAX)
	syncBars(player)

	-- Carrega moedas/missoes diarias/skin salvos (se existirem).
	missionState[player] = freshMissionState()
	local saved = nil
	if dataStore then
		local ok, loaded = pcall(function()
			return dataStore:GetAsync("jogador_" .. player.UserId)
		end)
		if ok and type(loaded) == "table" then
			saved = loaded
			playerData[player] = saved
			local coins = player.leaderstats:FindFirstChild("Moedas")
			if coins and type(saved.Moedas) == "number" then
				coins.Value = math.max(0, math.floor(saved.Moedas))
			end
			if type(saved.SkinMonstro) == "string" then
				player:SetAttribute("SkinMonstro", saved.SkinMonstro)
			end
			player:SetAttribute("SkinVerdeDesbloqueada",
				saved.SkinVerdeDesbloqueada == true)
			player:SetAttribute("SkinVampiraDesbloqueada",
				saved.SkinVampiraDesbloqueada == true)
			player:SetAttribute("SkinHackerX1Desbloqueada",
				saved.SkinHackerX1Desbloqueada == true)
			-- 1.0: desbloqueios do Palhaco/Ogro e o
			-- cooldown salvo da roleta de premios.
			player:SetAttribute("SkinPalhacoDaNeblinaDesbloqueada",
				saved.SkinPalhacoDaNeblinaDesbloqueada == true)
			player:SetAttribute("SkinOgroSombrioDesbloqueada",
				saved.SkinOgroSombrioDesbloqueada == true)
			if type(saved.RoletaPremiosProximo) == "number" then
				player:SetAttribute("RoletaPremiosProximo",
					math.max(0, math.floor(saved.RoletaPremiosProximo)))
			end
			-- Espantalho: contador total de missoes salvo.
			-- Quem ja completou 5+ entra com ele desbloqueado.
			if type(saved.MissoesConcluidasTotal) == "number" then
				player:SetAttribute("MissoesConcluidasTotal",
					math.max(0, math.floor(saved.MissoesConcluidasTotal)))
			end
			if saved.SkinEspantalhoDesbloqueada == true
				or (player:GetAttribute("MissoesConcluidasTotal") or 0)
					>= ESPANTALHO_MISSIONS_NEEDED then
				player:SetAttribute("SkinEspantalhoDesbloqueada", true)
			end
			if saved.MirrorDesbloqueada == true then
				player:SetAttribute("MirrorDesbloqueada", true)
			end
			if type(saved.MochilaEquipada) == "string" then
				player:SetAttribute("MochilaEquipada", saved.MochilaEquipada)
			end
			-- Skins de sobrevivente salvas (0.9.2):
			-- desbloqueios de moedinhas/premium e totais
			-- de progresso (rodadas e resgates).
			for _, skinId in ipairs({ "SkatistaNeon", "Anjo", "Pirata",
				"Astronauta", "NinjaNeon", "GuardiaoBranco" }) do
				if saved["Skin" .. skinId .. "Desbloqueada"] == true then
					player:SetAttribute("Skin" .. skinId .. "Desbloqueada", true)
				end
			end
			if type(saved.RodadasJogadasTotal) == "number" then
				player:SetAttribute("RodadasJogadasTotal",
					math.max(0, math.floor(saved.RodadasJogadasTotal)))
			end
			if type(saved.ResgatesTotal) == "number" then
				player:SetAttribute("ResgatesTotal",
					math.max(0, math.floor(saved.ResgatesTotal)))
			end
			-- Skin de sobrevivente equipada: so volta se
			-- existir E estiver desbloqueada de verdade.
			if type(saved.SkinVitima) == "string"
				and SURVIVOR_SKINS[saved.SkinVitima]
				and survivorUnlocked(player, saved.SkinVitima) then
				player:SetAttribute("SkinVitima", saved.SkinVitima)
			end
			-- 1.0: a skin de monstro SALVA so volta se o
			-- desbloqueio dela existir de verdade (save
			-- antigo ou atributo mexido nao equipa skin
			-- bloqueada; o gratis nao esta na tabela).
			local MONSTER_UNLOCK_ATTR = {
				EspantalhoDaColheita = "SkinEspantalhoDesbloqueada",
				VampiraDaLua = "SkinVampiraDesbloqueada",
				PalhacoDaNeblina = "SkinPalhacoDaNeblinaDesbloqueada",
				VerdeNatalino = "SkinVerdeDesbloqueada",
				OgroSombrio = "SkinOgroSombrioDesbloqueada",
				HackerX1 = "SkinHackerX1Desbloqueada",
			}
			local savedMonsterSkin = player:GetAttribute("SkinMonstro")
			local unlockAttr = savedMonsterSkin
				and MONSTER_UNLOCK_ATTR[savedMonsterSkin]
			if unlockAttr
				and player:GetAttribute(unlockAttr) ~= true then
				player:SetAttribute("SkinMonstro", "MascaradoDoLago")
			end
			-- Missoes diarias so valem se forem de hoje.
			if saved.Dia == todayKey() and type(saved.Diarias) == "table" then
				for id, entry in pairs(saved.Diarias) do
					local target = missionState[player].Diaria[id]
					if target and type(entry) == "table" then
						target.Progresso = tonumber(entry.Progresso) or 0
						target.Concluida = entry.Concluida == true
						target.Resgatada = entry.Resgatada == true
					end
				end
			end
		end
	end

	-- GAME PASSES (1.2.1): a posse do passe e a fonte
	-- da verdade -- quem comprou pelo site do Roblox ou
	-- numa sessao em que o save falhou recebe o item ao
	-- entrar. Roda em task separada com pcall por passe:
	-- API fora do ar nao trava a entrada de ninguem.
	Passes.conferir(player)

	-- Evento de Natal: conta o login diario de hoje
	-- (moedas do dia + progresso da Mochila Camera).
	-- 1.0.10 (blindagem): em pcall -- um erro no login
	-- diario nao pode impedir o jogador de entrar nem
	-- travar a inicializacao de quem ja esta no jogo.
	local loginOk, loginErr = pcall(processDailyLogin, player, saved)
	if not loginOk then
		warn("PegaPega: processDailyLogin falhou:", loginErr)
	end

	task.defer(function()
		if player.Parent == Players then
			sendMissions(player)
		end
	end)

	-- 1.0.8 (item 5, auditoria do timer): o desenho da
	-- pilula e o broadcast a cada 1-2s estavam CERTOS --
	-- mas quem entrava no meio de uma fase sem broadcast
	-- (roleta girando, abertura, resultado) ficava sem
	-- tempo nenhum na tela ate a fase virar, e quem esta
	-- na AREA DE TESTE nao recebe broadcast por desenho
	-- (era a provavel combinacao do teste real: um no
	-- teste = sem contagem para ele e sem elegibilidade
	-- para a rodada comecar). Garantia nova: 2s depois
	-- de entrar, o jogador recebe DIRETO o status atual
	-- do loop (o atributo StatusAtual), sem depender do
	-- proximo broadcast.
	task.delay(2, function()
		if player.Parent ~= Players then return end
		if player:GetAttribute("EmTeste") == true then return end
		local atual = game:GetAttribute("StatusAtual")
		if type(atual) == "string" and atual ~= "" then
			showStatus(player, atual)
		end
	end)

	player.CharacterAdded:Connect(function(character)
		local root = character:WaitForChild("HumanoidRootPart", 10)
		if not root then return end
		-- 0.9.9: sem nome e sem barra de vida sobre a
		-- cabeca, desde o nascimento do personagem.
		hideNameAndHealthBar(character)
		task.wait(0.2)

		-- No lobby, quem tem a Mirror Backpack equipada ja
		-- aparece com ela nas costas (so visual).
		if not roundActive and backpackUnlocked(player)
			and (player:GetAttribute("MochilaEquipada") or "NENHUMA") ~= "NENHUMA" then
			attachBackpack(player)
		end

		-- Skin de sobrevivente equipada aparece no lobby
		-- e continua como vitima na partida (nunca monstro).
		if (player:GetAttribute("SkinVitima") or "NENHUMA") ~= "NENHUMA"
			and roles[player] ~= "MONSTRO" then
			attachSurvivorSkin(player)
		end

		-- 1.0.11 (bola de neve): o atributo ComBola
		-- sobrevive ao respawn, mas o VISUAL da bola na
		-- mao morre com o personagem antigo -- o jogador
		-- ficava "com bola" sem ver bola nenhuma e o
		-- ciclo parecia quebrado. No lobby, recoloca o
		-- visual no personagem novo.
		if player:GetAttribute("ComBola") == true
			and not roundActive
			and player:GetAttribute("EmTeste") ~= true then
			giveSnowball(player)
		end

		-- 1.0.5 (item 6, print do teste): o monstro
		-- aparecia como AVATAR COMUM, sem mascara nem
		-- pecas da skin. Causa achada na auditoria: o
		-- visual do monstro era aplicado UMA vez, no
		-- comeco da rodada -- se o personagem RENASCIA
		-- no meio dela (reset no menu do Roblox, morte
		-- no Play Solo do Studio, queda seguida de
		-- respawn), o personagem novo nascia LIMPO e
		-- NINGUEM reaplicava a skin: o trecho acima so
		-- cuidava da skin de SOBREVIVENTE. Agora o
		-- monstro participante renasce COM a skin
		-- equipada, a vida e a velocidade da partida.
		if roundActive and participants[player]
			and roles[player] == "MONSTRO"
			and states[player] ~= "ELIMINADO" then
			applyMonsterSkin(player)
			applyHealth(player)
			applySpeed(player)
			syncBars(player)
		end

		-- Quem nasce fora da rodada (ou ja eliminado) vai para o lobby.
		if not roundActive or not participants[player]
			or states[player] == "ELIMINADO" then
			character:PivotTo(CFrame.new(lobbyPosition))
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.WalkSpeed = SPEED_NORMAL
				humanoid.JumpPower = 50
				humanoid.JumpHeight = 7.2
			end
			applyHealth(player)
			syncBars(player)
		end
	end)

	if player.Character then
		-- Personagem que ja existia quando o script
		-- ligou: tambem sem nome/barra (0.9.9).
		hideNameAndHealthBar(player.Character)
		task.defer(function()
			if player.Character and not roundActive then
				player.Character:PivotTo(CFrame.new(lobbyPosition))
			end
		end)
	end
end

Players.PlayerAdded:Connect(setupPlayer)

-- 1.0.10 (blindagem): pcall por jogador -- se o setup
-- de UM jogador falhar, os outros entram e o script
-- segue ate o loop de rodadas.
for _, player in ipairs(Players:GetPlayers()) do
	local ok, err = pcall(setupPlayer, player)
	if not ok then
		warn("PegaPega: setupPlayer falhou:", err)
	end
end

Players.PlayerRemoving:Connect(function(player)
	-- Escondido que saiu do jogo libera o armario.
	if forceUnhide then forceUnhide(player) end
	hiddenIn[player] = nil
	dataDirty[player] = true
	savePlayerData(player)
	participants[player] = nil
	missionState[player] = nil
	playerData[player] = nil
	dataDirty[player] = nil
	roles[player] = nil
	states[player] = nil
	rescuedOnce[player] = nil
	downTokens[player] = nil
	bolaNeveCooldowns[player] = nil
	powerCooldowns[player] = nil
	speedBoosts[player] = nil
	healthPoints[player] = nil
	healthMax[player] = nil
	stamina[player] = nil
	sprintHeld[player] = nil
	sprintActive[player] = nil
	stunnedUntil[player] = nil
	tacklingUntil[player] = nil
	tackleGraceUntil[player] = nil
	-- 1.0 (pente-fino): estas tabelas por jogador NAO
	-- eram limpas ao sair -- vazavam uma entrada para
	-- sempre a cada jogador que passava pelo servidor.
	attackReadyAt[player] = nil
	downBonus[player] = nil
	tacticalShield[player] = nil
	downYaw[player] = nil
	spawnProtectUntil[player] = nil
	originalColors[player] = nil
	-- 1.2.3: estas tres tambem nao eram limpas -- quem
	-- saia com a Fumaca do Ninja ativa deixava a foto das
	-- transparencias guardada para sempre, e os tokens
	-- dos efeitos de velocidade/Matrix idem (eles se
	-- autolimpam quando o efeito acaba, mas a entrada de
	-- quem saiu no meio do efeito ficava).
	ninjaHiddenParts[player] = nil
	matrixEffectTokens[player] = nil
	speedEffectTokens[player] = nil
	if monster == player then
		monster = nil
	end
end)

-- ==========================================
-- CONTAGEM DE FUGITIVOS
-- Vivo = NORMAL ou FERIDO. Caido ainda esta no jogo ate ser eliminado.
-- ==========================================
local function countFugitives()
	local alive, down = 0, 0
	for player in pairs(participants) do
		if player.Parent == Players and roles[player] == "FUGITIVO" then
			if states[player] == "NORMAL" or states[player] == "FERIDO" then
				alive += 1
			elseif states[player] == "CAIDO" then
				down += 1
			end
		end
	end
	return alive, down
end

-- ==========================================
-- ELIMINAR (segunda captura ou tempo de resgate acabou)
-- ==========================================
local function eliminate(player, message)
	emitSound(player, "Queda")
	if states[player] == "ELIMINADO" then return end

	-- Eliminado nao fica escondido: sai do armario antes.
	if forceUnhide then forceUnhide(player) end
	downTokens[player] = (downTokens[player] or 0) + 1
	setState(player, "ELIMINADO")
	speedBoosts[player] = nil
	sprintHeld[player] = false
	sprintActive[player] = false
	tacklingUntil[player] = nil
	clearSpeedEffect(player)

	clearDownEffects(player)
	setLimp(player, false)

	local humanoid, root = getHumanoid(player)
	if humanoid then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
	end
	if root then
		root.Anchored = false
	end
	setHealth(player, HEALTH_VICTIM, HEALTH_VICTIM)
	resetStamina(player, STAMINA_MAX)

	applySpeed(player)
	teleport(player, lobbyPosition)
	broadcast(message)
end

-- ==========================================
-- RESGATE
-- O ProximityPrompt ja segura 3 segundos (HoldDuration).
-- Quando termina, o servidor confere tudo de novo antes de valer.
-- ==========================================
local function tryRescue(rescuer, target)
	if not roundActive then return end
	if not participants[rescuer] or not participants[target] then return end
	-- So fugitivo NORMAL salva: monstro nao, ferido nao, caido nao.
	-- Escondido no armario tambem nao salva: precisa sair antes.
	if roles[rescuer] ~= "FUGITIVO" or states[rescuer] ~= "NORMAL" then return end
	if hiddenIn[rescuer] then return end
	if roles[target] ~= "FUGITIVO" or states[target] ~= "CAIDO" then return end
	if rescuedOnce[target] then return end

	local _, rescuerRoot = getHumanoid(rescuer)
	local targetHumanoid, targetRoot = getHumanoid(target)
	if not rescuerRoot or not targetRoot or not targetHumanoid then return end

	-- Confere a distancia no servidor (nao confia so no cliente).
	if (rescuerRoot.Position - targetRoot.Position).Magnitude > RESCUE_DISTANCE then
		return
	end

	-- Resgate valeu!
	downTokens[target] = (downTokens[target] or 0) + 1
	rescuedOnce[target] = true
	target:SetAttribute("JaResgatado", true)
	setState(target, "FERIDO")

	clearDownEffects(target)
	setHighlight(target, ORANGE)
	setLimp(target, true)

	-- Levanta o personagem de volta, em pe, no mesmo lugar.
	local yaw = downYaw[target] or 0
	targetRoot.Anchored = false
	target.Character:PivotTo(
		CFrame.new(targetRoot.Position + Vector3.new(0, 2, 0)) * CFrame.Angles(0, yaw, 0)
	)
	targetHumanoid.PlatformStand = false
	targetHumanoid.AutoRotate = true
	-- Metade da vida: 50 de 100 na barra. O maximo continua
	-- 100 para a barra mostrar a verdade (e uma cura futura
	-- poder encher de novo sem trocar o tamanho da barra).
	setHealth(target, HEALTH_VICTIM / 2, HEALTH_VICTIM)
	-- Ferido tambem cansa mais rapido: estamina maxima menor.
	local energy = stamina[target]
	if energy then
		energy.Maximo = STAMINA_MAX_INJURED
		energy.Valor = math.min(energy.Valor, STAMINA_MAX_INJURED)
		syncBars(target)
	end

	applySpeed(target)
	reward(rescuer, COINS_RESCUE)
	addMissionProgress(rescuer, "Resgate", 1)
	-- Total de resgates salvo: e o desbloqueio do
	-- Militar Extremo (0.9.2).
	rescuer:SetAttribute("ResgatesTotal",
		(rescuer:GetAttribute("ResgatesTotal") or 0) + 1)
	dataDirty[rescuer] = true
	broadcast(rescuer.Name .. " resgatou " .. target.Name .. "! (+" .. COINS_RESCUE .. " moedas)")
	emitSound(rescuer, "Resgate")
	emitSound(target, "Resgate")
	-- 0.9.8: faiscas VERDES subindo em quem levantou:
	-- o resgate ganha um momento visivel (verde e a cor
	-- de "amigo a salvo" no jogo: marca do caido, visao).
	spawnSparkBurst(target, Color3.fromRGB(110, 255, 150), 9,
		{ Size = 0.3, Life = 0.6, Rise = 2.6 })
	-- 1.4.0 (VFX): as faiscas DOURADAS subindo em quem
	-- levantou sao desenhadas por TODOS os clientes (as
	-- verdes do servidor, acima, continuam como estavam).
	powerEvent:FireAllClients("Vfx", "Resgate", target)
end

-- Deita o personagem CAIDO no chao (a pose de caido):
-- acha o chao embaixo por raycast, deita mantendo a
-- direcao guardada (downYaw) e ancora o root. Usada
-- pela derrubada (knockDown) E pela rede de seguranca
-- da 1.0.5: quando um caido e devolvido de fora do
-- mapa, ele volta DEITADO, sem mudar de estado.
local function lieDownOnGround(player)
	local character = player.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root then return end
	humanoid.AutoRotate = false
	humanoid.PlatformStand = true
	local yaw = downYaw[player]
	if not yaw then
		local look = root.CFrame.LookVector
		yaw = math.atan2(-look.X, -look.Z)
		downYaw[player] = yaw
	end
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.FilterDescendantsInstances = { character }
	local hit = Workspace:Raycast(root.Position,
		Vector3.new(0, -12, 0), rayParams)
	local groundY = if hit then hit.Position.Y + 1
		else root.Position.Y - 2
	local lyingPosition = Vector3.new(root.Position.X, groundY,
		root.Position.Z)
	character:PivotTo(
		CFrame.new(lyingPosition) * CFrame.Angles(0, yaw, 0)
			* CFrame.Angles(math.rad(-90), 0, 0)
	)
	root.Anchored = true
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
end

-- ==========================================
-- DERRUBAR A VITIMA (primeira captura)
-- ==========================================
local function knockDown(player)
	emitSound(player, "Queda")
	if monster then emitSound(monster, "Queda") end
	setState(player, "CAIDO")
	speedBoosts[player] = nil
	sprintHeld[player] = false
	sprintActive[player] = false
	clearSpeedEffect(player)
	-- Encostou, caiu e tomou dano: fica com metade da vida.
	-- A barrinha acima da cabeca continua sendo o tempo de
	-- resgate; a vida de verdade aparece na barra embaixo.
	setHealth(player, math.min(healthPoints[player] or HEALTH_VICTIM,
		HEALTH_VICTIM / 2), HEALTH_VICTIM)

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then
		eliminate(player, player.Name .. " foi eliminado!")
		return
	end

	applySpeed(player)

	-- Deita o personagem no chao, mantendo a direcao
	-- que ele olhava (a pose mora em lieDownOnGround,
	-- compartilhada com a rede de seguranca da 1.0.5).
	local look = root.CFrame.LookVector
	downYaw[player] = math.atan2(-look.X, -look.Z)
	lieDownOnGround(player)

	setHighlight(player, YELLOW)

	-- Barra de vida/sangue acima da cabeca, esvaziando em DOWN_TIME.
	local bar = Instance.new("BillboardGui")
	bar.Name = "BarraDeVida"
	bar.Size = UDim2.new(4, 0, 0.6, 0)
	bar.StudsOffset = Vector3.new(0, 3, 0)
	bar.AlwaysOnTop = true
	bar.Adornee = root
	bar.Parent = player.Character

	local background = Instance.new("Frame")
	background.Size = UDim2.fromScale(1, 1)
	background.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	background.BorderSizePixel = 0
	background.Parent = bar

	local fill = Instance.new("Frame")
	fill.Name = "Preenchimento"
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = RED
	fill.BorderSizePixel = 0
	fill.Parent = background

	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Text = "SOCORRO!"
	text.TextColor3 = Color3.new(1, 1, 1)
	text.TextStrokeTransparency = 0
	text.Font = Enum.Font.GothamBlack
	text.TextScaled = true
	text.Parent = background

	-- Botao de resgate: segurar por RESCUE_TIME segundos.
	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "ResgatePrompt"
	prompt.ActionText = "Resgatar"
	prompt.ObjectText = player.Name
	prompt.HoldDuration = RESCUE_TIME
	prompt.MaxActivationDistance = RESCUE_DISTANCE
	prompt.RequiresLineOfSight = false
	prompt.Parent = root

	prompt.Triggered:Connect(function(rescuer)
		tryRescue(rescuer, player)
	end)

	broadcast(player.Name .. " CAIU! Alguem resgata em " .. DOWN_TIME .. " segundos!")

	-- Contagem regressiva da barra. O token cancela esta contagem
	-- se a vitima for resgatada/eliminada antes do tempo acabar.
	-- A BENCAO do Anjo (0.9.2) pode somar segundos nesta
	-- contagem pelo downBonus: a barra usa o total com bonus.
	local token = (downTokens[player] or 0) + 1
	downTokens[player] = token
	downBonus[player] = 0

	task.spawn(function()
		local started = os.clock()
		while roundActive and states[player] == "CAIDO"
			and downTokens[player] == token do
			local total = DOWN_TIME + (downBonus[player] or 0)
			local remaining = total - (os.clock() - started)
			if remaining <= 0 then
				eliminate(player, player.Name .. " nao foi resgatado e foi eliminado!")
				break
			end
			if fill.Parent then
				fill.Size = UDim2.fromScale(math.clamp(remaining / total, 0, 1), 1)
			end
			task.wait(0.1)
		end
	end)
end

-- ==========================================
-- CAPTURA DO MONSTRO
-- Primeira vez derruba. Se ja foi resgatado, elimina direto.
-- ==========================================
local function capture(target)
	if not roundActive then return end
	-- Assassino tonto nao pega ninguem; vitima no meio da
	-- rasteira (e logo depois de acertar) tambem nao e pega,
	-- senao ela cairia no mesmo instante em que acerta.
	if monster and isStunned(monster) then return end
	if (tacklingUntil[target] or 0) > os.clock() then return end
	if (tackleGraceUntil[target] or 0) > os.clock() then return end
	if roles[target] ~= "FUGITIVO" then return end
	if states[target] == "CAIDO" or states[target] == "ELIMINADO" then return end

	if monster then
		addMissionProgress(monster, "Derrubou", 1)
	end
	if rescuedOnce[target] or states[target] == "FERIDO" then
		eliminate(target, "O monstro pegou " .. target.Name .. " de novo! Eliminado!")
	else
		knockDown(target)
	end
end

-- ==========================================
-- GOLPE DO ASSASSINO (0.9.1, implementado de verdade)
-- O cliente manda o evento "Atacar" (botao ATACAR na
-- tela, tecla F ou clique do mouse) e o servidor decide:
-- so vale para o MONSTRO da rodada, com a rodada ativa,
-- sem tontura e com a recarga de 1,2s vencida. O golpe
-- balanca a arma da skin (brilho/faisca + som opcional) e
-- procura a vitima valida MAIS PERTO dentro do alcance
-- (ATTACK_RANGE) e do cone de frente (ATTACK_CONE_DOT).
-- Acerta NO MAXIMO uma vitima por golpe, chamando
-- capture() nela (que mantem as protecoes de sempre:
-- tontura, rasteira e graca pos-rasteira). Sem vitima no
-- alcance, e golpe no vazio: so efeito e recarga.
-- NENHUM outro caminho derruba por contato: a antiga
-- connectMonsterTouch foi removida na 0.9.1.
-- ==========================================
local function playAttackSwingEffect(attacker)
	local character = attacker.Character
	if not character then return end

	-- Brilho/faisca rapida nas pecas da arma da skin
	-- (a foice: padrao do assassino e a do Espantalho
	-- usam o mesmo comeco de nome, "Foice").
	local folder = character:FindFirstChild("SkinMonstroVisual")
	if folder then
		local flashed = {}
		for _, piece in ipairs(folder:GetDescendants()) do
			if piece:IsA("BasePart")
				and piece.Name:sub(1, 5) == "Foice" then
				table.insert(flashed, { Part = piece, Material = piece.Material })
				piece.Material = Enum.Material.Neon
			end
		end
		if #flashed > 0 then
			-- 0,2s de brilho (0.9.5: era 0,15): o flash da
			-- foice fica legivel no balanco, sem exagero.
			task.delay(0.2, function()
				for _, entry in ipairs(flashed) do
					if entry.Part.Parent then
						entry.Part.Material = entry.Material
					end
				end
			end)
			-- 0.9.8: faisquinhas cor de osso voando junto
			-- com o balanco, para o golpe "cortar o ar" de
			-- um jeito que da para ver de longe.
			-- 1.0.1: o HACKER X1 nao solta faisca comum:
			-- o brilho do golpe DELE e a chuva de numeros
			-- Matrix em volta dele (so dele).
			if attacker:GetAttribute("SkinMonstro") == "HackerX1" then
				addMatrixEffect(attacker, 0.7)
			else
				spawnSparkBurst(attacker, Color3.fromRGB(255, 238, 190), 4,
					{ Size = 0.22, Life = 0.35, Rise = 0.8 })
			end
		end
	end

	-- Som do balanco: so toca se um ID for configurado em
	-- ATTACK_SOUND_ID (vazio por enquanto, de proposito).
	if ATTACK_SOUND_ID ~= "" then
		local _, root = getHumanoid(attacker)
		if root then
			local sound = Instance.new("Sound")
			sound.Name = "SomGolpe"
			sound.SoundId = ATTACK_SOUND_ID
			sound.Volume = 0.5
			sound.Parent = root
			sound:Play()
			task.delay(1, function()
				if sound.Parent then sound:Destroy() end
			end)
		end
	end
end

local function monsterAttack(attacker)
	if not roundActive or monsterDefeated then return end
	if not monster or attacker ~= monster then return end
	if not participants[attacker] or roles[attacker] ~= "MONSTRO" then return end
	if states[attacker] == "CAIDO" or states[attacker] == "ELIMINADO" then return end
	if isStunned(attacker) then return end

	-- Recarga de 1,2s entre um golpe e outro.
	local now = os.clock()
	if (attackReadyAt[attacker] or 0) > now then return end
	attackReadyAt[attacker] = now + ATTACK_COOLDOWN

	local _, attackerRoot = getHumanoid(attacker)
	if not attackerRoot then return end

	playAttackSwingEffect(attacker)
	-- 1.4.0 (VFX): o arco de corte com faiscas e desenhado
	-- por TODOS os clientes (padrao Fx da bola de neve):
	-- o servidor so avisa quem golpeou; a mecanica nao muda.
	powerEvent:FireAllClients("Vfx", "Golpe", attacker)
	emitSound(attacker, "GolpeFoice")
	-- Avisa o cliente do assassino para pintar a recarga
	-- de 1,2s no botao ATACAR.
	powerEvent:FireClient(attacker, "AtaqueAceito")

	-- Vitima valida mais perto: FUGITIVO NORMAL ou FERIDO,
	-- dentro do alcance e na frente do assassino (cone).
	local lookFlat = Vector3.new(attackerRoot.CFrame.LookVector.X, 0,
		attackerRoot.CFrame.LookVector.Z)
	if lookFlat.Magnitude < 0.1 then return end
	lookFlat = lookFlat.Unit

	local bestTarget = nil
	local bestDistance = math.huge
	for player in pairs(participants) do
		if roles[player] == "FUGITIVO" and not hiddenIn[player]
			and (states[player] == "NORMAL" or states[player] == "FERIDO") then
			local _, targetRoot = getHumanoid(player)
			if targetRoot then
				local offset = targetRoot.Position - attackerRoot.Position
				local distance = offset.Magnitude
				if distance <= ATTACK_RANGE and distance < bestDistance then
					local flat = Vector3.new(offset.X, 0, offset.Z)
					if flat.Magnitude > 0.1
						and lookFlat:Dot(flat.Unit) >= ATTACK_CONE_DOT then
						bestTarget = player
						bestDistance = distance
					end
				end
			end
		end
	end

	if bestTarget then
		-- 1.4.0 (VFX): flash de impacto em quem recebeu o
		-- golpe (vale para o bloqueio do escudo e para a
		-- captura: os clientes desenham o estouro no alvo).
		powerEvent:FireAllClients("Vfx", "Impacto", bestTarget)
		if tacticalShield[bestTarget] then
			-- ESCUDO TATICO (especial do Militar): bloqueia
			-- UM golpe e acaba. O golpe gasta a recarga do
			-- assassino do mesmo jeito, mas ninguem cai.
			tacticalShield[bestTarget] = nil
			bestTarget:SetAttribute("EscudoTatico", false)
			removeShieldVisual(bestTarget)
			-- 0.9.8: faiscas azuis estourando no bloqueio,
			-- para os dois lados VEREM que o escudo segurou
			-- o golpe (antes era so texto na tela).
			spawnSparkBurst(bestTarget, Color3.fromRGB(140, 210, 255), 8,
				{ Size = 0.3, Life = 0.45, Rise = 1.4 })
			showStatus(bestTarget, "Seu ESCUDO TATICO bloqueou o golpe!")
			showStatus(attacker, "O golpe bateu no ESCUDO TATICO de "
				.. bestTarget.Name .. "!")
		else
			capture(bestTarget)
		end
	end
end

local function clearRoundConnections()
	for _, connection in ipairs(roundConnections) do
		connection:Disconnect()
	end
	table.clear(roundConnections)
end

-- (0.9.1) A antiga captura por toque morava aqui
-- (connectMonsterTouch: Touched no corpo do monstro +
-- conferencia de distancia de 4,5 studs chamando
-- capture()). Foi REMOVIDA de proposito: encostar nao
-- derruba mais ninguem. Quem derruba e o golpe do botao
-- ATACAR, na funcao monsterAttack, logo acima.

-- ==========================================
-- GERADORES (objetivo bonus do inocente)
-- Tres geradores na arena. Inocente NORMAL ou FERIDO conserta
-- segurando o botao: ferido pode porque ja anda devagar e cai
-- com um toque, entao o gerador vira uma chance de voltar ao
-- jogo. Monstro, caido e eliminado nao consertam.
-- Premio de quem termina: moedas + velocidade temporaria +
-- ver o assassino atraves das paredes por alguns segundos
-- (so na tela de quem consertou).
-- IMPORTANTE: gerador NAO muda a vitoria. Quem vence continua
-- sendo: monstro elimina todo mundo ou inocentes sobrevivem
-- ate o tempo acabar.
-- ==========================================
local generators = {}

local function generatorEligible(player)
	return roundActive and participants[player]
		and roles[player] == "FUGITIVO" and not hiddenIn[player]
		and (states[player] == "NORMAL" or states[player] == "FERIDO")
end

local function setGeneratorVisual(generator)
	if generator.Done then
		generator.Lamp.Color = Color3.fromRGB(120, 214, 150)
		generator.Light.Color = Color3.fromRGB(120, 214, 150)
		generator.Light.Brightness = 1.4
		generator.Light.Enabled = true
		generator.Fill.Size = UDim2.fromScale(1, 1)
		generator.Fill.BackgroundColor3 = Color3.fromRGB(120, 214, 150)
		generator.Prompt.Enabled = false
	else
		generator.Lamp.Color = Color3.fromRGB(120, 45, 50)
		generator.Light.Color = Color3.fromRGB(190, 62, 66)
		generator.Light.Brightness = 0.7
		generator.Light.Enabled = true
		generator.Fill.Size = UDim2.fromScale(0, 1)
		generator.Fill.BackgroundColor3 = YELLOW
		generator.Prompt.Enabled = true
	end
end

local function resetGenerators()
	for _, generator in ipairs(generators) do
		generator.Done = false
		generator.RepairingBy = nil
		generator.HoldStarted = nil
		generator.Token += 1
		setGeneratorVisual(generator)
	end
end

local function cancelGeneratorRepair(generator, player)
	if generator.RepairingBy ~= player then return end
	-- 1.0: se o minigame de fios estiver aberto na tela
	-- dele, manda fechar (saiu do alcance, caiu, a rodada
	-- acabou ou ele mesmo cancelou).
	powerEvent:FireClient(player, "GeradorMinigameFecha")
	generator.RepairingBy = nil
	generator.HoldStarted = nil
	generator.Token += 1
	if not generator.Done then
		generator.Fill.Size = UDim2.fromScale(0, 1)
	end
end

local function completeGenerator(generator, player)
	if generator.Done or not generatorEligible(player) then return end

	local _, root = getHumanoid(player)
	if not root then return end
	if (root.Position - generator.Position).Magnitude > GENERATOR_DISTANCE then
		return
	end

	-- Marca como pronto ANTES do premio: ninguem ganha duas vezes
	-- do mesmo gerador na mesma rodada.
	generator.Done = true
	generator.RepairingBy = nil
	generator.HoldStarted = nil
	generator.Token += 1
	setGeneratorVisual(generator)
	-- 1.4.0 (VFX): o estouro de faiscas eletricas amarelas
	-- no momento em que o gerador liga e desenhado por
	-- TODOS os clientes, na posicao do gerador.
	powerEvent:FireAllClients("Vfx", "Gerador", generator.Position)

	reward(player, GENERATOR_COINS)
	grantSpeedBoost(player, GENERATOR_BOOST_TIME, GENERATOR_BOOST_SPEED)
	-- 0.9.8: o premio de velocidade do gerador nao tinha
	-- efeito visual nenhum; agora solta os mesmos raios
	-- amarelos das outras supervelocidades.
	addLightningEffect(player, GENERATOR_BOOST_TIME)
	addMissionProgress(player, "ConsertouGerador", 1)

	-- Revela o assassino so para quem consertou: o cliente dessa
	-- pessoa desenha o destaque local, ninguem mais ve.
	if monster and monster.Parent == Players then
		powerEvent:FireClient(player, "RevelarAssassino", VISION_TIME)
	end
	emitSound(player, "Gerador")
	showStatus(player, "Gerador ligado! +" .. GENERATOR_COINS
		.. " moedas, velocidade e visao do assassino!")
end

local function startGeneratorRepair(generator, player)
	if generator.Done or generator.RepairingBy then return end
	if not generatorEligible(player) then return end

	local _, root = getHumanoid(player)
	if not root then return end
	if (root.Position - generator.Position).Magnitude > GENERATOR_DISTANCE then
		return
	end

	generator.RepairingBy = player
	generator.HoldStarted = os.clock()
	generator.Token += 1
	local token = generator.Token

	-- MINIGAME DE FIOS (1.0): em vez de so segurar e
	-- esperar, o servidor ABRE o quebra-cabeca de fios na
	-- tela do jogador (cliente de Poderes): ligar cada
	-- fio colorido na saida da MESMA cor. Completar o
	-- quebra-cabeca dispara "GeradorConcluido" e o
	-- servidor valida (quem, qual gerador, tempo minimo
	-- e distancia) antes de chamar completeGenerator.
	powerEvent:FireClient(player, "GeradorMinigame",
		generator.Index, generator.Position)
	-- A barrinha do gerador fica no meio enquanto o
	-- minigame esta aberto: leitura visual de "conserto
	-- em andamento" para quem passa por perto.
	generator.Fill.Size = UDim2.fromScale(0.5, 1)

	-- Vigia do conserto: se o jogador cair, for
	-- eliminado, sair do alcance, entrar no armario ou a
	-- rodada acabar, o conserto cancela SEM punicao (e o
	-- minigame fecha na tela dele). O assassino continua
	-- podendo interromper do jeito de sempre: derrubando
	-- quem esta consertando.
	task.spawn(function()
		while generator.Token == token and generator.RepairingBy == player
			and not generator.Done do
			if not generatorEligible(player) or player.Parent ~= Players then
				cancelGeneratorRepair(generator, player)
				return
			end
			local _, currentRoot = getHumanoid(player)
			if not currentRoot
				or (currentRoot.Position - generator.Position).Magnitude
					> GENERATOR_DISTANCE then
				cancelGeneratorRepair(generator, player)
				return
			end
			task.wait(0.15)
		end
	end)
end

-- Visual de terror, so com pecas: caixa de metal gasto, painel, luzinha,
-- cano em cima e plaquinha. Apagado = luz vermelhinha fraca;
-- consertado = luz verde acesa.
local function createGenerator(index, position)
	local model = Instance.new("Model")
	model.Name = "Gerador" .. index
	model.Parent = map

	-- Vira a frente do gerador para o meio da arena.
	local baseCFrame = CFrame.lookAt(position, Vector3.new(0, position.Y, 0))

	local function genPart(name, size, localPosition, color, material, shape)
		local piece = Instance.new("Part")
		piece.Name = name
		piece.Size = size
		piece.CFrame = baseCFrame * CFrame.new(localPosition)
		piece.Anchored = true
		piece.Color = color
		piece.Material = material or Enum.Material.SmoothPlastic
		piece.TopSurface = Enum.SurfaceType.Smooth
		piece.BottomSurface = Enum.SurfaceType.Smooth
		if shape then piece.Shape = shape end
		piece.Parent = model
		return piece
	end

	local body = genPart("CorpoGerador", Vector3.new(6, 4.4, 4),
		Vector3.new(0, 2.2, 0), Color3.fromRGB(42, 46, 54), Enum.Material.Metal)
	local panel = genPart("PainelGerador", Vector3.new(4.6, 3, 0.4),
		Vector3.new(0, 2.3, -2.1), Color3.fromRGB(18, 19, 26), Enum.Material.Metal)
	panel.CanCollide = false
	genPart("TopoGerador", Vector3.new(6.6, 0.7, 4.6),
		Vector3.new(0, 4.7, 0), YELLOW, Enum.Material.Metal).CanCollide = false
	local pipe = genPart("CanoGerador", Vector3.new(1.4, 3, 1.4),
		Vector3.new(1.8, 6, 0.8), Color3.fromRGB(74, 66, 60),
		Enum.Material.Metal, Enum.PartType.Cylinder)
	pipe.CanCollide = false
	-- Cilindro nasce deitado: gira para ficar em pe.
	pipe.CFrame = baseCFrame * CFrame.new(1.8, 6, 0.8)
		* CFrame.Angles(0, 0, math.rad(90))

	local lamp = genPart("LuzGerador", Vector3.new(1.5, 1.5, 1.5),
		Vector3.new(0, 3.4, -2.5), Color3.fromRGB(120, 45, 50),
		Enum.Material.Neon, Enum.PartType.Ball)
	lamp.CanCollide = false
	local light = Instance.new("PointLight")
	light.Range = 18
	light.Parent = lamp

	-- 1.3.0 (pedido do Junior): SEM o texto grandao
	-- flutuante sobre o gerador (o nome "GERADOR" /
	-- "GERADOR LIGADO!" tapava a tela). Fica so a
	-- barrinha de progresso do conserto, discreta; quem
	-- avisa o estado e a LUZINHA (vermelha = quebrado,
	-- verde = ligado) e o prompt some quando conserta.
	local board = Instance.new("BillboardGui")
	board.Name = "PlacaGerador"
	board.Size = UDim2.new(5, 0, 0.35, 0)
	board.StudsOffset = Vector3.new(0, 6.4, 0)
	board.AlwaysOnTop = false
	board.Adornee = body
	board.Parent = model

	local barBackground = Instance.new("Frame")
	barBackground.Size = UDim2.new(1, -16, 0, 9)
	barBackground.Position = UDim2.new(0, 8, 0, 2)
	barBackground.BackgroundColor3 = Color3.fromRGB(16, 15, 20)
	barBackground.BackgroundTransparency = 0.25
	barBackground.BorderSizePixel = 0
	barBackground.Parent = board

	local fill = Instance.new("Frame")
	fill.Name = "ProgressoGerador"
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = YELLOW
	fill.BorderSizePixel = 0
	fill.Parent = barBackground

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "GeradorPrompt"
	prompt.ActionText = "Consertar"
	prompt.ObjectText = "Gerador"
	-- 1.0: segurar so 0,5s (o "plugar"); quem conserta
	-- de verdade e o minigame de fios que abre em seguida.
	prompt.HoldDuration = 0.5
	prompt.MaxActivationDistance = GENERATOR_DISTANCE
	prompt.RequiresLineOfSight = false
	prompt.Parent = body

	local generator = {
		Index = index,
		Model = model,
		Position = position,
		Prompt = prompt,
		Lamp = lamp,
		Light = light,
		Fill = fill,
		Done = false,
		RepairingBy = nil,
		HoldStarted = nil,
		Token = 0,
	}
	table.insert(generators, generator)
	setGeneratorVisual(generator)

	prompt.PromptButtonHoldBegan:Connect(function(player)
		startGeneratorRepair(generator, player)
	end)
	prompt.PromptButtonHoldEnded:Connect(function(_player)
		-- 1.0: soltar o botao NAO cancela mais: o jogador
		-- solta justamente para JOGAR o minigame de fios.
		-- O cancelamento agora e por distancia, estado
		-- (caiu/foi interrompido) ou pelo botao de fechar
		-- do proprio minigame ("GeradorCancelado").
	end)
	prompt.Triggered:Connect(function(_player)
		-- 1.0: o Triggered do prompt nao conclui mais
		-- nada: quem conclui o conserto e o minigame de
		-- fios, validado pelo servidor em
		-- "GeradorConcluido" (tempo minimo + distancia).
	end)
end

createGenerator(1, Vector3.new(-78, 0, 18))
createGenerator(2, Vector3.new(78, 0, -18))
-- 0.9.3: o gerador 3 SUBIU para o TERRACO DA VILA (piso
-- em y=9, fundo norte da arena). Era (20, 0, 82), no sul.
-- Os geradores 1 e 2 nao mudaram de lugar.
createGenerator(3, Vector3.new(20, 9, -82))

-- ==========================================
-- ARMARIOS PARA SE ESCONDER (0.9.1, Junior e o filho)
-- Seis armarios altos encostados nas paredes da arena,
-- sempre com espaco livre na frente (rota de fuga).
-- Regras (validadas no servidor):
-- * So inocente NORMAL ou FERIDO entra, pelo prompt
--   "Esconder". Assassino NAO entra; caido NAO entra.
-- * Dentro do armario: o personagem fica invisivel e
--   sem nome para os outros, travado (ancorado, sem
--   andar e sem usar poderes), NAO pode ser capturado
--   (o golpe do assassino ignora escondido) e NAO
--   aparece no poder de VISAO do assassino.
-- * Prompt "Sair" devolve o jogador para a frente do
--   armario, visivel de novo. Um jogador por armario.
-- * Se a rodada acabar (ou o jogador sair do jogo),
--   forceUnhide/resetPlayer restaura tudo.
-- * Limitacao: escondido tambem nao resgata, nao
--   conserta gerador e continua ouvindo a tensao — o
--   armario protege, mas nao joga por ele.
-- A porta abre/fecha com um giro rapido (efeito visual
-- simples, sem som proprio por enquanto).
-- Melhorias 0.9.9 (feedback do teste do filho):
-- * DE FRENTE PARA A PORTA: quem entra fica virado
--   para a porta, olhando RETO (a 0.9.1 mirava num
--   ponto no chao e o personagem inclinava de cara
--   para baixo); AutoRotate desligado enquanto esta
--   escondido, para o comando de andar nao virar ele.
-- * FRESTA PARA ESPIAR: a porta tem uma abertura
--   horizontal com veneziana na altura dos olhos de
--   quem esta dentro (geometria de verdade, nao e
--   truque): da para ver a frente do armario e onde
--   o assassino esta sem sair. Quem esta fora ve so
--   a veneziana escura -- e o escondido continua
--   invisivel e sem nome, como sempre.
-- * ASSASSINO ABRE ARMARIOS: prompt proprio dele
--   ("Abrir", so aparece na tela do assassino -- o
--   cliente de Poderes filtra os prompts por papel).
--   Com alguem dentro: o escondido e EXPULSO para a
--   frente do armario, visivel e livre para correr
--   (derrubar continua sendo so no ATACAR: abrir NAO
--   captura ninguem). Vazio: a porta so abre e fecha.
-- ==========================================
local lockers = {}
local toggleLocker -- declarado aqui, definido mais abaixo
local monsterOpenLocker -- idem (0.9.9): assassino abrindo armario

local function setLockerDoor(locker, open)
	local target = open and math.rad(-105) or 0
	task.spawn(function()
		local steps = 6
		for i = 1, steps do
			if not locker.Door or not locker.Door.Parent then return end
			local angle = target * (i / steps)
			-- A porta tem varias pecas desde a 0.9.9
			-- (paineis, laterais da fresta e veneziana):
			-- todas giram juntas em volta da dobradica,
			-- cada uma pelo seu deslocamento guardado.
			local hingeCF = locker.Hinge * CFrame.Angles(0, angle, 0)
			for _, entry in ipairs(locker.DoorParts) do
				if entry.Part.Parent then
					entry.Part.CFrame = hingeCF * entry.Offset
				end
			end
			if locker.Knob and locker.Knob.Parent then
				locker.Knob.CFrame = locker.Hinge
					* CFrame.Angles(0, angle, 0)
					* CFrame.new(locker.Width - 0.9, 0, -0.45)
			end
			task.wait(0.03)
		end
	end)
end

local function buildLocker(x, z, yaw)
	local width, height, depth = 4.4, 9.5, 3.4
	local cf = CFrame.new(x, 0, z) * CFrame.Angles(0, math.rad(yaw), 0)
	local function lockerPart(name, size, offset, color, material)
		local p = part(name, size, Vector3.new(x, offset.Y, z), color, material)
		p.CFrame = cf * CFrame.new(offset)
		return p
	end

	-- Caixa: fundo, laterais, teto e chão (a frente e a porta).
	lockerPart("ArmarioFundo", Vector3.new(width, height, 0.5),
		Vector3.new(0, height / 2, depth / 2 - 0.25),
		Color3.fromRGB(44, 40, 50), Enum.Material.Metal)
	for _, side in ipairs({ -1, 1 }) do
		lockerPart("ArmarioLateral", Vector3.new(0.5, height, depth),
			Vector3.new(side * (width / 2 - 0.25), height / 2, 0),
			Color3.fromRGB(50, 46, 58), Enum.Material.Metal)
	end
	lockerPart("ArmarioTeto", Vector3.new(width, 0.5, depth),
		Vector3.new(0, height - 0.25, 0),
		Color3.fromRGB(38, 35, 46), Enum.Material.Metal)
	local snow = lockerPart("NeveArmario", Vector3.new(width * 0.92, 0.5, depth * 0.9),
		Vector3.new(0, height + 0.2, 0), SNOW, Enum.Material.Snow)
	snow.CanCollide = false
	local locker = { CF = cf, Width = width, Occupant = nil, AbrirEm = 0 }

	-- Porta: gira na dobradica da esquerda (Hinge guarda o
	-- CFrame do eixo; a porta nasce fechada).
	-- 0.9.9: a porta NAO e mais uma placa so. Ela tem
	-- painel de baixo, painel de cima e, no meio, uma
	-- FRESTA horizontal na altura dos olhos de quem esta
	-- dentro (y ~4,45 a ~5,15), com duas laminazinhas
	-- inclinadas (veneziana) nas bordas e laterais
	-- fechando o vao. Pela fresta, o escondido espia a
	-- frente do armario e ve o assassino chegando, sem
	-- sair; quem esta fora ve so a veneziana escura.
	-- Todas as pecas guardam o deslocamento em relacao a
	-- dobradica (DoorParts) e giram juntas na abertura.
	locker.Hinge = cf * CFrame.new(-width / 2 + 0.25, height / 2, -depth / 2)
	local doorColor = Color3.fromRGB(96, 44, 52)
	local lipColor = Color3.fromRGB(74, 34, 42)
	locker.DoorParts = {}
	local function doorPart(name, size, offset, color)
		local p = part(name, size, Vector3.new(x, height / 2, z),
			color, Enum.Material.Metal)
		p.CFrame = locker.Hinge * offset
		table.insert(locker.DoorParts, { Part = p, Offset = offset })
		return p
	end
	-- Painel de baixo (a peca principal: segura os prompts).
	local door = doorPart("ArmarioPorta",
		Vector3.new(width - 0.4, 4.25, 0.35),
		CFrame.new(width / 2 - 0.2, -2.425, 0), doorColor)
	locker.Door = door
	-- Painel de cima.
	doorPart("ArmarioPortaCima",
		Vector3.new(width - 0.4, 4.15, 0.35),
		CFrame.new(width / 2 - 0.2, 2.475, 0), doorColor)
	-- Laterais da fresta (fecham os lados do vao).
	for _, sideX in ipairs({ 0.15, width - 0.55 }) do
		doorPart("ArmarioPortaLado",
			Vector3.new(0.3, 0.7, 0.35),
			CFrame.new(sideX, 0.05, 0), doorColor)
	end
	-- Veneziana: lamina de baixo inclinada para fora em
	-- cima, lamina de cima inclinada para fora embaixo --
	-- um funilzinho que deixa o canal do meio livre na
	-- altura dos olhos (~4,85) e quebra a vista reta de
	-- quem olha de fora bem de frente.
	doorPart("ArmarioVeneziana",
		Vector3.new(width - 0.4, 0.5, 0.12),
		CFrame.new(width / 2 - 0.2, -0.33, 0)
			* CFrame.Angles(math.rad(-35), 0, 0), lipColor)
	doorPart("ArmarioVeneziana",
		Vector3.new(width - 0.4, 0.5, 0.12),
		CFrame.new(width / 2 - 0.2, 0.53, 0)
			* CFrame.Angles(math.rad(35), 0, 0), lipColor)
	local knob = part("ArmarioMacaneta", Vector3.new(0.42, 0.42, 0.42),
		Vector3.new(x, height / 2, z), GOLD_DULL, Enum.Material.Metal,
		Enum.PartType.Ball)
	knob.CFrame = locker.Hinge * CFrame.new(width - 0.9, 0, -0.45)
	knob.CanCollide = false
	locker.Knob = knob

	-- Prompt na porta: o texto muda (Esconder/Sair) conforme
	-- quem aperta; o servidor decide tudo no Triggered.
	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "ArmarioPrompt"
	-- O MESMO prompt serve para entrar e sair (o texto e
	-- unico para todos: limitacao documentada no PROJETO).
	prompt.ActionText = "Esconder/Sair"
	prompt.ObjectText = "Armário"
	prompt.HoldDuration = 0
	prompt.MaxActivationDistance = 8
	prompt.RequiresLineOfSight = false
	prompt.Parent = door
	locker.Prompt = prompt

	prompt.Triggered:Connect(function(player)
		toggleLocker(locker, player)
	end)

	-- Prompt PROPRIO do assassino (0.9.9): "Abrir".
	-- Ele existe na porta, mas so APARECE na tela de
	-- quem e o MONSTRO -- o cliente de Poderes liga e
	-- desliga os prompts por papel. Quem valida de
	-- verdade e o servidor, em monsterOpenLocker.
	local openPrompt = Instance.new("ProximityPrompt")
	openPrompt.Name = "ArmarioAbrirPrompt"
	openPrompt.ActionText = "Abrir"
	openPrompt.ObjectText = "Armário"
	openPrompt.HoldDuration = 0
	openPrompt.MaxActivationDistance = 8
	openPrompt.RequiresLineOfSight = false
	openPrompt.Parent = door
	locker.OpenPrompt = openPrompt

	openPrompt.Triggered:Connect(function(player)
		monsterOpenLocker(locker, player)
	end)

	table.insert(lockers, locker)
	return locker
end

local function setPlayerHiddenVisual(player, hidden)
	local character = player.Character
	if not character then return end
	-- 1.2.3 (bug do armario): ao ESCONDER, a funcao guarda a
	-- transparencia ORIGINAL de cada peca no registro do
	-- armario; ao APARECER, ela restaura esses valores em
	-- vez de forcar 0 em tudo. Forcar 0 apagava as
	-- transparencias DE DESENHO: o HumanoidRootPart (padrao
	-- 1 do Roblox) virava um bloco visivel colado no torso,
	-- e a tela do Retrovisor (0,15), o vidro da Mirror
	-- (0,25), a bolha do Astronauta (0,45) e a bolha do
	-- Escudo Tatico (0,55) voltavam OPACAS depois de sair
	-- do armario. Se a Fumaca do Ninja esta ativa
	-- (ninjaHiddenParts existe), a foto NAO e tirada: quem
	-- manda nas transparencias e a fumaca, e a restauracao
	-- dela (com os originais certos) acontece no fim do
	-- efeito, como sempre.
	local locker = hiddenIn[player]
	if hidden and locker
		and not ninjaHiddenParts[player] then
		local foto = {}
		for _, object in ipairs(character:GetDescendants()) do
			if object:IsA("BasePart") or object:IsA("Decal") then
				foto[object] = object.Transparency
			end
		end
		locker.FotoTransparencias = foto
	end
	for _, object in ipairs(character:GetDescendants()) do
		if object:IsA("BasePart") then
			object.Transparency = hidden and 1 or 0
			-- Escondido nao encosta em nada (nem no assassino).
			object.CanTouch = not hidden
		elseif object:IsA("Decal") then
			object.Transparency = hidden and 1 or 0
		end
	end
	if not hidden and locker and locker.FotoTransparencias then
		for object, transparencia in pairs(locker.FotoTransparencias) do
			if object.Parent then
				object.Transparency = transparencia
			end
		end
		locker.FotoTransparencias = nil
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		-- 0.9.9: nome e barra de vida ficam desligados
		-- para TODOS o jogo inteiro (ver
		-- hideNameAndHealthBar) -- escondido ou nao,
		-- ninguem mostra nome nem barra sobre a cabeca.
		humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
		humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
		humanoid.NameDisplayDistance = 0
		humanoid.HealthDisplayDistance = 0
	end
	player:SetAttribute("Escondido", hidden)
end

local function exitLocker(player, toFront)
	local locker = hiddenIn[player]
	if not locker then return end
	emitSound(player, "Armario")
	-- 1.2.3: o visual volta ANTES de limpar o hiddenIn --
	-- a restauracao das transparencias (foto tirada ao
	-- esconder) acha o armario pelo hiddenIn.
	setPlayerHiddenVisual(player, false)
	hiddenIn[player] = nil
	if locker.Occupant == player then locker.Occupant = nil end
	sprintHeld[player] = false
	setLockerDoor(locker, true)
	task.delay(0.45, function() setLockerDoor(locker, false) end)

	local humanoid, root = getHumanoid(player)
	if root then
		root.Anchored = false
		-- 0.9.9: religa a rotacao automatica que o
		-- enterLocker desligou para segurar o jogador
		-- de frente para a porta (caido nao: a pose
		-- dele e outra e quem cuida e o sistema de queda).
		if humanoid and states[player] ~= "CAIDO" then
			humanoid.AutoRotate = true
		end
		if toFront and player.Character then
			local front = (locker.CF * CFrame.new(0, 0, -5)).Position
			player.Character:PivotTo(CFrame.new(
				Vector3.new(front.X, 3.2, front.Z),
				Vector3.new(locker.CF.Position.X, 3.2, locker.CF.Position.Z)))
			root.AssemblyLinearVelocity = Vector3.zero
		end
	end
	applySpeed(player)
end

-- Sai do armario sem teleporte (fim de rodada/reset):
-- so restaura visual, trava e ocupacao.
forceUnhide = function(player)
	if not hiddenIn[player] then return end
	exitLocker(player, false)
end

local function enterLocker(locker, player)
	emitSound(player, "Armario")
	hiddenIn[player] = locker
	locker.Occupant = player
	sprintHeld[player] = false
	sprintActive[player] = false
	setLockerDoor(locker, true)
	task.delay(0.45, function() setLockerDoor(locker, false) end)

	local humanoid, root = getHumanoid(player)
	if root and player.Character then
		-- Dentro do armario, DE FRENTE para a porta
		-- (0.9.9): a mira fica na MESMA ALTURA do
		-- personagem, para ele olhar RETO para a porta
		-- e enxergar a fresta e o prompt de sair. Na
		-- 0.9.1 o ponto de mira ficava no chao (y=0) e
		-- o personagem inclinava o corpo inteiro de
		-- cara para baixo, parecendo virado errado.
		local inside = (locker.CF * CFrame.new(0, 0, 0.4)).Position
		local pos = Vector3.new(inside.X, 3.2, inside.Z)
		local doorPoint = (locker.CF * CFrame.new(0, 0, -5)).Position
		player.Character:PivotTo(CFrame.new(pos,
			Vector3.new(doorPoint.X, pos.Y, doorPoint.Z)))
		root.AssemblyLinearVelocity = Vector3.zero
		root.Anchored = true -- travado: nao anda nem cai
		-- Sem rotacao automatica enquanto esta dentro:
		-- apertar para andar nao vira o personagem
		-- de costas para a porta.
		if humanoid then humanoid.AutoRotate = false end
	end
	setPlayerHiddenVisual(player, true)
	applySpeed(player)
	showStatus(player, "Escondido! O assassino nao te ve. Use o armario para sair.")
end

toggleLocker = function(locker, player)
	if hiddenIn[player] == locker then
		exitLocker(player, true)
		return
	end
	if hiddenIn[player] then return end -- ja escondido em outro
	if not roundActive or not participants[player] then return end
	if roles[player] ~= "FUGITIVO" then
		if roles[player] == "MONSTRO" then
			showStatus(player, "O assassino nao cabe no armario!")
		end
		return
	end
	if states[player] ~= "NORMAL" and states[player] ~= "FERIDO" then
		return -- caido e eliminado nao entram
	end
	if locker.Occupant then
		showStatus(player, "Armario ocupado!")
		return
	end
	-- Distancia conferida no servidor (nao confia no cliente).
	local _, root = getHumanoid(player)
	if not root then return end
	if (root.Position - locker.CF.Position).Magnitude > 10 then return end
	enterLocker(locker, player)
end

-- ==========================================
-- ASSASSINO ABRINDO ARMARIO (0.9.9)
-- O assassino usa o prompt proprio dele ("Abrir").
-- Se tiver alguem escondido, o escondido e EXPULSO
-- para a frente do armario (o exitLocker de sempre:
-- abre a porta, devolve visibilidade e movimento e
-- poe o jogador na frente, pronto para correr).
-- Abrir NAO derruba ninguem: para pegar o expulso, o
-- assassino precisa usar o ATACAR como qualquer
-- outro golpe, com alcance, cone e recarga normais.
-- Armario vazio: a porta so abre e fecha, sem efeito.
-- Validacoes: rodada ativa, participante, papel
-- MONSTRO, sem tontura, distancia conferida no
-- servidor e um respiro de 1s por armario para nao
-- virar maquina de abrir/fechar.
-- ==========================================
monsterOpenLocker = function(locker, player)
	if not roundActive or not participants[player] then return end
	if roles[player] ~= "MONSTRO" then return end
	if isStunned(player) then return end -- tonto nao abre nada
	local _, root = getHumanoid(player)
	if not root then return end
	if (root.Position - locker.CF.Position).Magnitude > 10 then return end
	local now = os.clock()
	if (locker.AbrirEm or 0) > now then return end
	locker.AbrirEm = now + 1
	emitSound(player, "Armario")

	local occupant = locker.Occupant
	if occupant and hiddenIn[occupant] == locker then
		-- Tinha alguem: expulsa para a frente do armario.
		exitLocker(occupant, true)
		showStatus(occupant, "O assassino abriu o armario! CORRE!")
		showStatus(player, "Tinha alguem escondido ai!")
	else
		-- Vazio: abre, espia e fecha, sem efeito nenhum.
		setLockerDoor(locker, true)
		task.delay(0.8, function() setLockerDoor(locker, false) end)
		showStatus(player, "Armario vazio...")
	end
end

-- Seis armarios: paredes oeste/leste e fundos norte/sul,
-- sempre com a frente livre para fugir ao sair.
-- 1.0.10 (blindagem): cada armario nasce em pcall
-- proprio. Foi AQUI que o script morreu na 1.0.9
-- (GOLD_DULL nil na macaneta do primeiro armario) --
-- agora, se um armario falhar, os outros nascem e o
-- jogo inteiro continua de pe.
for _, lockerArgs in ipairs({
	{ -98, -28, -90 },
	{ 98, -28, 90 },
	{ -98, 34, -90 },
	{ 98, 34, 90 },
	{ -24, 100, 0 },
	{ 56, -100, 180 }, -- 0.9.3: era (24,-100), que ficou embaixo do TERRACO; mudou para o trecho livre da parede norte
}) do
	local ok, err = pcall(buildLocker,
		lockerArgs[1], lockerArgs[2], lockerArgs[3])
	if not ok then
		warn("PegaPega: buildLocker falhou:", err)
	end
end

warn("PEGA-PEGA CHECKPOINT: armarios prontos") -- 1.0.10

-- ==========================================
-- PODERES (validados no servidor) - revisao do filho
-- Assassino: DOIS poderes (Visao + Correr). Inocente:
-- Rasteira defensiva para todos + o ESPECIAL da skin
-- equipada (0.9.2; o Pulo Alto generico virou o Pulo
-- Lunar do Astronauta). Recarga de 15s nos poderes
-- comuns; o especial tem a recarga da skin (20s/30s).
-- O cliente so pede; quem decide se vale e o servidor.
-- ==========================================

-- Estrelinhas girando na cabeca do assassino tonto.
local function showStunEffect(player, duration)
	local character = player.Character
	local _, root = getHumanoid(player)
	if not character or not root then return end
	local old = character:FindFirstChild("EfeitoTontura")
	if old then old:Destroy() end

	local folder = Instance.new("Folder")
	folder.Name = "EfeitoTontura"
	folder.Parent = character

	local stars = {}
	for i = 1, 3 do
		local star = Instance.new("Part")
		star.Name = "EstrelaTontura" .. i
		star.Shape = Enum.PartType.Ball
		-- 0.9.8: estrelas um pouco maiores (0,45 -> 0,55)
		-- para a tontura ler de longe, sem exagero.
		star.Size = Vector3.new(0.55, 0.55, 0.55)
		star.Color = Color3.fromRGB(240, 205, 105)
		star.Material = Enum.Material.Neon
		star.Anchored = true
		star.CanCollide = false
		star.CanTouch = false
		star.CanQuery = false
		star.Parent = folder
		table.insert(stars, star)
	end

	local labelGui = Instance.new("BillboardGui")
	labelGui.Name = "TextoTontura"
	labelGui.Size = UDim2.new(5, 0, 1, 0)
	labelGui.StudsOffset = Vector3.new(0, 4.2, 0)
	labelGui.AlwaysOnTop = true
	labelGui.Adornee = root
	labelGui.Parent = folder
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = "TONTO!"
	label.TextColor3 = Color3.fromRGB(240, 205, 105)
	-- 0.9.8: contorno preto explicito no texto (antes a
	-- cor do contorno era a padrao e lavava no ceu claro).
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.TextStrokeTransparency = 0.2
	label.Font = Enum.Font.Creepster
	label.TextSize = 28
	label.Parent = labelGui

	local untilTime = stunnedUntil[player]
	task.spawn(function()
		local angle = 0
		while folder.Parent and stunnedUntil[player] == untilTime
			and os.clock() < untilTime do
			local _, currentRoot = getHumanoid(player)
			if not currentRoot then break end
			angle += 0.35
			for i, star in ipairs(stars) do
				local a = angle + (i - 1) * (math.pi * 2 / 3)
				star.Position = currentRoot.Position + Vector3.new(
					math.cos(a) * 1.5, 3.1 + math.sin(angle * 2 + i) * 0.18,
					math.sin(a) * 1.5)
			end
			task.wait(0.05)
		end
		if folder.Parent then folder:Destroy() end
		if player.Parent == Players then
			syncBars(player)
			applySpeed(player)
		end
	end)
end

-- Dano no assassino. Zerou a vida (900): inocentes vencem.
-- O Humanoid fica com 1 para o Roblox nao matar/renascer o
-- personagem; a barra mostra 0 pelo atributo do servidor.
local function damageMonster(amount, attacker, alreadyStunned)
	if not monster or monsterDefeated then return end
	local remaining = math.max(0, (healthPoints[monster] or HEALTH_MONSTER) - amount)
	setHealth(monster, remaining, HEALTH_MONSTER)
	if remaining <= 0 then
		monsterDefeated = true
		if not alreadyStunned then
			stunnedUntil[monster] = os.clock() + STUN_TIME
			showStunEffect(monster, STUN_TIME)
		end
		sprintHeld[monster] = false
		sprintActive[monster] = false
		speedBoosts[monster] = nil
		clearSpeedEffect(monster)
		applySpeed(monster)
		broadcast("O ASSASSINO CAIU! OS INOCENTES VENCERAM!", true)
	elseif attacker then
		showStatus(attacker, "Rasteira acertou! Assassino tonto por "
			.. tostring(STUN_TIME):gsub("%.", ",") .. "s (-" .. amount .. " de vida)")
	end
end

-- Deixa o assassino tonto: parado, sem pular e sem poder.
-- Nao acumula: acertar de novo durante a tontura nao renova.
local function stunMonster(attacker)
	if not monster or monsterDefeated or isStunned(monster) then return false end
	stunnedUntil[monster] = os.clock() + STUN_TIME
	sprintHeld[monster] = false
	sprintActive[monster] = false
	speedBoosts[monster] = nil
	clearSpeedEffect(monster)
	showStunEffect(monster, STUN_TIME)
	applySpeed(monster)
	emitSound(monster, "Atordoamento")
	broadcast(attacker.Name .. " derrubou o assassino na rasteira! Ele esta TONTO!")
	damageMonster(TACKLE_DAMAGE, attacker, true)
	return true
end

-- Tontura com DURACAO propria e SEM dano (0.9.2): e a
-- da Investida do Escudo do Guardiao Branco (1,5s).
-- A rasteira continua usando stunMonster (com dano).
local function stunMonsterTimed(duration)
	if not monster or monsterDefeated or isStunned(monster) then
		return false
	end
	stunnedUntil[monster] = os.clock() + duration
	sprintHeld[monster] = false
	sprintActive[monster] = false
	speedBoosts[monster] = nil
	clearSpeedEffect(monster)
	showStunEffect(monster, duration)
	applySpeed(monster)
	emitSound(monster, "Atordoamento")
	return true
end

local function cooldownReady(player, powerName)
	powerCooldowns[player] = powerCooldowns[player] or {}
	local lastUse = powerCooldowns[player][powerName]
	local now = os.clock()
	if lastUse and now - lastUse < POWER_COOLDOWN then
		return false
	end
	powerCooldowns[player][powerName] = now
	return true
end

-- VISAO: o assassino ve os inocentes atraves das paredes por
-- alguns segundos. O servidor so avisa o cliente DELE; o
-- destaque e desenhado localmente, entao nenhum outro jogador
-- ve nada. Bom para iniciante nao ficar sem achar ninguem.
-- 1.3.0: o parametro "combo" e do botao PODER: quem
-- chamou ja marcou a recarga COMPARTILHADA de 15s, entao
-- aqui dentro NAO marca a recarga individual de novo.
local function monsterVision(player, combo)
	if roles[player] ~= "MONSTRO" or states[player] ~= "NORMAL" then return end
	if isStunned(player) or monsterDefeated then return end
	if not combo and not cooldownReady(player, "Visao") then return end
	addMissionProgress(player, "UsouPoder", 1)
	-- 1.4.0 (VFX): a onda/pulso da Visao e o brilho no
	-- assassino durante os 5s sao desenhados por TODOS
	-- os clientes (o destaque atraves das paredes
	-- continua so na tela dele, pelo "VisaoInocentes").
	powerEvent:FireAllClients("Vfx", "Visao", player, VISION_TIME)
	powerEvent:FireClient(player, "VisaoInocentes", VISION_TIME)
	-- 1.0.1: o Hacker X1 enxerga "pela Matrix": enquanto
	-- a Visao dele dura, numeros verdes caem em volta
	-- dele (os outros assassinos nao tem efeito no corpo
	-- ao usar a Visao, como sempre foi).
	if player:GetAttribute("SkinMonstro") == "HackerX1" then
		addMatrixEffect(player, VISION_TIME)
	end
end

-- CORRER: assassino corre mais rapido por alguns segundos,
-- soltando RAIOS AMARELOS de velocidade (0.9.8).
-- EXCECAO 1.0.1: o Hacker X1 solta NUMEROS MATRIX
-- verdes no lugar dos raios (o efeito dele e so dele).
local function monsterRun(player, combo)
	if roles[player] ~= "MONSTRO" or states[player] ~= "NORMAL" then return end
	if isStunned(player) or monsterDefeated then return end
	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end
	if not combo and not cooldownReady(player, "Correr") then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "PoderAceito", "Correr")
	-- 1.4.0 (VFX): o rastro (Trail) e o vento nos pes do
	-- Correr sao desenhados por TODOS os clientes (verde
	-- Matrix no Hacker X1, lido do atributo da skin la).
	powerEvent:FireAllClients("Vfx", "Correr", player, MONSTER_BOOST_TIME)
	grantSpeedBoost(player, MONSTER_BOOST_TIME, MONSTER_BOOST_SPEED)
	if player:GetAttribute("SkinMonstro") == "HackerX1" then
		addMatrixEffect(player, MONSTER_BOOST_TIME)
	else
		addLightningEffect(player, MONSTER_BOOST_TIME)
	end
end

-- ATAQUE GLITCH (1.0): poder EXTRA do HACKER X1 (ele
-- mantem Visao e Correr, como todo assassino). Numa
-- area de GLITCH_RADIUS studs em volta dele, cada
-- sobrevivente NORMAL ou FERIDO (caido nao: ja esta no
-- chao) tem a tela tomada por uma MENSAGEM DE ERRO
-- falsa de sistema, toda glitchada, por
-- GLITCH_DURATION segundos -- o efeito e SO no cliente
-- da vitima (o servidor manda "GlitchTela" e o cliente
-- de Poderes dela desenha a tela de erro). Nao da dano
-- nem revela posicao: so atrapalha a visao. 1.3.0: a
-- recarga dele tambem e 15s, como todo poder.
local function monsterGlitch(player, combo)
	if roles[player] ~= "MONSTRO" or states[player] ~= "NORMAL" then return end
	if player:GetAttribute("SkinMonstro") ~= "HackerX1" then return end
	if isStunned(player) or monsterDefeated then return end
	-- 1.3.0: no modo combo (botao PODER) quem manda na
	-- recarga e a compartilhada de 15s: nao confere nem
	-- marca a individual aqui.
	if not combo then
		powerCooldowns[player] = powerCooldowns[player] or {}
		local now = os.clock()
		if (powerCooldowns[player].GlitchUso or 0) + GLITCH_COOLDOWN > now then
			return
		end
		powerCooldowns[player].GlitchUso = now
	end

	local _, root = getHumanoid(player)
	if not root then return end
	addMissionProgress(player, "UsouPoder", 1)
	-- 1.4.0 (VFX): a explosao de quadradinhos verdes nas
	-- vitimas do raio e a aura de glitch no Hacker sao
	-- desenhadas por TODOS os clientes (a tela de erro
	-- continua so na vitima, pelo "GlitchTela" abaixo).
	powerEvent:FireAllClients("Vfx", "Glitch", player, GLITCH_RADIUS)
	-- O cliente dele pinta a recarga do botao GLITCH e o
	-- Animacoes faz o gesto do glitch (bracos tremendo).
	powerEvent:FireClient(player, "GlitchAceito", GLITCH_COOLDOWN)
	emitSound(player, "Especial")
	-- 1.0.1: o estouro do glitch e a chuva de numeros
	-- Matrix em volta dele (na 1.0 era faisca verde
	-- comum, igual a dos outros efeitos).
	addMatrixEffect(player, 1.4)

	local atingidos = 0
	for other in pairs(participants) do
		-- 1.0.4 (item 13b): a tela de erro e SO das vitimas
		-- -- NUNCA do proprio hacker.
		if other ~= player and roles[other] == "FUGITIVO" and not hiddenIn[other]
			and (states[other] == "NORMAL" or states[other] == "FERIDO") then
			local _, otherRoot = getHumanoid(other)
			if otherRoot
				and (otherRoot.Position - root.Position).Magnitude
					<= GLITCH_RADIUS then
				powerEvent:FireClient(other, "GlitchTela", GLITCH_DURATION)
				atingidos += 1
			end
		end
	end
	showStatus(player, if atingidos > 0
		then "ATAQUE GLITCH! " .. atingidos .. " tela(s) com erro!"
		else "ATAQUE GLITCH! Ninguem por perto...")
end

-- INVISIBILIDADE DE VERDADE DO NINJA (1.0.4, item
-- 13a): guarda a Transparency original de cada peca do
-- personagem, poe TUDO em 1 (some para todo mundo, nao
-- so na tela do assassino) e restaura no fim dos 3s ou
-- em qualquer reset. Declarada la no topo porque o
-- resetPlayer tambem chama.
setNinjaInvisibility = function(player, invisible)
	local character = player.Character
	if not character then return end
	if invisible then
		-- 1.2.3: ja invisivel? NAO fotografa de novo. Na
		-- AREA DE TESTE o "Especial" nao tem recarga no
		-- servidor (1.0.11) e a Fumaca dura 3s: um segundo
		-- toque dentro do efeito fotografava as pecas JA
		-- em Transparency 1 como se fossem o original -- e
		-- a restauracao devolvia 1 para sempre (personagem
		-- invisivel ate renascer). E a mesma guarda que o
		-- paintBody ja tinha para as cores.
		if ninjaHiddenParts[player] then return end
		local originals = {}
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") or part:IsA("Decal") then
				originals[part] = part.Transparency
				part.Transparency = 1
			end
		end
		ninjaHiddenParts[player] = originals
	else
		local originals = ninjaHiddenParts[player]
		if originals then
			for part, transparency in pairs(originals) do
				if part.Parent then
					part.Transparency = transparency
				end
			end
			ninjaHiddenParts[player] = nil
		end
	end
end

-- ==========================================
-- PODER ESPECIAL POR PERSONAGEM (0.9.2)
-- O Pulo Alto generico ACABOU: ele virou o "Pulo Lunar",
-- especial do ASTRONAUTA. Todo inocente mantem a
-- RASTEIRA; o ESPECIAL depende da skin EQUIPADA:
-- * Sobrevivente normal: NENHUM especial.
-- * InclusaoTEA "Foco Calmo" (20s): por 5s nao aparece
--   no poder de visao do assassino e a tensao dele some
--   (o cliente do TEA zera a tensao com o atributo
--   FocoCalmo; o cliente do assassino pula quem esta
--   com FocoCalmo ao desenhar a visao).
-- * Atleta XR7 "Disparada" (20s): velocidade 30 por 2s.
--   1.0.1: com DRIBLE na saida -- a bola de futebol da
--   skin quica e gira ao lado do pe (animateDribbleBall)
--   e o cliente Animacoes faz o gesto de chutes
--   alternados. E FUTEBOL NORMAL (soccer), nao
--   americano: ver o uniforme na attachSurvivorSkin.
-- * Militar "Escudo Tatico" (20s): arma um bloqueio que
--   anula o PROXIMO golpe do assassino (um so). Fica
--   armado ate bater o golpe, acabar a rodada ou resetar.
-- * Skatista Neon "Dash de Skate" (20s): deslize rapido
--   e longo (70 por 0,5s), SEM dano e sem tontura.
-- * Anjo "Bencao" (20s): cura 30 de vida de si e dos
--   aliados NORMAL/FERIDO num raio de 12; aliado CAIDO
--   no raio nao levanta: ganha +3s na contagem dele.
-- * Pirata "Mapa do Tesouro" (30s): revela os 3
--   geradores por 6s so na tela dele e paga +10 moedas.
-- * Astronauta "Pulo Lunar" (20s): o antigo Pulo Alto.
-- * Ninja Neon "Fumaca" (20s): some da vista do
--   assassino por 3s (o cliente DELE esconde corpo,
--   nome e barra; a visao dele tambem nao revela).
--   Continua podendo ser acertado se o assassino
--   adivinhar a posicao: invisivel nao e invencivel.
-- * Guardiao Branco "Investida do Escudo" (20s):
--   avanca rapido; se encostar no assassino, empurra
--   ele longe e deixa tonto por 1,5s (sem dano).
-- Equilibrio: UM especial por vez, com recarga propria
-- guardada no servidor; nao funciona durante a
-- rasteira nem empilha com ela. O cliente so pede
-- ("Especial"); quem decide e o servidor, conferindo
-- papel, estado, skin equipada e desbloqueio.
-- ==========================================
local SPECIAL_RADIUS = 12 -- raio da Bencao do Anjo
local SPECIAL_HEAL = 30 -- vida que a Bencao devolve
local SPECIAL_DOWN_BONUS = 3 -- segundos extras p/ o caido abencoado

-- Recarga do especial: a duracao depende da skin
-- (padrao 20s, Pirata 30s), entao guardamos o ultimo
-- uso E a duracao dele juntos.
local function specialCooldownReady(player, seconds)
	powerCooldowns[player] = powerCooldowns[player] or {}
	local lastUse = powerCooldowns[player].EspecialUso
	local lastDuration = powerCooldowns[player].EspecialDuracao or 20
	if lastUse and os.clock() - lastUse < lastDuration then
		return false
	end
	powerCooldowns[player].EspecialUso = os.clock()
	powerCooldowns[player].EspecialDuracao = seconds
	return true
end

-- Deslize para frente (Dash de Skate e Investida).
-- onMonsterHit, se vier, roda UMA vez se encostar no
-- assassino durante o deslize (so a Investida usa).
local function specialDash(player, speed, duration, onMonsterHit)
	local _, root = getHumanoid(player)
	if not root then return end
	emitSound(player, "Dash")

	local look = root.CFrame.LookVector
	local direction = Vector3.new(look.X, 0, look.Z)
	if direction.Magnitude < 0.01 then
		direction = Vector3.new(0, 0, -1)
	else
		direction = direction.Unit
	end

	local attachment = Instance.new("Attachment")
	attachment.Name = "EspecialPonto"
	attachment.Parent = root
	local velocity = Instance.new("LinearVelocity")
	velocity.Name = "EspecialVelocidade"
	velocity.Attachment0 = attachment
	velocity.RelativeTo = Enum.ActuatorRelativeTo.World
	velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
	velocity.VectorVelocity = direction * speed
	velocity.MaxForce = 100000
	velocity.Parent = root

	local untilTime = os.clock() + duration
	tacklingUntil[player] = untilTime
	applySpeed(player)

	task.spawn(function()
		local hitDone = false
		while os.clock() < untilTime and roundActive
			and player.Parent == Players do
			if onMonsterHit and monster and not hitDone
				and not isStunned(monster) and not monsterDefeated then
				local _, monsterRoot = getHumanoid(monster)
				local _, currentRoot = getHumanoid(player)
				if monsterRoot and currentRoot then
					local offset = monsterRoot.Position - currentRoot.Position
					if offset.Magnitude <= TACKLE_HIT_DISTANCE
						and math.abs(offset.Y) <= 5 then
						hitDone = true
						tackleGraceUntil[player] = os.clock() + 0.8
						onMonsterHit(direction)
						break
					end
				end
			end
			task.wait(0.03)
		end
		if velocity.Parent then velocity:Destroy() end
		if attachment.Parent then attachment:Destroy() end
		if tacklingUntil[player] == untilTime then
			tacklingUntil[player] = nil
		end
		if player.Parent == Players then
			applySpeed(player)
		end
	end)
end

-- DRIBLE DO ATLETA XR7 (1.0.1): a bola de futebol da
-- skin quica e gira ao lado do pe direito por ~0,9s.
-- A bola e soldada com Weld comum (ver
-- attachSurvivorSkin), entao da para animar o C0 dela
-- aqui no servidor -- e todo mundo ve o drible. Se a
-- skin sair no meio (reset/troca), o loop para sozinho
-- e, se a solda ainda existir, devolve o C0 original.
local function animateDribbleBall(player)
	local character = player.Character
	local folder = character
		and character:FindFirstChild("SkinVitimaVisual")
	local ball = folder and folder:FindFirstChild("BolaFutebol")
	local ballWeld = ball and ball:FindFirstChild("BolaFutebolSolda")
	if not ball or not ballWeld then return end
	local baseC0 = ballWeld.C0
	task.spawn(function()
		local t0 = os.clock()
		while ball.Parent and ballWeld.Parent
			and os.clock() - t0 < 0.9 do
			local t = os.clock() - t0
			local hop = math.abs(math.sin(t * 11)) * 0.55
			ballWeld.C0 = baseC0
				* CFrame.new(0, hop, 0)
				* CFrame.Angles(t * 9, 0, 0)
			task.wait()
		end
		if ballWeld.Parent then
			ballWeld.C0 = baseC0
		end
	end)
end

local function useSpecial(player)
	if roles[player] ~= "FUGITIVO" then return end
	if states[player] ~= "NORMAL" and states[player] ~= "FERIDO" then return end
	-- Um especial por vez: durante a rasteira/dash, nao.
	if (tacklingUntil[player] or 0) > os.clock() then return end

	local skinId = player:GetAttribute("SkinVitima") or "NENHUMA"
	local def = SURVIVOR_SKINS[skinId]
	if not def then
		showStatus(player, "Sobrevivente normal nao tem poder especial: "
			.. "equipe um personagem na LOJA!")
		return
	end
	-- Skin equipada sem desbloqueio nao usa poder (o
	-- equipar ja confere, mas o servidor confere de novo).
	if not survivorUnlocked(player, skinId) then return end

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end

	-- Pulo Lunar no ar nao gasta a recarga a toa.
	if skinId == "Astronauta" then
		if humanoid.FloorMaterial == Enum.Material.Air then return end
		if root.AssemblyLinearVelocity.Y > 8 then return end
	end

	if not specialCooldownReady(player, def.Recarga) then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "EspecialAceito", def.Recarga)
	-- 1.4.0 (VFX): o efeito especial de cada skin (fumaca
	-- grande do Ninja, orbita do Escudo, rastro da
	-- Disparada, estouro na cor do personagem nos demais)
	-- e desenhado por TODOS os clientes; quem decide o
	-- desenho e o cliente, pela skin que o servidor manda.
	powerEvent:FireAllClients("Vfx", "Especial", player, skinId)
	emitSound(player, "Especial")

	if skinId == "InclusaoTEA" then
		player:SetAttribute("FocoCalmo", true)
		task.delay(5, function()
			if player.Parent == Players then
				player:SetAttribute("FocoCalmo", false)
			end
		end)
		showStatus(player, "Foco Calmo: o assassino nao te ve por 5s!")
	elseif skinId == "Atleta" then
		-- 1.0.1: a Disparada ganhou o DRIBLE -- a bola
		-- quica/gira ao lado do pe na saida (e o gesto
		-- "Drible" do cliente Animacoes acompanha).
		animateDribbleBall(player)
		grantSpeedBoost(player, 2, 30)
		addLightningEffect(player, 2) -- raios amarelos (0.9.8)
		showStatus(player, "DISPARADA!")
	elseif skinId == "Militar" then
		tacticalShield[player] = true
		player:SetAttribute("EscudoTatico", true)
		attachShieldVisual(player)
		showStatus(player, "Escudo Tatico armado: bloqueia o proximo golpe!")
	elseif skinId == "SkatistaNeon" then
		-- 0.9.8: faiscas neon rosa na saida do dash.
		spawnSparkBurst(player, Color3.fromRGB(255, 120, 220), 6,
			{ Size = 0.26, Life = 0.4, Rise = 0.9 })
		specialDash(player, 70, 0.5, nil)
		showStatus(player, "Dash de Skate!")
	elseif skinId == "Anjo" then
		-- Bencao: cura aliados vivos no raio; caido no
		-- raio ganha +3s de contagem (nao levanta).
		local helped = false
		for other in pairs(participants) do
			if other ~= player and roles[other] == "FUGITIVO" then
				local _, otherRoot = getHumanoid(other)
				if otherRoot
					and (otherRoot.Position - root.Position).Magnitude
						<= SPECIAL_RADIUS then
					if states[other] == "CAIDO" then
						downBonus[other] = (downBonus[other] or 0)
							+ SPECIAL_DOWN_BONUS
						showStatus(other, "A BENCAO do Anjo te deu +"
							.. SPECIAL_DOWN_BONUS .. "s!")
						-- 0.9.8: faiscas DOURADAS em quem
						-- ganhou tempo caido (ele ve que a
						-- bencao chegou nele).
						spawnSparkBurst(other, Color3.fromRGB(255, 215, 110), 6,
							{ Size = 0.3, Life = 0.55, Rise = 2 })
						helped = true
					elseif (states[other] == "NORMAL"
							or states[other] == "FERIDO")
						and (healthPoints[other] or 0)
							< (healthMax[other] or HEALTH_VICTIM) then
						setHealth(other, (healthPoints[other] or 0)
							+ SPECIAL_HEAL, healthMax[other])
						-- 0.9.8: faiscas VERDES de cura em
						-- quem recebeu vida.
						spawnSparkBurst(other, Color3.fromRGB(140, 255, 150), 7,
							{ Size = 0.3, Life = 0.55, Rise = 2.4 })
						helped = true
					end
				end
			end
		end
		if (healthPoints[player] or 0) < (healthMax[player] or HEALTH_VICTIM) then
			setHealth(player, (healthPoints[player] or 0) + SPECIAL_HEAL,
				healthMax[player])
			helped = true
		end
		-- 0.9.8: se a bencao ajudou alguem, o proprio Anjo
		-- brilha em dourado por um instante (quem olha de
		-- longe entende que foi ele quem curou).
		if helped then
			emitSound(player, "Cura")
			spawnSparkBurst(player, Color3.fromRGB(255, 215, 110), 8,
				{ Size = 0.32, Life = 0.6, Rise = 2.6 })
		end
		showStatus(player, if helped
			then "Bencao: vida e tempo para a equipe!"
			else "Bencao: ninguem precisando de ajuda por perto.")
	elseif skinId == "Pirata" then
		reward(player, 10)
		powerEvent:FireClient(player, "RevelarGeradores", 6)
		showStatus(player, "Mapa do Tesouro: geradores revelados! +10 moedas")
	elseif skinId == "Astronauta" then
		local velocity = root.AssemblyLinearVelocity
		root.AssemblyLinearVelocity = Vector3.new(velocity.X,
			HIGH_JUMP_SPEED, velocity.Z)
		showStatus(player, "Pulo Lunar!")
	elseif skinId == "NinjaNeon" then
		-- 0.9.8: FUMACA DE VERDADE ao ativar. Antes o
		-- especial era so o atributo (quem via o ninja
		-- nao percebia efeito nenhum ate ele "sumir" na
		-- tela do assassino). Agora estoura uma nuvenzinha
		-- de pecas cinza-roxas, sem brilho Neon (fumaca nao
		-- brilha), que sobe devagar e desvanece.
		spawnSparkBurst(player, Color3.fromRGB(105, 100, 130), 9,
			{ Material = Enum.Material.SmoothPlastic, Size = 1.25,
				Life = 0.9, Rise = 1.4, StartTransparency = 0.3 })
		emitSound(player, "Fumaca")
		player:SetAttribute("FumacaAtiva", true)
		-- 1.0.4 (item 13a): INVISIVEL DE VERDADE por 3s --
		-- o corpo inteiro some para TODO MUNDO (antes era
		-- so fumaca + sumir do poder de visao do assassino,
		-- e a familia cobrou: "nada muda").
		setNinjaInvisibility(player, true)
		task.delay(3, function()
			if player.Parent == Players then
				player:SetAttribute("FumacaAtiva", false)
				setNinjaInvisibility(player, false)
			end
		end)
		showStatus(player, "Fumaca: voce ficou INVISIVEL por 3s!")
	elseif skinId == "GuardiaoBranco" then
		-- 0.9.8: faiscas brancas/douradas na saida da
		-- investida (a cor do Guardiao Branco).
		spawnSparkBurst(player, Color3.fromRGB(245, 245, 255), 6,
			{ Size = 0.28, Life = 0.4, Rise = 0.9 })
		specialDash(player, 60, 0.45, function(direction)
			-- Empurrao forte no assassino + tontura curta.
			local _, monsterRoot = getHumanoid(monster)
			if monsterRoot then
				monsterRoot.AssemblyLinearVelocity = direction * 42
					+ Vector3.new(0, 14, 0)
			end
			if stunMonsterTimed(1.5) then
				broadcast(player.Name
					.. " investiu no assassino com o escudo! Ele esta TONTO!")
			end
			showStatus(player, "Investida do Escudo acertou!")
		end)
		showStatus(player, "Investida do Escudo!")
	end
end

-- RASTEIRA DEFENSIVA do inocente: desliza rapido para frente.
-- Se acertar o assassino no deslize, ele toma dano e fica
-- tonto/paralisado, dando tempo de fugir. O servidor confere
-- a distancia durante todo o deslize; acerto durante a
-- tontura nao renova o stun nem causa dano de novo.
local function victimTackle(player)
	if roles[player] ~= "FUGITIVO" then return end
	if states[player] ~= "NORMAL" and states[player] ~= "FERIDO" then return end
	if not monster or monsterDefeated then return end

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end
	if not cooldownReady(player, "Rasteira") then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "PoderAceito", "Rasteira")
	-- 1.4.0 (VFX): a nuvem de poeira e as faiscas do
	-- arrasto da rasteira sao desenhadas por TODOS os
	-- clientes (a poeirinha do servidor continua junto).
	powerEvent:FireAllClients("Vfx", "Rasteira", player, TACKLE_TIME)

	local look = root.CFrame.LookVector
	local direction = Vector3.new(look.X, 0, look.Z)
	if direction.Magnitude < 0.01 then
		direction = Vector3.new(0, 0, -1)
	else
		direction = direction.Unit
	end
	local speed = if states[player] == "FERIDO"
		then TACKLE_SPEED_INJURED else TACKLE_SPEED

	-- 0.9.8: poeirinha de neve/chão voando na saída do
	-- deslize (a rasteira nao tinha efeito visual nenhum
	-- alem do movimento): pecinhas cor de osso, sem Neon.
	spawnSparkBurst(player, Color3.fromRGB(215, 208, 195), 5,
		{ Material = Enum.Material.SmoothPlastic, Size = 0.4,
			Life = 0.4, Rise = 0.7, StartTransparency = 0.25 })

	local attachment = Instance.new("Attachment")
	attachment.Name = "RasteiraPonto"
	attachment.Parent = root
	local velocity = Instance.new("LinearVelocity")
	velocity.Name = "RasteiraVelocidade"
	velocity.Attachment0 = attachment
	velocity.RelativeTo = Enum.ActuatorRelativeTo.World
	velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
	velocity.VectorVelocity = direction * speed
	velocity.MaxForce = 100000
	velocity.Parent = root

	local untilTime = os.clock() + TACKLE_TIME
	tacklingUntil[player] = untilTime
	applySpeed(player)

	task.spawn(function()
		local hitDone = false
		while os.clock() < untilTime and roundActive
			and player.Parent == Players do
			if monster and not hitDone and not isStunned(monster)
				and not monsterDefeated then
				local _, monsterRoot = getHumanoid(monster)
				local _, currentRoot = getHumanoid(player)
				if monsterRoot and currentRoot then
					local offset = monsterRoot.Position - currentRoot.Position
					if offset.Magnitude <= TACKLE_HIT_DISTANCE
						and math.abs(offset.Y) <= 5 then
						hitDone = true
						-- Protecao curtinha para conseguir fugir
						-- sem ser pego no mesmo encostao.
						tackleGraceUntil[player] = os.clock() + 0.8
						stunMonster(player)
						break
					end
				end
			end
			task.wait(0.03)
		end
		if velocity.Parent then velocity:Destroy() end
		if attachment.Parent then attachment:Destroy() end
		if tacklingUntil[player] == untilTime then
			tacklingUntil[player] = nil
		end
		if player.Parent == Players then
			applySpeed(player)
		end
	end)
end

----------------------------------------------------------------
-- AREA DE TESTE DAS SKINS (1.0)
----------------------------------------------------------------
-- Pedido do lancamento: antes de comprar, o jogador
-- quer EXPERIMENTAR a skin e o poder. O botao TESTAR
-- da LOJA manda o jogador para esta area (uma praca
-- fechada em (0, 520), longe do lobby e da arena), com
-- a skin escolhida aplicada TEMPORARIAMENTE.
--
-- REGRAS (valem sempre, o servidor impoe):
-- 1. So entra FORA de partida (participante de rodada
--    nao entra; se uma rodada comecar, quem estiver no
--    teste e retirado em silencio antes da selecao).
-- 2. Nada e cobrado, nada vira posse e nada da premio:
--    testar NAO chama reward() em nenhum caminho, e o
--    savePlayerData grava a skin ORIGINAL de quem esta
--    testando (ver a guarda la em cima).
-- 3. Ao sair (botao SAIR DO TESTE no cliente de Lobby),
--    a skin equipada volta a ser a de antes do teste.
-- 4. Dentro do teste, as acoes de partida (Atacar,
--    Rasteira, Especial, Visao, Correr, Glitch) sao
--    roteadas para os BONECOS de treino, e as acoes de
--    loja (comprar/equipar) sao bloqueadas.
-- 5. Bonecos: um MONSTRO (para rasteira, investida e
--    especiais), um FUGITIVO em pe (para o golpe do
--    assassino) e um CAIDO com prompt de resgate de 3s
--    (para resgate comum e para a Bencao do Anjo, que
--    aqui levanta o boneco a distancia).
-- 1.0.2 (REGRESSAO DA 1.0, causa do "jogo baguncado"):
-- a construcao da area de teste chamava um helper
-- "block(...)" que NUNCA FOI DEFINIDO. Como este trecho
-- roda em nivel superior na inicializacao do script, a
-- chamada de funcao nil ESTOURAVA O SCRIPT DO SERVIDOR
-- neste ponto: tudo o que vem depois neste arquivo
-- (bonecos, entrarTeste/sairTeste, roleta de premios, o
-- handler do powerEvent com poderes/loja/skins e o LOOP
-- PRINCIPAL DE RODADAS) nunca executava. Resultado no
-- teste: jogador nascia no lobby (o PlayerAdded fica
-- antes), andava e caia do mapa, mas NAO tinha contagem
-- de 30s, NAO tinha partida e os botoes nao respondiam.
-- O helper certo e este, com a assinatura que os usos
-- esperam: (nome, tamanho, CFrame, cor, material, pai).
local function block(name, size, cframe, color, material, parent)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cframe
	p.Anchored = true
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = parent or map
	return p
end

local testFolder = Instance.new("Folder")
testFolder.Name = "AreaDeTeste"
testFolder.Parent = Workspace

block("TestePiso", Vector3.new(76, 2, 76), CFrame.new(0, -1, 520),
	Color3.fromRGB(52, 54, 64), Enum.Material.Slate, testFolder)
block("TesteParedeN", Vector3.new(76, 3, 1.5), CFrame.new(0, 1, 482.8),
	Color3.fromRGB(40, 42, 52), Enum.Material.Slate, testFolder)
block("TesteParedeS", Vector3.new(76, 3, 1.5), CFrame.new(0, 1, 557.2),
	Color3.fromRGB(40, 42, 52), Enum.Material.Slate, testFolder)
block("TesteParedeO", Vector3.new(1.5, 3, 76), CFrame.new(-37.2, 1, 520),
	Color3.fromRGB(40, 42, 52), Enum.Material.Slate, testFolder)
block("TesteParedeL", Vector3.new(1.5, 3, 76), CFrame.new(37.2, 1, 520),
	Color3.fromRGB(40, 42, 52), Enum.Material.Slate, testFolder)
-- Plataforma de chegada (perto da parede sul).
block("TesteChegada", Vector3.new(16, 0.4, 16), CFrame.new(0, 0.2, 545),
	Color3.fromRGB(38, 60, 44), Enum.Material.Slate, testFolder)
-- 1.0.2: PAREDES INVISIVEIS da area de teste. As paredes
-- visiveis acima tem so 3 studs de altura (topo em ~2,5):
-- da para pular por cima e cair no vazio. Estas quatro
-- pecas invisiveis (24 de altura) fecham a praca inteira
-- sem aparecer na camera nem mudar o visual.
-- 1.0.5 (item 9): paredes da area de teste tambem de
-- 2 para 6 de espessura (mesma protecao).
for _, wall in ipairs({
	block("TesteParedeInvisivelN", Vector3.new(88, 24, 6),
		CFrame.new(0, 12, 480.5), Color3.fromRGB(255, 255, 255),
		Enum.Material.SmoothPlastic, testFolder),
	block("TesteParedeInvisivelS", Vector3.new(88, 24, 6),
		CFrame.new(0, 12, 559.5), Color3.fromRGB(255, 255, 255),
		Enum.Material.SmoothPlastic, testFolder),
	block("TesteParedeInvisivelO", Vector3.new(6, 24, 88),
		CFrame.new(-39.5, 12, 520), Color3.fromRGB(255, 255, 255),
		Enum.Material.SmoothPlastic, testFolder),
	block("TesteParedeInvisivelL", Vector3.new(6, 24, 88),
		CFrame.new(39.5, 12, 520), Color3.fromRGB(255, 255, 255),
		Enum.Material.SmoothPlastic, testFolder),
}) do
	wall.Transparency = 1
	wall.CanTouch = false
	wall.CanQuery = false
end
-- Letreiro da area.
do
	local post = block("TesteLetreiroPoste", Vector3.new(0.5, 6, 0.5),
		CFrame.new(0, 3, 494), Color3.fromRGB(70, 52, 34),
		Enum.Material.Wood, testFolder)
	post.CanCollide = false
	local board = block("TesteLetreiro", Vector3.new(15, 3.6, 0.4),
		CFrame.new(0, 6.4, 494), Color3.fromRGB(24, 26, 34),
		Enum.Material.Wood, testFolder)
	board.CanCollide = false
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Back
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 42
	gui.Parent = board
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = "AREA DE TESTE"
	label.TextColor3 = Color3.fromRGB(255, 214, 90)
	label.Font = Enum.Font.GothamBlack
	label.TextScaled = true
	label.Parent = gui
	local sub = Instance.new("TextLabel")
	sub.Size = UDim2.fromScale(1, 0.32)
	sub.Position = UDim2.fromScale(0, 0.68)
	sub.BackgroundTransparency = 1
	sub.Text = "experimente a skin e o poder -- nada aqui e cobrado"
	sub.TextColor3 = Color3.fromRGB(210, 214, 224)
	sub.Font = Enum.Font.GothamBold
	sub.TextScaled = true
	sub.Parent = gui
	label.Size = UDim2.fromScale(1, 0.68)
end

-- Bonecos de treino: modelos de pecas ancoradas, com
-- pose em pe ou deitado (o servidor reposiciona as
-- pecas a partir dos offsets guardados).
local dummyParts = {} -- [model] = { { Part, Off }, ... }
local dummyBases = {} -- [model] = CFrame da origem em pe
local dummyLying = {} -- [model] = true se esta deitado
local dummyPrompts = {} -- [model] = ProximityPrompt (so o caido)
local dummyStars = {} -- [model] = estrelas do atordoamento

local function buildDummy(nome, x, z, corCamisa, corCalca, detalhes)
	local model = Instance.new("Model")
	model.Name = nome
	model.Parent = testFolder
	dummyBases[model] = CFrame.new(x, 3, z)
		* CFrame.Angles(0, math.rad(180), 0)
	local recs = {}
	local function dpart(nomeP, size, off, cor, material, forma)
		local part = Instance.new("Part")
		part.Name = nomeP
		part.Size = size
		part.Color = cor
		part.Material = material or Enum.Material.SmoothPlastic
		if forma then part.Shape = forma end
		part.Anchored = true
		part.CanCollide = false
		part.Parent = model
		recs[#recs + 1] = { Part = part, Off = off }
	end
	local pele = Color3.fromRGB(240, 205, 160)
	dpart("Torso", Vector3.new(2, 2, 1), CFrame.new(0, 0, 0), corCamisa)
	dpart("Cabeca", Vector3.new(1.25, 1.25, 1.25),
		CFrame.new(0, 1.65, 0), pele)
	dpart("Rosto", Vector3.new(0.9, 0.55, 0.08),
		CFrame.new(0, 1.6, -0.66), Color3.fromRGB(40, 36, 40))
	dpart("BracoE", Vector3.new(0.55, 2, 0.55),
		CFrame.new(-1.3, 0, 0), corCamisa)
	dpart("BracoD", Vector3.new(0.55, 2, 0.55),
		CFrame.new(1.3, 0, 0), corCamisa)
	dpart("PernaE", Vector3.new(0.55, 2, 0.55),
		CFrame.new(-0.3, -2, 0), corCalca)
	dpart("PernaD", Vector3.new(0.55, 2, 0.55),
		CFrame.new(0.3, -2, 0), corCalca)
	if detalhes == "monstro" then
		-- Mascara branca + foice na mao, para o jogador
		-- reconhecer o alvo de rasteira/investida.
		dpart("Mascara", Vector3.new(1.05, 1.05, 0.14),
			CFrame.new(0, 1.65, -0.68), Color3.fromRGB(232, 228, 220))
		dpart("FoiceCabo", Vector3.new(0.16, 2.6, 0.16),
			CFrame.new(1.55, -0.4, -0.3)
				* CFrame.Angles(math.rad(18), 0, math.rad(-14)),
			Color3.fromRGB(90, 64, 40), Enum.Material.Wood)
		dpart("FoiceLamina", Vector3.new(1.5, 0.5, 0.08),
			CFrame.new(2.15, 0.95, -0.55)
				* CFrame.Angles(0, 0, math.rad(-24)),
			Color3.fromRGB(198, 204, 214), Enum.Material.Metal)
	elseif detalhes == "chapeu" then
		dpart("Chapeu", Vector3.new(0.35, 1.6, 1.6),
			CFrame.new(0, 2.42, 0) * CFrame.Angles(0, 0, math.rad(90)),
			Color3.fromRGB(30, 26, 30), nil, Enum.PartType.Cylinder)
	end
	dummyParts[model] = recs
	-- Tapetinho colorido marcando o lugar do boneco.
	block("TesteTapete" .. nome, Vector3.new(7, 0.16, 7),
		CFrame.new(x, 0.08, z), Color3.fromRGB(30, 32, 40),
		Enum.Material.Slate, testFolder)
	return model
end

local function poseDummy(model, deitado)
	dummyLying[model] = deitado
	local base = dummyBases[model]
	local origin = base
	if deitado then
		-- Deitado de costas (rosto para cima), no chao.
		origin = CFrame.new(base.Position.X, 0.55, base.Position.Z)
			* CFrame.Angles(0, math.rad(180), 0)
			* CFrame.Angles(math.rad(90), 0, 0)
	end
	for _, rec in ipairs(dummyParts[model]) do
		rec.Part.CFrame = origin * rec.Off
	end
	local prompt = dummyPrompts[model]
	if prompt then prompt.Enabled = deitado end
end

-- Estrelinhas girando sobre a cabeca do boneco quando
-- ele e "atordoado" por uma rasteira/investida de teste.
local function dummyStunStars(model)
	local head = model:FindFirstChild("Cabeca")
	if not head then return end
	local stars = dummyStars[model]
	if not stars then
		stars = {}
		for i = 1, 3 do
			local star = Instance.new("Part")
			star.Name = "EstrelaTeste"
			star.Size = Vector3.new(0.42, 0.42, 0.1)
			star.Color = Color3.fromRGB(255, 225, 90)
			star.Material = Enum.Material.Neon
			star.Anchored = true
			star.CanCollide = false
			star.Transparency = 1
			star.Parent = model
			stars[i] = star
		end
		dummyStars[model] = stars
	end
	local center = head.Position + Vector3.new(0, 1, 0)
	task.spawn(function()
		local start = os.clock()
		while os.clock() - start < 1.2 do
			local ang = (os.clock() - start) * 5
			for i, star in ipairs(stars) do
				local a = ang + (i - 1) * (math.pi * 2 / 3)
				star.Transparency = 0
				star.CFrame = CFrame.new(center
					+ Vector3.new(math.cos(a) * 0.8, 0,
						math.sin(a) * 0.8))
					* CFrame.Angles(0, -a, math.rad(45))
			end
			task.wait()
		end
		for _, star in ipairs(stars) do star.Transparency = 1 end
	end)
end

local function dummyFeedback(model, tipo)
	if tipo == "tonto" then
		dummyStunStars(model)
	elseif tipo == "caido" then
		poseDummy(model, true)
		task.delay(5, function()
			if dummyLying[model] then poseDummy(model, false) end
		end)
	end
end

local dummyMonster = buildDummy("BonecoMonstro", 0, 500,
	Color3.fromRGB(40, 40, 48), Color3.fromRGB(30, 30, 36), "monstro")
local dummyFugitive = buildDummy("BonecoFugitivo", 14, 500,
	Color3.fromRGB(220, 190, 60), Color3.fromRGB(70, 70, 80), "chapeu")
local dummyFallen = buildDummy("BonecoCaido", -14, 512,
	Color3.fromRGB(70, 130, 220), Color3.fromRGB(40, 60, 90), nil)
poseDummy(dummyMonster, false)
poseDummy(dummyFugitive, false)
poseDummy(dummyFallen, true)

-- Prompt de resgate do boneco caido (o mesmo gesto da
-- partida: segurar 3s perto dele). So responde para
-- quem esta na area de teste.
local fallenPrompt = Instance.new("ProximityPrompt")
fallenPrompt.Name = "ResgatarTeste"
fallenPrompt.ActionText = "Resgatar (teste)"
fallenPrompt.ObjectText = "Boneco caido"
fallenPrompt.HoldDuration = 3
fallenPrompt.MaxActivationDistance = 8
fallenPrompt.RequiresLineOfSight = false
fallenPrompt.Parent = dummyFallen:FindFirstChild("Torso")
dummyPrompts[dummyFallen] = fallenPrompt
fallenPrompt.Enabled = true
fallenPrompt.Triggered:Connect(function(player)
	if player:GetAttribute("EmTeste") ~= true then return end
	if not dummyLying[dummyFallen] then return end
	poseDummy(dummyFallen, false)
	emitSound(player, "Resgate")
	showStatus(player, "Boneco resgatado! (ele cai de novo em 8s)")
	task.delay(8, function()
		if not dummyLying[dummyFallen] then
			poseDummy(dummyFallen, true)
		end
	end)
end)

-- 1.0.4 (item 16): a AREA DE TESTE estava escura,
-- pelada e dava para pular para fora por cima das
-- paredes visiveis. Agora: 4 POSTES com luz de verdade,
-- decoracao de Natal (mini-arvore, presentes e
-- luzinhas), TETO invisivel fechando a caixa (as
-- paredes invisiveis da 1.0.2 ja iam ate 24 de altura;
-- o teto a 22 fecha o resto) e NOME sobre cada boneco,
-- para a familia achar os 3 de cara.
for _, lp in ipairs({ { -30, 505 }, { 30, 505 }, { -30, 540 }, { 30, 540 } }) do
	local pole = block("PosteTeste", Vector3.new(0.5, 7, 0.5),
		CFrame.new(lp[1], 3.5, lp[2]), Color3.fromRGB(24, 24, 30),
		Enum.Material.Metal, testFolder)
	pole.CanCollide = true
	local lampHead = block("LampadaTeste", Vector3.new(0.95, 0.95, 0.95),
		CFrame.new(lp[1], 7.3, lp[2]), Color3.fromRGB(255, 236, 180),
		Enum.Material.Neon, testFolder)
	lampHead.CanCollide = false
	local testLight = Instance.new("PointLight")
	testLight.Color = Color3.fromRGB(255, 226, 170)
	testLight.Brightness = 1.7
	testLight.Range = 30
	testLight.Parent = lampHead
end
do
	-- Arvore de Natal da area de teste.
	-- 1.0.9 (item 5a, pedido do Theo): a mini-arvore
	-- pelada de caixas SAIU -- no lugar, uma arvore BEM
	-- DECORADA, versao menor da do lobby: tronco, 4
	-- camadas de cilindros estreitando com neve em
	-- cima, 14 bolinhas Neon coloridas em espiral e
	-- estrela de verdade no topo (duas placas cruzadas
	-- + bolinha de luz). ~25 pecas, nenhuma luz real.
	local troncoT = block("ArvoreTesteTronco", Vector3.new(1.6, 1.6, 1.6),
		CFrame.new(24, 0.8, 528) * CFrame.Angles(0, 0, math.rad(90)),
		Color3.fromRGB(96, 66, 38), Enum.Material.Wood, testFolder)
	troncoT.Shape = Enum.PartType.Cylinder
	local camadaDiam = { 7.5, 5.8, 4.2, 2.7 }
	local camadaY = { 2.2, 3.9, 5.5, 7.0 }
	local bolaCores = {
		Color3.fromRGB(255, 84, 84), Color3.fromRGB(96, 255, 138),
		Color3.fromRGB(255, 205, 84), Color3.fromRGB(96, 178, 255),
		Color3.fromRGB(255, 138, 216),
	}
	for i, diam in ipairs(camadaDiam) do
		local camada = block("ArvoreTesteCamada",
			Vector3.new(1.5, diam, diam),
			CFrame.new(24, camadaY[i], 528)
				* CFrame.Angles(0, 0, math.rad(90)),
			Color3.fromRGB(26, 92, 44), Enum.Material.Grass, testFolder)
		camada.Shape = Enum.PartType.Cylinder
		local neve = block("ArvoreTesteNeve",
			Vector3.new(0.5, diam * 0.82, diam * 0.82),
			CFrame.new(24, camadaY[i] + 0.85, 528)
				* CFrame.Angles(0, 0, math.rad(90)),
			Color3.fromRGB(240, 244, 250), Enum.Material.Snow, testFolder)
		neve.Shape = Enum.PartType.Cylinder
		neve.CanCollide = false
	end
	for i = 0, 13 do
		local t = i / 13
		local ang = t * math.pi * 2 * 2 + 0.5
		local raio = 3.6 - t * 2.2
		local bolinha = block("ArvoreTesteBolinha",
			Vector3.new(0.42, 0.42, 0.42),
			CFrame.new(24 + math.cos(ang) * raio,
				2.1 + t * 5.4, 528 + math.sin(ang) * raio),
			bolaCores[(i % #bolaCores) + 1], Enum.Material.Neon, testFolder)
		bolinha.Shape = Enum.PartType.Ball
		bolinha.CanCollide = false
		bolinha.CanTouch = false
	end
	local starA = block("ArvoreTesteEstrela", Vector3.new(1.7, 1.7, 0.25),
		CFrame.new(24, 8.6, 528) * CFrame.Angles(0, 0, math.rad(24)),
		Color3.fromRGB(255, 214, 90), Enum.Material.Neon, testFolder)
	starA.CanCollide = false
	local starB = block("ArvoreTesteEstrela", Vector3.new(1.7, 1.7, 0.25),
		CFrame.new(24, 8.6, 528) * CFrame.Angles(0, 0, math.rad(69)),
		Color3.fromRGB(255, 196, 90), Enum.Material.Neon, testFolder)
	starB.CanCollide = false
	for _, gp in ipairs({ { 20, 532.5, Color3.fromRGB(178, 34, 44) },
		{ 28, 532, Color3.fromRGB(34, 102, 178) } }) do
		block("PresenteTeste", Vector3.new(1.7, 1.4, 1.7),
			CFrame.new(gp[1], 0.7, gp[2]), gp[3],
			Enum.Material.SmoothPlastic, testFolder)
		local ribbon = block("PresenteTesteLaco", Vector3.new(1.8, 0.25, 0.4),
			CFrame.new(gp[1], 1.5, gp[2]), Color3.fromRGB(255, 214, 90),
			Enum.Material.Neon, testFolder)
		ribbon.CanCollide = false
	end
	for _, gp in ipairs({ { -22, 528, Color3.fromRGB(178, 34, 44) },
		{ -19.5, 531, Color3.fromRGB(34, 102, 178) } }) do
		block("PresenteTeste", Vector3.new(1.7, 1.4, 1.7),
			CFrame.new(gp[1], 0.7, gp[2]), gp[3],
			Enum.Material.SmoothPlastic, testFolder)
		local ribbon = block("PresenteTesteLaco", Vector3.new(1.8, 0.25, 0.4),
			CFrame.new(gp[1], 1.5, gp[2]), Color3.fromRGB(255, 214, 90),
			Enum.Material.Neon, testFolder)
		ribbon.CanCollide = false
	end
	-- TETO invisivel: ninguem pula para fora da area.
	local ceiling = block("TetoTeste", Vector3.new(78, 1, 78),
		CFrame.new(0, 22.5, 520), Color3.fromRGB(255, 255, 255),
		Enum.Material.SmoothPlastic, testFolder)
	ceiling.Transparency = 1
	ceiling.CanCollide = true
	ceiling.CanQuery = false
end
-- 1.2.0 (item 1, pedido repetido do dono): os LETREIROS
-- sobre os bonecos ("MONSTRO", "ATAQUE", "SALVE ELE",
-- criados na 1.0.9) SAIRAM -- a funcao dummyLabel e as
-- tres chamadas foram removidas. Os bonecos continuam
-- os mesmos (caido com prompt de resgate de 3s,
-- fugitivo atacavel, monstro alvo dos especiais), so
-- sem placa nenhuma sobre a cabeca.

local TEST_MONSTER_SKINS = {
	MascaradoDoLago = true, EspantalhoDaColheita = true,
	VampiraDaLua = true, PalhacoDaNeblina = true,
	VerdeNatalino = true, OgroSombrio = true, HackerX1 = true,
}

-- 1.0.2 (REGRESSAO DA 1.0): entrarTeste/sairTeste
-- chamavam "resetCharacterVisual(player)", que NUNCA FOI
-- DEFINIDA -- entrar ou sair do teste estourava erro, o
-- jogador ficava preso com EmTeste = true e, no inicio
-- da rodada, o loop chamava sairTeste e MORRIA no mesmo
-- erro (sem contagem, sem partida). A funcao e esta:
-- limpa o visual atual e reaplica o visual certo para o
-- momento -- a skin de monstro do teste, se o jogador
-- esta testando um assassino; senao, a skin de
-- sobrevivente equipada (o visual normal do lobby, o
-- mesmo caminho do resetPlayer).
local function resetCharacterVisual(player)
	restoreBody(player)
	removeBackpack(player)
	removeInclusionSkin(player)
	if player:GetAttribute("EmTeste") == true
		and player:GetAttribute("TesteTipo") == "Monstro" then
		applyMonsterSkin(player)
	else
		attachSurvivorSkin(player)
	end
end

local function sairTeste(player, silencioso)
	if player:GetAttribute("EmTeste") ~= true then return end
	player:SetAttribute("EmTeste", false)
	player:SetAttribute("SkinVitima",
		player:GetAttribute("TesteOriginalVitima") or "NENHUMA")
	player:SetAttribute("SkinMonstro",
		player:GetAttribute("TesteOriginalMonstro") or "MascaradoDoLago")
	player:SetAttribute("TesteOriginalVitima", "")
	player:SetAttribute("TesteOriginalMonstro", "")
	player:SetAttribute("TesteTipo", "")
	-- 1.0.11: os especiais do teste agora ligam estado
	-- REAL (escudo do Militar, Foco Calmo do TEA, fumaca
	-- do Ninja) -- nada disso pode vazar para o lobby.
	tacticalShield[player] = nil
	player:SetAttribute("EscudoTatico", false)
	removeShieldVisual(player)
	player:SetAttribute("FocoCalmo", false)
	player:SetAttribute("FumacaAtiva", false)
	setNinjaInvisibility(player, false)
	dataDirty[player] = true
	resetCharacterVisual(player)
	-- 1.0.2: era "LOBBY_SPAWN_POSITION", constante que
	-- nao existe (nil dentro do teleport = erro). O spawn
	-- do lobby e a constante lobbyPosition.
	teleport(player, lobbyPosition)
	if not silencioso then
		showStatus(player, "Teste encerrado: sua skin voltou ao normal.")
	end
end

local function entrarTeste(player, skinId, tipo)
	if roundActive and participants[player] then
		showStatus(player, "Teste so fora de partida!")
		return
	end
	-- 1.0.10: a bolinha de neve e so do lobby.
	player:SetAttribute("ComBola", false)
	removeSnowballHand(player)
	if tipo == "Monstro" then
		if not TEST_MONSTER_SKINS[skinId] then return end
	elseif tipo == "Vitima" then
		if skinId ~= "Sobrevivente" and not SURVIVOR_SKINS[skinId] then
			return
		end
	else
		return
	end
	if player:GetAttribute("EmTeste") == true then
		sairTeste(player, true)
	end
	-- Guarda as skins de verdade ANTES de trocar: e elas
	-- que o save usa e que voltam ao sair (regras 2 e 3).
	player:SetAttribute("TesteOriginalVitima",
		player:GetAttribute("SkinVitima") or "NENHUMA")
	player:SetAttribute("TesteOriginalMonstro",
		player:GetAttribute("SkinMonstro") or "MascaradoDoLago")
	player:SetAttribute("TesteTipo", tipo)
	player:SetAttribute("EmTeste", true)
	if tipo == "Monstro" then
		player:SetAttribute("SkinMonstro", skinId)
	else
		player:SetAttribute("SkinVitima", skinId)
	end
	resetCharacterVisual(player)
	teleport(player, Vector3.new(0, 4, 545))
	showStatus(player, "AREA DE TESTE: experimente a skin e o poder! "
		.. "Nada aqui e cobrado nem salvo.")
end

local function dummyDistance(player, model)
	local _, root = getHumanoid(player)
	local torso = model and model:FindFirstChild("Torso")
	if not root or not torso then return math.huge end
	return (root.Position - torso.Position).Magnitude
end

-- 1.0.11: destaque temporario num boneco (Visao e Mapa
-- do teste usam): um Highlight que atravessa parede e
-- some sozinho depois do tempo.
local function highlightDummy(model, color, duration)
	if not model then return end
	local old = model:FindFirstChild("DestaqueTeste")
	if old then old:Destroy() end
	local highlight = Instance.new("Highlight")
	highlight.Name = "DestaqueTeste"
	highlight.FillColor = color
	highlight.FillTransparency = 0.45
	highlight.OutlineColor = color
	highlight.OutlineTransparency = 0.05
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = model
	task.delay(duration, function()
		if highlight.Parent then highlight:Destroy() end
	end)
end

-- 1.0.11: deslize do teste (rasteira, dash do Skatista
-- e investida do Guardiao). E o MESMO mecanismo da
-- partida (LinearVelocity no HumanoidRootPart), mas
-- SEM a condicao de rodada ativa que o specialDash da
-- partida exige -- na area de teste nao ha rodada, e
-- reutilizar o specialDash direto faria o deslize
-- morrer no primeiro quadro ("nada anda"). Se
-- onMonsterHit vier, durante o deslize confere o
-- boneco monstro e chama UMA vez ao encostar.
local function testeDash(player, speed, duration, onMonsterHit)
	local _, root = getHumanoid(player)
	if not root then return end
	local look = root.CFrame.LookVector
	local direction = Vector3.new(look.X, 0, look.Z)
	if direction.Magnitude < 0.01 then
		direction = Vector3.new(0, 0, -1)
	else
		direction = direction.Unit
	end
	local attachment = Instance.new("Attachment")
	attachment.Name = "TesteDeslizePonto"
	attachment.Parent = root
	local velocity = Instance.new("LinearVelocity")
	velocity.Name = "TesteDeslizeVelocidade"
	velocity.Attachment0 = attachment
	velocity.RelativeTo = Enum.ActuatorRelativeTo.World
	velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
	velocity.VectorVelocity = direction * speed
	velocity.MaxForce = 100000
	velocity.Parent = root
	task.spawn(function()
		local untilTime = os.clock() + duration
		local hitDone = false
		while os.clock() < untilTime
			and player.Parent == Players
			and player:GetAttribute("EmTeste") == true do
			if onMonsterHit and not hitDone
				and dummyDistance(player, dummyMonster)
					<= TACKLE_HIT_DISTANCE + 2 then
				hitDone = true
				onMonsterHit()
			end
			task.wait(0.03)
		end
		if velocity.Parent then velocity:Destroy() end
		if attachment.Parent then attachment:Destroy() end
		if onMonsterHit and not hitDone then
			showStatus(player, "Passou raspando! Mira no "
				.. "boneco MONSTRO e tenta de novo.")
		end
	end)
end

-- 1.0.11: efeito GLITCH no BONECO (regra do dono: a
-- tela de erro falsa e SO dos oponentes, NUNCA do
-- proprio hacker -- nem na partida, nem no teste).
-- No teste, quem "recebe" o glitch e o boneco: as
-- pecas dele piscam verde/preto em Neon por ~1,4s e
-- depois cor, material e pose voltam ao normal.
local function glitchDummyEffect(model)
	if not model then return end
	local saved = {}
	for _, piece in ipairs(model:GetDescendants()) do
		if piece:IsA("BasePart") then
			table.insert(saved, {
				Part = piece, Color = piece.Color,
				Material = piece.Material,
			})
		end
	end
	task.spawn(function()
		local endsAt = os.clock() + 1.4
		local on = false
		while os.clock() < endsAt and model.Parent do
			on = not on
			for _, entry in ipairs(saved) do
				if entry.Part.Parent then
					entry.Part.Color = if on
						then Color3.fromRGB(40, 255, 120)
						else Color3.fromRGB(8, 10, 8)
					entry.Part.Material = if on
						then Enum.Material.Neon
						else entry.Material
				end
			end
			task.wait(0.09)
		end
		for _, entry in ipairs(saved) do
			if entry.Part.Parent then
				entry.Part.Color = entry.Color
				entry.Part.Material = entry.Material
			end
		end
		poseDummy(model, dummyLying[model])
	end)
end

-- As acoes de partida DENTRO do teste: vao para os
-- bonecos, com as mesmas mensagens de cliente da
-- partida (o gesto da animacao toca igual).
-- 1.0.11 (AUDITORIA A PEDIDO DA FAMILIA): o roteamento
-- cliente -> dispatcher -> testeAcao estava intacto
-- (como a 1.0.8 concluiu), mas a maioria dos EFEITOS
-- era so TEXTO na tela + faisquinha no proprio corpo:
-- Visao nao destacava ninguem, Foco Calmo nao ligava
-- o atributo, Escudo nao armava, Fumaca nao escondia,
-- Mapa nao mostrava nada e o Correr mexia no WalkSpeed
-- na mao, sem raios. No celular, com o boneco longe do
-- spawn, o teste inteiro parecia "nenhum poder
-- funciona". Agora cada poder do teste usa o MESMO
-- mecanismo real da partida (impulso, invisibilidade,
-- escudo, highlight), mirando nos bonecos.
local function testeAcao(player, powerName)
	local tipo = player:GetAttribute("TesteTipo")
	local skin = if tipo == "Monstro"
		then player:GetAttribute("SkinMonstro")
		else player:GetAttribute("SkinVitima")

	if powerName == "Atacar" then
		-- 1.0.11: alcance do teste acompanha o NOVO
		-- alcance da partida (8) + 2 de folga, porque o
		-- alvo medido e o TORSO do boneco.
		playAttackSwingEffect(player)
		emitSound(player, "GolpeFoice")
		powerEvent:FireClient(player, "AtaqueAceito")
		if dummyDistance(player, dummyFugitive) <= ATTACK_RANGE + 2 then
			dummyFeedback(dummyFugitive, "caido")
			showStatus(player, "ACERTOU! O boneco caiu -- "
				.. "na partida, a vitima cai e espera resgate.")
		else
			showStatus(player, "Golpe no ar! Chega perto do "
				.. "boneco FUGITIVO (o de pe) e ataca de novo.")
		end
	elseif powerName == "Rasteira" then
		-- 1.0.11: agora DESLIZA de verdade, igual a
		-- partida (antes o testador nem se mexia: so
		-- atordoava parado, se ja estivesse colado).
		powerEvent:FireClient(player, "PoderAceito", "Rasteira")
		spawnSparkBurst(player, Color3.fromRGB(215, 208, 195), 5,
			{ Material = Enum.Material.SmoothPlastic, Size = 0.4,
				Life = 0.4, Rise = 0.7, StartTransparency = 0.25 })
		testeDash(player, TACKLE_SPEED, TACKLE_TIME, function()
			dummyFeedback(dummyMonster, "tonto")
			showStatus(player, "RASTEIRA! O boneco monstro ficou "
				.. "tonto -- na partida, ele perde vida e para "
				.. "por uns segundos.")
		end)
	elseif powerName == "Visao" then
		-- 1.0.11: antes era SO TEXTO. Agora os bonecos
		-- fugitivos BRILHAM em verde vivo atraves das
		-- paredes, igual aos inocentes na partida.
		spawnSparkBurst(player, Color3.fromRGB(120, 255, 120), 10,
			{ Size = 0.3, Life = 0.5, Rise = 1.4 })
		highlightDummy(dummyFugitive,
			Color3.fromRGB(120, 255, 60), VISION_TIME)
		highlightDummy(dummyFallen,
			Color3.fromRGB(120, 255, 60), VISION_TIME)
		showStatus(player, "VISAO DO ASSASSINO: os bonecos "
			.. "brilham em VERDE vivo atraves das paredes por "
			.. VISION_TIME .. "s!")
	elseif powerName == "Correr" then
		-- 1.0.11: antes somava 9 no WalkSpeed na mao, sem
		-- efeito visual nenhum. Agora usa o MESMO
		-- impulso da partida (grantSpeedBoost) com os
		-- raios amarelos -- ou a Matrix, se for o Hacker.
		powerEvent:FireClient(player, "PoderAceito", "Correr")
		if player:GetAttribute("SkinMonstro") == "HackerX1" then
			addMatrixEffect(player, MONSTER_BOOST_TIME)
		else
			addLightningEffect(player, MONSTER_BOOST_TIME)
		end
		grantSpeedBoost(player, MONSTER_BOOST_TIME, MONSTER_BOOST_SPEED)
		showStatus(player, "CORRENDO! O assassino acelera por "
			.. MONSTER_BOOST_TIME .. "s (repara nos raios).")
	elseif powerName == "Glitch" then
		-- 1.0.11 (REGRA DO DONO): a tela de erro falsa
		-- NUNCA aparece para o proprio hacker. No teste,
		-- o efeito visual vai no BONECO (ele pisca
		-- verde/preto); na partida, so os inocentes
		-- perto recebem a tela (o caminho da partida ja
		-- era assim e foi conferido nesta auditoria).
		if dummyDistance(player, dummyMonster) <= GLITCH_RADIUS then
			glitchDummyEffect(dummyMonster)
			powerEvent:FireClient(player, "GlitchAceito")
			showStatus(player, "GLITCH! Na partida, os inocentes "
				.. "perto veem a TELA DE ERRO falsa por "
				.. GLITCH_DURATION .. "s -- a sua tela, nunca.")
		else
			showStatus(player, "Sem alvo no alcance! Chega perto "
				.. "do boneco MONSTRO e usa o GLITCH de novo.")
		end
	elseif powerName == "Especial" then
		powerEvent:FireClient(player, "EspecialAceito", 1)
		if skin == "InclusaoTEA" then
			-- 1.0.11: liga o FocoCalmo DE VERDADE (o
			-- cliente para o PiscaPisca da tensao por 5s,
			-- igual a partida). Antes era so texto.
			player:SetAttribute("FocoCalmo", true)
			spawnSparkBurst(player, Color3.fromRGB(255, 220, 90), 10,
				{ Size = 0.3, Life = 0.5, Rise = 1.4 })
			showStatus(player, "FOCO CALMO: sua tela parou de "
				.. "piscar por 5s, igual na partida!")
			task.delay(5, function()
				if player.Parent == Players then
					player:SetAttribute("FocoCalmo", false)
				end
			end)
		elseif skin == "Atleta" then
			-- 1.0.11: MESMO impulso da partida (antes era
			-- um tranco seco de AssemblyLinearVelocity).
			animateDribbleBall(player)
			grantSpeedBoost(player, 2, 30)
			addLightningEffect(player, 2)
			showStatus(player, "DISPARADA DO XR7: velocidade "
				.. "maxima por 2s, com a bolinha no pe!")
		elseif skin == "Militar" then
			-- 1.0.11: ARMA o escudo de verdade (estado +
			-- atributo + a bolha azul no corpo, igual a
			-- partida). Antes era so texto e faiscas.
			tacticalShield[player] = true
			player:SetAttribute("EscudoTatico", true)
			attachShieldVisual(player)
			spawnSparkBurst(player, Color3.fromRGB(140, 210, 255), 10,
				{ Size = 0.3, Life = 0.5, Rise = 1.4 })
			showStatus(player, "ESCUDO TATICO ARMADO: a bolha "
				.. "azul segura o proximo golpe do assassino!")
		elseif skin == "Astronauta" then
			-- 1.0.11: MESMO impulso da partida (80). Antes
			-- o teste usava 55, mais fraco que o oficial,
			-- e sem a guarda de "so com o pe no chao".
			local humanoid, root = getHumanoid(player)
			if root and humanoid
				and humanoid.FloorMaterial ~= Enum.Material.Air then
				local velocity = root.AssemblyLinearVelocity
				root.AssemblyLinearVelocity = Vector3.new(
					velocity.X, HIGH_JUMP_SPEED, velocity.Z)
				spawnSparkBurst(player, Color3.fromRGB(220, 220, 235), 10,
					{ Size = 0.3, Life = 0.5, Rise = 1.2 })
				showStatus(player, "PULO LUNAR! Na partida, no "
					.. "alto da para MERGULHAR com o ESPECIAL.")
			else
				showStatus(player, "Pulo Lunar so com o pe no "
					.. "chao -- pousa e tenta de novo!")
			end
		elseif skin == "SkatistaNeon" then
			-- 1.0.11: dash sustentado (LinearVelocity),
			-- igual ao da partida; antes era tranco seco.
			testeDash(player, 70, 0.5, nil)
			showStatus(player, "DASH DO SKATISTA: arrancada "
				.. "relampago para frente!")
		elseif skin == "Anjo" then
			if dummyDistance(player, dummyFallen) <= 30 then
				dummyFeedback(dummyFallen, "levantar")
				highlightDummy(dummyFallen,
					Color3.fromRGB(255, 215, 110), 2)
				showStatus(player, "BENCAO DO ANJO: o boneco "
					.. "caido LEVANTOU sem ninguem encostar!")
			else
				showStatus(player, "Sem aliado caido perto! A "
					.. "Bencao levanta o boneco CAIDO (o deitado).")
			end
		elseif skin == "Pirata" then
			-- 1.0.11: agora MOSTRA o efeito: os bonecos
			-- brilham em dourado, do mesmo jeito que os
			-- GERADORES brilham na partida (a area de
			-- teste nao tem geradores). Sem moedas, como
			-- manda a regra do teste. Antes era so texto.
			highlightDummy(dummyMonster,
				Color3.fromRGB(255, 200, 60), 6)
			highlightDummy(dummyFugitive,
				Color3.fromRGB(255, 200, 60), 6)
			highlightDummy(dummyFallen,
				Color3.fromRGB(255, 200, 60), 6)
			spawnSparkBurst(player, Color3.fromRGB(255, 205, 80), 10,
				{ Size = 0.3, Life = 0.5, Rise = 1.4 })
			showStatus(player, "MAPA DO TESOURO: na partida, os "
				.. "GERADORES brilham em dourado assim por 6s. "
				.. "Aqui os bonecos mostram o efeito (sem moedas).")
		elseif skin == "NinjaNeon" then
			-- 1.0.11: INVISIBILIDADE DE VERDADE, a mesma
			-- da partida, por 3s. Antes era so faiscas e
			-- texto -- ninguem sumia de verdade.
			player:SetAttribute("FumacaAtiva", true)
			setNinjaInvisibility(player, true)
			spawnSparkBurst(player, Color3.fromRGB(150, 150, 160), 14,
				{ Material = Enum.Material.SmoothPlastic, Size = 0.5,
					Life = 0.6, Rise = 0.9, StartTransparency = 0.15 })
			showStatus(player, "FUMACA DO NINJA: voce ficou "
				.. "INVISIVEL por 3s -- o assassino nao te ve!")
			task.delay(3, function()
				if player.Parent == Players then
					setNinjaInvisibility(player, false)
					player:SetAttribute("FumacaAtiva", false)
				end
			end)
		elseif skin == "GuardiaoBranco" then
			-- 1.0.11: investida com deslize sustentado e
			-- acerto DURANTE o deslize (antes: tranco seco
			-- + uma checagem de distancia 0,25s depois).
			testeDash(player, 60, 0.45, function()
				dummyFeedback(dummyMonster, "tonto")
				showStatus(player, "INVESTIDA! O boneco monstro "
					.. "foi empurrado e ficou tonto -- na partida "
					.. "acontece o mesmo com o assassino.")
			end)
			showStatus(player, "INVESTIDA DO GUARDIAO: mira no "
				.. "boneco MONSTRO e avanca!")
		else
			showStatus(player, "Esta skin nao tem especial proprio "
				.. "no teste -- usa RASTEIRA e corre!")
		end
	else
		showStatus(player, "Esse poder nao roda na area de teste.")
	end
end

----------------------------------------------------------------
-- ROLETA DE PREMIOS DO LOBBY (1.0)
----------------------------------------------------------------
-- Diferente da ROLETA DO ASSASSINO (a da partida): esta
-- fica no LOBBY e da premios. Giro GRATIS 1x a cada 1
-- HORA -- o horario do proximo giro fica no atributo
-- RoletaPremiosProximo (os.time) e e SALVO no
-- DataStore, entao sair e voltar nao reseta a espera.
-- O SERVIDOR sorteia (o cliente so anima a roda ate o
-- segmento sorteado) e as CHANCES aparecem na tela.
--
-- Tabela (pesos somam 100): moedas modestas para nao
-- inflacionar a economia e UM segmento especial:
-- HACKER X1 com 1% -- quem tira, desbloqueia a skin
-- premium dele PARA SEMPRE (salvo); se ja tiver o
-- Hacker, o segmento vira 1.000 moedas.
-- 1.0.9: a tabela foi refeita (ver PRIZE_SEGMENTS).
local PRIZE_ROULETTE_COOLDOWN = 3600 -- 1 hora
-- 1.0.9 (item E, pedido do Theo): tabela NOVA da roleta
-- de premios -- a escala agora comeca em 40 e inclui
-- 40/50/100 como o Theo pediu, com cores VIVAS de
-- cassino ("tigrinho") e o HACKER X1 como O premio
-- especial (1%). Pesos somam 100:
--   40x25 + 50x22 + 100x20 + 150x13 + 250x9 + 400x5
--   + 750x3 + 1500x2 + HACKERx1 = 100.
-- Valor esperado (EV) por giro: 155,5 moedas
-- (0,25*40 + 0,22*50 + 0,20*100 + 0,13*150 + 0,09*250
-- + 0,05*400 + 0,03*750 + 0,02*1500); quem ja tem o
-- Hacker recebe 1.000 moedas no lugar (+10 de EV,
-- ~165,5 no total). Um giro gratis por hora: EV
-- parecido com o da tabela antiga (~189), sem inflar.
local PRIZE_SEGMENTS = {
	{ Nome = "40 moedas", Peso = 25, Moedas = 40,
		Cor = Color3.fromRGB(46, 170, 255) },
	{ Nome = "50 moedas", Peso = 22, Moedas = 50,
		Cor = Color3.fromRGB(46, 205, 110) },
	{ Nome = "100 moedas", Peso = 20, Moedas = 100,
		Cor = Color3.fromRGB(255, 196, 40) },
	{ Nome = "150 moedas", Peso = 13, Moedas = 150,
		Cor = Color3.fromRGB(255, 130, 40) },
	{ Nome = "250 moedas", Peso = 9, Moedas = 250,
		Cor = Color3.fromRGB(255, 84, 112) },
	{ Nome = "400 moedas", Peso = 5, Moedas = 400,
		Cor = Color3.fromRGB(178, 102, 255) },
	{ Nome = "750 moedas", Peso = 3, Moedas = 750,
		Cor = Color3.fromRGB(255, 64, 200) },
	{ Nome = "1.500 moedas", Peso = 2, Moedas = 1500,
		Cor = Color3.fromRGB(255, 215, 0) },
	{ Nome = "HACKER X1", Peso = 1, Hacker = true,
		Cor = Color3.fromRGB(20, 26, 20) },
}

-- 1.0.10: o prizeEvent (RoletaPremiosEvento) agora e
-- criado no INICIO do arquivo, junto dos outros
-- RemoteEvents -- ver a nota la. Aqui fica so o
-- handler dele.

local girandoPremios = {} -- trava anti-giro-duplo

local function prizeSegmentsPayload()
	local payload = {}
	for i, seg in ipairs(PRIZE_SEGMENTS) do
		payload[i] = { Nome = seg.Nome, Peso = seg.Peso, Cor = seg.Cor }
	end
	return payload
end

prizeEvent.OnServerEvent:Connect(function(player, comando)
	if comando == "Dados" then
		local falta = math.max(0,
			(player:GetAttribute("RoletaPremiosProximo") or 0) - os.time())
		prizeEvent:FireClient(player, "Dados",
			prizeSegmentsPayload(), falta)
	elseif comando == "Girar" then
		if girandoPremios[player] then return end
		if roundActive and participants[player] then
			showStatus(player, "A roleta de premios e so no lobby!")
			return
		end
		if player:GetAttribute("EmTeste") == true then
			showStatus(player, "Saia do teste para girar a roleta!")
			return
		end
		local agora = os.time()
		local proximo = player:GetAttribute("RoletaPremiosProximo") or 0
		if agora < proximo then
			prizeEvent:FireClient(player, "Dados",
				prizeSegmentsPayload(), proximo - agora)
			return
		end
		girandoPremios[player] = true
		-- Sorteio por pesos (1..100) no servidor.
		local roll = math.random(1, 100)
		local acumulado = 0
		local winnerIndex = 1
		for i, seg in ipairs(PRIZE_SEGMENTS) do
			acumulado += seg.Peso
			if roll <= acumulado then
				winnerIndex = i
				break
			end
		end
		local seg = PRIZE_SEGMENTS[winnerIndex]
		-- O cooldown comeca no giro e ja fica salvo.
		player:SetAttribute("RoletaPremiosProximo",
			agora + PRIZE_ROULETTE_COOLDOWN)
		dataDirty[player] = true
		local resultado
		if seg.Hacker then
			if player:GetAttribute("SkinHackerX1Desbloqueada") == true then
				reward(player, 1000)
				resultado = "HACKER X1 de novo! Virou 1.000 moedinhas!"
			else
				player:SetAttribute("SkinHackerX1Desbloqueada", true)
				dataDirty[player] = true
				resultado = "HACKER X1 DESBLOQUEADO PARA SEMPRE!"
			end
		else
			reward(player, seg.Moedas)
			resultado = "Voce ganhou " .. seg.Moedas .. " moedinhas!"
		end
		prizeEvent:FireClient(player, "Resultado",
			prizeSegmentsPayload(), winnerIndex, resultado,
			PRIZE_ROULETTE_COOLDOWN)
		task.delay(6, function() girandoPremios[player] = nil end)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	girandoPremios[player] = nil
end)


powerEvent.OnServerEvent:Connect(function(player, powerName, extra)
	if type(powerName) ~= "string" then return end

	-- AREA DE TESTE (1.0): os comandos do teste chegam
	-- por este mesmo evento ("Teste:Entrar:<skin>:<tipo>"
	-- e "Teste:Sair"). Quem esta testando tem as acoes
	-- de partida roteadas para os bonecos e as de LOJA
	-- bloqueadas (testar nao compra nem equipa).
	if powerName:sub(1, 6) == "Teste:" then
		local resto = powerName:sub(7)
		-- 1.0.9 (item 7, endurecimento): entrar/sair do
		-- teste em pcall -- se algo der errado no meio,
		-- o jogador NAO fica preso no estado EmTeste
		-- (que o excluiria das rodadas para sempre):
		-- cai na saida segura, de volta ao lobby.
		local okTeste, errTeste = pcall(function()
			if resto == "Sair" then
				sairTeste(player, false)
			else
				local partes = string.split(resto, ":")
				if partes[1] == "Entrar" and partes[2] and partes[3] then
					entrarTeste(player, partes[2], partes[3])
				end
			end
		end)
		if not okTeste then
			warn("PegaPega: comando de teste falhou:", errTeste)
			player:SetAttribute("EmTeste", false)
			player:SetAttribute("TesteTipo", "")
			teleport(player, lobbyPosition)
			showStatus(player, "O teste falhou aqui -- voce voltou ao lobby.")
		end
		return
	end
	-- AFK (1.0.4, item 18): quem liga o AFK NAO entra na
	-- proxima partida: fica no lobby assistindo. O loop
	-- da rodada monta a lista de participantes sem quem
	-- estiver AFK (ou na area de teste).
	if powerName == "AlternarAFK" then
		local novo = player:GetAttribute("AFK") ~= true
		player:SetAttribute("AFK", novo)
		showStatus(player, if novo
			then "AFK LIGADO: voce fica no lobby na proxima partida."
			else "AFK DESLIGADO: voce volta a jogar!")
		return
	end
	-- BOLINHA DE NEVE DO LOBBY (1.0.9, acrescimo C --
	-- ideia do Theo; 1.0.10: redesenho SEM botao).
	-- Diversao enquanto espera a partida. A bola vem
	-- dos montinhos de neve da praca (prompt PEGAR):
	-- so arremessa quem esta COM a bola (atributo
	-- ComBola). O cliente manda o PONTO DE DESTINO
	-- que o jogador mirou (direcao da camera); o
	-- servidor valida o basico (esta no LOBBY de
	-- verdade: sem partida, sem teste; tem a bola;
	-- recarga de 1s; destino a ate 75 studs), CONSOME
	-- a bola (atributo + visual da mao) e manda TODOS
	-- os clientes desenharem o voo e o espirro
	-- ("BolaDeNeveFx" no Poderes.client).
	-- Sem dano, sem efeito em jogabilidade nenhuma.
	if powerName == "BolaDeNeve" then
		if player:GetAttribute("EmPartida") == true
			or player:GetAttribute("EmTeste") == true
			or roles[player] == "MONSTRO"
			or roles[player] == "FUGITIVO" then
			return
		end
		if player:GetAttribute("ComBola") ~= true then
			return -- 1.0.10: sem bola na mao, sem arremesso
		end
		if type(extra) ~= "userdata" then return end
		local agora = os.clock()
		if agora - (bolaNeveCooldowns[player] or 0) < 1 then
			return
		end
		local _, root = getHumanoid(player)
		if not root then return end
		local destino = extra -- Vector3 (conferido acima)
		local delta = destino - root.Position
		if delta.Magnitude > 75 then
			destino = root.Position + delta.Unit * 75
		end
		bolaNeveCooldowns[player] = agora
		-- 1.0.10: jogou, acabou -- pega outra no montinho.
		player:SetAttribute("ComBola", false)
		removeSnowballHand(player)
		powerEvent:FireAllClients("BolaDeNeveFx",
			root.Position + Vector3.new(0, 1.5, 0), destino)
		return
	end
	if player:GetAttribute("EmTeste") == true then
		if powerName == "Atacar" or powerName == "Rasteira"
			or powerName == "Especial" or powerName == "Visao"
			or powerName == "Correr" or powerName == "Glitch" then
			testeAcao(player, powerName)
		elseif powerName:sub(1, 5) == "Skin:"
			or powerName:sub(1, 8) == "Comprar:"
			or powerName:sub(1, 7) == "Vitima:"
			or powerName:sub(1, 15) == "EquiparMochila:" then
			showStatus(player, "No teste nao da para comprar/equipar. "
				.. "Saia do teste primeiro!")
		end
		return
	end

	-- GAME PASSES (1.2.1): o botao "COMPRAR <preco> ROBUX"
	-- da LOJA manda "ComprarPasse:<Id>". O servidor
	-- valida o Id contra a tabela de passes (Passes.IDS;
	-- Id fora da tabela e ignorado), confere se o
	-- jogador JA tem o item (atributo ligado ou posse
	-- do passe na API) e, se nao tem, abre o prompt
	-- oficial de compra do Roblox. A concessao acontece
	-- quando a compra conclui (PromptGamePassPurchaseFinished,
	-- junto da tabela) ou na proxima entrada (posse).
	if powerName:sub(1, 13) == "ComprarPasse:" then
		local itemId = powerName:sub(14)
		local passId = Passes.IDS[itemId]
		if not passId then return end
		local nome = Passes.NOMES[itemId] or itemId
		if player:GetAttribute(Passes.ATTR[itemId]) == true then
			showStatus(player, nome .. " ja e seu: equipa na LOJA ou no INVENTARIO!")
			return
		end
		local okOwns, owns = pcall(function()
			return MarketplaceService:UserOwnsGamePassAsync(
				player.UserId, passId)
		end)
		if okOwns and owns then
			Passes.conceder(player, itemId)
			emitSound(player, "CompraOk")
			showStatus(player, nome .. " ja e seu: equipa na LOJA ou no INVENTARIO!")
			return
		end
		local okPrompt = pcall(function()
			MarketplaceService:PromptGamePassPurchase(player, passId)
		end)
		if not okPrompt then
			showStatus(player, "A compra nao abriu agora. Tenta de novo!")
		end
		return
	end

	-- Escolha da skin do monstro (vale para a proxima vez que
	-- o jogador for o monstro; nao troca no meio da rodada).
	if powerName == "Skin:MascaradoDoLago" then
		player:SetAttribute("SkinMonstro", "MascaradoDoLago")
		dataDirty[player] = true
		showStatus(player, "Skin escolhida: Mascarado do Lago")
		return
	elseif powerName == "Skin:EspantalhoDaColheita" then
		-- GRATIS por missoes: o SERVIDOR confere o desbloqueio
		-- (5 missoes no total) antes de deixar equipar.
		if player:GetAttribute("SkinEspantalhoDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "EspantalhoDaColheita")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Espantalho da Colheita")
		else
			local total = player:GetAttribute("MissoesConcluidasTotal") or 0
			showStatus(player, "Espantalho da Colheita: complete 5 missoes para desbloquear ("
				.. total .. "/5)!")
		end
		return
	elseif powerName == "Skin:VampiraDaLua" then
		if player:GetAttribute("SkinVampiraDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "VampiraDaLua")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Vampira da Lua")
		else
			showStatus(player, "Vampira da Lua: compra com moedinhas na LOJA!")
		end
		return
	elseif powerName == "Comprar:VampiraDaLua" then
		-- Compra com MOEDINHAS (dinheiro do jogo, nao Robux).
		-- O servidor confere o preco e o saldo: sem moeda
		-- suficiente, nao cobra nada.
		if player:GetAttribute("SkinVampiraDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "VampiraDaLua")
			dataDirty[player] = true
			showStatus(player, "Vampira da Lua ja e sua: skin escolhida!")
			return
		end
		local price = COIN_SHOP.VampiraDaLua
		local stats = player:FindFirstChild("leaderstats")
		local coins = stats and stats:FindFirstChild("Moedas")
		if coins and coins.Value >= price then
			coins.Value -= price
			player:SetAttribute("SkinVampiraDesbloqueada", true)
			player:SetAttribute("SkinMonstro", "VampiraDaLua")
			dataDirty[player] = true
			emitSound(player, "CompraOk")
			showStatus(player, "Vampira da Lua comprada e escolhida!")
		else
			emitSound(player, "CompraNao")
			showStatus(player, "Moedas insuficientes para a Vampira da Lua!")
		end
		return
	elseif powerName == "Comprar:MochilaRetrovisor" then
		-- TEMPORADA 1 (0.9.2): a Retrovisor NAO esta a venda
		-- para jogador comum; ela chega na Temporada 2.
		-- Testador continua comprando como ja estava.
		if TEMPORADA_ATUAL == 1 and not isTester(player) then
			showStatus(player, "Mochila Retrovisor chega na TEMPORADA QUE VEM! "
				.. "Na Temporada 1, a do evento e a Mochila Camera.")
			return
		end
		-- Compra com MOEDINHAS (dinheiro do jogo, nao Robux):
		-- mesmo esquema da Vampira da Lua. O servidor confere
		-- preco e saldo; sem moeda suficiente, nao cobra nada.
		if player:GetAttribute("MochilaRetrovisorDesbloqueada") == true then
			showStatus(player, "Mochila Retrovisor ja e sua: equipa na aba ITENS!")
			return
		end
		local price = COIN_SHOP.MochilaRetrovisor
		local stats = player:FindFirstChild("leaderstats")
		local coins = stats and stats:FindFirstChild("Moedas")
		if coins and coins.Value >= price then
			coins.Value -= price
			player:SetAttribute("MochilaRetrovisorDesbloqueada", true)
			player:SetAttribute("MochilaEquipada", "MochilaRetrovisor")
			if roles[player] ~= "MONSTRO" then
				attachBackpack(player)
			end
			dataDirty[player] = true
			emitSound(player, "CompraOk")
			showStatus(player, "Mochila Retrovisor comprada e equipada!")
		else
			emitSound(player, "CompraNao")
			showStatus(player, "Moedas insuficientes para a Mochila Retrovisor!")
		end
		return
	elseif powerName:sub(1, 15) == "EquiparMochila:" then
		-- Equipar/guardar mochila (uma por vez). Vale para
		-- os 4 modelos; o SERVIDOR confere o desbloqueio
		-- de cada um antes de deixar colocar nas costas.
		local variant = powerName:sub(16)
		if not BACKPACK_NAMES[variant] then return end
		if not backpackVariantUnlocked(player, variant) then
			if variant == "MochilaCamera" then
				showStatus(player, "Mochila Camera e do EVENTO DE NATAL: "
					.. "junta 12 dias de login E joga 3 partidas no evento!")
			elseif variant == "MochilaRetrovisor" then
				if TEMPORADA_ATUAL == 1 and not isTester(player) then
					showStatus(player, "Mochila Retrovisor chega na TEMPORADA QUE VEM!")
				else
					showStatus(player, "Mochila Retrovisor: compra com moedinhas na LOJA!")
				end
			else
				-- 1.2.1: a Mirror VENDE pelo passe lendario
				-- (saiu da temporada futura): sem o passe,
				-- a mensagem manda para a compra na LOJA.
				showStatus(player, "Mirror Backpack e LENDARIA: compra com Robux na LOJA!")
			end
			return
		end
		if player:GetAttribute("MochilaEquipada") == variant then
			player:SetAttribute("MochilaEquipada", "NENHUMA")
			removeBackpack(player)
			showStatus(player, BACKPACK_NAMES[variant] .. " guardada.")
		else
			player:SetAttribute("MochilaEquipada", variant)
			if roles[player] ~= "MONSTRO" then
				attachBackpack(player)
			end
			showStatus(player, BACKPACK_NAMES[variant] .. " equipada!")
		end
		dataDirty[player] = true
		return
	elseif powerName:sub(1, 8) == "Comprar:"
		and SURVIVOR_SKINS[powerName:sub(9)]
		and COIN_SHOP[powerName:sub(9)] then
		-- Compra de skin de SOBREVIVENTE com moedinhas
		-- (Skatista Neon, Anjo, Pirata): mesmo esquema da
		-- Vampira. O poder especial vem JUNTO na compra.
		local skinId = powerName:sub(9)
		local def = SURVIVOR_SKINS[skinId]
		if survivorUnlocked(player, skinId) then
			player:SetAttribute("SkinVitima", skinId)
			if roles[player] ~= "MONSTRO" then
				attachSurvivorSkin(player)
			end
			showStatus(player, def.Nome .. " ja e sua: equipada!")
			dataDirty[player] = true
			return
		end
		local price = COIN_SHOP[skinId]
		local stats = player:FindFirstChild("leaderstats")
		local coins = stats and stats:FindFirstChild("Moedas")
		if coins and coins.Value >= price then
			coins.Value -= price
			player:SetAttribute("Skin" .. skinId .. "Desbloqueada", true)
			player:SetAttribute("SkinVitima", skinId)
			if roles[player] ~= "MONSTRO" then
				attachSurvivorSkin(player)
			end
			dataDirty[player] = true
			emitSound(player, "CompraOk")
			showStatus(player, def.Nome .. " comprada e equipada! "
				.. "Poder especial: " .. def.Poder)
		else
			emitSound(player, "CompraNao")
			showStatus(player, "Moedas insuficientes para " .. def.Nome .. "!")
		end
		return
	elseif powerName:sub(1, 7) == "Vitima:" then
		-- Equipar/guardar skin de sobrevivente (0.9.2):
		-- vale para TODAS as skins. O servidor confere o
		-- desbloqueio de cada uma; clicar na equipada
		-- guarda (volta ao Sobrevivente normal).
		local skinId = powerName:sub(8)
		if skinId == "Sobrevivente" then
			player:SetAttribute("SkinVitima", "NENHUMA")
			removeInclusionSkin(player)
			showStatus(player, "Sobrevivente normal equipado "
				.. "(seu avatar, sem poder especial).")
			dataDirty[player] = true
			return
		end
		local def = SURVIVOR_SKINS[skinId]
		if not def then return end
		if player:GetAttribute("SkinVitima") == skinId then
			player:SetAttribute("SkinVitima", "NENHUMA")
			removeInclusionSkin(player)
			showStatus(player, def.Nome .. " guardado.")
		else
			if not survivorUnlocked(player, skinId) then
				showStatus(player, def.Nome .. " bloqueado: " .. def.Dica .. "!")
				return
			end
			player:SetAttribute("SkinVitima", skinId)
			if roles[player] ~= "MONSTRO" then
				attachSurvivorSkin(player)
			end
			if skinId == "InclusaoTEA" then
				showStatus(player, "Inclusao TEA equipado! "
					.. "Respeite todos os amiguinhos.")
			else
				showStatus(player, def.Nome .. " equipado! "
					.. "Poder especial: " .. def.Poder)
			end
		end
		dataDirty[player] = true
		return
	elseif powerName == "Comprar:PalhacoDaNeblina" then
		-- CORRECAO 1.0 (bug da 0.9/0.9.9): o Palhaco da
		-- Neblina estava no COIN_SHOP (4.000 moedas) e a
		-- LOJA mandava a compra, mas o servidor NAO tinha
		-- handler nenhum para ele: o pedido caia no vazio
		-- e nada acontecia (e o cliente ainda mostrava
		-- "EM BREVE"). Agora compra igual a Vampira.
		if player:GetAttribute("SkinPalhacoDaNeblinaDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "PalhacoDaNeblina")
			dataDirty[player] = true
			showStatus(player, "Palhaco da Neblina ja e seu: skin escolhida!")
			return
		end
		local price = COIN_SHOP.PalhacoDaNeblina
		local stats = player:FindFirstChild("leaderstats")
		local coins = stats and stats:FindFirstChild("Moedas")
		if coins and coins.Value >= price then
			coins.Value -= price
			player:SetAttribute("SkinPalhacoDaNeblinaDesbloqueada", true)
			player:SetAttribute("SkinMonstro", "PalhacoDaNeblina")
			dataDirty[player] = true
			emitSound(player, "CompraOk")
			showStatus(player, "Palhaco da Neblina comprado e escolhido!")
		else
			emitSound(player, "CompraNao")
			showStatus(player, "Moedas insuficientes para o Palhaco da Neblina!")
		end
		return
	elseif powerName == "Skin:PalhacoDaNeblina" then
		if player:GetAttribute("SkinPalhacoDaNeblinaDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "PalhacoDaNeblina")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Palhaco da Neblina")
		else
			showStatus(player, "Palhaco da Neblina: compra com moedinhas na LOJA!")
		end
		return
	elseif powerName == "Skin:OgroSombrio" then
		-- CORRECAO 1.0: o Ogro tambem nao tinha handler
		-- (nem visual; os dois entraram nesta versao).
		if player:GetAttribute("SkinOgroSombrioDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "OgroSombrio")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Ogro Sombrio")
		else
			showStatus(player, "Ogro Sombrio e PREMIUM: compra com Robux na LOJA!")
		end
		return
	elseif powerName == "Skin:VerdeNatalino" then
		if player:GetAttribute("SkinVerdeDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "VerdeNatalino")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Green")
		else
			showStatus(player, "Green e PREMIUM: compra com Robux na LOJA!")
		end
		return
	elseif powerName == "Skin:HackerX1" then
		-- Hacker X1: PREMIUM raro em Robux (499, ver
		-- CATALOGO.md). NAO vende por moedinhas: sem o
		-- desbloqueio premium, o servidor nao equipa.
		if player:GetAttribute("SkinHackerX1Desbloqueada") == true then
			player:SetAttribute("SkinMonstro", "HackerX1")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Hacker X1")
		else
			showStatus(player, "Hacker X1 e PREMIUM RARO: compra com Robux na LOJA!")
		end
		return
	end

	if not roundActive or not participants[player] then return end

	-- Durante a ROLETA DO ASSASSINO (0.9.2) ninguem usa
	-- poder nem ataca: a rodada so comeca de verdade
	-- depois da revelacao do nome sorteado.
	if rouletteActive then return end

	-- Escondido no armario nao usa poder nenhum (0.9.1):
	-- nem correr, nem pulo, nem rasteira. Para jogar,
	-- primeiro sai pelo prompt do armario.
	if hiddenIn[player] then
		sprintHeld[player] = false
		return
	end

	-- MINIGAME DO GERADOR (1.0): o cliente avisa que o
	-- jogador ligou todos os fios ("GeradorConcluido") ou
	-- fechou o quebra-cabeca ("GeradorCancelado"). O
	-- servidor VALIDA tudo de novo: o gerador precisa
	-- estar sendo consertado POR ELE, sem estar pronto,
	-- com o TEMPO MINIMO plausivel no minigame e a
	-- distancia conferida -- evento falso nao conserta.
	if powerName == "GeradorConcluido" then
		local generator = generators[tonumber(extra) or 0]
		if generator and not generator.Done
			and generator.RepairingBy == player
			and generator.HoldStarted
			and os.clock() - generator.HoldStarted >= GENERATOR_MIN_TIME
			and generatorEligible(player) then
			local _, root = getHumanoid(player)
			if root and (root.Position - generator.Position).Magnitude
				<= GENERATOR_DISTANCE + 4 then
				completeGenerator(generator, player)
			end
		end
		return
	elseif powerName == "GeradorCancelado" then
		local generator = generators[tonumber(extra) or 0]
		if generator then
			cancelGeneratorRepair(generator, player)
		end
		return
	end

	-- Segurar Shift/botao de correr: o cliente so avisa, o
	-- servidor gasta a estamina e decide a velocidade.
	if powerName == "EstaminaCorrer" then
		sprintHeld[player] = extra == true
			and states[player] ~= "CAIDO"
			and states[player] ~= "ELIMINADO"
			and not isStunned(player)
		return
	end

	-- Caido, eliminado e assassino tonto nao usam poder.
	if states[player] == "CAIDO" or states[player] == "ELIMINADO" then return end
	if isStunned(player) then return end

	if powerName == "Poder" then
		-- 1.3.0 (pedido do Junior): o botao PODER do
		-- assassino dispara o pacote de poderes dele de
		-- uma vez -- VISAO + CORRER juntos (e o GLITCH
		-- junto, se a skin for o Hacker X1) -- com UMA
		-- recarga compartilhada de 15s. O ATACAR continua
		-- separado: golpe basico da arma, recarga de 1,2s,
		-- e NUNCA dispara poder. Inline no dispatcher de
		-- proposito: o servidor esta no teto de locais.
		if roles[player] == "MONSTRO"
			and cooldownReady(player, "Poder") then
			monsterVision(player, true)
			monsterRun(player, true)
			if player:GetAttribute("SkinMonstro") == "HackerX1" then
				monsterGlitch(player, true)
			end
			powerEvent:FireClient(player, "PoderAceito", "Poder")
		end
	elseif powerName == "Glitch" then
		-- Poder extra do Hacker X1 (1.0).
		monsterGlitch(player)
	elseif powerName == "Visao" then
		monsterVision(player)
	elseif powerName == "Correr" then
		monsterRun(player)
	elseif powerName == "Especial" then
		-- Poder especial da skin equipada (0.9.2). O
		-- antigo "PuloAlto" generico nao existe mais:
		-- pulo alto agora e o Pulo Lunar do Astronauta.
		useSpecial(player)
	elseif powerName == "Rasteira" then
		victimTackle(player)
	elseif powerName == "Atacar" then
		-- Golpe do assassino (0.9.1): botao ATACAR, tecla F
		-- ou clique do mouse no cliente. TODA a validacao
		-- (monstro da rodada, recarga de 1,2s, alcance e
		-- cone de frente) acontece em monsterAttack.
		monsterAttack(player)
	end
end)

-- ==========================================
-- REDE DE SEGURANCA CONTRA QUEDA (1.0.2, ordem do
-- Junior: ninguem cai do mapa em lugar nenhum)
-- As paredes invisiveis fecham lobby, arena e area de
-- teste; esta rede e o ULTIMO recurso: se por qualquer
-- brecha (fisica, empurrao, bug de colisao) alguem cair
-- abaixo de y = -25 -- todos os pisos jogaveis tem topo
-- em y = 0, nada legitimo existe la embaixo -- o jogador
-- e DEVOLVIDO a um spawn valido, sem morrer e sem
-- travar a rodada:
-- * participante de rodada -> o monstro volta ao meio
--   do terraco (MONSTER_SPAWN); o fugitivo, a um spawn
--   da arena.
-- * quem esta na area de teste -> a plataforma de
--   chegada do teste.
-- * qualquer outro caso -> o lobby.
-- O teleport ja zera a velocidade, entao nao ha loop de
-- queda. A checagem roda a cada 0,5s e e so leitura de
-- posicao: custo desprezivel.
--
-- 1.0.5 (item 9, bug do celular: um jogador "saiu do
-- cenario no meio do jogo"): a auditoria achou DOIS
-- furos que a rede antiga nao cobria:
-- (a) ela so olhava a ALTURA (y < -25). Quem escapava
--     de LADO (por cima/atraves da cerca, empurrao,
--     FPS baixo) e caia no chao do mundo FORA da arena
--     -- ou ficava preso atras das cercas -- nunca
--     voltava. Agora, participante de rodada ativa
--     fora do retangulo da arena (|x| ou |z| > 112)
--     volta para um spawn DA ARENA na mesma checagem,
--     mesmo sem ter caido.
-- (b) quem estava CAIDO era IGNORADO ("caido nao
--     cai") -- verdade enquanto ele esta ancorado,
--     mas se o chao sob ele some ou a fisica o solta,
--     ele caia para sempre e a rodada travava. Agora
--     o caido tambem e devolvido (para um spawn da
--     arena) e a pose de caido e REAPLICADA
--     (lieDownOnGround): ele volta CAIDO, deitado,
--     com o tempo de resgate correndo igual -- o
--     estado nao muda.
-- ==========================================
task.spawn(function()
	while true do
		task.wait(0.5)
		for _, player in ipairs(Players:GetPlayers()) do
			local character = player.Character
			local root = character
				and character:FindFirstChild("HumanoidRootPart")
			if root then
				local pos = root.Position
				local emPartida = roundActive and participants[player]
					and states[player] ~= "ELIMINADO"
				local foraDaArena = emPartida
					and (math.abs(pos.X) > 112
						or math.abs(pos.Z) > 112)
				if pos.Y < -25 or foraDaArena then
					if emPartida then
						-- Em partida: volta para um spawn
						-- VALIDO DA ARENA (nunca o lobby).
						if roles[player] == "MONSTRO" then
							teleport(player, MONSTER_SPAWN)
						else
							teleport(player, arenaPositions[5])
						end
						-- Caido continua caido: reaplica
						-- a pose deitada no spawn novo.
						if states[player] == "CAIDO" then
							lieDownOnGround(player)
						end
					elseif pos.Y < -25 then
						if player:GetAttribute("EmTeste") == true then
							teleport(player, Vector3.new(0, 4, 545))
						else
							teleport(player, lobbyPosition)
						end
					end
				end
			end
		end
	end
end)

-- ==========================================
-- LOOP PRINCIPAL DAS RODADAS
-- ==========================================
warn("PEGA-PEGA CHECKPOINT: sistemas prontos") -- 1.0.10
warn("PEGA-PEGA CHECKPOINT: loop de rodadas iniciando") -- 1.0.10
while true do
	-- Limpeza completa antes de cada rodada.
	roundActive = false
	monster = nil
	monsterDefeated = false
	clearRoundConnections()
	resetGenerators()
	table.clear(participants)
	table.clear(roles)
	table.clear(states)
	table.clear(rescuedOnce)
	table.clear(powerCooldowns)
	table.clear(stunnedUntil)
	table.clear(tacklingUntil)
	table.clear(tackleGraceUntil)
	table.clear(attackReadyAt)
	table.clear(downBonus)
	table.clear(tacticalShield)
	table.clear(sprintHeld)
	table.clear(sprintActive)
	-- 1.0 (pente-fino): tambem nao eram limpas entre
	-- rodadas (valores velhos, na pratica inofensivos,
	-- mas estado morto nao deve atravessar rodada).
	table.clear(downYaw)
	table.clear(spawnProtectUntil)
	table.clear(speedBoosts)

	-- 1.0: quem estava na AREA DE TESTE sai dela (em
	-- silencio, com a skin original de volta) ANTES do
	-- reset e da selecao de participantes da rodada.
	-- 1.0.9 (item 7, endurecimento): as duas limpezas
	-- rodam em pcall POR JOGADOR -- se o estado de UM
	-- jogador estiver estranho (personagem no meio de
	-- um respawn, por exemplo), o erro fica contido
	-- nele e o LOOP DE RODADAS nao morre para todo
	-- mundo (era assim que um erro sozinho podia virar
	-- "nada funciona, so o mapa").
	for _, player in ipairs(Players:GetPlayers()) do
		if player:GetAttribute("EmTeste") == true then
			local ok, err = pcall(sairTeste, player, true)
			if not ok then
				warn("PegaPega: sairTeste falhou na limpeza:", err)
				player:SetAttribute("EmTeste", false)
			end
		end
	end

	for _, player in ipairs(Players:GetPlayers()) do
		local ok, err = pcall(resetPlayer, player)
		if not ok then
			warn("PegaPega: resetPlayer falhou na limpeza:", err)
		end
		teleport(player, lobbyPosition)
	end

	-- 1.0.4 (item 18): so abre rodada com quem pode
	-- jogar de verdade -- sem AFK e sem quem esta na
	-- area de teste (o AFK assiste do lobby).
	local function jogadoresElegiveis()
		local lista = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if p:GetAttribute("AFK") ~= true
				and p:GetAttribute("EmTeste") ~= true then
				table.insert(lista, p)
			end
		end
		return lista
	end

	while #jogadoresElegiveis() < MIN_PLAYERS do
		-- 1.0.4: SEM o "big" de proposito: no lobby o
		-- status e a pilula pequena no topo (ver a nota
		-- na secao da HUD). Titulo grande so volta na
		-- revelacao/roleta/resultado.
		-- 1.0.8 (item 5): o texto tambem fica gravado no
		-- atributo StatusAtual do jogo -- quem ENTRA no
		-- meio recebe ele direto no setupPlayer, sem
		-- esperar o proximo broadcast do loop.
		local textoEspera = "AGUARDANDO " .. MIN_PLAYERS
			.. " JOGADORES..."
		game:SetAttribute("StatusAtual", textoEspera)
		broadcast(textoEspera)
		task.wait(2)
	end

	for seconds = INTERMISSION, 1, -1 do
		-- 1.0.4: contagem regressiva tambem na pilula
		-- pequena: ela acontece no lobby, com o pessoal
		-- andando e abrindo loja/inventario.
		local textoContagem = "PROXIMA RODADA EM " .. seconds
			.. " SEGUNDOS!"
		game:SetAttribute("StatusAtual", textoContagem)
		broadcast(textoContagem)
		task.wait(1)
	end

	local playerList = jogadoresElegiveis()

	if #playerList >= MIN_PLAYERS then
		-- Sorteia o monstro. Os outros sao fugitivos.
		-- O INDICE sorteado tambem vai para a ROLETA
		-- (0.9.2): o cliente anima a roda ate parar
		-- exatamente neste indice. Quem sorteia e o
		-- servidor; a roleta nunca muda o resultado.
		local monsterIndex = math.random(1, #playerList)
		monster = playerList[monsterIndex]
		monsterDefeated = false
		roundActive = true
		resetGenerators()

		for i, player in ipairs(playerList) do
			-- Missoes de partida comecam do zero a cada rodada.
			if missionState[player] then
				for _, def in ipairs(MISSION_DEFS) do
					if def.Tipo == "Partida" then
						missionState[player].Partida[def.Id] =
							{ Progresso = 0, Concluida = false }
					end
				end
			end
			addMissionProgress(player, "JogouRodada", 1)
			-- Total de rodadas da conta (0.9.2): e o
			-- desbloqueio do Atleta XR7. Salvo na DataStore.
			player:SetAttribute("RodadasJogadasTotal",
				(player:GetAttribute("RodadasJogadasTotal") or 0) + 1)
			dataDirty[player] = true
			-- Partida do EVENTO DE NATAL (0.9.2): conta
			-- para o requisito duplo da Mochila Camera
			-- (12 dias de login + 3 partidas no evento).
			-- O contador fica salvo na DataStore.
			if eventActive() then
				player:SetAttribute("LoginEventoPartidas",
					(player:GetAttribute("LoginEventoPartidas") or 0) + 1)
				dataDirty[player] = true
				if checkCameraUnlock(player) then
					task.delay(4, function()
						if player.Parent == Players then
							showStatus(player, "🎒 MOCHILA CAMERA DESBLOQUEADA! "
								.. "Equipa na aba ITENS da LOJA!", true)
						end
					end)
				end
			end
			participants[player] = true
			player:SetAttribute("EmPartida", true)
			rescuedOnce[player] = false
			player:SetAttribute("JaResgatado", false)
			setState(player, "NORMAL")

			if player == monster then
				setRole(player, "MONSTRO")
				setHealth(player, HEALTH_MONSTER, HEALTH_MONSTER)
			else
				setRole(player, "FUGITIVO")
				setHealth(player, HEALTH_VICTIM, HEALTH_VICTIM)
			end
			-- Estamina cheia DESDE o inicio, com o maximo
			-- do papel (0.9.8): assassino 120, inocente 100.
			-- O resetStamina ja chama syncBars, entao a HUD
			-- nasce mostrando 120/120 para o assassino.
			resetStamina(player, if player == monster
				then STAMINA_MAX_MONSTER else STAMINA_MAX)
			stunnedUntil[player] = nil
			tacklingUntil[player] = nil
			tackleGraceUntil[player] = nil

			-- Nascimento (0.9.4): o MONSTRO nasce no
			-- MEIO DO TERRACO, em cima do circulo
			-- vulcanico (MONSTER_SPAWN). Os inocentes
			-- continuam nos spawns normais no chao,
			-- longe do terraco.
			if player == monster then
				teleport(player, MONSTER_SPAWN)
			else
				teleport(player,
					arenaPositions[((i - 1) % #arenaPositions) + 1])
			end
			applyHealth(player)
			applySpeed(player)
		end

		-- Visual do monstro conforme a skin escolhida no lobby.
		applyMonsterSkin(monster)
		applySpeed(monster)

		-- Fugitivo com Mirror Backpack equipada entra na
		-- arena com ela nas costas (botao ESPELHO libera a
		-- visao traseira). Sem desbloquear, nada aparece.
		for player in pairs(participants) do
			if roles[player] == "FUGITIVO" and backpackUnlocked(player)
				and (player:GetAttribute("MochilaEquipada") or "NENHUMA") ~= "NENHUMA" then
				attachBackpack(player)
			end
			-- Fugitivo com skin de sobrevivente equipada
			-- entra na arena com o visual dela (o TEA com
			-- o visual completo dele; as outras, paleta e
			-- pecas de assinatura).
			if roles[player] == "FUGITIVO"
				and (player:GetAttribute("SkinVitima") or "NENHUMA") ~= "NENHUMA" then
				attachSurvivorSkin(player)
			end
		end

		-- Morte fora das regras (queda etc.): fugitivo e
		-- eliminado; se o assassino morrer, inocentes vencem.
		-- Normalmente nao acontece, porque o servidor trava a
		-- vida nos pontos dele e nunca deixa o Humanoid zerar.
		for player in pairs(participants) do
			local humanoid = getHumanoid(player)
			if humanoid then
				table.insert(roundConnections, humanoid.Died:Connect(function()
					if not roundActive then return end
					if roles[player] == "FUGITIVO"
						and states[player] ~= "ELIMINADO" then
						eliminate(player, player.Name .. " foi eliminado!")
					elseif roles[player] == "MONSTRO" then
						monsterDefeated = true
					end
				end))
			end
		end

		-- ==========================================
		-- ROLETA DO ASSASSINO (0.9.2)
		-- Todo mundo ja esta na arena, com papel e visual
		-- prontos, mas CONGELADO (raiz ancorada) e sem
		-- poder usar poder (trava rouletteActive). O
		-- servidor manda nomes + indice sorteado para cada
		-- participante e espera o giro + a revelacao.
		-- A contagem de 180s (ROUND_TIME) so comeca depois
		-- deste bloco. Quem entrou depois do sorteio NAO
		-- e participante: fica no lobby, nao ve a roleta
		-- e nao trava a rodada (ve o resultado pelo aviso
		-- e joga na proxima).
		-- ==========================================
		rouletteActive = true
		for player in pairs(participants) do
			setFrozen(player, true)
		end
		local rouletteNames = {}
		for i, player in ipairs(playerList) do
			rouletteNames[i] = player.Name
		end
		for _, player in ipairs(playerList) do
			rouletteEvent:FireClient(player, rouletteNames,
				monsterIndex, ROULETTE_SPIN_TIME)
		end
		broadcast("A ROLETA DO ASSASSINO ESTA GIRANDO...", true)
		task.wait(ROULETTE_SPIN_TIME + ROULETTE_REVEAL_TIME)

		-- ==========================================
		-- TELA DE ABERTURA (0.9.5)
		-- A roleta acabou: agora a tela de cada
		-- participante fica TODA PRETA com
		-- "PEGA-PEGA EXTREMO", "COMECOU!" e o nome
		-- dele (o cliente mostra o proprio nome).
		-- Todo mundo CONTINUA congelado e a trava
		-- rouletteActive segue ligada durante a
		-- abertura: ninguem anda, ataca ou usa poder.
		-- Quando a tela abre (OPENING_TIME depois),
		-- soltamos todos de uma vez e a contagem de
		-- 180s comeca junto: justo para todos.
		-- ==========================================
		for _, player in ipairs(playerList) do
			aberturaEvent:FireClient(player, OPENING_TIME)
		end
		task.wait(OPENING_TIME)
		for player in pairs(participants) do
			if player.Parent == Players then
				setFrozen(player, false)
			end
		end
		rouletteActive = false

		-- 1.0.5 (item 6): rede de seguranca do visual do
		-- monstro -- se por qualquer motivo o personagem
		-- do assassino estiver SEM a pasta da skin quando
		-- a partida abre (troca de personagem durante a
		-- roleta/abertura), reaplica na hora. Com a pasta
		-- presente, nao mexe em nada (sem piscar).
		do
			local monsterChar = monster.Character
			if monsterChar
				and not monsterChar:FindFirstChild("SkinMonstroVisual") then
				applyMonsterSkin(monster)
			end
		end

		-- (0.9.1) Sem connectMonsterTouch: encostar nao
		-- captura mais. O monstro derruba so com o golpe
		-- do botao ATACAR (evento "Atacar" -> monsterAttack).
		broadcast(monster.Name .. " E O ASSASSINO! FUJAM!", true)
		-- Sem espera extra aqui: a contagem comeca junto
		-- com a abertura da tela (0.9.5).

		local winner = nil
		local monsterDown = false

		for seconds = ROUND_TIME, 1, -1 do
			-- Vida do assassino zerou: inocentes vencem.
			if monsterDefeated then
				winner = "FUGITIVOS"
				monsterDown = true
				break
			end
			-- Monstro saiu do jogo: fugitivos vencem.
			if not monster or monster.Parent ~= Players then
				winner = "FUGITIVOS"
				break
			end

			local alive, down = countFugitives()

			-- Nao sobrou fugitivo vivo nem caido: monstro vence.
			-- Caido conta como ainda no jogo ate ser eliminado.
			if alive == 0 and down == 0 then
				winner = "MONSTRO"
				break
			end

			-- 1.0.8 (item 5): idem, o tempo da partida
			-- tambem fica no StatusAtual para quem entra
			-- no meio da rodada ja ver o relogio.
			local textoTempo = "TEMPO: " .. seconds .. "s | VIVOS: "
				.. alive .. " | CAIDOS: " .. down
			game:SetAttribute("StatusAtual", textoTempo)
			broadcast(textoTempo)
			-- Cada segundo vivo conta para a missao de sobreviver.
			for player in pairs(participants) do
				if roles[player] == "FUGITIVO"
					and (states[player] == "NORMAL" or states[player] == "FERIDO") then
					addMissionProgress(player, "SobreviveuSegundo", 1)
				end
			end
			task.wait(1)
		end

		-- Tempo acabou com fugitivo vivo (ou caido): fugitivos vencem.
		if not winner then
			winner = "FUGITIVOS"
		end

		roundActive = false
		clearRoundConnections()

		if winner == "FUGITIVOS" and monsterDown then
			broadcast("O ASSASSINO CAIU! OS INOCENTES VENCERAM!", true)
		elseif winner == "FUGITIVOS" then
			broadcast("OS FUGITIVOS SOBREVIVERAM!", true)
		else
			broadcast("O MONSTRO VENCEU!", true)
		end

		-- Recompensas em moedas + missoes de fim de rodada.
		for player in pairs(participants) do
			if player.Parent == Players then
				if winner == "FUGITIVOS" and roles[player] == "FUGITIVO"
					and (states[player] == "NORMAL" or states[player] == "FERIDO"
						or (monsterDown and states[player] == "CAIDO")) then
					reward(player, COINS_SURVIVOR)
					addMissionProgress(player, "SobreviveuRodada", 1)
					addMissionProgress(player, "VenceuRodada", 1)
					if rescuedOnce[player] then
						addMissionProgress(player, "ResgatadoSobreviveu", 1)
					end
				elseif winner == "MONSTRO" and roles[player] == "MONSTRO" then
					reward(player, COINS_MONSTER_WIN)
					addMissionProgress(player, "VenceuMonstro", 1)
					addMissionProgress(player, "VenceuRodada", 1)
				end
				-- 1.0: cada jogador ouve o som do SEU
				-- resultado (vitoria do lado dele ou derrota).
				local venceu = (winner == "FUGITIVOS"
						and roles[player] == "FUGITIVO")
					or (winner == "MONSTRO"
						and roles[player] == "MONSTRO")
				emitSound(player, venceu and "Vitoria" or "Derrota")
				sendMissions(player)
			end
		end

		task.wait(5)

		-- Volta todo mundo para o lobby, limpo para a proxima rodada.
		-- 1.2.3: pcall por jogador, igual a limpeza do TOPO
		-- do loop (blindagem da 1.0.9). Sem ele, um erro no
		-- resetPlayer de UM jogador no FIM da rodada matava
		-- o while true inteiro -- e nenhuma partida nova
		-- comecava naquele servidor.
		for _, player in ipairs(Players:GetPlayers()) do
			local ok, err = pcall(function()
				resetPlayer(player)
				teleport(player, lobbyPosition)
			end)
			if not ok then
				warn("PegaPega: limpeza de fim de rodada falhou:", err)
			end
		end
	end
end
