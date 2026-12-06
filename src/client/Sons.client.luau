-- ==========================================
-- PEGA-PEGA EXTREMO - SONS E MUSICA (cliente)
-- VERSAO 1.0.8
-- StarterPlayerScripts (src/client/Sons.client.luau)
-- ==========================================
-- Este arquivo e o SISTEMA DE AUDIO do jogo inteiro:
-- * MUSICA do lobby (Natal de terror) e MUSICA/TENSAO
--   da partida: troca sozinha conforme o atributo
--   EmPartida do jogador muda.
-- * EFEITOS de tudo: clique de botao, abrir loja,
--   compra aprovada/negada, roleta girando/parando,
--   faca cravando, abertura da partida, golpe da
--   foice, atordoamento, queda, resgate, cura, dash,
--   fumaca, gerador consertado, armario, especial,
--   vitoria e derrota.
--
-- DE ONDE VEM CADA SOM:
-- * O SERVIDOR avisa pelo RemoteEvent "SomEvento"
--   ("toca o som X") nos momentos do jogo (golpe,
--   queda, resgate, compra, fim da rodada...). Ele
--   pode mandar para UM jogador ou para TODOS.
-- * A ROLETA e a ABERTURA ja tem eventos proprios
--   (RoletaEvento/AberturaEvento): este cliente ouve
--   os dois e toca os sons da roleta/abertura na hora
--   certa, sem o servidor precisar de evento novo.
-- * Os CLIQUES da interface sao locais: os outros
--   clientes (Lobby) disparam o BindableEvent
--   "SomLocalEvento" com o nome do som.
-- * Os loops de TENSAO (coracao/fundo) NAO passam por
--   aqui: quem controla e o Poderes.client, porque o
--   volume deles muda com a distancia do assassino.
--   A tabela de IDs e a MESMA (Shared > Sons).
--
-- IDS: ficam na tabela CONFIG_SONS em
-- ReplicatedStorage > Shared > Sons. Na 1.0.8 as duas
-- MUSICAS foram ligadas (APM do Roblox); os EFEITOS
-- continuam vazios de proposito (ver o comentario
-- la): sem ID, nenhum som daquele efeito e criado e
-- o jogo roda sem erros.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer

-- Tabela unica de IDs (Shared > Sons). Se o modulo
-- nao carregar por algum motivo, o jogo segue sem som.
local CONFIG_SONS = {}
do
	local ok, modulo = pcall(function()
		return require(ReplicatedStorage:WaitForChild("Shared")
			:WaitForChild("Sons"))
	end)
	if ok and type(modulo) == "table"
		and type(modulo.CONFIG_SONS) == "table" then
		CONFIG_SONS = modulo.CONFIG_SONS
	end
end

-- Volume de cada som (0 a 1). Efeitos contidos de
-- proposito: publico infantil, nada de susto alto nem
-- som estridente. MUSICA e a excecao da 1.0.8 (item
-- 4): o Junior pediu a do lobby PRESENTE e alta
-- ("barulhenta, terror") -- 0.8 no lobby e 0.5 na
-- partida (tensao nao precisa gritar o tempo todo).
local VOLUMES = {
	MusicaLobby = 0.8,
	MusicaPartida = 0.5,
	Clique = 0.35,
	AbrirLoja = 0.4,
	CompraOk = 0.5,
	CompraNao = 0.45,
	RoletaGirando = 0.5,
	RoletaParou = 0.5,
	FacaCrava = 0.55,
	Abertura = 0.55,
	GolpeFoice = 0.5,
	Atordoamento = 0.5,
	Queda = 0.55,
	Resgate = 0.5,
	Cura = 0.5,
	Dash = 0.45,
	Fumaca = 0.45,
	Gerador = 0.5,
	Armario = 0.5,
	Especial = 0.45,
	Vitoria = 0.55,
	Derrota = 0.5,
}

-- Aceita o numero puro ("123456789") ou o endereco
-- inteiro ("rbxassetid://123456789"), igual ao resto
-- do projeto. ID vazio/invalido devolve nil: sem som.
local function assetId(valor)
	if type(valor) ~= "string" or valor == "" then
		return nil
	end
	if valor:sub(1, 13) == "rbxassetid://" then
		return valor
	end
	if tonumber(valor) then
		return "rbxassetid://" .. valor
	end
	return nil
end

-- Pasta dos sons deste cliente (dentro do SoundService,
-- que e local para sons 2D da interface/partida).
local pasta = Instance.new("Folder")
pasta.Name = "PegaPegaSons"
pasta.Parent = SoundService

local sonsCriados = {} -- [nome] = Sound (efeitos curtos reutilizaveis)

local function pegarSom(nome)
	if sonsCriados[nome] then return sonsCriados[nome] end
	local id = assetId(CONFIG_SONS[nome])
	if not id then return nil end
	local som = Instance.new("Sound")
	som.Name = "Som" .. nome
	som.SoundId = id
	som.Volume = VOLUMES[nome] or 0.5
	som.Parent = pasta
	sonsCriados[nome] = som
	return som
end

-- Toca um efeito curto do comeco (se tiver ID).
local function tocar(nome)
	local som = pegarSom(nome)
	if not som then return end
	som.TimePosition = 0
	som:Play()
end

-- ==========================================
-- MUSICA: lobby x partida
-- Dois sons em loop; so um toca por vez. A troca
-- observa o atributo EmPartida (o servidor liga ao
-- entrar na rodada e desliga no reset/lobby).
-- ==========================================
local musicaLobby = nil
local musicaPartida = nil
do
	local idLobby = assetId(CONFIG_SONS.MusicaLobby)
	if idLobby then
		musicaLobby = Instance.new("Sound")
		musicaLobby.Name = "MusicaLobby"
		musicaLobby.SoundId = idLobby
		musicaLobby.Volume = VOLUMES.MusicaLobby
		musicaLobby.Looped = true
		musicaLobby.Parent = pasta
	end
	local idPartida = assetId(CONFIG_SONS.MusicaPartida)
	if idPartida then
		musicaPartida = Instance.new("Sound")
		musicaPartida.Name = "MusicaPartida"
		musicaPartida.SoundId = idPartida
		musicaPartida.Volume = VOLUMES.MusicaPartida
		musicaPartida.Looped = true
		musicaPartida.Parent = pasta
	end
end

local function atualizarMusica()
	local emPartida = player:GetAttribute("EmPartida") == true
	if musicaLobby then
		if emPartida then
			if musicaLobby.IsPlaying then musicaLobby:Stop() end
		else
			if not musicaLobby.IsPlaying then musicaLobby:Play() end
		end
	end
	if musicaPartida then
		if emPartida then
			if not musicaPartida.IsPlaying then musicaPartida:Play() end
		else
			if musicaPartida.IsPlaying then musicaPartida:Stop() end
		end
	end
end

player:GetAttributeChangedSignal("EmPartida"):Connect(atualizarMusica)
atualizarMusica()

-- ==========================================
-- SONS QUE O SERVIDOR MANDA TOCAR (SomEvento)
-- O servidor manda so o NOME do som; quem decide o ID
-- e o volume e esta tabela/cliente. Nome desconhecido
-- ou sem ID configurado: nada acontece (sem erro).
-- ==========================================
local somEvent = ReplicatedStorage:WaitForChild("SomEvento")
somEvent.OnClientEvent:Connect(function(nome)
	if type(nome) ~= "string" then return end
	tocar(nome)
end)

-- ==========================================
-- ROLETA E ABERTURA (eventos que ja existiam)
-- A roleta: o servidor manda nomes + indice + tempo
-- de giro. O som do giro comeca junto com a roda; o
-- "parou" e a faca cravando tocam quando o giro
-- acaba (tempo que o proprio servidor mandou).
-- ==========================================
local rouletteEvent = ReplicatedStorage:WaitForChild("RoletaEvento")
rouletteEvent.OnClientEvent:Connect(function(_nomes, _indice, tempoGiro)
	tocar("RoletaGirando")
	local giro = tonumber(tempoGiro) or 5
	task.delay(giro, function()
		tocar("RoletaParou")
		tocar("FacaCrava")
	end)
end)

local aberturaEvent = ReplicatedStorage:WaitForChild("AberturaEvento")
aberturaEvent.OnClientEvent:Connect(function()
	tocar("Abertura")
end)

-- ==========================================
-- SONS LOCAIS DA INTERFACE (BindableEvent)
-- Os outros clientes disparam "SomLocalEvento" com o
-- nome do som (ex.: "Clique", "AbrirLoja"). O evento
-- e criado AQUI, no cliente: instancias criadas por
-- script local sao visiveis para os outros scripts
-- locais do mesmo jogador.
-- ==========================================
local somLocal = ReplicatedStorage:FindFirstChild("SomLocalEvento")
if not somLocal then
	somLocal = Instance.new("BindableEvent")
	somLocal.Name = "SomLocalEvento"
	somLocal.Parent = ReplicatedStorage
end
somLocal.Event:Connect(function(nome)
	if type(nome) ~= "string" then return end
	tocar(nome)
end)
