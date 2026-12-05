-- ==========================================
-- PEGA-PEGA EXTREMO - MISSOES (modulo compartilhado)
-- VERSAO 0.5
-- ReplicatedStorage/Shared (src/shared)
-- ==========================================
-- Aqui fica a LISTA de missoes. Servidor e cliente leem a mesma lista.
-- Moeda do jogo e dinheiro de mentirinha criado pelo codigo:
-- o servidor soma moedas quando a missao completa e guarda o total
-- na DataStore do jogador. Nao sai de nenhum bolso de verdade.
-- Para criar missao nova, copie um bloco e mude Id/Evento/Meta/Recompensa.
-- Evento = o que o servidor avisa quando acontece (ex.: "Resgate").

local Missoes = {
	-- ===== MISSOES DE PARTIDA (zeram a cada rodada) =====
	{ Id = "sobreviver60", Tipo = "Partida", Evento = "SobreviveuSegundo",
		Titulo = "Sobreviva 60 segundos", Meta = 60, Recompensa = 40 },
	{ Id = "salvar1", Tipo = "Partida", Evento = "Resgate",
		Titulo = "Salve 1 companheiro", Meta = 1, Recompensa = 50 },
	{ Id = "sobreviverRodada", Tipo = "Partida", Evento = "SobreviveuRodada",
		Titulo = "Sobreviva a rodada inteira", Meta = 1, Recompensa = 60 },
	{ Id = "derrubar3", Tipo = "Partida", Evento = "Derrubou",
		Titulo = "Derrube 3 vitimas (monstro)", Meta = 3, Recompensa = 75 },
	{ Id = "vencerMonstro", Tipo = "Partida", Evento = "VenceuMonstro",
		Titulo = "Venca como monstro", Meta = 1, Recompensa = 100 },
	{ Id = "usarPoder5", Tipo = "Partida", Evento = "UsouPoder",
		Titulo = "Use seu poder 5 vezes", Meta = 5, Recompensa = 30 },
	{ Id = "resgatadoSobreviver", Tipo = "Partida", Evento = "ResgatadoSobreviveu",
		Titulo = "Seja resgatado e sobreviva", Meta = 1, Recompensa = 60 },
	{ Id = "gerador1", Tipo = "Partida", Evento = "ConsertouGerador",
		Titulo = "Conserte 1 gerador", Meta = 1, Recompensa = 60 },

	-- ===== MISSOES DIARIAS (progresso salvo, zera no dia seguinte) =====
	{ Id = "jogar3Dia", Tipo = "Diaria", Evento = "JogouRodada",
		Titulo = "Jogue 3 rodadas hoje", Meta = 3, Recompensa = 50 },
	{ Id = "salvar3Dia", Tipo = "Diaria", Evento = "Resgate",
		Titulo = "Salve 3 companheiros hoje", Meta = 3, Recompensa = 100 },
	{ Id = "derrubar5Dia", Tipo = "Diaria", Evento = "Derrubou",
		Titulo = "Derrube 5 vitimas hoje", Meta = 5, Recompensa = 100 },
	{ Id = "sobreviver2Dia", Tipo = "Diaria", Evento = "SobreviveuRodada",
		Titulo = "Sobreviva 2 rodadas hoje", Meta = 2, Recompensa = 100 },
	{ Id = "usarPoder15Dia", Tipo = "Diaria", Evento = "UsouPoder",
		Titulo = "Use seu poder 15 vezes hoje", Meta = 15, Recompensa = 60 },
	{ Id = "vencer2Dia", Tipo = "Diaria", Evento = "VenceuRodada",
		Titulo = "Venca 2 rodadas hoje", Meta = 2, Recompensa = 120 },
	{ Id = "gerador3Dia", Tipo = "Diaria", Evento = "ConsertouGerador",
		Titulo = "Conserte 3 geradores hoje", Meta = 3, Recompensa = 100 },
}

return Missoes
