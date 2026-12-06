-- ==========================================
-- PEGA-PEGA EXTREMO - CONFIGURACAO DE SONS
-- VERSAO 1.0.4
-- ReplicatedStorage > Shared (src/shared/Sons.luau)
-- ==========================================
-- ESTA E A TABELA UNICA DE SONS DO JOGO (CONFIG_SONS).
-- Quem le ela:
-- * Sons.client.luau: musicas (lobby/partida) e TODOS
--   os efeitos (cliques, compra, roleta, golpe, queda,
--   resgate, gerador, vitoria/derrota etc.).
-- * Poderes.client.luau: os dois loops de TENSAO
--   (Coracao e Tensao) que ele mesmo controla, porque
--   o volume/ritmo deles mudam com a distancia do
--   assassino a cada instante.
-- * O servidor NAO le esta tabela: ele so AVISA os
--   clientes pelo RemoteEvent "SomEvento" ("toca o
--   som X para este jogador"), e cada cliente toca (ou
--   nao) conforme o ID configurado aqui. Excecao: o
--   ATTACK_SOUND_ID no topo do script do servidor, que
--   e um som 3D no personagem do assassino (legado da
--   0.9.1) e continua independente.
--
-- COMO ESTA AGORA (1.0): TODOS os IDs estao VAZIOS.
-- O sistema inteiro esta ligado e testavel, mas o jogo
-- roda SILENCIOSO e sem nenhum erro: ID vazio = o som
-- simplesmente nao e criado. NAO inventamos nenhum ID:
-- ID errado pode nao tocar nada ou tocar outra coisa.
--
-- PARA LIGAR OS SONS NA PUBLICACAO (Junior):
-- 1. Abra create.roblox.com > Marketplace de Criadores
--    e procure audios GRATUITOS do tema de cada linha
--    (a sugestao de busca esta no comentario de cada um).
-- 2. Clique no audio e copie o NUMERO (ID) do endereco
--    da pagina (ex.: .../audio/123456789).
-- 3. Cole o numero entre as aspas da linha, no lugar
--    do "" (o codigo aceita o numero puro ou o endereco
--    inteiro "rbxassetid://123456789").
-- 4. Salve, sincronize pelo Rojo e teste no Studio.
-- Dica: prefira audios curtos e LIMPOS (sem voz/grito
-- alto). Os volumes ja sao contidos por codigo, de
-- proposito, pensando no publico infantil.

local CONFIG_SONS = {
	-- MUSICAS (em loop; o Sons.client troca sozinho
	-- conforme o jogador esta no lobby ou na partida)
	MusicaLobby = "", -- busca: "christmas horror ambient loop" (sinos + vento, clima Natal de terror)
	MusicaPartida = "", -- busca: "horror chase tension loop" (suspense continuo, sem susto alto)

	-- TENSAO POR PROXIMIDADE (loops controlados pelo
	-- Poderes.client: aceleram/sobem com o assassino perto)
	Coracao = "", -- busca: "heartbeat loop" (batimento curto que repete bem)
	Tensao = "", -- busca: "horror tension drone" (fundo grave de suspense)

	-- INTERFACE
	Clique = "", -- busca: "ui click soft" (clique de botao, bem curto)
	AbrirLoja = "", -- busca: "ui open whoosh" (abrir painel/loja)

	-- LOJA
	CompraOk = "", -- busca: "purchase success chime" (compra aprovada)
	CompraNao = "", -- busca: "error buzz short" (compra negada/sem moedas)

	-- ROLETA E ABERTURA DA PARTIDA
	RoletaGirando = "", -- busca: "roulette wheel spin" ou "slot machine spin" (giro da roleta)
	RoletaParou = "", -- busca: "wheel stop tick" (a roleta parando no nome)
	FacaCrava = "", -- busca: "knife stab wood" (a faca cravando no resultado)
	Abertura = "", -- busca: "horror sting short" (a tela preta "COMECOU!")

	-- PARTIDA: ACOES E EFEITOS
	GolpeFoice = "", -- busca: "scythe swing whoosh" (o balanco da foice do assassino)
	Atordoamento = "", -- busca: "dizzy stars cartoon" (assassino tonto pelas estrelinhas)
	Queda = "", -- busca: "body fall thud" (a vitima caindo)
	Resgate = "", -- busca: "heal sparkle" (companheiro resgatado)
	Cura = "", -- busca: "angel heal chime" (Bencao do Anjo)
	Dash = "", -- busca: "dash swoosh" (dash/disparada/investida)
	Fumaca = "", -- busca: "smoke puff" (fumaca do Ninja Neon)
	Gerador = "", -- busca: "generator power up" (gerador consertado)
	Armario = "", -- busca: "door creak open close" (entrar/sair/abrir armario)
	Especial = "", -- busca: "magic power cast" (qualquer especial usado)

	-- FIM DA RODADA
	Vitoria = "", -- busca: "victory fanfare short" (seu lado venceu)
	Derrota = "", -- busca: "defeat sad tone short" (seu lado perdeu)
}

return {
	CONFIG_SONS = CONFIG_SONS,
}
