-- ==========================================
-- PEGA-PEGA EXTREMO - LOBBY (cliente)
-- VERSAO 1.2.1
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Este arquivo cuida destas coisas do lobby/partida:
-- * Botao ASSISTIR: quem esta no lobby assiste a partida
--   em andamento, trocando a camera entre os jogadores
--   vivos da arena. A camera e so deste cliente: o
--   espectador nao usa poder nem atrapalha ninguem.
-- * Botao LOJA (0.9.2, era o "Classes"): painel com
--   abas ASSASSINOS, SOBREVIVENTES, ITENS e PRODUTOS,
--   categorias GRATIS / MOEDINHAS / ROBUX, com preco,
--   cadeado e compra. Quem decide compra e desbloqueio
--   e o SERVIDOR; aqui a gente so mostra e manda o pedido.
-- * Botao INVENTARIO (0.9.2): painel SO com o que o
--   jogador JA TEM (colecao): sobreviventes, assassinos
--   e mochilas desbloqueados + os raios de velocidade
--   (0.9.8: eram a "trilha de velocidade" azul),
--   cada um com EQUIPAR quando da. Sem preco, sem
--   cadeado: e a colecao dele, nao a loja.
--   Na aba ITENS ficam as MOCHILAS: Camera (gratis, do
--   evento de Natal), Retrovisor (moedinhas) e a Mirror
--   Backpack de espelho (lendaria premium, branca/preta).
--   TEMPORADAS (0.9.2): na Temporada 1 (Natal) so a
--   Camera esta ativa; a Retrovisor aparece como
--   "TEMPORADA QUE VEM", com cadeado, sem compra e
--   sem equipar para jogador comum (testador usa
--   normal; o servidor decide pelo atributo Testador).
--   1.2.1: a Mirror SAIU da temporada futura -- o passe
--   lendario dela foi criado e ela VENDE por Robux
--   (botao COMPRAR no card; o servidor abre o prompt
--   oficial e concede pela posse do passe).
-- * Painel do LOGIN DIARIO DE NATAL: mostra os dias de
--   login do evento, a recompensa de hoje e os DOIS
--   progressos da Mochila Camera gratis (0.9.2):
--   12 dias de login E 3 partidas no evento.
-- * Botao ESPELHO: quem esta com QUALQUER mochila
--   equipada vira a camera para tras durante a partida
--   (visao traseira). NAO e reflexo de verdade no
--   espelho: reflexo em tempo real pesa demais no Roblox.
-- * CONTADOR DE MOEDAS (0.9.2): pilula dourada SEMPRE
--   visivel, atualizando ao vivo. Na 0.9.6 ela saiu do
--   canto superior direito (onde o placar de pessoas
--   do Roblox abre por cima) para a lateral direita,
--   acima dos botoes de poder/espelho.
--
-- Direcao de arte: TERROR de verdade. Interface limpa,
-- escura, vermelho contido, letra forte e legivel.
-- Botoes do lobby SO aparecem no lobby.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

-- 1.2.0 (item 4): ARTE OFICIAL dos cartoes da loja --
-- a tabela compartilhada (src/shared/ArteOficial) liga
-- cada personagem/mochila ao ID da imagem oficial dele
-- (o poster), quando o dono subir as imagens no painel
-- do Roblox e preencher os numeros la. Enquanto estiver
-- vazio, criarPrevia usa a previa 3D de sempre.
local ARTE_OFICIAL = require(ReplicatedStorage:WaitForChild("Shared")
	:WaitForChild("ArteOficial"))
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "LobbyHUD"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local PANEL_COLOR = Color3.fromRGB(14, 13, 18)
local BONE = Color3.fromRGB(238, 232, 222)
local RED = Color3.fromRGB(150, 44, 52)
local GOLD = Color3.fromRGB(214, 178, 92)
local BLUE = Color3.fromRGB(70, 170, 255)

-- 1.0.4 (item 6 + diretriz TELA LIMPA): com a LOJA ou o
-- INVENTARIO abertos, a HUD de fundo some (missoes,
-- roleta, pilula de status) -- nenhum painel desenhado
-- por cima do outro, como a familia viu nos prints.
local function setFundoHUD(visivel)
	local playerGui = player:FindFirstChild("PlayerGui")
	if not playerGui then return end
	for _, nome in ipairs({ "MissoesHUD", "RoletaPremiosGui",
		"PegaPegaHUD" }) do
		local outro = playerGui:FindFirstChild(nome)
		if outro and outro:IsA("ScreenGui") then
			outro.Enabled = visivel
		end
	end
end

local function rounded(object, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = object
end

local function stroke(object, color, thickness)
	local s = Instance.new("UIStroke")
	s.Color = color
	s.Thickness = thickness or 2
	s.Parent = object
	return s
end

local function inLobby()
	local role = player:GetAttribute("Papel")
	return role == "NENHUM" or role == nil
end

local function myCoins()
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	return coins and coins.Value or 0
end

-- Formata as moedas no padrao BR: 1250 vira "1.250".
local function formatCoins(value)
	local text = tostring(math.max(0, math.floor(value)))
	local formatted = text:reverse():gsub("(%d%d%d)", "%1."):reverse()
	if formatted:sub(1, 1) == "." then
		formatted = formatted:sub(2)
	end
	return formatted
end

-- Sons de interface (1.0): quem toca e o cliente Sons,
-- pelo evento local compartilhado ("Clique",
-- "AbrirLoja"...). Sem ID configurado, fica mudo.
local function somLocal(nome)
	local evento = ReplicatedStorage:FindFirstChild("SomLocalEvento")
	if evento then evento:Fire(nome) end
end

-- ==========================================
-- CLIQUE UNIFICADO DOS BOTOES (1.0.9, item 7)
-- Um toque no celular dispara DOIS sinais do mesmo
-- botao (MouseButton1Click E Activated). Ligar a
-- mesma acao nos dois SEM trava executa a acao DUAS
-- vezes -- foi o bug do AFK na 1.0.8: o toque ligava
-- e desligava no mesmo aperto e o botao parecia
-- MORTO para a familia. E usar SO o MouseButton1Click
-- e o caminho mais fraco em tela de toque (a queixa
-- original da 1.0.8). A partir da 1.0.9, TODOS os
-- botoes deste arquivo passam por aqui: os dois
-- sinais ligados, com trava de 0,35s por botao --
-- um toque = uma acao, no PC e no celular.
-- ==========================================
local function aoClicar(botao, funcao)
	local ultimo = 0
	local function protegido()
		local agora = os.clock()
		if agora - ultimo < 0.35 then return end
		ultimo = agora
		funcao()
	end
	botao.MouseButton1Click:Connect(protegido)
	botao.Activated:Connect(protegido)
end

-- ==========================================
-- CONTADOR DE MOEDAS (0.9.2, pedido do filho)
-- Pilula dourada SEMPRE visivel e legivel: no lobby e
-- na partida. Atualiza ao vivo a cada moeda ganha
-- (missao, gerador, login, resgate...), porque le o
-- leaderstats direto.
-- POSICAO NOVA (0.9.6, correcao do teste): ela ficava
-- no canto superior direito, que e o lugar onde o
-- PROPRIO ROBLOX abre o placar de pessoas (leaderboard
-- nativo, com a coluna de moedas). Com o placar aberto,
-- os dois se sobrepunham e os textos se misturavam
-- ("MOEDAS" em cima de "Pessoas"). O placar do Roblox
-- nao da para mover (e da interface dele e abre para
-- baixo, com a altura que a lista tiver), entao quem
-- saiu do caminho foi a pilula: agora ela fica na
-- lateral direita, ACIMA do botao ESPELHO e dos botoes
-- de poder, um canto onde nada mais abre por cima --
-- da para ler a pilula e o placar AO MESMO TEMPO, no
-- PC e no celular.
-- ==========================================
local coinPill = Instance.new("Frame")
coinPill.Name = "ContadorMoedas"
coinPill.Size = UDim2.new(0, 182, 0, 38)
coinPill.AnchorPoint = Vector2.new(1, 1)
-- 1.0.5 (item 11): a pilula e o MEIO da COLUNA DA
-- DIREITA (CAMERA no topo -296..-256, MOEDAS aqui
-- -248..-210, MISSOES -204..-164 logo abaixo, so no
-- lobby). Margem direita unificada em -16 nos tres.
coinPill.Position = UDim2.new(1, -16, 1, -248)
coinPill.BackgroundColor3 = PANEL_COLOR
coinPill.BackgroundTransparency = 0.08
coinPill.BorderSizePixel = 0
coinPill.Parent = gui
rounded(coinPill, 9)
stroke(coinPill, GOLD, 2)

-- 1.0.4 (PRIMEIRO TESTE REAL no celular): o emoji da
-- moeda NAO existe na fonte do aparelho da familia --
-- a pilula mostrava um RETANGULO (glifo ausente) antes
-- do texto. O icone agora e DESENHADO: um circulo
-- dourado de UI com borda mais escura, do lado do
-- texto "MOEDAS". Nada de emoji em icone importante.
local coinIcon = Instance.new("Frame")
coinIcon.Name = "IconeMoeda"
coinIcon.Size = UDim2.new(0, 22, 0, 22)
coinIcon.AnchorPoint = Vector2.new(0, 0.5)
coinIcon.Position = UDim2.new(0, 10, 0.5, 0)
coinIcon.BackgroundColor3 = Color3.fromRGB(255, 205, 84)
coinIcon.BorderSizePixel = 0
coinIcon.Parent = coinPill
rounded(coinIcon, 11)
stroke(coinIcon, Color3.fromRGB(146, 112, 44), 2)
local coinIconInner = Instance.new("Frame")
coinIconInner.Name = "MioloMoeda"
coinIconInner.Size = UDim2.new(0, 10, 0, 10)
coinIconInner.AnchorPoint = Vector2.new(0.5, 0.5)
coinIconInner.Position = UDim2.new(0.5, 0, 0.5, 0)
coinIconInner.BackgroundColor3 = Color3.fromRGB(232, 178, 74)
coinIconInner.BorderSizePixel = 0
coinIconInner.Parent = coinIcon
rounded(coinIconInner, 5)

local coinText = Instance.new("TextLabel")
coinText.Name = "TextoMoedas"
coinText.Size = UDim2.new(1, -44, 1, 0)
coinText.Position = UDim2.new(0, 38, 0, 0)
coinText.BackgroundTransparency = 1
coinText.Text = "MOEDAS 0"
coinText.TextColor3 = GOLD
coinText.Font = Enum.Font.GothamBlack
coinText.TextSize = 16
coinText.TextXAlignment = Enum.TextXAlignment.Left
coinText.Parent = coinPill

local function refreshCoinPill()
	coinText.Text = "MOEDAS " .. formatCoins(myCoins())
end
refreshCoinPill()

-- ==========================================
-- BOTOES DO LOBBY: ASSISTIR, LOJA e INVENTARIO
-- Ficam embaixo, no meio, pequenos e discretos.
-- ==========================================
local function lobbyButton(name, text, xOffset, accent)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 120, 0, 42)
	button.AnchorPoint = Vector2.new(0.5, 1)
	button.Position = UDim2.new(0.5, xOffset, 1, -14)
	button.BackgroundColor3 = PANEL_COLOR
	button.BackgroundTransparency = 0.1
	button.Text = text
	button.TextColor3 = BONE
	button.TextStrokeTransparency = 0.4
	button.Font = Enum.Font.GothamBlack
	button.TextSize = 14
	button.AutoButtonColor = true
	button.Visible = false
	button.Parent = gui
	rounded(button, 9)
	stroke(button, accent)
	return button
end

local watchButton = lobbyButton("BotaoAssistir", "👁 ASSISTIR", -134, RED)
local classesButton = lobbyButton("BotaoLoja", "🛒 LOJA", 0, GOLD)
local inventoryButton = lobbyButton("BotaoInventario", "🎒 INVENTÁRIO", 134, BLUE)
-- BOTAO SAIR DO TESTE (1.0): aparece SO enquanto o
-- jogador esta na AREA DE TESTE, no lugar dos botoes
-- do lobby (quem mostra/esconde e o refreshLobbyButtons).
local exitTestButton = lobbyButton("BotaoSairTeste", "✖ SAIR DO TESTE", 0, RED)
exitTestButton.Size = UDim2.new(0, 200, 0, 42)
aoClicar(exitTestButton, function()
	somLocal("Clique")
	powerEvent:FireServer("Teste:Sair")
end)

-- ==========================================
-- ASSISTIR (espectador)
-- Alvos: jogadores com EmPartida = true e vivos. A lista
-- e refeita toda vez que troca, porque gente cai, e
-- eliminada e a rodada acaba no meio da assistida.
-- ==========================================
local spectating = false
local spectateIndex = 1

local specBar = Instance.new("Frame")
specBar.Name = "BarraEspectador"
specBar.Size = UDim2.new(0, 340, 0, 46)
specBar.AnchorPoint = Vector2.new(0.5, 1)
specBar.Position = UDim2.new(0.5, 0, 1, -14)
specBar.BackgroundColor3 = PANEL_COLOR
specBar.BackgroundTransparency = 0.12
specBar.BorderSizePixel = 0
specBar.Visible = false
specBar.Parent = gui
rounded(specBar, 9)
stroke(specBar, RED)

local function specButton(name, text, x, width)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, width, 0, 34)
	button.Position = UDim2.new(0, x, 0, 6)
	button.BackgroundColor3 = Color3.fromRGB(30, 27, 38)
	button.BackgroundTransparency = 0.1
	button.Text = text
	button.TextColor3 = BONE
	button.Font = Enum.Font.GothamBlack
	button.TextSize = 12
	button.AutoButtonColor = true
	button.Parent = specBar
	rounded(button, 8)
	return button
end

local prevButton = specButton("EspectadorAnterior", "◀", 6, 44)
local nextButton = specButton("EspectadorProximo", "▶", 236, 44)
local exitSpecButton = specButton("EspectadorSair", "SAIR", 286, 48)

local specName = Instance.new("TextLabel")
specName.Name = "EspectadorNome"
specName.Size = UDim2.new(0, 176, 0, 34)
specName.Position = UDim2.new(0, 56, 0, 6)
specName.BackgroundTransparency = 1
specName.Text = "..."
specName.TextColor3 = BONE
specName.Font = Enum.Font.GothamBold
specName.TextSize = 12
specName.TextTruncate = Enum.TextTruncate.AtEnd
specName.Parent = specBar

local function spectateTargets()
	local targets = {}
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= player
			and other:GetAttribute("EmPartida") == true
			and other:GetAttribute("Estado") ~= "ELIMINADO"
			and other.Character then
			table.insert(targets, other)
		end
	end
	return targets
end

local function stopSpectating()
	spectating = false
	specBar.Visible = false
	-- 1.0.3: avisa o script de Poderes que o ASSISTIR
	-- acabou; ele reaplica a ESCOLHA DE CAMERA do
	-- jogador (terceira ou primeira) na hora.
	player:SetAttribute("Assistindo", false)
	local camera = Workspace.CurrentCamera
	local character = player.Character
	local humanoid = character
		and character:FindFirstChildOfClass("Humanoid")
	if camera and humanoid then
		camera.CameraType = Enum.CameraType.Custom
		camera.CameraSubject = humanoid
	end
end

local function applySpectate()
	local targets = spectateTargets()
	if #targets == 0 then
		stopSpectating()
		return false
	end
	if spectateIndex > #targets then spectateIndex = 1 end
	if spectateIndex < 1 then spectateIndex = #targets end
	local target = targets[spectateIndex]
	local humanoid = target.Character
		and target.Character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return false end
	local camera = Workspace.CurrentCamera
	if camera then
		camera.CameraType = Enum.CameraType.Custom
		camera.CameraSubject = humanoid
	end
	local role = target:GetAttribute("Papel")
	specName.Text = target.Name
		.. (if role == "MONSTRO" then " (MONSTRO)" else "")
	return true
end

aoClicar(watchButton, function()
	if not inLobby() then return end
	if #spectateTargets() == 0 then
		-- Sem partida: avisa usando o proprio botao.
		watchButton.Text = "SEM PARTIDA AGORA"
		task.delay(1.6, function()
			watchButton.Text = "👁 ASSISTIR"
		end)
		return
	end
	spectating = true
	spectateIndex = 1
	specBar.Visible = true
	-- 1.0.3: enquanto assiste, o script de Poderes segura
	-- a camera em terceira pessoa (orbita livre em volta
	-- de quem esta sendo assistido), mesmo se a escolha
	-- do jogador for primeira pessoa. Ao sair (SAIR,
	-- fim da rodada ou entrar na partida), o
	-- stopSpectating desliga este atributo e a escolha
	-- volta a valer.
	player:SetAttribute("Assistindo", true)
	applySpectate()
end)

aoClicar(prevButton, function()
	spectateIndex -= 1
	applySpectate()
end)

aoClicar(nextButton, function()
	spectateIndex += 1
	applySpectate()
end)

aoClicar(exitSpecButton, function()
	stopSpectating()
end)

-- Se a rodada acabar (ou eu entrar nela), para de assistir.
task.spawn(function()
	while true do
		if spectating then
			if not inLobby() or #spectateTargets() == 0 then
				stopSpectating()
			else
				applySpectate()
			end
		end
		task.wait(1)
	end
end)

-- ==========================================
-- PAINEL DA LOJA (era "Classes" ate a 0.9.1)
-- Catalogo do lancamento (CATALOGO.md). "Pronto" quer
-- dizer: o visual ja existe no jogo. O que nao esta
-- pronto aparece como EM BREVE e nao cobra nada.
-- ==========================================
local CATALOG = {
	-- ASSASSINOS
	{ Id = "MascaradoDoLago", Aba = "Assassinos", Nome = "Mascarado do Lago",
		Categoria = "GRATIS", Pronto = true, Tipo = "Monstro" },
	{ Id = "EspantalhoDaColheita", Aba = "Assassinos", Nome = "Espantalho da Colheita",
		Categoria = "GRATIS", Detalhe = "completar 5 missoes", Pronto = true, Tipo = "Monstro" },
	{ Id = "VampiraDaLua", Aba = "Assassinos", Nome = "Vampira da Lua",
		Categoria = "MOEDAS", Preco = 2500, Pronto = true, Tipo = "Monstro" },
	{ Id = "PalhacoDaNeblina", Aba = "Assassinos", Nome = "Palhaço da Neblina",
		Categoria = "MOEDAS", Preco = 4000, Pronto = true, Tipo = "Monstro" },
	{ Id = "VerdeNatalino", Aba = "Assassinos", Nome = "Green",
		Categoria = "ROBUX", Preco = 199, Pronto = true, Tipo = "Monstro" },
	{ Id = "OgroSombrio", Aba = "Assassinos", Nome = "Ogro Sombrio",
		Categoria = "ROBUX", Preco = 299, Pronto = true, Tipo = "Monstro" },
	{ Id = "HackerX1", Aba = "Assassinos", Nome = "Hacker X1",
		Categoria = "ROBUX", Preco = 499, Detalhe = "raro - 499 Robux", Pronto = true, Tipo = "Monstro" },
	-- SOBREVIVENTES (0.9.2): TODAS as skins equipam de
	-- verdade agora, cada uma com o seu PODER ESPECIAL
	-- (o "⚡" no detalhe). O visual e simples (cores +
	-- pecas de assinatura; o TEA tem o visual completo
	-- dele) e o poder vem JUNTO com o personagem:
	-- gratis = poder gratis, moedinhas = vem na compra,
	-- premium = vem com o premium. Nada de vender poder
	-- separado. Sobrevivente normal nao tem especial.
	{ Id = "Sobrevivente", Aba = "Sobreviventes", Nome = "Sobrevivente",
		Categoria = "GRATIS", Detalhe = "seu avatar • sem poder especial",
		Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "InclusaoTEA", Aba = "Sobreviventes", Nome = "Inclusão TEA",
		Categoria = "GRATIS", Detalhe = "⚡ Foco Calmo • cordão de girassol + fone abafador",
		Pronto = true, Tipo = "Vitima" },
	{ Id = "Atleta", Aba = "Sobreviventes", Nome = "Atleta XR7",
		Categoria = "GRATIS", Detalhe = "⚡ Disparada • jogar 3 rodadas", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "Militar", Aba = "Sobreviventes", Nome = "Militar Extremo",
		Categoria = "GRATIS", Detalhe = "⚡ Escudo Tático • salvar 1 companheiro", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "SkatistaNeon", Aba = "Sobreviventes", Nome = "Skatista Neon",
		Categoria = "MOEDAS", Preco = 1200, Detalhe = "⚡ Dash de Skate", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "Anjo", Aba = "Sobreviventes", Nome = "Anjo Guerreiro Medieval",
		Categoria = "MOEDAS", Preco = 2000, Detalhe = "⚡ Bênção", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "Pirata", Aba = "Sobreviventes", Nome = "Pirata",
		Categoria = "MOEDAS", Preco = 3000, Detalhe = "⚡ Mapa do Tesouro", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "Astronauta", Aba = "Sobreviventes", Nome = "Astronauta",
		Categoria = "ROBUX", Preco = 99, Detalhe = "⚡ Pulo Lunar", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "NinjaNeon", Aba = "Sobreviventes", Nome = "Ninja Neon",
		Categoria = "ROBUX", Preco = 149, Detalhe = "⚡ Fumaça", Pronto = true, Tipo = "Sobrevivente" },
	{ Id = "GuardiaoBranco", Aba = "Sobreviventes", Nome = "Guardião Branco",
		Categoria = "ROBUX", Preco = 199, Detalhe = "⚡ Investida do Escudo", Pronto = true, Tipo = "Sobrevivente" },
	-- ITENS: as MOCHILAS classificadas (0.8). Uma equipada
	-- por vez; todas dao a visao traseira (botao ESPELHO).
	-- TEMPORADA 1 (0.9.2): so a Camera esta ativa e a
	-- Retrovisor e "TEMPORADA QUE VEM". 1.2.1: a Mirror
	-- vende por Robux (passe lendario unico para as duas
	-- variantes) -- o cadeado de temporada dela acabou.
	{ Id = "MochilaCamera", Aba = "Itens", Nome = "Mochila Câmera",
		Categoria = "GRATIS", Detalhe = "evento: 12 dias de login + 3 partidas", Pronto = true, Tipo = "Mochila" },
	{ Id = "MochilaRetrovisor", Aba = "Itens", Nome = "Mochila Retrovisor (telinha)",
		Categoria = "MOEDAS", Preco = 5000, Detalhe = "temporada que vem", Pronto = true, Tipo = "Mochila" },
	{ Id = "MirrorBranca", Aba = "Itens", Nome = "Mirror Backpack BRANCA",
		Categoria = "ROBUX", Preco = 1499, Detalhe = "lendária", Pronto = true, Tipo = "Mochila" },
	{ Id = "MirrorPreta", Aba = "Itens", Nome = "Mirror Backpack PRETA",
		Categoria = "ROBUX", Preco = 1499, Detalhe = "lendária - variante", Pronto = true, Tipo = "Mochila" },
	-- PRODUTOS (0.9.2): passes e pacotes da loja. Por
	-- enquanto EM BREVE de verdade: os passes/produtos
	-- do Roblox ainda nao foram criados por Junior;
	-- quando forem, os IDs entram aqui e no servidor.
	{ Id = "DobroMoedas", Aba = "Produtos", Nome = "Dobro de Moedas",
		Categoria = "ROBUX", Detalhe = "passe: 2x moedas em tudo", Pronto = false, Tipo = "Produto" },
	{ Id = "ChanceMonstro", Aba = "Produtos", Nome = "Chance Dobrada de Monstro",
		Categoria = "ROBUX", Detalhe = "passe: peso 2 no sorteio do assassino", Pronto = false, Tipo = "Produto" },
	{ Id = "PacoteMoedas", Aba = "Produtos", Nome = "Pacote de Moedas",
		Categoria = "ROBUX", Detalhe = "produto: moedas na hora, toda compra", Pronto = false, Tipo = "Produto" },
	{ Id = "VIP", Aba = "Produtos", Nome = "VIP",
		Categoria = "ROBUX", Detalhe = "passe: nome dourado e respeito no lobby", Pronto = false, Tipo = "Produto" },
}

local classesPanel = Instance.new("Frame")
classesPanel.Name = "PainelClasses"
classesPanel.Size = UDim2.new(0, 470, 0, 400)
classesPanel.AnchorPoint = Vector2.new(0.5, 0.5)
classesPanel.Position = UDim2.new(0.5, 0, 0.5, 0)
classesPanel.BackgroundColor3 = PANEL_COLOR
classesPanel.BackgroundTransparency = 0.06
classesPanel.BorderSizePixel = 0
classesPanel.Visible = false
classesPanel.Parent = gui
rounded(classesPanel, 12)
stroke(classesPanel, RED, 2)
local classesLimit = Instance.new("UISizeConstraint")
classesLimit.MaxSize = Vector2.new(470, 400)
classesLimit.MinSize = Vector2.new(300, 300)
classesLimit.Parent = classesPanel
-- No celular o painel ocupa quase a tela toda.
local classesScale = Instance.new("UIScale")
classesScale.Parent = classesPanel

-- 1.0.4 (item 6): os UIScale existiam desde a 1.0 mas
-- NINGUEM escrevia neles (Scale ficava 1): no celular
-- os paineis de 470px nasciam maiores que a tela e o
-- titulo cortava ("VENTARIO"). Agora uma funcao so
-- encolhe LOJA e INVENTARIO ate caberem com folga.
local paineisAjustaveis = {}
local function registrarAjuste(scaleObj, largura, altura)
	table.insert(paineisAjustaveis,
		{ Scale = scaleObj, L = largura, A = altura })
end
local function ajustarPaineis()
	local camera = Workspace.CurrentCamera
	if not camera then return end
	local vp = camera.ViewportSize
	for _, item in ipairs(paineisAjustaveis) do
		item.Scale.Scale = math.min(1,
			(vp.X - 16) / item.L, (vp.Y - 16) / item.A)
	end
end
local function ligarAjustePaineis()
	local camera = Workspace.CurrentCamera
	if not camera then return end
	ajustarPaineis()
	camera:GetPropertyChangedSignal("ViewportSize")
		:Connect(ajustarPaineis)
end
Workspace:GetPropertyChangedSignal("CurrentCamera")
	:Connect(ligarAjustePaineis)
ligarAjustePaineis()
registrarAjuste(classesScale, 470, 400)

local classesTitle = Instance.new("TextLabel")
classesTitle.Size = UDim2.new(1, -50, 0, 34)
classesTitle.Position = UDim2.new(0, 12, 0, 4)
classesTitle.BackgroundTransparency = 1
classesTitle.Text = "LOJA"
classesTitle.TextColor3 = BONE
classesTitle.Font = Enum.Font.Creepster
classesTitle.TextSize = 24
classesTitle.TextXAlignment = Enum.TextXAlignment.Left
classesTitle.Parent = classesPanel

local closeButton = Instance.new("TextButton")
closeButton.Name = "FecharClasses"
closeButton.Size = UDim2.new(0, 34, 0, 30)
closeButton.AnchorPoint = Vector2.new(1, 0)
closeButton.Position = UDim2.new(1, -8, 0, 6)
closeButton.BackgroundColor3 = Color3.fromRGB(60, 26, 32)
closeButton.Text = "X"
closeButton.TextColor3 = BONE
closeButton.Font = Enum.Font.GothamBlack
closeButton.TextSize = 14
closeButton.AutoButtonColor = true
closeButton.Parent = classesPanel
rounded(closeButton, 8)

local coinsLabel = Instance.new("TextLabel")
coinsLabel.Name = "MinhasMoedas"
coinsLabel.Size = UDim2.new(1, -24, 0, 20)
coinsLabel.Position = UDim2.new(0, 12, 0, 37)
coinsLabel.BackgroundTransparency = 1
coinsLabel.Text = "MOEDAS 0"
coinsLabel.TextColor3 = GOLD
coinsLabel.Font = Enum.Font.GothamBlack
coinsLabel.TextSize = 14
coinsLabel.TextXAlignment = Enum.TextXAlignment.Left
coinsLabel.Parent = classesPanel

local currentTab = "Assassinos"
local tabButtons = {}
local function makeTab(name, text, x)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 104, 0, 30)
	button.Position = UDim2.new(0, x, 0, 60)
	button.BackgroundColor3 = Color3.fromRGB(30, 27, 38)
	button.Text = text
	button.TextColor3 = BONE
	button.Font = Enum.Font.GothamBlack
	button.TextSize = 11
	button.AutoButtonColor = true
	button.Parent = classesPanel
	rounded(button, 8)
	stroke(button, RED, 1.5)
	tabButtons[text] = button
	return button
end
local tabAssassins = makeTab("AbaAssassinos", "ASSASSINOS", 12)
local tabSurvivors = makeTab("AbaSobreviventes", "SOBREVIVENTES", 122)
local tabItems = makeTab("AbaItens", "ITENS", 232)
local tabProducts = makeTab("AbaProdutos", "PRODUTOS", 342)

-- ==========================================
-- SEUS PERSONAGENS (1.0.5, item 12): faixa no topo da
-- LOJA com a PREVIA 3D + o nome da skin de ASSASSINO e
-- da de SOBREVIVENTE equipadas. Pedido da familia: o
-- jogador quer VER quem ele vai virar (do mal ou do
-- bem) com o que ja comprou/desbloqueou, sem precisar
-- entrar na partida para descobrir. A faixa se
-- atualiza a cada abertura/acao da loja
-- (refreshShopSummary, chamada pelo buildList) e o
-- INVENTARIO ganhou as mesmas duas linhas no topo.
-- (Loja no meio da partida NAO: continua so no lobby.)
-- ==========================================
local MONSTER_NAMES = {
	MascaradoDoLago = "Mascarado do Lago",
	EspantalhoDaColheita = "Espantalho da Colheita",
	VampiraDaLua = "Vampira da Lua",
	PalhacoDaNeblina = "Palhaço da Neblina",
	VerdeNatalino = "Green",
	OgroSombrio = "Ogro Sombrio",
	HackerX1 = "Hacker X1",
}
local SURVIVOR_NAMES = {
	NENHUMA = "Seu avatar",
	Sobrevivente = "Sobrevivente",
	InclusaoTEA = "Inclusão TEA",
	Atleta = "Atleta XR7",
	Militar = "Militar Extremo",
	SkatistaNeon = "Skatista Neon",
	Anjo = "Anjo Guerreiro Medieval",
	Pirata = "Pirata",
	Astronauta = "Astronauta",
	NinjaNeon = "Ninja Neon",
	GuardiaoBranco = "Guardião Branco",
}

local summaryStrip = Instance.new("Frame")
summaryStrip.Name = "SeusPersonagens"
summaryStrip.Size = UDim2.new(1, -24, 0, 44)
summaryStrip.Position = UDim2.new(0, 12, 0, 94)
summaryStrip.BackgroundColor3 = Color3.fromRGB(36, 33, 48)
summaryStrip.BackgroundTransparency = 0.05
summaryStrip.BorderSizePixel = 0
summaryStrip.Parent = classesPanel
rounded(summaryStrip, 8)
stroke(summaryStrip, Color3.fromRGB(74, 68, 96), 1)

local summaryMonsterHolder = Instance.new("Frame")
summaryMonsterHolder.Name = "PreviaAssassino"
summaryMonsterHolder.Size = UDim2.new(0, 40, 0, 40)
summaryMonsterHolder.Position = UDim2.new(0, 6, 0, 2)
summaryMonsterHolder.BackgroundTransparency = 1
summaryMonsterHolder.BorderSizePixel = 0
summaryMonsterHolder.Parent = summaryStrip

local summaryMonsterLabel = Instance.new("TextLabel")
summaryMonsterLabel.Size = UDim2.new(0, 165, 0, 40)
summaryMonsterLabel.Position = UDim2.new(0, 50, 0, 2)
summaryMonsterLabel.BackgroundTransparency = 1
summaryMonsterLabel.Text = "DE ASSASSINO:\n..."
summaryMonsterLabel.TextColor3 = BONE
summaryMonsterLabel.Font = Enum.Font.GothamBold
summaryMonsterLabel.TextSize = 12
summaryMonsterLabel.TextXAlignment = Enum.TextXAlignment.Left
summaryMonsterLabel.TextYAlignment = Enum.TextYAlignment.Center
summaryMonsterLabel.TextTruncate = Enum.TextTruncate.AtEnd
summaryMonsterLabel.Parent = summaryStrip

local summaryVictimHolder = Instance.new("Frame")
summaryVictimHolder.Name = "PreviaSobrevivente"
summaryVictimHolder.Size = UDim2.new(0, 40, 0, 40)
summaryVictimHolder.Position = UDim2.new(0, 229, 0, 2)
summaryVictimHolder.BackgroundTransparency = 1
summaryVictimHolder.BorderSizePixel = 0
summaryVictimHolder.Parent = summaryStrip

local summaryVictimLabel = Instance.new("TextLabel")
summaryVictimLabel.Size = UDim2.new(0, 165, 0, 40)
summaryVictimLabel.Position = UDim2.new(0, 273, 0, 2)
summaryVictimLabel.BackgroundTransparency = 1
summaryVictimLabel.Text = "DE SOBREVIVENTE:\n..."
summaryVictimLabel.TextColor3 = BONE
summaryVictimLabel.Font = Enum.Font.GothamBold
summaryVictimLabel.TextSize = 12
summaryVictimLabel.TextXAlignment = Enum.TextXAlignment.Left
summaryVictimLabel.TextYAlignment = Enum.TextYAlignment.Center
summaryVictimLabel.TextTruncate = Enum.TextTruncate.AtEnd
summaryVictimLabel.Parent = summaryStrip

local listFrame = Instance.new("ScrollingFrame")
listFrame.Name = "ListaClasses"
listFrame.Size = UDim2.new(1, -24, 1, -154)
listFrame.Position = UDim2.new(0, 12, 0, 144)
listFrame.BackgroundTransparency = 1
listFrame.BorderSizePixel = 0
listFrame.ScrollBarThickness = 5
listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
listFrame.Parent = classesPanel
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 6)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = listFrame

-- Estado de cada item: texto do botao + se da para clicar.
local function entryState(entry)
	local equippedSkin = player:GetAttribute("SkinMonstro")
	local equippedPack = player:GetAttribute("MochilaEquipada") or "NENHUMA"

	if entry.Tipo == "Base" then
		return "SEU AVATAR", false
	end
	if entry.Tipo == "Produto" then
		-- Produtos da loja (passes/pacotes): ainda nao
		-- vendem; entram quando Junior criar os passes.
		return "🔒 EM BREVE", false
	end
	if entry.Tipo == "Vitima" then
		-- Personagem de sobrevivente GRATIS (Inclusao TEA):
		-- equipa para todo mundo; clicar de novo guarda.
		if player:GetAttribute("SkinVitima") == entry.Id then
			return "✓ EQUIPADO", true
		end
		return "EQUIPAR", true
	end
	if entry.Tipo == "Sobrevivente" then
		-- Skins de sobrevivente (0.9.2): cada uma com o
		-- seu desbloqueio, e o poder especial vem junto.
		local equipped = player:GetAttribute("SkinVitima") or "NENHUMA"
		if entry.Id == "Sobrevivente" then
			-- Voltar ao avatar normal (sem especial).
			if equipped == "NENHUMA" then return "✓ EQUIPADO", false end
			return "EQUIPAR", true
		end
		if equipped == entry.Id then
			return "✓ EQUIPADO", true -- clicar de novo guarda
		end
		if entry.Id == "Atleta" then
			local total = player:GetAttribute("RodadasJogadasTotal") or 0
			if total < 3 then return "🔒 RODADAS " .. total .. "/3", false end
			return "EQUIPAR", true
		end
		if entry.Id == "Militar" then
			local total = player:GetAttribute("ResgatesTotal") or 0
			if total < 1 then return "🔒 SALVE 1 AMIGO", false end
			return "EQUIPAR", true
		end
		if entry.Categoria == "MOEDAS" then
			local unlocked = player:GetAttribute("Skin" .. entry.Id
				.. "Desbloqueada") == true
			if unlocked then return "EQUIPAR", true end
			if myCoins() >= (entry.Preco or 0) then
				return "COMPRAR " .. entry.Preco, true
			end
			return entry.Preco .. " MOEDAS", false
		end
		-- ROBUX (1.2.1): premium VENDE de verdade pelo
		-- passe do Roblox -- sem o desbloqueio, o botao
		-- vira COMPRAR (o servidor abre o prompt oficial);
		-- quem ja tem (passe ou concessao) equipa normal.
		local unlocked = player:GetAttribute("Skin" .. entry.Id
			.. "Desbloqueada") == true
		if unlocked then return "EQUIPAR", true end
		return "COMPRAR " .. (entry.Preco or 0) .. " ROBUX", true
	end
	if not entry.Pronto then
		if entry.Categoria == "ROBUX" then
			return "🔒 PREMIUM", false
		end
		return "EM BREVE", false
	end

	if entry.Tipo == "Monstro" then
		if entry.Categoria == "GRATIS" then
			-- Espantalho: gratis, mas precisa desbloquear
			-- completando 5 missoes no total (servidor confere).
			if entry.Id == "EspantalhoDaColheita"
				and player:GetAttribute("SkinEspantalhoDesbloqueada") ~= true then
				local total = player:GetAttribute("MissoesConcluidasTotal") or 0
				return "🔒 MISSÕES " .. total .. "/5", false
			end
			if equippedSkin == entry.Id then return "✓ EQUIPADO", false end
			return "EQUIPAR", true
		elseif entry.Categoria == "MOEDAS" then
			local unlocked = player:GetAttribute("Skin" .. entry.Id .. "Desbloqueada") == true
				or (entry.Id == "VampiraDaLua"
					and player:GetAttribute("SkinVampiraDesbloqueada") == true)
			if unlocked then
				if equippedSkin == entry.Id then return "✓ EQUIPADO", false end
				return "EQUIPAR", true
			end
			if myCoins() >= (entry.Preco or 0) then
				return "COMPRAR " .. entry.Preco, true
			end
			return entry.Preco .. " MOEDAS", false
		else -- ROBUX (1.2.1): vende pelo passe do Roblox
			local unlocked = player:GetAttribute("Skin" .. entry.Id .. "Desbloqueada") == true
				or (entry.Id == "VerdeNatalino"
					and player:GetAttribute("SkinVerdeDesbloqueada") == true)
			if unlocked then
				if equippedSkin == entry.Id then return "✓ EQUIPADO", false end
				return "EQUIPAR", true
			end
			return "COMPRAR " .. (entry.Preco or 0) .. " ROBUX", true
		end
	elseif entry.Tipo == "Mochila" then
		-- TEMPORADA 1 (0.9.2): a Retrovisor e da TEMPORADA
		-- QUE VEM: cadeado, sem compra e sem equipar para
		-- jogador comum (testador usa como ja estava).
		-- 1.2.1: a Mirror SAIU desse cadeado -- o passe
		-- lendario dela foi criado e ela vende por Robux
		-- para todo mundo (o desbloqueio e o atributo
		-- MirrorDesbloqueada, concedido pela posse do
		-- passe). A Camera segue o fluxo do evento.
		if entry.Id == "MochilaRetrovisor"
			and player:GetAttribute("Testador") ~= true then
			return "🔒 TEMPORADA QUE VEM", false
		end
		-- Cada mochila tem o seu desbloqueio (servidor confere):
		-- Camera = evento (login + partidas); Retrovisor =
		-- moedinhas; Mirror (branca/preta) = passe lendario.
		local unlocked
		if entry.Id == "MochilaCamera" then
			unlocked = player:GetAttribute("MochilaCameraDesbloqueada") == true
		elseif entry.Id == "MochilaRetrovisor" then
			unlocked = player:GetAttribute("MochilaRetrovisorDesbloqueada") == true
		else
			unlocked = player:GetAttribute("MirrorDesbloqueada") == true
		end
		if unlocked then
			if equippedPack == entry.Id then
				return "✓ EQUIPADA", true -- clicar de novo guarda a mochila
			end
			return "EQUIPAR", true
		end
		if entry.Id == "MochilaCamera" then
			local dias = player:GetAttribute("LoginEventoDias") or 0
			local partidas = player:GetAttribute("LoginEventoPartidas") or 0
			return "🔒 EVENTO " .. dias .. "/12 + " .. partidas .. "/3", false
		end
		if entry.Id == "MochilaRetrovisor" then
			if myCoins() >= (entry.Preco or 0) then
				return "COMPRAR " .. entry.Preco, true
			end
			return entry.Preco .. " MOEDAS", false
		end
		-- Mirror (branca/preta): sem o desbloqueio, o
		-- botao COMPRA o passe lendario (1.2.1) -- um
		-- passe so cobre as duas variantes.
		return "COMPRAR " .. (entry.Preco or 1499) .. " ROBUX", true
	end
	return "EM BREVE", false
end

local function entryAction(entry)
	if entry.Tipo == "Monstro" then
		local unlocked = player:GetAttribute("Skin" .. entry.Id .. "Desbloqueada") == true
			or (entry.Id == "VampiraDaLua"
				and player:GetAttribute("SkinVampiraDesbloqueada") == true)
			or (entry.Id == "VerdeNatalino"
				and player:GetAttribute("SkinVerdeDesbloqueada") == true)
		if entry.Categoria == "ROBUX" and not unlocked then
			-- 1.2.1: compra de verdade pelo passe do Roblox
			-- (o servidor valida e abre o prompt oficial).
			powerEvent:FireServer("ComprarPasse:" .. entry.Id)
		elseif entry.Categoria == "MOEDAS" and not unlocked then
			powerEvent:FireServer("Comprar:" .. entry.Id)
		else
			powerEvent:FireServer("Skin:" .. entry.Id)
		end
	elseif entry.Tipo == "Mochila" then
		if (entry.Id == "MirrorBranca" or entry.Id == "MirrorPreta")
			and player:GetAttribute("MirrorDesbloqueada") ~= true then
			-- 1.2.1: a Mirror compra pelo passe lendario
			-- (o Id do comando e "Mirror": um passe so
			-- cobre a branca e a preta).
			powerEvent:FireServer("ComprarPasse:Mirror")
		elseif entry.Id == "MochilaRetrovisor"
			and player:GetAttribute("MochilaRetrovisorDesbloqueada") ~= true then
			powerEvent:FireServer("Comprar:MochilaRetrovisor")
		else
			powerEvent:FireServer("EquiparMochila:" .. entry.Id)
		end
	elseif entry.Tipo == "Vitima" then
		powerEvent:FireServer("Vitima:" .. entry.Id)
	elseif entry.Tipo == "Sobrevivente" then
		local unlocked = player:GetAttribute("Skin" .. entry.Id
			.. "Desbloqueada") == true
		if entry.Categoria == "ROBUX" and not unlocked then
			-- 1.2.1: compra de verdade pelo passe do Roblox.
			powerEvent:FireServer("ComprarPasse:" .. entry.Id)
		elseif entry.Categoria == "MOEDAS" and not unlocked then
			powerEvent:FireServer("Comprar:" .. entry.Id)
		else
			powerEvent:FireServer("Vitima:" .. entry.Id)
		end
	end
end


-- ==========================================
-- CARDS DA LOJA E DO INVENTARIO (1.0)
-- ==========================================
-- A loja antiga era uma LISTA DE TEXTO (nome + preco +
-- botao). A 1.0 troca por CARDS com PREVIA VISUAL: um
-- ViewportFrame com um bonequinho 3D montado das
-- MESMAS cores e pecas de assinatura da skin de
-- verdade (mascara, chapeu, asas, escudo, mochila...),
-- o nome, o preco e o PODER escrito. O inventario usa
-- o MESMO componente de previa, menorzinho.
-- O bonequinho e uma aproximacao em pecas de bloco
-- (igual as skins do jogo): nao e o modelo exato da
-- partida, mas a silhueta e as cores sao as dele.

local PODERES_TEXTO = {
	MascaradoDoLago = "⚡ Visão + Correr (poderes do assassino)",
	EspantalhoDaColheita = "⚡ Visão + Correr • a foice longa da colheita",
	VampiraDaLua = "⚡ Visão + Correr (poderes do assassino)",
	PalhacoDaNeblina = "⚡ Visão + Correr (poderes do assassino)",
	VerdeNatalino = "⚡ Visão + Correr (poderes do assassino)",
	OgroSombrio = "⚡ Visão + Correr • grandão: corpo maior",
	HackerX1 = "⚡ Visão + Correr + ATAQUE GLITCH (tela de erro nas vítimas!)",
	Sobrevivente = "Sem poder especial (vale a rasteira)",
	InclusaoTEA = "⚡ Foco Calmo: apaga a tensão por uns segundos",
	Atleta = "⚡ Disparada com drible: a bola quica e ele sai em corrida turbo",
	Militar = "⚡ Escudo Tático: bloqueia 1 golpe",
	SkatistaNeon = "⚡ Dash de Skate: arrancada rápida",
	Anjo = "⚡ Bênção: cura amigos e levanta caído de longe",
	Pirata = "⚡ Mapa do Tesouro: +10 moedas e vê os geradores",
	Astronauta = "⚡ Pulo Lunar: pulo altíssimo",
	NinjaNeon = "⚡ Fumaça: some da vista do assassino por 3s",
	GuardiaoBranco = "⚡ Investida do Escudo: empurra e atordoa",
	MochilaCamera = "🪞 Visão traseira (botão ESPELHO na partida)",
	MochilaRetrovisor = "🪞 Visão traseira numa telinha (botão ESPELHO)",
	MirrorBranca = "🪞 Visão traseira no espelho gigante (botão ESPELHO)",
	MirrorPreta = "🪞 Visão traseira no espelho gigante (botão ESPELHO)",
}

-- Cores do bonequinho da previa: { camisa, calca, pele }.
local PREVIA_CORES = {
	MascaradoDoLago = { Color3.fromRGB(56, 62, 72), Color3.fromRGB(38, 40, 48), Color3.fromRGB(232, 228, 220) },
	EspantalhoDaColheita = { Color3.fromRGB(122, 94, 58), Color3.fromRGB(84, 66, 44), Color3.fromRGB(216, 178, 120) },
	VampiraDaLua = { Color3.fromRGB(52, 40, 66), Color3.fromRGB(30, 26, 40), Color3.fromRGB(238, 230, 238) },
	PalhacoDaNeblina = { Color3.fromRGB(88, 76, 104), Color3.fromRGB(58, 50, 74), Color3.fromRGB(226, 220, 238) },
	-- 1.1.0: a "pele" do Green virou VERDE de criatura
	-- (antes era pele humana e ele lia como um duende
	-- comum; no poster ele e o monstro verde de Natal).
	VerdeNatalino = { Color3.fromRGB(38, 116, 58), Color3.fromRGB(30, 84, 44), Color3.fromRGB(110, 190, 105) },
	OgroSombrio = { Color3.fromRGB(56, 64, 54), Color3.fromRGB(40, 44, 40), Color3.fromRGB(120, 128, 112) },
	HackerX1 = { Color3.fromRGB(52, 220, 110), Color3.fromRGB(14, 16, 14), Color3.fromRGB(20, 22, 20) },
	Sobrevivente = { Color3.fromRGB(90, 100, 120), Color3.fromRGB(52, 56, 68), Color3.fromRGB(240, 205, 160) },
	InclusaoTEA = { Color3.fromRGB(120, 180, 230), Color3.fromRGB(70, 90, 120), Color3.fromRGB(240, 205, 160) },
	Atleta = { Color3.fromRGB(215, 40, 45), Color3.fromRGB(245, 245, 245), Color3.fromRGB(240, 205, 160) },
	Militar = { Color3.fromRGB(80, 88, 58), Color3.fromRGB(62, 68, 46), Color3.fromRGB(240, 205, 160) },
	SkatistaNeon = { Color3.fromRGB(28, 26, 38), Color3.fromRGB(40, 38, 54), Color3.fromRGB(240, 205, 160) },
	Anjo = { Color3.fromRGB(238, 236, 240), Color3.fromRGB(200, 198, 208), Color3.fromRGB(240, 205, 160) },
	Pirata = { Color3.fromRGB(104, 62, 40), Color3.fromRGB(52, 40, 32), Color3.fromRGB(240, 205, 160) },
	Astronauta = { Color3.fromRGB(238, 240, 244), Color3.fromRGB(220, 224, 230), Color3.fromRGB(240, 205, 160) },
	NinjaNeon = { Color3.fromRGB(18, 18, 24), Color3.fromRGB(24, 24, 32), Color3.fromRGB(240, 205, 160) },
	GuardiaoBranco = { Color3.fromRGB(238, 238, 236), Color3.fromRGB(206, 206, 202), Color3.fromRGB(240, 205, 160) },
	MochilaCamera = { Color3.fromRGB(90, 100, 120), Color3.fromRGB(52, 56, 68), Color3.fromRGB(240, 205, 160) },
	MochilaRetrovisor = { Color3.fromRGB(90, 100, 120), Color3.fromRGB(52, 56, 68), Color3.fromRGB(240, 205, 160) },
	MirrorBranca = { Color3.fromRGB(90, 100, 120), Color3.fromRGB(52, 56, 68), Color3.fromRGB(240, 205, 160) },
	MirrorPreta = { Color3.fromRGB(90, 100, 120), Color3.fromRGB(52, 56, 68), Color3.fromRGB(240, 205, 160) },
}

-- Monta o bonequinho da previa dentro de um
-- ViewportFrame. deCostas = true mostra as costas
-- (e onde as MOCHILAS aparecem).
local function montarBoneco(viewport, id, deCostas)
	-- 1.0.4 (item 19): a previa parecia um boneco cinza
	-- de teste nos prints -- luz FRACA e ambiente escuro
	-- apagavam as cores das pecas. Ambiente bem mais
	-- claro e luz quente vindo de frente/cima.
	-- 1.0.8 (item 8): luz um tico mais clara ainda e as
	-- pecinhas ganharam MATERIAL (vidro no espelho,
	-- neon nas telinhas/luzes, metal nas pecas duras):
	-- era tudo plastico fosco, por isso a familia achou
	-- "tudo quadradao, sem imagem de nada".
	-- 1.1.0: passada de BELEZA da vitrine -- ambiente no
	-- maximo da clareza util e boneco reconstruido com
	-- proporcoes por personagem, rosto (olhos/boca),
	-- sapatos, maos, sombra no chao e as pecas de
	-- assinatura completas (foice montada pedaco a
	-- pedaco, martelo, bengala, clava, espadas...).
	viewport.Ambient = Color3.fromRGB(240, 240, 248)
	viewport.LightColor = Color3.fromRGB(255, 248, 235)
	viewport.LightDirection = Vector3.new(-0.5, -0.9, -0.85)
	local world = Instance.new("WorldModel")
	world.Parent = viewport
	local cores = PREVIA_CORES[id]
		or { Color3.fromRGB(90, 100, 120), Color3.fromRGB(52, 56, 68),
			Color3.fromRGB(240, 205, 160) }
	local camisa, calca, pele = cores[1], cores[2], cores[3]
	local escala = if id == "OgroSombrio" then 1.22 else 1
	local function pecinha(nome, size, pos, cor, forma, rotacao, material)
		local part = Instance.new("Part")
		part.Name = nome
		part.Size = size * escala
		part.Color = cor
		part.Anchored = true
		if material then part.Material = material end
		if forma then part.Shape = forma end
		-- Cilindros nascem com o comprimento no eixo X:
		-- quem precisa de disco deitado ou olhando para
		-- a frente passa a rotacao certa aqui.
		if rotacao then
			part.CFrame = CFrame.new(pos * escala) * rotacao
		else
			part.Position = pos * escala
		end
		part.Parent = world
		return part
	end
	local GIRO_DEITADO = CFrame.Angles(0, 0, math.rad(90))
	local GIRO_FRENTE = CFrame.Angles(0, math.rad(90), 0)
	-- 1.1.0: PROPORCOES por personagem. Antes todo mundo
	-- saia do mesmo molde (tronco 2 de largura, cabeca
	-- 1,25): o Ogro so crescia na escala geral e o
	-- Espantalho tinha a mesma largura do Militar. Agora
	-- o molde muda: Ogro largo e de cabeca maior,
	-- Espantalho estreito, Vampira esguia, Palhaco
	-- levemente largo. Os ramos de assinatura usam as
	-- variaveis daqui (bracoX, faceZ, cabTam, largTorso)
	-- em vez de numeros soltos, para a arma cair sempre
	-- na mao e o detalhe do rosto sempre na cara.
	local largTorso = 2
	local grosMembro = 0.55
	if id == "OgroSombrio" then
		largTorso = 2.5
		grosMembro = 0.72
	elseif id == "EspantalhoDaColheita" then
		largTorso = 1.8
	elseif id == "VampiraDaLua" then
		largTorso = 1.85
	elseif id == "PalhacoDaNeblina" then
		largTorso = 2.15
	end
	local bracoX = largTorso / 2 + grosMembro / 2 + 0.04
	local cabTam = if id == "OgroSombrio" then 1.45 else 1.25
	local faceZ = cabTam / 2 + 0.03
	local corSapato = Color3.fromRGB(30, 30, 36)
	-- Sombra macia no chao do cartao: sem ela o boneco
	-- "flutuava" no fundo liso do ViewportFrame.
	local sombra = pecinha("Sombra", Vector3.new(0.08, 3.6, 3.6),
		Vector3.new(0, -3.3, 0), Color3.fromRGB(18, 16, 26),
		Enum.PartType.Cylinder, GIRO_DEITADO)
	sombra.Transparency = 0.4
	-- Corpo base: pernas, sapatos, tronco, bracos,
	-- maos e cabeca (1.1.0: ganhou sapato e mao -- o
	-- boneco antigo terminava em "toco" nos pes e nas
	-- pontas dos bracos, metade do ar de quadradao).
	pecinha("PernaE", Vector3.new(grosMembro + 0.03, 2, grosMembro + 0.03),
		Vector3.new(-0.31, -2, 0), calca)
	pecinha("PernaD", Vector3.new(grosMembro + 0.03, 2, grosMembro + 0.03),
		Vector3.new(0.31, -2, 0), calca)
	pecinha("SapatoE", Vector3.new(0.74, 0.34, 1.05),
		Vector3.new(-0.31, -3.06, 0.1), corSapato)
	pecinha("SapatoD", Vector3.new(0.74, 0.34, 1.05),
		Vector3.new(0.31, -3.06, 0.1), corSapato)
	local torso = pecinha("Torso", Vector3.new(largTorso, 2, 1),
		Vector3.new(0, 0, 0), camisa)
	pecinha("BracoE", Vector3.new(grosMembro, 2, grosMembro),
		Vector3.new(-bracoX, 0, 0), camisa)
	pecinha("BracoD", Vector3.new(grosMembro, 2, grosMembro),
		Vector3.new(bracoX, 0, 0), camisa)
	pecinha("MaoE", Vector3.new(0.5, 0.5, 0.5),
		Vector3.new(-bracoX, -1.22, 0), pele)
	pecinha("MaoD", Vector3.new(0.5, 0.5, 0.5),
		Vector3.new(bracoX, -1.22, 0), pele)
	pecinha("Cabeca", Vector3.new(cabTam, cabTam, cabTam),
		Vector3.new(0, 1.65, 0), pele)
	-- Rosto dos SOBREVIVENTES (e do boneco das
	-- mochilas): olhinhos e boca simples. Os MONSTROS
	-- nao usam este rosto -- cada um ganha o dele no
	-- ramo proprio (olho brilhando, presas, costura,
	-- mascara...), que e o que vende o terror.
	local MONSTRO_PREVIA = {
		MascaradoDoLago = true, EspantalhoDaColheita = true,
		VampiraDaLua = true, PalhacoDaNeblina = true,
		VerdeNatalino = true, OgroSombrio = true,
		HackerX1 = true,
	}
	if not MONSTRO_PREVIA[id] then
		pecinha("OlhoE", Vector3.new(0.15, 0.22, 0.06),
			Vector3.new(-0.27, 1.78, faceZ), Color3.fromRGB(32, 28, 32))
		pecinha("OlhoD", Vector3.new(0.15, 0.22, 0.06),
			Vector3.new(0.27, 1.78, faceZ), Color3.fromRGB(32, 28, 32))
		pecinha("Boca", Vector3.new(0.36, 0.07, 0.05),
			Vector3.new(0, 1.4, faceZ), Color3.fromRGB(120, 84, 76))
	end
	-- FOICE montada de verdade (1.1.0): cabo de madeira
	-- na mao direita e a lamina em ARCO de 5 pedacos de
	-- metal, curvando para a frente -- a foice antiga do
	-- Mascarado nem existia na previa e a do Espantalho
	-- era um ramo solto. tam = tamanho (Espantalho 1,3).
	local function foicePrevia(tam, corCabo, corLam)
		local hx = bracoX + 0.34
		pecinha("FoiceCabo", Vector3.new(3.7 * tam, 0.3, 0.3),
			Vector3.new(hx, -0.05, 0.18), corCabo,
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Wood)
		local topoY = -0.05 + 1.85 * tam
		local r = 1.05 * tam
		for k = 0, 4 do
			local theta = math.rad(90 - k * 17)
			pecinha("FoiceLam", Vector3.new(0.07, 0.2, 0.62 * tam),
				Vector3.new(hx, topoY - r + math.sin(theta) * r,
					0.18 + math.cos(theta) * r),
				corLam, nil, CFrame.Angles(-(theta + math.rad(90)), 0, 0),
				Enum.Material.Metal)
		end
		pecinha("FoiceColar", Vector3.new(0.36, 0.22, 0.36),
			Vector3.new(hx, topoY - 0.12, 0.18), corLam,
			nil, nil, Enum.Material.Metal)
	end
	-- ESPADA de cavaleiro na mao direita, ponta para
	-- baixo (Anjo e Guardiao dividem o ajudante).
	local function espadaPrevia(corLam, corGuarda)
		local hx = bracoX + 0.3
		pecinha("EspadaPunho", Vector3.new(0.11, 0.42, 0.11),
			Vector3.new(hx, -1.32, 0.1), Color3.fromRGB(40, 32, 26))
		pecinha("EspadaGuarda", Vector3.new(0.36, 0.1, 0.32),
			Vector3.new(hx, -1.58, 0.1), corGuarda,
			nil, nil, Enum.Material.Metal)
		pecinha("EspadaLam", Vector3.new(0.09, 1.55, 0.24),
			Vector3.new(hx, -2.4, 0.1), corLam,
			nil, nil, Enum.Material.Metal)
	end
	-- Pecas de assinatura da previa (as mesmas da skin).
	if id == "MascaradoDoLago" then
		-- 1.1.0: capuz atras da mascara, olhos furados na
		-- propria mascara, cinto e a FOICE COMPLETA na mao
		-- (a previa antiga era so uma plaquinha branca).
		pecinha("CapuzTopo", Vector3.new(1.52, 0.72, 1.52),
			Vector3.new(0, 2.14, -0.08), Color3.fromRGB(40, 44, 52))
		pecinha("CapuzCostas", Vector3.new(1.42, 1.25, 0.25),
			Vector3.new(0, 1.48, -0.72), Color3.fromRGB(40, 44, 52))
		pecinha("Mascara", Vector3.new(0.95, 1.05, 0.12),
			Vector3.new(0, 1.68, faceZ + 0.03), Color3.fromRGB(238, 234, 226))
		pecinha("MascaraOlhoE", Vector3.new(0.16, 0.2, 0.05),
			Vector3.new(-0.24, 1.8, faceZ + 0.11), Color3.fromRGB(18, 16, 20))
		pecinha("MascaraOlhoD", Vector3.new(0.16, 0.2, 0.05),
			Vector3.new(0.24, 1.8, faceZ + 0.11), Color3.fromRGB(18, 16, 20))
		pecinha("MascaraBoca", Vector3.new(0.4, 0.06, 0.05),
			Vector3.new(0, 1.44, faceZ + 0.11), Color3.fromRGB(18, 16, 20))
		pecinha("MascaraTiraE", Vector3.new(0.06, 0.14, 0.8),
			Vector3.new(-0.66, 1.8, 0), Color3.fromRGB(60, 50, 44))
		pecinha("MascaraTiraD", Vector3.new(0.06, 0.14, 0.8),
			Vector3.new(0.66, 1.8, 0), Color3.fromRGB(60, 50, 44))
		pecinha("Cinto", Vector3.new(largTorso + 0.06, 0.28, 1.06),
			Vector3.new(0, -0.85, 0), Color3.fromRGB(30, 30, 36))
		foicePrevia(1, Color3.fromRGB(70, 54, 40),
			Color3.fromRGB(198, 204, 214))
	elseif id == "EspantalhoDaColheita" then
		-- 1.1.0: chapeu ALTO e TORTO de verdade (aba e
		-- topo inclinados em sentidos opostos), cara de
		-- estopa com olhos de botao e boca COSTURADA,
		-- palha saindo do pescoco/punhos/tornozelos,
		-- remendos na roupa e a foice longa da colheita.
		pecinha("ChapeuAba", Vector3.new(0.16, 2.1, 2.1),
			Vector3.new(0.06, 2.38, 0), Color3.fromRGB(150, 118, 70),
			Enum.PartType.Cylinder,
			GIRO_DEITADO * CFrame.Angles(math.rad(6), 0, 0))
		pecinha("ChapeuTopo", Vector3.new(1.5, 1.02, 1.02),
			Vector3.new(-0.06, 3.05, 0), Color3.fromRGB(150, 118, 70),
			Enum.PartType.Cylinder,
			GIRO_DEITADO * CFrame.Angles(math.rad(-7), 0, 0))
		pecinha("ChapeuFaixa", Vector3.new(1.12, 0.22, 1.12),
			Vector3.new(0, 2.58, 0), Color3.fromRGB(120, 50, 44))
		pecinha("OlhoBotaoE", Vector3.new(0.17, 0.17, 0.17),
			Vector3.new(-0.27, 1.82, faceZ), Color3.fromRGB(40, 30, 20),
			Enum.PartType.Ball)
		pecinha("OlhoBotaoD", Vector3.new(0.17, 0.17, 0.17),
			Vector3.new(0.27, 1.82, faceZ), Color3.fromRGB(40, 30, 20),
			Enum.PartType.Ball)
		pecinha("BocaCostura", Vector3.new(0.62, 0.07, 0.05),
			Vector3.new(0, 1.42, faceZ), Color3.fromRGB(52, 38, 24))
		for _, dx in ipairs({ -0.2, 0, 0.2 }) do
			pecinha("BocaPonto", Vector3.new(0.06, 0.17, 0.05),
				Vector3.new(dx, 1.42, faceZ), Color3.fromRGB(52, 38, 24))
		end
		for _, lado in ipairs({ -1, 1 }) do
			pecinha("PalhaPescoco", Vector3.new(0.09, 0.5, 0.09),
				Vector3.new(lado * 0.25, 1.1, 0.2),
				Color3.fromRGB(216, 178, 120), nil,
				CFrame.Angles(0, 0, lado * math.rad(25)))
			pecinha("PalhaPunho", Vector3.new(0.09, 0.45, 0.09),
				Vector3.new(lado * bracoX, -1.42, 0),
				Color3.fromRGB(216, 178, 120), nil,
				CFrame.Angles(0, 0, lado * math.rad(-20)))
			pecinha("PalhaTornozelo", Vector3.new(0.09, 0.4, 0.09),
				Vector3.new(lado * 0.31, -2.92, 0.1),
				Color3.fromRGB(216, 178, 120), nil,
				CFrame.Angles(0, 0, lado * math.rad(18)))
		end
		pecinha("Remendo1", Vector3.new(0.7, 0.7, 0.06),
			Vector3.new(-0.48, 0.2, 0.53), Color3.fromRGB(96, 74, 50))
		pecinha("Remendo2", Vector3.new(0.55, 0.55, 0.06),
			Vector3.new(0.42, -0.5, 0.53), Color3.fromRGB(140, 110, 70))
		foicePrevia(1.3, Color3.fromRGB(84, 64, 40),
			Color3.fromRGB(190, 196, 206))
	elseif id == "VampiraDaLua" then
		-- 1.1.0: cabelo longo, gola alta da capa, olhos
		-- vermelhos BRILHANDO, presas, joia no peito,
		-- saia em camadas e as GARRAS nas duas maos (a
		-- previa antiga era uma capinha atras e so).
		pecinha("CabeloCostas", Vector3.new(1.45, 2.0, 0.35),
			Vector3.new(0, 1.35, -0.55), Color3.fromRGB(26, 22, 34))
		pecinha("CabeloTopo", Vector3.new(1.4, 0.5, 1.4),
			Vector3.new(0, 2.32, -0.05), Color3.fromRGB(26, 22, 34))
		pecinha("CabeloLadoE", Vector3.new(0.3, 1.1, 0.3),
			Vector3.new(-0.72, 1.55, 0.1), Color3.fromRGB(26, 22, 34))
		pecinha("CabeloLadoD", Vector3.new(0.3, 1.1, 0.3),
			Vector3.new(0.72, 1.55, 0.1), Color3.fromRGB(26, 22, 34))
		pecinha("OlhoE", Vector3.new(0.16, 0.2, 0.05),
			Vector3.new(-0.27, 1.8, faceZ), Color3.fromRGB(255, 60, 90),
			nil, nil, Enum.Material.Neon)
		pecinha("OlhoD", Vector3.new(0.16, 0.2, 0.05),
			Vector3.new(0.27, 1.8, faceZ), Color3.fromRGB(255, 60, 90),
			nil, nil, Enum.Material.Neon)
		pecinha("Boca", Vector3.new(0.34, 0.06, 0.05),
			Vector3.new(0, 1.44, faceZ), Color3.fromRGB(120, 20, 36))
		pecinha("PresaE", Vector3.new(0.09, 0.22, 0.05),
			Vector3.new(-0.13, 1.33, faceZ), Color3.fromRGB(245, 245, 245))
		pecinha("PresaD", Vector3.new(0.09, 0.22, 0.05),
			Vector3.new(0.13, 1.33, faceZ), Color3.fromRGB(245, 245, 245))
		pecinha("GolaE", Vector3.new(0.7, 1.0, 0.12),
			Vector3.new(-0.55, 2.15, -0.35), Color3.fromRGB(70, 20, 34),
			nil, CFrame.Angles(0, 0, math.rad(-28)))
		pecinha("GolaD", Vector3.new(0.7, 1.0, 0.12),
			Vector3.new(0.55, 2.15, -0.35), Color3.fromRGB(70, 20, 34),
			nil, CFrame.Angles(0, 0, math.rad(28)))
		pecinha("Capa", Vector3.new(2.0, 2.9, 0.16),
			Vector3.new(0, -0.25, -0.62), Color3.fromRGB(70, 20, 34))
		pecinha("Joia", Vector3.new(0.28, 0.28, 0.28),
			Vector3.new(0, 0.55, 0.55), Color3.fromRGB(200, 40, 60),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("Saia1", Vector3.new(0.5, 2.0, 2.0),
			Vector3.new(0, -1.15, 0), Color3.fromRGB(30, 26, 40),
			Enum.PartType.Cylinder, GIRO_DEITADO)
		pecinha("Saia2", Vector3.new(0.5, 2.4, 2.4),
			Vector3.new(0, -1.62, 0), Color3.fromRGB(38, 32, 50),
			Enum.PartType.Cylinder, GIRO_DEITADO)
		for _, lado in ipairs({ -1, 1 }) do
			for i = -1, 1 do
				pecinha("Garra", Vector3.new(0.07, 0.55, 0.07),
					Vector3.new(lado * bracoX + i * 0.16, -1.58, 0.18),
					Color3.fromRGB(235, 232, 225), nil,
					CFrame.Angles(math.rad(25), 0, 0))
			end
		end
	elseif id == "PalhacoDaNeblina" then
		-- 1.1.0: cara pintada (olhos, sorriso, bochechas),
		-- babado de bolinhas no pescoco, botoes grandes,
		-- sapatao vermelho e o MARTELO grande na mao (a
		-- previa antiga era nariz + dois pompons).
		pecinha("OlhoE", Vector3.new(0.16, 0.24, 0.05),
			Vector3.new(-0.27, 1.82, faceZ), Color3.fromRGB(40, 30, 50))
		pecinha("OlhoD", Vector3.new(0.16, 0.24, 0.05),
			Vector3.new(0.27, 1.82, faceZ), Color3.fromRGB(40, 30, 50))
		pecinha("Sorriso", Vector3.new(0.55, 0.08, 0.05),
			Vector3.new(0, 1.4, faceZ), Color3.fromRGB(200, 40, 55))
		pecinha("BochechaE", Vector3.new(0.22, 0.22, 0.22),
			Vector3.new(-0.42, 1.52, faceZ - 0.06),
			Color3.fromRGB(240, 150, 170), Enum.PartType.Ball)
		pecinha("BochechaD", Vector3.new(0.22, 0.22, 0.22),
			Vector3.new(0.42, 1.52, faceZ - 0.06),
			Color3.fromRGB(240, 150, 170), Enum.PartType.Ball)
		pecinha("Nariz", Vector3.new(0.5, 0.5, 0.5),
			Vector3.new(0, 1.6, faceZ + 0.08), Color3.fromRGB(235, 45, 55),
			Enum.PartType.Ball)
		pecinha("CabeloE", Vector3.new(0.65, 0.65, 0.65),
			Vector3.new(-0.8, 2.12, 0), Color3.fromRGB(120, 90, 160),
			Enum.PartType.Ball)
		pecinha("CabeloD", Vector3.new(0.65, 0.65, 0.65),
			Vector3.new(0.8, 2.12, 0), Color3.fromRGB(120, 90, 160),
			Enum.PartType.Ball)
		pecinha("CabeloTopo", Vector3.new(0.6, 0.6, 0.6),
			Vector3.new(0, 2.45, 0), Color3.fromRGB(120, 90, 160),
			Enum.PartType.Ball)
		for k = 0, 7 do
			local a = math.rad(k * 45)
			pecinha("Babado", Vector3.new(0.34, 0.34, 0.34),
				Vector3.new(math.sin(a) * 0.72, 1.14, math.cos(a) * 0.72),
				if k % 2 == 0 then Color3.fromRGB(240, 240, 245)
					else Color3.fromRGB(205, 60, 85),
				Enum.PartType.Ball)
		end
		pecinha("Botao1", Vector3.new(0.2, 0.2, 0.2),
			Vector3.new(0, 0.45, 0.53), Color3.fromRGB(255, 205, 60),
			Enum.PartType.Ball)
		pecinha("Botao2", Vector3.new(0.2, 0.2, 0.2),
			Vector3.new(0, -0.25, 0.53), Color3.fromRGB(235, 45, 55),
			Enum.PartType.Ball)
		pecinha("SapataoE", Vector3.new(0.85, 0.4, 1.3),
			Vector3.new(-0.31, -3.02, 0.18), Color3.fromRGB(200, 40, 55))
		pecinha("SapataoD", Vector3.new(0.85, 0.4, 1.3),
			Vector3.new(0.31, -3.02, 0.18), Color3.fromRGB(200, 40, 55))
		pecinha("MarteloCabo", Vector3.new(2.7, 0.26, 0.26),
			Vector3.new(bracoX + 0.34, -0.2, 0.15),
			Color3.fromRGB(110, 80, 50),
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Wood)
		pecinha("MarteloCabeca", Vector3.new(0.55, 0.75, 1.6),
			Vector3.new(bracoX + 0.34, 1.25, 0.15),
			Color3.fromRGB(150, 60, 70))
		pecinha("MarteloTampaE", Vector3.new(0.6, 0.8, 0.18),
			Vector3.new(bracoX + 0.34, 1.25, 0.98),
			Color3.fromRGB(120, 124, 132), nil, nil, Enum.Material.Metal)
		pecinha("MarteloTampaD", Vector3.new(0.6, 0.8, 0.18),
			Vector3.new(bracoX + 0.34, 1.25, -0.68),
			Color3.fromRGB(120, 124, 132), nil, nil, Enum.Material.Metal)
	elseif id == "VerdeNatalino" then
		-- 1.1.0: o Green completo do poster: pele verde
		-- (na tabela de cores), sobrancelha de mau,
		-- orelhas pontudas, gorro com barra de pele,
		-- cachecol, cinto com fivela de ouro e a BENGALA
		-- DOCE listrada na mao.
		pecinha("OlhoE", Vector3.new(0.16, 0.18, 0.05),
			Vector3.new(-0.27, 1.82, faceZ), Color3.fromRGB(30, 40, 25))
		pecinha("OlhoD", Vector3.new(0.16, 0.18, 0.05),
			Vector3.new(0.27, 1.82, faceZ), Color3.fromRGB(30, 40, 25))
		pecinha("Sobrancelha", Vector3.new(0.9, 0.13, 0.05),
			Vector3.new(0, 2.0, faceZ), Color3.fromRGB(30, 90, 40))
		pecinha("OrelhaE", Vector3.new(0.14, 0.5, 0.3),
			Vector3.new(-0.78, 1.95, 0), Color3.fromRGB(110, 190, 105),
			nil, CFrame.Angles(0, 0, math.rad(35)))
		pecinha("OrelhaD", Vector3.new(0.14, 0.5, 0.3),
			Vector3.new(0.78, 1.95, 0), Color3.fromRGB(110, 190, 105),
			nil, CFrame.Angles(0, 0, math.rad(-35)))
		pecinha("Gorro", Vector3.new(1.35, 0.55, 1.35),
			Vector3.new(0, 2.42, 0), Color3.fromRGB(30, 130, 55))
		pecinha("GorroBarra", Vector3.new(1.45, 0.22, 1.45),
			Vector3.new(0, 2.2, 0), Color3.fromRGB(245, 245, 245))
		pecinha("Pompom", Vector3.new(0.5, 0.5, 0.5),
			Vector3.new(0.4, 2.85, 0), Color3.fromRGB(240, 240, 240),
			Enum.PartType.Ball)
		pecinha("Cachecol", Vector3.new(largTorso + 0.15, 0.3, 1.15),
			Vector3.new(0, 1.05, 0), Color3.fromRGB(200, 50, 55))
		pecinha("CachecolPonta", Vector3.new(0.4, 0.8, 0.1),
			Vector3.new(0.45, 0.55, 0.56), Color3.fromRGB(200, 50, 55))
		pecinha("Cinto", Vector3.new(largTorso + 0.06, 0.3, 1.06),
			Vector3.new(0, -0.8, 0), Color3.fromRGB(35, 30, 30))
		pecinha("Fivela", Vector3.new(0.34, 0.24, 0.06),
			Vector3.new(0, -0.8, 0.55), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("Bengala", Vector3.new(2.5, 0.24, 0.24),
			Vector3.new(bracoX + 0.34, -0.3, 0.15),
			Color3.fromRGB(245, 245, 245),
			Enum.PartType.Cylinder, GIRO_DEITADO)
		for _, by in ipairs({ -1.2, -0.5, 0.2, 0.85 }) do
			pecinha("BengalaListra", Vector3.new(0.29, 0.15, 0.29),
				Vector3.new(bracoX + 0.34, by, 0.15),
				Color3.fromRGB(220, 45, 55))
		end
		pecinha("BengalaGancho", Vector3.new(0.75, 0.24, 0.24),
			Vector3.new(bracoX + 0.34, 1.0, 0.48),
			Color3.fromRGB(245, 245, 245),
			Enum.PartType.Cylinder, GIRO_FRENTE)
		pecinha("BengalaPonta", Vector3.new(0.45, 0.24, 0.24),
			Vector3.new(bracoX + 0.34, 0.8, 0.78),
			Color3.fromRGB(220, 45, 55),
			Enum.PartType.Cylinder, GIRO_DEITADO)
	elseif id == "OgroSombrio" then
		-- 1.1.0: o grandao completo: peitoral de METAL com
		-- ombreiras, maxilar com DENTES, olhos laranja
		-- brilhando, chifrinhos, cinto com caveira e a
		-- CLAVA com espinhos na mao (a previa antiga era
		-- peitoral + queixo e so).
		pecinha("Peitoral", Vector3.new(1.9, 1.4, 0.2),
			Vector3.new(0, 0.2, 0.58), Color3.fromRGB(52, 54, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("OmbreiraE", Vector3.new(0.9, 0.35, 1.0),
			Vector3.new(-bracoX, 1.05, 0), Color3.fromRGB(52, 54, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("OmbreiraD", Vector3.new(0.9, 0.35, 1.0),
			Vector3.new(bracoX, 1.05, 0), Color3.fromRGB(52, 54, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("Maxilar", Vector3.new(1.2, 0.5, 0.95),
			Vector3.new(0, 1.22, 0.22), Color3.fromRGB(104, 112, 96))
		for _, dx in ipairs({ -0.36, -0.12, 0.12, 0.36 }) do
			pecinha("Dente", Vector3.new(0.13, 0.22, 0.06),
				Vector3.new(dx, 1.34, 0.72), Color3.fromRGB(230, 228, 215))
		end
		pecinha("OlhoE", Vector3.new(0.18, 0.16, 0.06),
			Vector3.new(-0.3, 1.88, faceZ), Color3.fromRGB(255, 120, 40),
			nil, nil, Enum.Material.Neon)
		pecinha("OlhoD", Vector3.new(0.18, 0.16, 0.06),
			Vector3.new(0.3, 1.88, faceZ), Color3.fromRGB(255, 120, 40),
			nil, nil, Enum.Material.Neon)
		pecinha("ChifreE", Vector3.new(0.22, 0.6, 0.22),
			Vector3.new(-0.62, 2.52, 0), Color3.fromRGB(210, 200, 180),
			nil, CFrame.Angles(0, 0, math.rad(28)))
		pecinha("ChifreD", Vector3.new(0.22, 0.6, 0.22),
			Vector3.new(0.62, 2.52, 0), Color3.fromRGB(210, 200, 180),
			nil, CFrame.Angles(0, 0, math.rad(-28)))
		pecinha("Cinto", Vector3.new(largTorso + 0.08, 0.34, 1.08),
			Vector3.new(0, -0.82, 0), Color3.fromRGB(30, 28, 30))
		pecinha("FivelaCaveira", Vector3.new(0.3, 0.3, 0.3),
			Vector3.new(0, -0.82, 0.56), Color3.fromRGB(225, 222, 210),
			Enum.PartType.Ball)
		pecinha("ClavaCabo", Vector3.new(2.2, 0.3, 0.3),
			Vector3.new(bracoX + 0.36, -0.5, 0.15),
			Color3.fromRGB(84, 62, 42),
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Wood)
		pecinha("ClavaCabeca", Vector3.new(0.85, 1.1, 0.85),
			Vector3.new(bracoX + 0.36, 0.95, 0.15),
			Color3.fromRGB(70, 72, 66))
		pecinha("ClavaEspinhoTopo", Vector3.new(0.18, 0.36, 0.18),
			Vector3.new(bracoX + 0.36, 1.66, 0.15),
			Color3.fromRGB(150, 152, 148), nil, nil, Enum.Material.Metal)
		pecinha("ClavaEspinhoE", Vector3.new(0.18, 0.34, 0.18),
			Vector3.new(bracoX - 0.12, 1.05, 0.15),
			Color3.fromRGB(150, 152, 148), nil,
			CFrame.Angles(0, 0, math.rad(45)), Enum.Material.Metal)
		pecinha("ClavaEspinhoD", Vector3.new(0.18, 0.34, 0.18),
			Vector3.new(bracoX + 0.84, 1.05, 0.15),
			Color3.fromRGB(150, 152, 148), nil,
			CFrame.Angles(0, 0, math.rad(-45)), Enum.Material.Metal)
		pecinha("ClavaEspinhoFrente", Vector3.new(0.18, 0.18, 0.34),
			Vector3.new(bracoX + 0.36, 1.1, 0.62),
			Color3.fromRGB(150, 152, 148), nil, nil, Enum.Material.Metal)
	elseif id == "HackerX1" then
		-- 1.1.0: alem de coroa/espadas/nucleo (1.0/1.0.8),
		-- ganhou o VISOR vermelho de olho unico, os
		-- PIXELS de glitch flutuando em volta do corpo e
		-- os pixels estampados no tronco verde -- a cara
		-- do poster dele.
		pecinha("Capuz", Vector3.new(1.5, 0.3, 1.5),
			Vector3.new(0, 2.18, -0.05), Color3.fromRGB(14, 16, 14))
		pecinha("Visor", Vector3.new(0.9, 0.14, 0.06),
			Vector3.new(0, 1.8, faceZ), Color3.fromRGB(255, 50, 50),
			nil, nil, Enum.Material.Neon)
		pecinha("NucleoFundo", Vector3.new(0.8, 0.8, 0.06),
			Vector3.new(0, 0.15, 0.52), Color3.fromRGB(10, 30, 16))
		pecinha("Nucleo", Vector3.new(0.55, 0.55, 0.14),
			Vector3.new(0, 0.15, 0.56), Color3.fromRGB(255, 40, 40),
			nil, nil, Enum.Material.Neon)
		pecinha("PixelPeito1", Vector3.new(0.22, 0.22, 0.05),
			Vector3.new(0.52, 0.52, 0.52), Color3.fromRGB(10, 40, 20))
		pecinha("PixelPeito2", Vector3.new(0.22, 0.22, 0.05),
			Vector3.new(-0.48, -0.22, 0.52), Color3.fromRGB(10, 40, 20))
		pecinha("PixelPeito3", Vector3.new(0.18, 0.18, 0.05),
			Vector3.new(-0.22, 0.78, 0.52), Color3.fromRGB(64, 255, 130),
			nil, nil, Enum.Material.Neon)
		for _, p in ipairs({
			{ 1.18, 1.3, 0.4, 0.26 }, { -1.22, 0.4, -0.3, 0.2 },
			{ 0.92, -1.25, 0.5, 0.17 }, { -0.98, 2.25, 0.2, 0.22 },
			{ 0.45, 0.95, -0.72, 0.15 },
		}) do
			pecinha("PixelGlitch", Vector3.new(p[4], p[4], p[4]),
				Vector3.new(p[1], p[2], p[3]),
				Color3.fromRGB(64, 255, 130), nil, nil, Enum.Material.Neon)
		end
		pecinha("Coroa", Vector3.new(1.4, 0.34, 1.4),
			Vector3.new(0, 2.42, 0), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		for _, x in ipairs({ -0.5, 0, 0.5 }) do
			pecinha("CoroaPonta", Vector3.new(0.24, 0.5, 0.24),
				Vector3.new(x, 2.8, 0), Color3.fromRGB(216, 172, 60),
				nil, nil, Enum.Material.Metal)
		end
		pecinha("EspadaE", Vector3.new(0.1, 1.9, 0.3),
			Vector3.new(-bracoX - 0.32, -0.4, 0), Color3.fromRGB(64, 255, 130),
			nil, nil, Enum.Material.Neon)
		pecinha("EspadaD", Vector3.new(0.1, 1.9, 0.3),
			Vector3.new(bracoX + 0.32, -0.4, 0), Color3.fromRGB(64, 255, 130),
			nil, nil, Enum.Material.Neon)
		pecinha("EspadaNucleoE", Vector3.new(0.05, 1.7, 0.06),
			Vector3.new(-bracoX - 0.32, -0.4, 0.17),
			Color3.fromRGB(220, 255, 230), nil, nil, Enum.Material.Neon)
		pecinha("EspadaNucleoD", Vector3.new(0.05, 1.7, 0.06),
			Vector3.new(bracoX + 0.32, -0.4, 0.17),
			Color3.fromRGB(220, 255, 230), nil, nil, Enum.Material.Neon)
		pecinha("CoroaMat", Vector3.new(1.44, 0.1, 1.44),
			Vector3.new(0, 2.28, 0), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
	elseif id == "Sobrevivente" then
		-- 1.1.0: o sobrevivente comum nao tinha NENHUMA
		-- peca (era o boneco pelado da base). Ganhou bone
		-- e cinto: continua "o jogador comum", mas com
		-- cara de personagem e nao de manequim de teste.
		pecinha("BoneTopo", Vector3.new(1.12, 0.35, 1.12),
			Vector3.new(0, 2.45, 0), Color3.fromRGB(60, 70, 90))
		pecinha("BoneAba", Vector3.new(0.16, 1.45, 1.45),
			Vector3.new(0, 2.32, 0), Color3.fromRGB(60, 70, 90),
			Enum.PartType.Cylinder, GIRO_DEITADO)
		pecinha("BoneFrente", Vector3.new(0.7, 0.1, 0.5),
			Vector3.new(0, 2.26, 0.85), Color3.fromRGB(50, 60, 78))
		pecinha("Cinto", Vector3.new(largTorso + 0.05, 0.24, 1.05),
			Vector3.new(0, -0.85, 0), Color3.fromRGB(40, 40, 48))
	elseif id == "InclusaoTEA" then
		-- 1.1.0: fone com ARCO e almofadas, capuz do
		-- moletom, bolsao e o CORDAO DE GIRASSOL no peito
		-- em V (a previa antiga tinha o girassol solto no
		-- canto, sem o cordao que o identifica).
		pecinha("FoneE", Vector3.new(0.3, 0.9, 0.9),
			Vector3.new(-0.78, 1.65, 0), Color3.fromRGB(30, 140, 150))
		pecinha("FoneD", Vector3.new(0.3, 0.9, 0.9),
			Vector3.new(0.78, 1.65, 0), Color3.fromRGB(30, 140, 150))
		pecinha("FoneAlmofadaE", Vector3.new(0.34, 0.6, 0.6),
			Vector3.new(-0.8, 1.65, 0), Color3.fromRGB(24, 110, 120))
		pecinha("FoneAlmofadaD", Vector3.new(0.34, 0.6, 0.6),
			Vector3.new(0.8, 1.65, 0), Color3.fromRGB(24, 110, 120))
		pecinha("FoneArco", Vector3.new(1.5, 0.16, 0.3),
			Vector3.new(0, 2.34, 0), Color3.fromRGB(30, 140, 150))
		pecinha("Capuz", Vector3.new(1.3, 0.5, 0.5),
			Vector3.new(0, 1.15, -0.55), Color3.fromRGB(100, 160, 210))
		pecinha("Bolsao", Vector3.new(0.9, 0.5, 0.08),
			Vector3.new(0, -0.55, 0.53), Color3.fromRGB(100, 160, 210))
		pecinha("CordaoE", Vector3.new(0.12, 1.1, 0.05),
			Vector3.new(-0.28, 0.35, 0.54), Color3.fromRGB(60, 160, 80),
			nil, CFrame.Angles(0, 0, math.rad(-28)))
		pecinha("CordaoD", Vector3.new(0.12, 1.1, 0.05),
			Vector3.new(0.28, 0.35, 0.54), Color3.fromRGB(60, 160, 80),
			nil, CFrame.Angles(0, 0, math.rad(28)))
		pecinha("Girassol", Vector3.new(0.1, 0.42, 0.42),
			Vector3.new(0, -0.15, 0.58), Color3.fromRGB(255, 196, 40),
			Enum.PartType.Cylinder, GIRO_FRENTE)
		pecinha("GirassolMiolo", Vector3.new(0.16, 0.16, 0.16),
			Vector3.new(0, -0.15, 0.66), Color3.fromRGB(120, 80, 40),
			Enum.PartType.Ball)
	elseif id == "Atleta" then
		-- FUTEBOL NORMAL (1.0.1): meiao vermelho nas
		-- canelas, chuteirinhas pretas e a BOLA DE
		-- FUTEBOL redonda ao lado do pe direito.
		-- Nada de futebol americano nesta previa.
		-- 1.1.0: ganhou o NUMERO 7 montado no peito (barra
		-- de cima + perna diagonal, em branco sobre o
		-- vermelho), cabelo e a faixa de capitao.
		pecinha("Cabelo", Vector3.new(1.3, 0.3, 1.3),
			Vector3.new(0, 2.38, 0), Color3.fromRGB(22, 20, 22))
		pecinha("SeteTopo", Vector3.new(0.55, 0.14, 0.05),
			Vector3.new(0, 0.55, 0.53), Color3.fromRGB(245, 245, 245))
		pecinha("SetePerna", Vector3.new(0.14, 0.8, 0.05),
			Vector3.new(0.09, 0.08, 0.53), Color3.fromRGB(245, 245, 245),
			nil, CFrame.Angles(0, 0, math.rad(22)))
		pecinha("FaixaCapitao", Vector3.new(0.62, 0.25, 0.62),
			Vector3.new(-bracoX, 0.45, 0), Color3.fromRGB(255, 205, 60))
		pecinha("MeiaoE", Vector3.new(0.62, 1.0, 0.62),
			Vector3.new(-0.3, -2.5, 0), Color3.fromRGB(178, 24, 34))
		pecinha("MeiaoD", Vector3.new(0.62, 1.0, 0.62),
			Vector3.new(0.3, -2.5, 0), Color3.fromRGB(178, 24, 34))
		pecinha("ChuteiraE", Vector3.new(0.68, 0.3, 0.95),
			Vector3.new(-0.3, -3.05, 0.08), Color3.fromRGB(18, 18, 20))
		pecinha("ChuteiraD", Vector3.new(0.68, 0.3, 0.95),
			Vector3.new(0.3, -3.05, 0.08), Color3.fromRGB(18, 18, 20))
		pecinha("Bola", Vector3.new(1.0, 1.0, 1.0),
			Vector3.new(1.05, -2.55, 0.1), Color3.fromRGB(245, 245, 245),
			Enum.PartType.Ball)
		pecinha("BolaMancha", Vector3.new(0.3, 0.3, 0.3),
			Vector3.new(1.05, -2.1, 0.1), Color3.fromRGB(20, 20, 22),
			Enum.PartType.Ball)
		pecinha("BolaMancha2", Vector3.new(0.3, 0.3, 0.3),
			Vector3.new(1.48, -2.55, 0.32), Color3.fromRGB(20, 20, 22),
			Enum.PartType.Ball)
		pecinha("BolaMancha3", Vector3.new(0.26, 0.26, 0.26),
			Vector3.new(0.68, -2.75, 0.38), Color3.fromRGB(20, 20, 22),
			Enum.PartType.Ball)
	elseif id == "Militar" then
		-- 1.1.0: capacete com aba, COLETE com bolsos,
		-- joelheiras, botas altas e o FUZIL MONTADO nas
		-- costas na diagonal (corpo + cano + coronha, de
		-- metal) -- a previa antiga era um palito reto.
		pecinha("Capacete", Vector3.new(1.5, 0.75, 1.5),
			Vector3.new(0, 2.05, 0), Color3.fromRGB(64, 74, 44),
			Enum.PartType.Ball)
		pecinha("CapaceteAba", Vector3.new(0.12, 1.72, 1.72),
			Vector3.new(0, 1.98, 0), Color3.fromRGB(64, 74, 44),
			Enum.PartType.Cylinder, GIRO_DEITADO)
		pecinha("Colete", Vector3.new(largTorso - 0.15, 1.5, 0.18),
			Vector3.new(0, 0.05, 0.52), Color3.fromRGB(52, 58, 40))
		pecinha("BolsoE", Vector3.new(0.5, 0.4, 0.06),
			Vector3.new(-0.45, -0.25, 0.63), Color3.fromRGB(62, 68, 46))
		pecinha("BolsoD", Vector3.new(0.5, 0.4, 0.06),
			Vector3.new(0.45, -0.25, 0.63), Color3.fromRGB(62, 68, 46))
		pecinha("Fuzil", Vector3.new(0.18, 2.3, 0.18),
			Vector3.new(0.25, 0.15, -0.68), Color3.fromRGB(28, 28, 32),
			nil, CFrame.Angles(0, 0, math.rad(22)), Enum.Material.Metal)
		pecinha("FuzilCano", Vector3.new(0.09, 0.7, 0.09),
			Vector3.new(0.7, 1.27, -0.68), Color3.fromRGB(28, 28, 32),
			nil, CFrame.Angles(0, 0, math.rad(22)), Enum.Material.Metal)
		pecinha("FuzilCoronha", Vector3.new(0.2, 0.6, 0.24),
			Vector3.new(-0.23, -1.05, -0.68), Color3.fromRGB(52, 40, 30),
			nil, CFrame.Angles(0, 0, math.rad(22)), Enum.Material.Wood)
		pecinha("JoelheiraE", Vector3.new(0.62, 0.4, 0.15),
			Vector3.new(-0.31, -2.1, 0.3), Color3.fromRGB(34, 36, 30))
		pecinha("JoelheiraD", Vector3.new(0.62, 0.4, 0.15),
			Vector3.new(0.31, -2.1, 0.3), Color3.fromRGB(34, 36, 30))
		pecinha("BotaE", Vector3.new(0.7, 0.6, 1.0),
			Vector3.new(-0.31, -2.85, 0.08), Color3.fromRGB(30, 30, 28))
		pecinha("BotaD", Vector3.new(0.7, 0.6, 1.0),
			Vector3.new(0.31, -2.85, 0.08), Color3.fromRGB(30, 30, 28))
	elseif id == "SkatistaNeon" then
		-- 1.1.0: bone virado para tras, faixa neon no
		-- peito, joelheira e o skate COMPLETO: prancha,
		-- faixa neon e as 4 RODINHAS (a previa antiga era
		-- uma tabua flutuando, sem roda nenhuma).
		pecinha("BoneTopo", Vector3.new(1.15, 0.4, 1.15),
			Vector3.new(0, 2.35, 0), Color3.fromRGB(24, 22, 32))
		pecinha("BoneAbaTras", Vector3.new(0.8, 0.1, 0.55),
			Vector3.new(0, 2.28, -0.85), Color3.fromRGB(24, 22, 32))
		pecinha("FaixaPeito", Vector3.new(largTorso - 0.3, 0.22, 0.06),
			Vector3.new(0, 0.45, 0.53), Color3.fromRGB(64, 224, 208),
			nil, nil, Enum.Material.Neon)
		pecinha("Joelheira", Vector3.new(0.6, 0.35, 0.12),
			Vector3.new(0.31, -2.05, 0.31), Color3.fromRGB(20, 20, 26))
		pecinha("Skate", Vector3.new(0.85, 0.14, 2.3),
			Vector3.new(0.3, -3.02, 0), Color3.fromRGB(24, 22, 30))
		pecinha("FaixaSkate", Vector3.new(0.87, 0.15, 0.5),
			Vector3.new(0.3, -3.02, 0), Color3.fromRGB(64, 224, 208),
			nil, nil, Enum.Material.Neon)
		for _, dx in ipairs({ 0.02, 0.58 }) do
			for _, dz in ipairs({ -0.75, 0.75 }) do
				pecinha("Rodinha", Vector3.new(0.18, 0.3, 0.3),
					Vector3.new(dx, -3.19, dz), Color3.fromRGB(200, 200, 205),
					Enum.PartType.Cylinder)
			end
		end
	elseif id == "Anjo" then
		-- 1.1.0: asas em LEQUE de penas (3 por lado, em
		-- angulos crescentes, montadas por conta com
		-- seno/cosseno), aureola neon, emblema e cinto de
		-- ouro e a ESPADA de cavaleiro na mao -- o guerreiro
		-- medieval do poster (a previa antiga era duas
		-- placas retas atras).
		for _, lado in ipairs({ -1, 1 }) do
			for i = 0, 2 do
				local ang = math.rad(18 + i * 24)
				local comp = 2.3 - i * 0.35
				local raiz = Vector3.new(lado * 0.8, 0.7, -0.55)
				local dir = Vector3.new(lado * math.sin(ang),
					math.cos(ang), 0)
				pecinha("AsaPena", Vector3.new(0.13, comp, 0.8 - i * 0.12),
					raiz + dir * (comp / 2 - 0.15),
					Color3.fromRGB(245, 245, 248), nil,
					CFrame.Angles(0, 0, -lado * ang))
			end
		end
		pecinha("Aureola", Vector3.new(0.1, 1.0, 1.0),
			Vector3.new(0, 2.85, 0), Color3.fromRGB(255, 205, 80),
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Neon)
		pecinha("Emblema", Vector3.new(0.3, 0.3, 0.3),
			Vector3.new(0, 0.5, 0.53), Color3.fromRGB(216, 172, 60),
			Enum.PartType.Ball, nil, Enum.Material.Metal)
		pecinha("Cinto", Vector3.new(largTorso + 0.05, 0.22, 1.05),
			Vector3.new(0, -0.85, 0), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		espadaPrevia(Color3.fromRGB(210, 214, 220),
			Color3.fromRGB(216, 172, 60))
	elseif id == "Pirata" then
		-- 1.1.0: o capitao completo: tricornio com dobras
		-- e caveirinha, TAPA-OLHO com tira, barba, brinco
		-- de ouro, cinto com fivela, casaco atras e o
		-- GANCHO de metal no lugar da mao esquerda (a
		-- previa antiga era so o chapeu).
		pecinha("ChapeuAba", Vector3.new(0.14, 2.0, 2.0),
			Vector3.new(0, 2.34, 0), Color3.fromRGB(30, 26, 30),
			Enum.PartType.Cylinder, GIRO_DEITADO)
		pecinha("ChapeuTopo", Vector3.new(1.3, 0.55, 1.3),
			Vector3.new(0, 2.62, 0), Color3.fromRGB(36, 30, 34))
		pecinha("ChapeuDobraE", Vector3.new(0.14, 0.3, 0.7),
			Vector3.new(-0.9, 2.44, 0), Color3.fromRGB(30, 26, 30),
			nil, CFrame.Angles(0, 0, math.rad(35)))
		pecinha("ChapeuDobraD", Vector3.new(0.14, 0.3, 0.7),
			Vector3.new(0.9, 2.44, 0), Color3.fromRGB(30, 26, 30),
			nil, CFrame.Angles(0, 0, math.rad(-35)))
		pecinha("Caveirinha", Vector3.new(0.24, 0.24, 0.24),
			Vector3.new(0, 2.52, 0.72), Color3.fromRGB(235, 232, 220),
			Enum.PartType.Ball)
		pecinha("TapaOlho", Vector3.new(0.34, 0.3, 0.06),
			Vector3.new(0.27, 1.8, faceZ + 0.02),
			Color3.fromRGB(18, 16, 18))
		pecinha("TapaOlhoTira", Vector3.new(0.08, 1.15, 0.05),
			Vector3.new(0.1, 1.95, faceZ + 0.01),
			Color3.fromRGB(18, 16, 18), nil,
			CFrame.Angles(0, 0, math.rad(-35)))
		pecinha("Barba", Vector3.new(0.95, 0.55, 0.2),
			Vector3.new(0, 1.22, 0.5), Color3.fromRGB(40, 32, 26))
		pecinha("Brinco", Vector3.new(0.12, 0.12, 0.12),
			Vector3.new(-0.68, 1.45, 0.1), Color3.fromRGB(216, 172, 60),
			Enum.PartType.Ball, nil, Enum.Material.Metal)
		pecinha("Cinto", Vector3.new(largTorso + 0.06, 0.3, 1.06),
			Vector3.new(0, -0.8, 0), Color3.fromRGB(35, 28, 24))
		pecinha("Fivela", Vector3.new(0.34, 0.24, 0.06),
			Vector3.new(0, -0.8, 0.55), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("CasacoE", Vector3.new(0.7, 1.1, 0.12),
			Vector3.new(-0.45, -1.35, -0.55), Color3.fromRGB(104, 62, 40))
		pecinha("CasacoD", Vector3.new(0.7, 1.1, 0.12),
			Vector3.new(0.45, -1.35, -0.55), Color3.fromRGB(104, 62, 40))
		pecinha("GanchoBase", Vector3.new(0.56, 0.3, 0.56),
			Vector3.new(-bracoX, -1.25, 0), Color3.fromRGB(90, 92, 98),
			nil, nil, Enum.Material.Metal)
		pecinha("Gancho", Vector3.new(0.1, 0.45, 0.1),
			Vector3.new(-bracoX, -1.6, 0), Color3.fromRGB(170, 174, 180),
			nil, nil, Enum.Material.Metal)
		pecinha("GanchoPonta", Vector3.new(0.1, 0.3, 0.1),
			Vector3.new(-bracoX + 0.12, -1.86, 0),
			Color3.fromRGB(170, 174, 180), nil,
			CFrame.Angles(0, 0, math.rad(40)), Enum.Material.Metal)
	elseif id == "Astronauta" then
		-- 1.1.0: a bolha ganhou o ANEL do pescoco, e a
		-- mochila virou o suporte de vida do poster: dois
		-- TANQUES de metal, faixa vermelha, antena com
		-- luzinha e o PAINEL de botoes coloridos no peito
		-- (a previa antiga era bolha + caixa lisa).
		local bolha = pecinha("Capacete", Vector3.new(1.8, 1.8, 1.8),
			Vector3.new(0, 1.7, 0), Color3.fromRGB(225, 235, 245),
			Enum.PartType.Ball)
		bolha.Transparency = 0.35
		pecinha("AnelPescoco", Vector3.new(0.25, 1.8, 1.8),
			Vector3.new(0, 1.02, 0), Color3.fromRGB(200, 205, 215),
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Metal)
		pecinha("MochilaAstro", Vector3.new(1.6, 2, 0.55),
			Vector3.new(0, 0.1, -0.8), Color3.fromRGB(238, 240, 244))
		pecinha("TanqueE", Vector3.new(1.5, 0.42, 0.42),
			Vector3.new(-0.4, 0.35, -1.14), Color3.fromRGB(200, 205, 215),
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Metal)
		pecinha("TanqueD", Vector3.new(1.5, 0.42, 0.42),
			Vector3.new(0.4, 0.35, -1.14), Color3.fromRGB(200, 205, 215),
			Enum.PartType.Cylinder, GIRO_DEITADO, Enum.Material.Metal)
		pecinha("FaixaTanque", Vector3.new(1.62, 0.25, 0.57),
			Vector3.new(0, 0.78, -0.8), Color3.fromRGB(210, 60, 60))
		pecinha("Antena", Vector3.new(0.05, 0.6, 0.05),
			Vector3.new(-0.4, 1.42, -1.14), Color3.fromRGB(120, 124, 132))
		pecinha("AntenaLuz", Vector3.new(0.12, 0.12, 0.12),
			Vector3.new(-0.4, 1.78, -1.14), Color3.fromRGB(255, 80, 80),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("PainelPeito", Vector3.new(0.8, 0.6, 0.08),
			Vector3.new(0, 0.25, 0.53), Color3.fromRGB(190, 195, 205),
			nil, nil, Enum.Material.Metal)
		pecinha("BotaoPainel1", Vector3.new(0.12, 0.12, 0.12),
			Vector3.new(-0.2, 0.35, 0.6), Color3.fromRGB(255, 80, 80),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("BotaoPainel2", Vector3.new(0.12, 0.12, 0.12),
			Vector3.new(0, 0.35, 0.6), Color3.fromRGB(80, 255, 140),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("BotaoPainel3", Vector3.new(0.12, 0.12, 0.12),
			Vector3.new(0.2, 0.35, 0.6), Color3.fromRGB(80, 160, 255),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("FaixaBotaE", Vector3.new(0.66, 0.3, 0.66),
			Vector3.new(-0.31, -2.6, 0), Color3.fromRGB(170, 175, 185))
		pecinha("FaixaBotaD", Vector3.new(0.66, 0.3, 0.66),
			Vector3.new(0.31, -2.6, 0), Color3.fromRGB(170, 175, 185))
	elseif id == "NinjaNeon" then
		-- 1.1.0: faixa de testa com placa neon e as pontas
		-- voando atras, mascara maior, faixas neon nos
		-- bracos E nas canelas, cinto e a KATANA nas
		-- costas na diagonal (lamina de metal + guarda de
		-- ouro) -- a previa antiga era 2 faixas e a mascara.
		pecinha("FaixaTesta", Vector3.new(1.32, 0.22, 1.32),
			Vector3.new(0, 2.05, 0), Color3.fromRGB(24, 24, 30))
		pecinha("PlacaTesta", Vector3.new(0.4, 0.18, 0.06),
			Vector3.new(0, 2.05, faceZ), Color3.fromRGB(80, 255, 140),
			nil, nil, Enum.Material.Neon)
		pecinha("FaixaPontaE", Vector3.new(0.16, 0.8, 0.05),
			Vector3.new(-0.25, 1.72, -0.72), Color3.fromRGB(80, 255, 140),
			nil, CFrame.Angles(math.rad(20), 0, 0), Enum.Material.Neon)
		pecinha("FaixaPontaD", Vector3.new(0.16, 0.8, 0.05),
			Vector3.new(0.25, 1.72, -0.72), Color3.fromRGB(80, 255, 140),
			nil, CFrame.Angles(math.rad(20), 0, 0), Enum.Material.Neon)
		pecinha("MascaraNinja", Vector3.new(1.32, 0.7, 0.14),
			Vector3.new(0, 1.32, faceZ), Color3.fromRGB(16, 16, 22))
		pecinha("FaixaBracoE", Vector3.new(0.7, 0.3, 0.7),
			Vector3.new(-bracoX, 0.3, 0), Color3.fromRGB(80, 255, 140),
			nil, nil, Enum.Material.Neon)
		pecinha("FaixaBracoD", Vector3.new(0.7, 0.3, 0.7),
			Vector3.new(bracoX, 0.3, 0), Color3.fromRGB(80, 255, 140),
			nil, nil, Enum.Material.Neon)
		pecinha("FaixaCanelaE", Vector3.new(0.62, 0.22, 0.62),
			Vector3.new(-0.31, -2.5, 0), Color3.fromRGB(80, 255, 140),
			nil, nil, Enum.Material.Neon)
		pecinha("FaixaCanelaD", Vector3.new(0.62, 0.22, 0.62),
			Vector3.new(0.31, -2.5, 0), Color3.fromRGB(80, 255, 140),
			nil, nil, Enum.Material.Neon)
		pecinha("Cinto", Vector3.new(largTorso + 0.05, 0.26, 1.05),
			Vector3.new(0, -0.85, 0), Color3.fromRGB(12, 12, 16))
		pecinha("KatanaLam", Vector3.new(0.07, 2.2, 0.16),
			Vector3.new(-0.3, 0.35, -0.66), Color3.fromRGB(200, 205, 215),
			nil, CFrame.Angles(0, 0, math.rad(30)), Enum.Material.Metal)
		pecinha("KatanaGuarda", Vector3.new(0.22, 0.06, 0.22),
			Vector3.new(-0.68, 1.05, -0.66), Color3.fromRGB(216, 172, 60),
			nil, CFrame.Angles(0, 0, math.rad(30)), Enum.Material.Metal)
		pecinha("KatanaPunho", Vector3.new(0.09, 0.55, 0.09),
			Vector3.new(-0.85, 1.35, -0.66), Color3.fromRGB(16, 16, 22),
			nil, CFrame.Angles(0, 0, math.rad(30)))
	elseif id == "GuardiaoBranco" then
		-- 1.1.0: o ESCUDO ganhou forma de escudo de
		-- cavaleiro (corpo + ponta embaixo + faixa e CRUZ
		-- de ouro), capa branca atras, diadema de ouro com
		-- gema, filetes de ouro no peito e a ESPADA na mao
		-- direita (a previa antiga era uma placa com cruz).
		local escX = -bracoX - 0.5
		pecinha("Escudo", Vector3.new(0.16, 2.1, 1.5),
			Vector3.new(escX, -0.05, 0), Color3.fromRGB(240, 240, 238))
		pecinha("EscudoPonta", Vector3.new(0.15, 0.75, 0.75),
			Vector3.new(escX, -1.38, 0), Color3.fromRGB(240, 240, 238),
			nil, CFrame.Angles(math.rad(45), 0, 0))
		pecinha("EscudoFaixa", Vector3.new(0.18, 0.25, 1.54),
			Vector3.new(escX, 0.95, 0), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("CruzEscudo", Vector3.new(0.1, 1.1, 0.28),
			Vector3.new(escX - 0.12, -0.05, 0), Color3.fromRGB(255, 196, 64),
			nil, nil, Enum.Material.Metal)
		pecinha("CruzEscudoBarra", Vector3.new(0.1, 0.26, 1.0),
			Vector3.new(escX - 0.12, -0.05, 0), Color3.fromRGB(255, 196, 64),
			nil, nil, Enum.Material.Metal)
		pecinha("Capa", Vector3.new(1.9, 2.6, 0.14),
			Vector3.new(0, -0.15, -0.62), Color3.fromRGB(232, 232, 230))
		pecinha("Diadema", Vector3.new(1.34, 0.16, 1.34),
			Vector3.new(0, 2.12, 0), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("DiademaGema", Vector3.new(0.14, 0.14, 0.14),
			Vector3.new(0, 2.12, 0.68), Color3.fromRGB(90, 220, 255),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("FiletePeito1", Vector3.new(largTorso - 0.2, 0.14, 0.06),
			Vector3.new(0, 0.6, 0.53), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		pecinha("FiletePeito2", Vector3.new(largTorso - 0.2, 0.14, 0.06),
			Vector3.new(0, -0.6, 0.53), Color3.fromRGB(216, 172, 60),
			nil, nil, Enum.Material.Metal)
		espadaPrevia(Color3.fromRGB(210, 214, 220),
			Color3.fromRGB(216, 172, 60))
	elseif id == "MochilaCamera" then
		-- 1.0.8 (item 8): a CAMERA precisa se ler como
		-- camera: corpo preto, LENTE redonda de vidro com
		-- anel neon azul e o pontinho vermelho de
		-- "gravando" -- igual a referencia do CATALOGO.
		pecinha("Mochila", Vector3.new(1.5, 1.7, 0.5),
			Vector3.new(0, 0.15, -0.78), Color3.fromRGB(30, 30, 38))
		pecinha("CameraAnel", Vector3.new(0.22, 0.78, 0.78),
			Vector3.new(0, 0.42, -1.08), Color3.fromRGB(70, 170, 255),
			Enum.PartType.Cylinder, GIRO_FRENTE, Enum.Material.Neon)
		pecinha("CameraLente", Vector3.new(0.26, 0.55, 0.55),
			Vector3.new(0, 0.42, -1.12), Color3.fromRGB(28, 44, 66),
			Enum.PartType.Cylinder, GIRO_FRENTE, Enum.Material.Glass)
		pecinha("CameraGravando", Vector3.new(0.16, 0.16, 0.16),
			Vector3.new(0.48, 0.82, -1.06), Color3.fromRGB(255, 60, 60),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("CameraBolso", Vector3.new(1.1, 0.5, 0.1),
			Vector3.new(0, -0.45, -1.05), Color3.fromRGB(52, 54, 66))
		-- 1.1.0: miolo de vidro claro dentro da lente,
		-- alca de mao, disco lateral e faixa de baixo --
		-- a camera le como CAMERA de longe, nao um anel.
		pecinha("CameraMiolo", Vector3.new(0.14, 0.3, 0.3),
			Vector3.new(0, 0.42, -1.16), Color3.fromRGB(90, 160, 220),
			Enum.PartType.Cylinder, GIRO_FRENTE, Enum.Material.Glass)
		pecinha("CameraAlca", Vector3.new(0.7, 0.14, 0.24),
			Vector3.new(0, 1.08, -0.78), Color3.fromRGB(40, 40, 50),
			nil, nil, Enum.Material.Metal)
		pecinha("CameraDisco", Vector3.new(0.16, 0.3, 0.3),
			Vector3.new(0.82, 0.3, -0.78), Color3.fromRGB(120, 124, 132),
			Enum.PartType.Cylinder, nil, Enum.Material.Metal)
		pecinha("CameraFaixa", Vector3.new(1.52, 0.25, 0.52),
			Vector3.new(0, -0.62, -0.78), Color3.fromRGB(40, 42, 54))
	elseif id == "MochilaRetrovisor" then
		-- 1.0.8 (item 8): a TELINHA agora esta ACESA
		-- (Neon azul-claro) dentro de uma moldura escura
		-- de metal -- de longe ja se ve que e uma tela.
		pecinha("Mochila", Vector3.new(1.5, 1.7, 0.5),
			Vector3.new(0, 0.15, -0.78), Color3.fromRGB(36, 38, 46))
		pecinha("TelinhaMoldura", Vector3.new(1.3, 1.1, 0.1),
			Vector3.new(0, 0.35, -1.06), Color3.fromRGB(16, 16, 22),
			nil, nil, Enum.Material.Metal)
		pecinha("Telinha", Vector3.new(1.12, 0.92, 0.12),
			Vector3.new(0, 0.35, -1.1), Color3.fromRGB(130, 215, 255),
			nil, nil, Enum.Material.Neon)
		pecinha("TelinhaBrilho", Vector3.new(0.5, 0.16, 0.13),
			Vector3.new(-0.22, 0.58, -1.1), Color3.fromRGB(225, 248, 255),
			nil, nil, Enum.Material.Neon)
		-- 1.1.0: antena com pontinha neon, LED de ligado e
		-- botoezinhos laterais -- a telinha virou um
		-- aparelhinho, nao um retangulo aceso solto.
		pecinha("Antena", Vector3.new(0.05, 0.7, 0.05),
			Vector3.new(0.62, 1.28, -0.78), Color3.fromRGB(16, 16, 22))
		pecinha("AntenaPonta", Vector3.new(0.1, 0.1, 0.1),
			Vector3.new(0.62, 1.68, -0.78), Color3.fromRGB(130, 215, 255),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("LedLigado", Vector3.new(0.1, 0.1, 0.1),
			Vector3.new(0.55, -0.35, -1.08), Color3.fromRGB(80, 255, 140),
			Enum.PartType.Ball, nil, Enum.Material.Neon)
		pecinha("BotaoLateral1", Vector3.new(0.08, 0.2, 0.2),
			Vector3.new(0.79, 0.2, -0.9), Color3.fromRGB(120, 124, 132),
			nil, nil, Enum.Material.Metal)
		pecinha("BotaoLateral2", Vector3.new(0.08, 0.2, 0.2),
			Vector3.new(0.79, -0.12, -0.9), Color3.fromRGB(120, 124, 132),
			nil, nil, Enum.Material.Metal)
	elseif id == "MirrorBranca" then
		-- 1.0.8 (item 8): a MIRROR BRANCA e a principal
		-- (foto de referencia: futurista branca, espelho
		-- GRANDE e neon azul). Espelho de VIDRO de
		-- verdade, com moldura NEON azul brilhando atras
		-- dele e alca superior.
		pecinha("Mochila", Vector3.new(1.7, 2.1, 0.55),
			Vector3.new(0, 0.15, -0.82), Color3.fromRGB(240, 242, 246))
		pecinha("EspelhoMolduraNeon", Vector3.new(1.56, 1.82, 0.08),
			Vector3.new(0, 0.3, -1.12), Color3.fromRGB(80, 200, 255),
			nil, nil, Enum.Material.Neon)
		local espelhoB = pecinha("Espelho", Vector3.new(1.35, 1.6, 0.1),
			Vector3.new(0, 0.3, -1.18), Color3.fromRGB(190, 228, 250),
			nil, nil, Enum.Material.Glass)
		espelhoB.Transparency = 0.12
		pecinha("MirrorAlca", Vector3.new(0.9, 0.18, 0.3),
			Vector3.new(0, 1.32, -0.82), Color3.fromRGB(210, 214, 222),
			nil, nil, Enum.Material.Metal)
		-- 1.1.0: cantoneiras de metal nos 4 cantos do
		-- espelho, bolsos laterais e faixa de baixo -- a
		-- Mirror branca ganhou cara de produto premium
		-- acabado, nao de caixa com vidro colado.
		for _, cx in ipairs({ -0.62, 0.62 }) do
			for _, cy in ipairs({ -0.42, 1.02 }) do
				pecinha("Cantoneira", Vector3.new(0.22, 0.22, 0.14),
					Vector3.new(cx, cy, -1.16),
					Color3.fromRGB(170, 176, 186),
					nil, nil, Enum.Material.Metal)
			end
		end
		pecinha("BolsoLateralE", Vector3.new(0.14, 0.8, 0.4),
			Vector3.new(-0.92, -0.1, -0.82), Color3.fromRGB(214, 218, 226))
		pecinha("BolsoLateralD", Vector3.new(0.14, 0.8, 0.4),
			Vector3.new(0.92, -0.1, -0.82), Color3.fromRGB(214, 218, 226))
		pecinha("FaixaBaixo", Vector3.new(1.72, 0.22, 0.57),
			Vector3.new(0, -0.85, -0.82), Color3.fromRGB(170, 176, 186),
			nil, nil, Enum.Material.Metal)
	elseif id == "MirrorPreta" then
		-- 1.0.8 (item 8): a variante PRETA ganha o mesmo
		-- espelho de vidro, com moldura neon ROXA para
		-- diferenciar da branca na prateleira.
		pecinha("Mochila", Vector3.new(1.7, 2.1, 0.55),
			Vector3.new(0, 0.15, -0.82), Color3.fromRGB(22, 22, 28))
		pecinha("EspelhoMolduraNeon", Vector3.new(1.56, 1.82, 0.08),
			Vector3.new(0, 0.3, -1.12), Color3.fromRGB(160, 110, 255),
			nil, nil, Enum.Material.Neon)
		local espelhoP = pecinha("Espelho", Vector3.new(1.35, 1.6, 0.1),
			Vector3.new(0, 0.3, -1.18), Color3.fromRGB(120, 160, 195),
			nil, nil, Enum.Material.Glass)
		espelhoP.Transparency = 0.12
		pecinha("MirrorAlca", Vector3.new(0.9, 0.18, 0.3),
			Vector3.new(0, 1.32, -0.82), Color3.fromRGB(40, 40, 50),
			nil, nil, Enum.Material.Metal)
		-- 1.1.0: o mesmo acabamento da branca, na paleta
		-- escura: cantoneiras de metal escuro, bolsos
		-- laterais e faixa de baixo.
		for _, cx in ipairs({ -0.62, 0.62 }) do
			for _, cy in ipairs({ -0.42, 1.02 }) do
				pecinha("Cantoneira", Vector3.new(0.22, 0.22, 0.14),
					Vector3.new(cx, cy, -1.16),
					Color3.fromRGB(70, 70, 84),
					nil, nil, Enum.Material.Metal)
			end
		end
		pecinha("BolsoLateralE", Vector3.new(0.14, 0.8, 0.4),
			Vector3.new(-0.92, -0.1, -0.82), Color3.fromRGB(34, 34, 42))
		pecinha("BolsoLateralD", Vector3.new(0.14, 0.8, 0.4),
			Vector3.new(0.92, -0.1, -0.82), Color3.fromRGB(34, 34, 42))
		pecinha("FaixaBaixo", Vector3.new(1.72, 0.22, 0.57),
			Vector3.new(0, -0.85, -0.82), Color3.fromRGB(70, 70, 84),
			nil, nil, Enum.Material.Metal)
	end
	local camera = Instance.new("Camera")
	-- 1.0.4 (item 19): camera MAIS PERTO e ANGULADA
	-- (3/4, um pouco de cima), com FOV fechado (40 em
	-- vez dos ~70 padrao): o personagem enche o cartao
	-- e as pecas/roupas aparecem de verdade, em vez do
	-- bonequinho longe e achatado dos prints.
	-- 1.0.8 (item 8): a 1.0.4 enquadrava APERTADO
	-- demais -- o boneco inteiro mede ~6,3 studs de
	-- altura (chapeu/coroa a calcanhar) e a conta da
	-- 1.0.4 mostrava ~6,6: coroa, chapeu do Espantalho
	-- e pe ficavam raspando/cortando nas bordas do
	-- cartao. Camera um passo atras (9,8) e FOV 42:
	-- mostra ~8,1 studs de altura -- o item INTEIRO,
	-- com folga, e continua enchendo o cartao.
	-- 1.1.0: enquadramento RECONFERIDO com os modelos
	-- novos, mais altos: o maior vao agora e o do
	-- Espantalho (chapeu torto ate ~3,8; sombra a
	-- -3,3): ~7,1 studs, dentro dos ~8,1 mostrados,
	-- com folga dos dois lados. O Ogro cresce na
	-- escala (1,22) MAS a camera multiplica a
	-- distancia pela mesma escala, entao o vao dele
	-- nao muda. Nada cortando: nem coroa, nem chapeu,
	-- nem a ponta da foice/clava (que sobem na
	-- diagonal para a frente, dentro do quadro 3/4).
	camera.FieldOfView = 42
	camera.CFrame = if deCostas
		then CFrame.new(Vector3.new(-3.9 * escala, 1.9, -9.8 * escala),
			Vector3.new(0, 0, 0))
		else CFrame.new(Vector3.new(3.9 * escala, 1.9, 9.8 * escala),
			Vector3.new(0, 0, 0))
	viewport.CurrentCamera = camera
	return torso
end

-- Cria a previa dentro de um card (LOJA, INVENTARIO e
-- a faixa SEUS PERSONAGENS usam esta mesma funcao).
-- 1.2.0 (item 4): se a tabela ARTE_OFICIAL tiver o ID
-- da imagem oficial deste item (poster subido pelo dono
-- no painel do Roblox), o cartao mostra a IMAGEM --
-- um ImageLabel do mesmo tamanho/posicao, com o mesmo
-- fundo e os cantos arredondados. Sem ID preenchido,
-- cai para a previa 3D de pecinhas de sempre.
local function criarPrevia(parent, id, deCostas, tamanho, posicao)
	local arteId = ARTE_OFICIAL[id]
	if type(arteId) == "number" and arteId > 0 then
		local imagem = Instance.new("ImageLabel")
		imagem.Name = "Previa"
		imagem.Size = tamanho
		imagem.Position = posicao
		imagem.BackgroundColor3 = Color3.fromRGB(56, 52, 78)
		imagem.BorderSizePixel = 0
		imagem.Image = "rbxassetid://" .. arteId
		imagem.ScaleType = Enum.ScaleType.Fit
		imagem.Parent = parent
		rounded(imagem, 8)
		return imagem
	end
	local viewport = Instance.new("ViewportFrame")
	viewport.Name = "Previa"
	viewport.Size = tamanho
	viewport.Position = posicao
	-- 1.0.8 (item 8): fundo um tom mais claro que o
	-- cartao, para o boneco DESCOLAR do fundo em vez de
	-- afundar nele.
	-- 1.1.0: mais um tom acima (56, 52, 78): com os
	-- modelos novos cheios de pecas escuras (Ninja,
	-- Hacker, mochilas pretas), o fundo antigo ainda
	-- engolia a silhueta.
	viewport.BackgroundColor3 = Color3.fromRGB(56, 52, 78)
	viewport.BorderSizePixel = 0
	viewport.Parent = parent
	rounded(viewport, 8)
	montarBoneco(viewport, id, deCostas)
	return viewport
end


-- Atualiza a faixa SEUS PERSONAGENS (1.0.5, item 12):
-- redesenha as duas previas 3D e os nomes a partir dos
-- atributos que o servidor mantem (SkinMonstro /
-- SkinVitima). Chamada a cada buildList: abrir a loja,
-- trocar de aba, comprar ou equipar refaz a faixa.
local function refreshShopSummary()
	for _, holder in ipairs({ summaryMonsterHolder, summaryVictimHolder }) do
		for _, child in ipairs(holder:GetChildren()) do
			child:Destroy()
		end
	end
	local monsterId = player:GetAttribute("SkinMonstro")
		or "MascaradoDoLago"
	local victimId = player:GetAttribute("SkinVitima") or "NENHUMA"
	criarPrevia(summaryMonsterHolder, monsterId, false,
		UDim2.fromScale(1, 1), UDim2.new(0, 0, 0, 0))
	criarPrevia(summaryVictimHolder,
		if victimId == "NENHUMA" then "Sobrevivente" else victimId,
		false, UDim2.fromScale(1, 1), UDim2.new(0, 0, 0, 0))
	summaryMonsterLabel.Text = "DE ASSASSINO:\n"
		.. (MONSTER_NAMES[monsterId] or monsterId)
	summaryVictimLabel.Text = "DE SOBREVIVENTE:\n"
		.. (SURVIVOR_NAMES[victimId] or victimId)
end

local entryFrames = {}
local function buildList()
	for _, frame in ipairs(entryFrames) do
		frame:Destroy()
	end
	table.clear(entryFrames)

	refreshShopSummary()
	coinsLabel.Text = "MOEDAS " .. formatCoins(myCoins())
	tabAssassins.BackgroundColor3 = if currentTab == "Assassinos"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)
	tabSurvivors.BackgroundColor3 = if currentTab == "Sobreviventes"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)
	tabItems.BackgroundColor3 = if currentTab == "Itens"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)
	tabProducts.BackgroundColor3 = if currentTab == "Produtos"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)

	local order = 0
	for _, entry in ipairs(CATALOG) do
		if entry.Aba == currentTab then
			order += 1
			-- CARD (1.0): previa visual a esquerda,
			-- nome/preco/PODER no meio e os botoes
			-- de ACAO e TESTAR a direita.
			local frame = Instance.new("Frame")
			frame.Name = "Item" .. entry.Id
			frame.Size = UDim2.new(1, -6, 0, 124)
			-- 1.0.4 (item 19): cartao com fundo um tom
			-- mais claro que o painel + contorno suave:
			-- a previa se destaca em vez de afundar.
			frame.BackgroundColor3 = Color3.fromRGB(36, 33, 48)
			frame.BackgroundTransparency = 0.05
			frame.BorderSizePixel = 0
			frame.LayoutOrder = order
			frame.Parent = listFrame
			rounded(frame, 8)
			stroke(frame, Color3.fromRGB(74, 68, 96), 1)

			local testavel = entry.Pronto
				and (entry.Tipo == "Monstro"
					or entry.Tipo == "Sobrevivente"
					or entry.Tipo == "Vitima")
			if entry.Tipo == "Produto" then
				-- Produto nao tem personagem: um simbolo
				-- grande ocupa o lugar da previa.
				local emoji = Instance.new("TextLabel")
				emoji.Size = UDim2.new(0, 92, 0, 108)
				emoji.Position = UDim2.new(0, 8, 0, 8)
				emoji.BackgroundColor3 = Color3.fromRGB(16, 15, 22)
				emoji.Text = if entry.Id == "DobroMoedas" then "⭐"
					elseif entry.Id == "ChanceMonstro" then "🎲"
					elseif entry.Id == "PacoteMoedas" then "🎁"
					else "👑"
				emoji.TextSize = 44
				emoji.Parent = frame
				rounded(emoji, 8)
			else
				criarPrevia(frame, entry.Id,
					entry.Tipo == "Mochila",
					UDim2.new(0, 92, 0, 108),
					UDim2.new(0, 8, 0, 8))
			end

			local nameLabel = Instance.new("TextLabel")
			nameLabel.Size = UDim2.new(1, -262, 0, 24)
			nameLabel.Position = UDim2.new(0, 112, 0, 6)
			nameLabel.BackgroundTransparency = 1
			nameLabel.Text = entry.Nome
			nameLabel.TextColor3 = BONE
			nameLabel.Font = Enum.Font.GothamBlack
			nameLabel.TextSize = 13
			nameLabel.TextXAlignment = Enum.TextXAlignment.Left
			nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
			nameLabel.Parent = frame

			local catLabel = Instance.new("TextLabel")
			catLabel.Size = UDim2.new(1, -262, 0, 18)
			catLabel.Position = UDim2.new(0, 112, 0, 32)
			catLabel.BackgroundTransparency = 1
			local catText = entry.Categoria
			if entry.Categoria == "MOEDAS" then
				catText = "MOEDINHAS - " .. (entry.Preco or 0)
			elseif entry.Categoria == "ROBUX" then
				catText = "PREMIUM (ROBUX)"
			end
			if entry.Detalhe then
				catText = catText .. " - " .. entry.Detalhe
			end
			catLabel.Text = catText
			catLabel.TextColor3 = if entry.Categoria == "MOEDAS"
				then GOLD elseif entry.Categoria == "ROBUX"
				then Color3.fromRGB(190, 150, 220) else Color3.fromRGB(150, 220, 160)
			catLabel.Font = Enum.Font.GothamBold
			catLabel.TextSize = 12
			catLabel.TextXAlignment = Enum.TextXAlignment.Left
			catLabel.TextTruncate = Enum.TextTruncate.AtEnd
			catLabel.Parent = frame

			-- O PODER dele, escrito (1.0).
			local powerLabel = Instance.new("TextLabel")
			powerLabel.Size = UDim2.new(1, -262, 0, 44)
			powerLabel.Position = UDim2.new(0, 112, 0, 56)
			powerLabel.BackgroundTransparency = 1
			powerLabel.Text = PODERES_TEXTO[entry.Id] or ""
			powerLabel.TextColor3 = Color3.fromRGB(150, 205, 245)
			powerLabel.Font = Enum.Font.GothamBold
			powerLabel.TextSize = 12
			powerLabel.TextXAlignment = Enum.TextXAlignment.Left
			powerLabel.TextYAlignment = Enum.TextYAlignment.Top
			powerLabel.TextWrapped = true
			powerLabel.Parent = frame

			local action = Instance.new("TextButton")
			action.Name = "Acao"
			action.Size = UDim2.new(0, 126, 0, 38)
			action.AnchorPoint = Vector2.new(1, 0)
			action.Position = UDim2.new(1, -8, 0, 12)
			action.BackgroundColor3 = Color3.fromRGB(46, 42, 56)
			action.Font = Enum.Font.GothamBlack
			action.TextSize = 12
			action.AutoButtonColor = true
			action.Parent = frame
			rounded(action, 8)

			local text, clickable = entryState(entry)
			action.Text = text
			action.TextColor3 = if clickable then BONE
				else Color3.fromRGB(160, 155, 165)
			if clickable then
				aoClicar(action, function()
					somLocal("Clique")
					entryAction(entry)
					task.delay(0.3, buildList)
				end)
			end

			if testavel then
				-- TESTAR (1.0): leva para a AREA DE
				-- TESTE com esta skin, sem cobrar nada.
				local testButton = Instance.new("TextButton")
				testButton.Name = "Testar"
				testButton.Size = UDim2.new(0, 126, 0, 32)
				testButton.AnchorPoint = Vector2.new(1, 0)
				testButton.Position = UDim2.new(1, -8, 0, 58)
				testButton.BackgroundColor3 = Color3.fromRGB(30, 62, 96)
				testButton.Text = "TESTAR"
				testButton.TextColor3 = BONE
				testButton.Font = Enum.Font.GothamBlack
				testButton.TextSize = 12
				testButton.AutoButtonColor = true
				testButton.Parent = frame
				rounded(testButton, 8)
				aoClicar(testButton, function()
					somLocal("Clique")
					powerEvent:FireServer("Teste:Entrar:" .. entry.Id
						.. ":" .. (if entry.Tipo == "Monstro"
							then "Monstro" else "Vitima"))
					classesPanel.Visible = false
				end)
			end

			table.insert(entryFrames, frame)
		end
	end
	listFrame.CanvasSize = UDim2.new(0, 0, 0, order * 130 + 6)
end

aoClicar(tabAssassins, function()
	somLocal("Clique")
	currentTab = "Assassinos"
	buildList()
end)
aoClicar(tabSurvivors, function()
	somLocal("Clique")
	currentTab = "Sobreviventes"
	buildList()
end)
aoClicar(tabItems, function()
	somLocal("Clique")
	currentTab = "Itens"
	buildList()
end)
aoClicar(tabProducts, function()
	somLocal("Clique")
	currentTab = "Produtos"
	buildList()
end)
-- ==========================================
-- INVENTARIO (0.9.2): a COLECAO do jogador
-- So entra o que ele JA TEM (desbloqueado), lendo os
-- mesmos atributos que a LOJA e o servidor usam.
-- Sem preco e sem cadeado: quem nao tem, nem aparece.
-- Equipar manda o mesmo pedido da loja (o servidor
-- valida tudo de novo, como sempre).
-- ==========================================
local inventoryPanel = Instance.new("Frame")
inventoryPanel.Name = "PainelInventario"
inventoryPanel.Size = UDim2.new(0, 470, 0, 400)
inventoryPanel.AnchorPoint = Vector2.new(0.5, 0.5)
inventoryPanel.Position = UDim2.new(0.5, 0, 0.5, 0)
inventoryPanel.BackgroundColor3 = PANEL_COLOR
inventoryPanel.BackgroundTransparency = 0.06
inventoryPanel.BorderSizePixel = 0
inventoryPanel.Visible = false
inventoryPanel.Parent = gui
rounded(inventoryPanel, 12)
stroke(inventoryPanel, BLUE, 2)
local inventoryLimit = Instance.new("UISizeConstraint")
inventoryLimit.MaxSize = Vector2.new(470, 400)
inventoryLimit.MinSize = Vector2.new(300, 300)
inventoryLimit.Parent = inventoryPanel
local inventoryScale = Instance.new("UIScale")
inventoryScale.Parent = inventoryPanel
registrarAjuste(inventoryScale, 470, 400)
ajustarPaineis()

local inventoryTitle = Instance.new("TextLabel")
inventoryTitle.Size = UDim2.new(1, -50, 0, 34)
inventoryTitle.Position = UDim2.new(0, 12, 0, 4)
inventoryTitle.BackgroundTransparency = 1
inventoryTitle.Text = "INVENTÁRIO"
inventoryTitle.TextColor3 = BONE
inventoryTitle.Font = Enum.Font.Creepster
inventoryTitle.TextSize = 24
inventoryTitle.TextXAlignment = Enum.TextXAlignment.Left
inventoryTitle.Parent = inventoryPanel

local inventoryClose = Instance.new("TextButton")
inventoryClose.Name = "FecharInventario"
inventoryClose.Size = UDim2.new(0, 34, 0, 30)
inventoryClose.AnchorPoint = Vector2.new(1, 0)
inventoryClose.Position = UDim2.new(1, -8, 0, 6)
inventoryClose.BackgroundColor3 = Color3.fromRGB(60, 26, 32)
inventoryClose.Text = "X"
inventoryClose.TextColor3 = BONE
inventoryClose.Font = Enum.Font.GothamBlack
inventoryClose.TextSize = 14
inventoryClose.AutoButtonColor = true
inventoryClose.Parent = inventoryPanel
rounded(inventoryClose, 8)

local inventoryList = Instance.new("ScrollingFrame")
inventoryList.Name = "ListaInventario"
inventoryList.Size = UDim2.new(1, -24, 1, -58)
inventoryList.Position = UDim2.new(0, 12, 0, 46)
inventoryList.BackgroundTransparency = 1
inventoryList.BorderSizePixel = 0
inventoryList.ScrollBarThickness = 5
inventoryList.CanvasSize = UDim2.new(0, 0, 0, 0)
inventoryList.Parent = inventoryPanel
local inventoryLayout = Instance.new("UIListLayout")
inventoryLayout.Padding = UDim.new(0, 6)
inventoryLayout.SortOrder = Enum.SortOrder.LayoutOrder
inventoryLayout.Parent = inventoryList

local invFrames = {}
local invOrder = 0
local invHeight = 0

-- 1.0.2 (bug da 1.0): declaracao antecipada. O botao de
-- acao das linhas do inventario agenda
-- "task.delay(0,3, buildInventory)" ANTES da definicao
-- da funcao neste arquivo; sem esta declaracao, a
-- referencia resolvia para um global nil e o clique
-- estourava erro (o inventario nao atualizava depois
-- de equipar/comprar por ele).
local buildInventory

local function invAddSection(text)
	invOrder += 1
	invHeight += 32
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -6, 0, 26)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = GOLD
	label.Font = Enum.Font.GothamBlack
	label.TextSize = 13
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.LayoutOrder = invOrder
	label.Parent = inventoryList
	table.insert(invFrames, label)
end

-- Linha da colecao: nome + detalhe + botao opcional.
-- Sem acao (acao = nil), o botao vira so um selo
-- (ex.: os raios de velocidade, que sao automaticos).
-- Linha da colecao: nome + detalhe + botao opcional.
-- Sem acao (acao = nil), o botao vira so um selo
-- (ex.: os raios de velocidade, que sao automaticos).
-- 1.0: com previewId, a linha ganha a PREVIA VISUAL do
-- personagem (o mesmo bonequinho dos cards da loja,
-- menorzinho) e fica mais alta; sem, e a linha simples.
local function invAddRow(nome, detalhe, botaoTexto, acao, previewId)
	invOrder += 1
	local comPrevia = previewId ~= nil
	invHeight += if comPrevia then 88 else 58
	local frame = Instance.new("Frame")
	frame.Name = "ItemInventario"
	frame.Size = UDim2.new(1, -6, 0, if comPrevia then 82 else 52)
	-- 1.0.4 (item 19): mesmo destaque dos cartoes da LOJA.
	frame.BackgroundColor3 = Color3.fromRGB(36, 33, 48)
	frame.BackgroundTransparency = 0.05
	frame.BorderSizePixel = 0
	frame.LayoutOrder = invOrder
	frame.Parent = inventoryList
	rounded(frame, 8)
	stroke(frame, Color3.fromRGB(74, 68, 96), 1)

	local textoX = 10
	if comPrevia then
		local deCostas = previewId:sub(1, 7) == "Mochila"
			or previewId:sub(1, 6) == "Mirror"
		criarPrevia(frame, previewId, deCostas,
			UDim2.new(0, 62, 0, 66), UDim2.new(0, 8, 0, 8))
		textoX = 82
	end

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, -(textoX + 138), 0, 24)
	nameLabel.Position = UDim2.new(0, textoX, 0, 4)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = nome
	nameLabel.TextColor3 = BONE
	nameLabel.Font = Enum.Font.GothamBlack
	nameLabel.TextSize = 13
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
	nameLabel.Parent = frame

	local detailLabel = Instance.new("TextLabel")
	detailLabel.Size = UDim2.new(1, -(textoX + 138), 0, 18)
	detailLabel.Position = UDim2.new(0, textoX, 0, 28)
	detailLabel.BackgroundTransparency = 1
	detailLabel.Text = detalhe
	detailLabel.TextColor3 = Color3.fromRGB(178, 172, 160)
	detailLabel.Font = Enum.Font.GothamBold
	detailLabel.TextSize = 12
	detailLabel.TextXAlignment = Enum.TextXAlignment.Left
	detailLabel.TextTruncate = Enum.TextTruncate.AtEnd
	detailLabel.Parent = frame

	if botaoTexto then
		local action = Instance.new("TextButton")
		action.Name = "Acao"
		action.Size = UDim2.new(0, 126, 0, 36)
		action.AnchorPoint = Vector2.new(1, 0.5)
		action.Position = UDim2.new(1, -8, 0.5, 0)
		action.BackgroundColor3 = Color3.fromRGB(46, 42, 56)
		action.Font = Enum.Font.GothamBlack
		action.TextSize = 12
		action.Text = botaoTexto
		action.AutoButtonColor = acao ~= nil
		action.TextColor3 = if acao then BONE
			else Color3.fromRGB(160, 155, 165)
		action.Parent = frame
		rounded(action, 8)
		if acao then
			aoClicar(action, function()
				somLocal("Clique")
				acao()
				task.delay(0.3, buildInventory)
			end)
		end
	end

	table.insert(invFrames, frame)
end

buildInventory = function()
	for _, frame in ipairs(invFrames) do
		frame:Destroy()
	end
	table.clear(invFrames)
	invOrder = 0
	invHeight = 0

	local equippedVictim = player:GetAttribute("SkinVitima") or "NENHUMA"
	local equippedMonster = player:GetAttribute("SkinMonstro")
	local equippedPack = player:GetAttribute("MochilaEquipada") or "NENHUMA"
	local tester = player:GetAttribute("Testador") == true
	local function unlocked(attribute)
		return player:GetAttribute(attribute) == true
	end

	-- 1.0.5 (item 12): SEUS PERSONAGENS logo no topo --
	-- as DUAS skins equipadas com previa 3D, para o
	-- jogador ver quem ele vai virar (assassino ou
	-- sobrevivente) sem entrar na partida. As listas
	-- completas continuam nas secoes abaixo.
	invAddSection("SEUS PERSONAGENS")
	local eqMonsterId = equippedMonster or "MascaradoDoLago"
	invAddRow("DE ASSASSINO: "
			.. (MONSTER_NAMES[eqMonsterId] or eqMonsterId),
		"é quem você vira quando a roleta te escolhe",
		"✓ EQUIPADO", nil, eqMonsterId)
	invAddRow("DE SOBREVIVENTE: "
			.. (SURVIVOR_NAMES[equippedVictim] or equippedVictim),
		"é você fugindo, salvando e consertando",
		"✓ EQUIPADO", nil,
		if equippedVictim == "NENHUMA" then "Sobrevivente"
			else equippedVictim)

	-- SOBREVIVENTES que ele tem (com o poder de cada um).
	invAddSection("SOBREVIVENTES")
	local function survivorRow(id, nome, detalhe)
		local equipped = equippedVictim == id
			or (id == "Sobrevivente" and equippedVictim == "NENHUMA")
		invAddRow(nome, detalhe,
			if equipped then "✓ EQUIPADO" else "EQUIPAR",
			function() powerEvent:FireServer("Vitima:" .. id) end, id)
	end
	survivorRow("Sobrevivente", "Sobrevivente", "seu avatar • sem poder especial")
	survivorRow("InclusaoTEA", "Inclusão TEA", "⚡ Foco Calmo")
	if (player:GetAttribute("RodadasJogadasTotal") or 0) >= 3 then
		survivorRow("Atleta", "Atleta XR7", "⚡ Disparada")
	end
	if (player:GetAttribute("ResgatesTotal") or 0) >= 1 then
		survivorRow("Militar", "Militar Extremo", "⚡ Escudo Tático")
	end
	if unlocked("SkinSkatistaNeonDesbloqueada") then
		survivorRow("SkatistaNeon", "Skatista Neon", "⚡ Dash de Skate")
	end
	if unlocked("SkinAnjoDesbloqueada") then
		survivorRow("Anjo", "Anjo Guerreiro Medieval", "⚡ Bênção")
	end
	if unlocked("SkinPirataDesbloqueada") then
		survivorRow("Pirata", "Pirata", "⚡ Mapa do Tesouro")
	end
	if unlocked("SkinAstronautaDesbloqueada") then
		survivorRow("Astronauta", "Astronauta", "⚡ Pulo Lunar")
	end
	if unlocked("SkinNinjaNeonDesbloqueada") then
		survivorRow("NinjaNeon", "Ninja Neon", "⚡ Fumaça")
	end
	if unlocked("SkinGuardiaoBrancoDesbloqueada") then
		survivorRow("GuardiaoBranco", "Guardião Branco", "⚡ Investida do Escudo")
	end

	-- ASSASSINOS que ele tem.
	invAddSection("ASSASSINOS")
	local function monsterRow(id, nome, detalhe)
		invAddRow(nome, detalhe,
			if equippedMonster == id then "✓ EQUIPADO" else "EQUIPAR",
			function() powerEvent:FireServer("Skin:" .. id) end, id)
	end
	monsterRow("MascaradoDoLago", "Mascarado do Lago", "o clássico do lago")
	if unlocked("SkinEspantalhoDesbloqueada") then
		monsterRow("EspantalhoDaColheita", "Espantalho da Colheita", "a foice da colheita")
	end
	if unlocked("SkinVampiraDesbloqueada")
		or unlocked("SkinVampiraDaLuaDesbloqueada") then
		monsterRow("VampiraDaLua", "Vampira da Lua", "a dama da noite")
	end
	if unlocked("SkinPalhacoDaNeblinaDesbloqueada") then
		monsterRow("PalhacoDaNeblina", "Palhaço da Neblina", "o riso na névoa")
	end
	if unlocked("SkinVerdeDesbloqueada")
		or unlocked("SkinVerdeNatalinoDesbloqueada") then
		monsterRow("VerdeNatalino", "Green", "o terror do Natal")
	end
	if unlocked("SkinOgroSombrioDesbloqueada") then
		monsterRow("OgroSombrio", "Ogro Sombrio", "o grandão da floresta")
	end
	if unlocked("SkinHackerX1Desbloqueada") then
		monsterRow("HackerX1", "Hacker X1", "o glitch raro")
	end

	-- MOCHILAS que ele tem.
	invAddSection("MOCHILAS")
	local function packRow(id, nome, detalhe)
		invAddRow(nome, detalhe,
			if equippedPack == id then "✓ EQUIPADA" else "EQUIPAR",
			function() powerEvent:FireServer("EquiparMochila:" .. id) end, id)
	end
	local hasPack = false
	if unlocked("MochilaCameraDesbloqueada") then
		packRow("MochilaCamera", "Mochila Câmera", "visão traseira • evento de Natal")
		hasPack = true
	end
	if unlocked("MochilaRetrovisorDesbloqueada") or tester then
		packRow("MochilaRetrovisor", "Mochila Retrovisor (telinha)", "visão traseira")
		hasPack = true
	end
	if unlocked("MirrorDesbloqueada") or tester then
		packRow("MirrorBranca", "Mirror Backpack BRANCA", "visão traseira • lendária")
		packRow("MirrorPreta", "Mirror Backpack PRETA", "visão traseira • lendária")
		hasPack = true
	end
	if not hasPack then
		invAddRow("Nenhuma mochila ainda",
			"jogue o evento de Natal e ganhe a Câmera grátis", nil, nil)
	end

	-- EXTRAS que ele tem.
	invAddSection("EXTRAS")
	invAddRow("Raios de Velocidade",
		"raios amarelos na supervelocidade e na Disparada do Atleta",
		"JÁ É SUA", nil)

	inventoryList.CanvasSize = UDim2.new(0, 0, 0, invHeight + 6)
end

-- Inventario aberto acompanha desbloqueios ao vivo.
for _, attributeName in ipairs({
	"SkinVitima", "SkinMonstro", "MochilaEquipada", "Testador",
	"RodadasJogadasTotal", "ResgatesTotal",
	"SkinEspantalhoDesbloqueada", "SkinVampiraDesbloqueada",
	"SkinPalhacoDaNeblinaDesbloqueada", "SkinOgroSombrioDesbloqueada",
	"SkinVerdeDesbloqueada", "SkinHackerX1Desbloqueada",
	"SkinSkatistaNeonDesbloqueada", "SkinAnjoDesbloqueada",
	"SkinPirataDesbloqueada", "SkinAstronautaDesbloqueada",
	"SkinNinjaNeonDesbloqueada", "SkinGuardiaoBrancoDesbloqueada",
	"MochilaCameraDesbloqueada", "MochilaRetrovisorDesbloqueada",
	"MirrorDesbloqueada",
}) do
	player:GetAttributeChangedSignal(attributeName):Connect(function()
		if inventoryPanel.Visible then buildInventory() end
	end)
end

aoClicar(inventoryClose, function()
	somLocal("Clique")
	inventoryPanel.Visible = false
	setFundoHUD(true)
end)
aoClicar(inventoryButton, function()
	if not inLobby() then return end
	inventoryPanel.Visible = not inventoryPanel.Visible
	if inventoryPanel.Visible then
		somLocal("AbrirLoja")
		classesPanel.Visible = false
		setFundoHUD(false)
		buildInventory()
	else
		setFundoHUD(true)
	end
end)

aoClicar(closeButton, function()
	somLocal("Clique")
	classesPanel.Visible = false
	setFundoHUD(true)
end)
aoClicar(classesButton, function()
	if not inLobby() then return end
	classesPanel.Visible = not classesPanel.Visible
	if classesPanel.Visible then
		somLocal("AbrirLoja")
		inventoryPanel.Visible = false
		setFundoHUD(false)
		buildList()
	else
		setFundoHUD(true)
	end
end)

-- Atualiza o painel quando moedas ou desbloqueios mudam.
player:GetAttributeChangedSignal("SkinMonstro"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinVampiraDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinEspantalhoDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("MissoesConcluidasTotal"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinVerdeDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinHackerX1Desbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinPalhacoDaNeblinaDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinOgroSombrioDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("MirrorDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("MochilaCameraDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("MochilaRetrovisorDesbloqueada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("LoginEventoDias"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("LoginEventoPartidas"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("Testador"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("MochilaEquipada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinVitima"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
-- Progresso e desbloqueios das skins de sobrevivente (0.9.2).
for _, attributeName in ipairs({
	"RodadasJogadasTotal", "ResgatesTotal",
	"SkinSkatistaNeonDesbloqueada", "SkinAnjoDesbloqueada",
	"SkinPirataDesbloqueada", "SkinAstronautaDesbloqueada",
	"SkinNinjaNeonDesbloqueada", "SkinGuardiaoBrancoDesbloqueada",
}) do
	player:GetAttributeChangedSignal(attributeName):Connect(function()
		if classesPanel.Visible then buildList() end
	end)
end
task.spawn(function()
	local stats = player:WaitForChild("leaderstats", 10)
	local coins = stats and stats:WaitForChild("Moedas", 10)
	if coins then
		refreshCoinPill()
		coins.Changed:Connect(function()
			-- Moeda mudou: a pilula do topo atualiza na
			-- hora, em qualquer tela (lobby ou partida).
			refreshCoinPill()
			if classesPanel.Visible then buildList() end
		end)
	end
end)

-- ==========================================
-- BOTAO ESPELHO (mochilas na partida)
-- Liga/desliga a VISAO TRASEIRA: a camera vai para a
-- frente do personagem olhando para tras dele, entao da
-- para ver quem vem pelas costas. Desliga sozinho se a
-- rodada acabar ou a mochila for guardada.
-- ==========================================
local mirrorOn = false

local mirrorButton = Instance.new("TextButton")
mirrorButton.Name = "BotaoEspelho"
mirrorButton.Size = UDim2.new(0, 92, 0, 40)
mirrorButton.AnchorPoint = Vector2.new(1, 1)
mirrorButton.Position = UDim2.new(1, -18, 1, -196)
mirrorButton.BackgroundColor3 = PANEL_COLOR
mirrorButton.BackgroundTransparency = 0.12
mirrorButton.Text = "🪞 ESPELHO"
mirrorButton.TextColor3 = BONE
mirrorButton.Font = Enum.Font.GothamBlack
mirrorButton.TextSize = 12
mirrorButton.AutoButtonColor = true
mirrorButton.Visible = false
mirrorButton.Parent = gui
rounded(mirrorButton, 9)
stroke(mirrorButton, BLUE, 2)

local function stopMirror()
	mirrorOn = false
	mirrorButton.Text = "🪞 ESPELHO"
	-- 1.0.3: devolver CameraType Custom + o proprio
	-- Humanoid faz o CameraMode valer de novo -- e o
	-- CameraMode e a ESCOLHA DE CAMERA do jogador
	-- (terceira ou primeira, script de Poderes). Nada
	-- muda aqui: o espelho ja devolvia do jeito certo.
	local camera = Workspace.CurrentCamera
	local character = player.Character
	local humanoid = character
		and character:FindFirstChildOfClass("Humanoid")
	if camera and humanoid then
		camera.CameraType = Enum.CameraType.Custom
		camera.CameraSubject = humanoid
	end
end

local function mirrorUsable()
	local role = player:GetAttribute("Papel")
	local state = player:GetAttribute("Estado")
	return role == "FUGITIVO"
		and (state == "NORMAL" or state == "FERIDO")
		and (player:GetAttribute("MochilaEquipada") or "NENHUMA") ~= "NENHUMA"
end

aoClicar(mirrorButton, function()
	if not mirrorUsable() then return end
	if mirrorOn then
		stopMirror()
	else
		mirrorOn = true
		mirrorButton.Text = "🪞 OLHANDO!"
	end
end)

-- Enquanto o espelho esta ligado, a camera fica virada
-- para tras do personagem a cada quadro.
RunService.RenderStepped:Connect(function()
	mirrorButton.Visible = mirrorUsable()
	if not mirrorOn then return end
	if not mirrorUsable() then
		stopMirror()
		return
	end
	local character = player.Character
	local root = character
		and character:FindFirstChild("HumanoidRootPart")
	local camera = Workspace.CurrentCamera
	if not root or not camera then return end
	camera.CameraType = Enum.CameraType.Scriptable
	local eye = root.Position + Vector3.new(0, 3, 0)
	local behind = eye - root.CFrame.LookVector * 12
	camera.CFrame = CFrame.new(eye, behind)
end)

-- ==========================================
-- PAINEL DO LOGIN DIARIO DE NATAL (lobby, 0.8)
-- Calendario simples do evento: dias de login, a
-- recompensa de hoje e a barrinha de progresso para
-- a Mochila Camera gratis. Na 0.9.2 a meta virou
-- DUPLA: 12 dias de login E 3 partidas no evento;
-- o painel mostra os dois progressos. Quem manda
-- nos numeros e o SERVIDOR (atributos Login*).
-- So aparece no lobby e com o evento valendo.
-- ==========================================
local LOGIN_META = 12
local LOGIN_PARTIDAS_META = 3

-- 1.0.4 (diretriz TELA LIMPA): o painel do evento NAO
-- fica mais aberto na tela o tempo todo -- virou um
-- ICONE 🎄 na coluna da esquerda (abaixo do icone da
-- roleta de premios); clicar abre este painelzinho ao
-- lado do icone, e o X fecha. O lobby fica livre para
-- ver o cenario e os personagens.
local refreshLoginPanel -- definida logo abaixo do painel
local loginAberto = false
local loginButton = Instance.new("TextButton")
loginButton.Name = "BotaoLoginNatal"
loginButton.Size = UDim2.fromOffset(56, 56)
loginButton.Position = UDim2.new(0, 12, 0, 132)
loginButton.BackgroundColor3 = PANEL_COLOR
loginButton.BackgroundTransparency = 0.08
loginButton.Text = "🎄"
loginButton.TextSize = 28
loginButton.Visible = false
loginButton.Parent = gui
rounded(loginButton, 14)
stroke(loginButton, Color3.fromRGB(46, 110, 60), 1.5)
aoClicar(loginButton, function()
	somLocal("Clique")
	loginAberto = not loginAberto
	refreshLoginPanel()
end)

local loginPanel = Instance.new("Frame")
loginPanel.Name = "PainelLoginNatal"
loginPanel.Size = UDim2.new(0, 198, 0, 128)
loginPanel.Position = UDim2.new(0, 76, 0, 132)
loginPanel.BackgroundColor3 = PANEL_COLOR
loginPanel.BackgroundTransparency = 0.12
loginPanel.BorderSizePixel = 0
loginPanel.Visible = false
loginPanel.Parent = gui
rounded(loginPanel, 8)
stroke(loginPanel, Color3.fromRGB(46, 110, 60), 2)

local loginClose = Instance.new("TextButton")
loginClose.Name = "FecharLoginNatal"
loginClose.Size = UDim2.fromOffset(24, 24)
loginClose.AnchorPoint = Vector2.new(1, 0)
loginClose.Position = UDim2.new(1, -4, 0, 4)
loginClose.BackgroundColor3 = Color3.fromRGB(52, 30, 36)
loginClose.Text = "✖"
loginClose.TextColor3 = Color3.fromRGB(240, 200, 200)
loginClose.Font = Enum.Font.GothamBlack
loginClose.TextSize = 11
loginClose.Parent = loginPanel
rounded(loginClose, 6)
aoClicar(loginClose, function()
	somLocal("Clique")
	loginAberto = false
	refreshLoginPanel()
end)

local loginTitle = Instance.new("TextLabel")
loginTitle.Size = UDim2.new(1, -36, 0, 22)
loginTitle.Position = UDim2.new(0, 7, 0, 3)
loginTitle.BackgroundTransparency = 1
loginTitle.Text = "🎄 LOGIN DE NATAL"
loginTitle.TextColor3 = BONE
loginTitle.Font = Enum.Font.GothamBlack
loginTitle.TextSize = 13
loginTitle.TextXAlignment = Enum.TextXAlignment.Left
loginTitle.Parent = loginPanel

local loginDays = Instance.new("TextLabel")
loginDays.Size = UDim2.new(1, -14, 0, 18)
loginDays.Position = UDim2.new(0, 7, 0, 26)
loginDays.BackgroundTransparency = 1
loginDays.Text = "Dias de login: 0/" .. LOGIN_META
loginDays.TextColor3 = BONE
loginDays.Font = Enum.Font.GothamBold
loginDays.TextSize = 12
loginDays.TextXAlignment = Enum.TextXAlignment.Left
loginDays.Parent = loginPanel

local loginMatches = Instance.new("TextLabel")
loginMatches.Size = UDim2.new(1, -14, 0, 18)
loginMatches.Position = UDim2.new(0, 7, 0, 44)
loginMatches.BackgroundTransparency = 1
loginMatches.Text = "Partidas no evento: 0/" .. LOGIN_PARTIDAS_META
loginMatches.TextColor3 = BONE
loginMatches.Font = Enum.Font.GothamBold
loginMatches.TextSize = 12
loginMatches.TextXAlignment = Enum.TextXAlignment.Left
loginMatches.Parent = loginPanel

local loginReward = Instance.new("TextLabel")
loginReward.Size = UDim2.new(1, -14, 0, 18)
loginReward.Position = UDim2.new(0, 7, 0, 62)
loginReward.BackgroundTransparency = 1
loginReward.Text = ""
loginReward.TextColor3 = GOLD
loginReward.Font = Enum.Font.GothamBold
loginReward.TextSize = 12
loginReward.TextXAlignment = Enum.TextXAlignment.Left
loginReward.Parent = loginPanel

local loginBarBack = Instance.new("Frame")
loginBarBack.Size = UDim2.new(1, -14, 0, 10)
loginBarBack.Position = UDim2.new(0, 7, 0, 84)
loginBarBack.BackgroundColor3 = Color3.fromRGB(30, 27, 38)
loginBarBack.BorderSizePixel = 0
loginBarBack.Parent = loginPanel
rounded(loginBarBack, 5)

local loginBarFill = Instance.new("Frame")
loginBarFill.Name = "Progresso"
loginBarFill.Size = UDim2.new(0, 0, 1, 0)
loginBarFill.BackgroundColor3 = Color3.fromRGB(52, 150, 74)
loginBarFill.BorderSizePixel = 0
loginBarFill.Parent = loginBarBack
rounded(loginBarFill, 5)

local loginPack = Instance.new("TextLabel")
loginPack.Size = UDim2.new(1, -14, 0, 26)
loginPack.Position = UDim2.new(0, 7, 0, 98)
loginPack.BackgroundTransparency = 1
loginPack.Text = "🎒 12 dias + 3 partidas = Mochila Câmera GRÁTIS"
loginPack.TextColor3 = BONE
loginPack.Font = Enum.Font.GothamBold
loginPack.TextSize = 11
loginPack.TextXAlignment = Enum.TextXAlignment.Left
loginPack.TextWrapped = true
loginPack.Parent = loginPanel

refreshLoginPanel = function()
	local dias = player:GetAttribute("LoginEventoDias") or 0
	local partidas = player:GetAttribute("LoginEventoPartidas") or 0
	loginDays.Text = "Dias de login: " .. dias .. "/" .. LOGIN_META
	loginMatches.Text = "Partidas no evento: " .. partidas .. "/" .. LOGIN_PARTIDAS_META
	local ganho = player:GetAttribute("LoginRecompensaHoje") or 0
	if player:GetAttribute("LoginHojeColetado") == true and ganho > 0 then
		loginReward.Text = "Hoje: +" .. ganho .. " moedas ✔"
	else
		loginReward.Text = "Entre todo dia e ganhe moedas!"
	end
	-- Barrinha = media dos dois progressos (login e partidas).
	local progresso = (math.clamp(dias / LOGIN_META, 0, 1)
		+ math.clamp(partidas / LOGIN_PARTIDAS_META, 0, 1)) / 2
	loginBarFill.Size = UDim2.new(progresso, 0, 1, 0)
	if player:GetAttribute("MochilaCameraDesbloqueada") == true then
		loginPack.Text = "🎒 Mochila Câmera: SUA! Equipa na aba ITENS"
	elseif dias >= LOGIN_META then
		loginPack.Text = "🎒 Login completo! Faltam as partidas: "
			.. partidas .. "/" .. LOGIN_PARTIDAS_META
	elseif partidas >= LOGIN_PARTIDAS_META then
		loginPack.Text = "🎒 Partidas completas! Faltam os dias: "
			.. dias .. "/" .. LOGIN_META
	else
		loginPack.Text = "🎒 12 dias + 3 partidas = Mochila Câmera GRÁTIS"
	end
	local eventoVisivel = inLobby()
		and player:GetAttribute("LoginEventoAtivo") == true
	loginButton.Visible = eventoVisivel
	loginPanel.Visible = eventoVisivel and loginAberto
end

player:GetAttributeChangedSignal("LoginEventoDias"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginEventoPartidas"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginEventoAtivo"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginRecompensaHoje"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginHojeColetado"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("MochilaCameraDesbloqueada"):Connect(refreshLoginPanel)

-- ==========================================
-- BOTAO AFK (1.0.4, item 18): Ligado, o jogador NAO
-- entra na proxima partida (fica no lobby assistindo);
-- o servidor respeita o atributo AFK ao montar a
-- lista de participantes. O texto do botao mostra o
-- estado atual.
-- 1.0.8 (item 6C, relato do Junior): no CELULAR o
-- botao "so mostrava DESLIGADO" e nao alternava ao
-- tocar. O caminho logico estava integro (clique ->
-- AlternarAFK -> atributo -> texto); o problema era a
-- ZONA DO TOQUE: ele morava no canto inferior
-- esquerdo, exatamente onde o celular poe o JOYSTICK
-- virtual -- o toque caia no joystick e nunca chegava
-- no botao. Correcoes:
-- (a) o botao SUBIU para a coluna da esquerda, em
--     (0, 12, 0, 204): abaixo do botao da roleta
--     (y 52..108) e do icone do login de Natal
--     (y 132..188), fora da zona do joystick e longe
--     dos botoes de baixo (ASSISTIR/LOJA/INVENTARIO);
-- (b) alem do MouseButton1Click, o clique agora
--     tambem escuta o evento Activated, que e o sinal
--     de toque/clique unificado do Roblox (o
--     MouseButton1Click sozinho e falho em telas de
--     toque);
-- (c) ZIndex 10, acima dos vizinhos da coluna.
-- 1.0.9: o (b) da 1.0.8 ligou os dois sinais SEM
-- trava e criou o bug do toque duplo (ver a nota no
-- aoClicar e na conexao do botao, logo abaixo).
-- ==========================================
local afkButton = Instance.new("TextButton")
afkButton.Name = "BotaoAFK"
afkButton.AnchorPoint = Vector2.new(0, 0)
afkButton.Position = UDim2.new(0, 12, 0, 204)
afkButton.Size = UDim2.fromOffset(132, 40)
afkButton.ZIndex = 10
afkButton.BackgroundColor3 = Color3.fromRGB(24, 20, 34)
afkButton.BackgroundTransparency = 0.08
afkButton.Text = "AFK: DESLIGADO"
afkButton.TextColor3 = BONE
afkButton.Font = Enum.Font.GothamBlack
afkButton.TextSize = 12
afkButton.Visible = false
afkButton.Parent = gui
rounded(afkButton, 10)
stroke(afkButton, Color3.fromRGB(120, 116, 140), 1.5)
local function refreshAfkButton()
	local ligado = player:GetAttribute("AFK") == true
	afkButton.Text = if ligado then "AFK: LIGADO 💤" else "AFK: DESLIGADO"
	afkButton.BackgroundColor3 = if ligado
		then Color3.fromRGB(90, 70, 30) else Color3.fromRGB(24, 20, 34)
end
local function alternarAfk()
	somLocal("Clique")
	powerEvent:FireServer("AlternarAFK")
end
-- 1.0.9 (item 7, O BUG DO AFK): na 1.0.8 o botao
-- escutava MouseButton1Click E Activated direto na
-- alternancia, SEM trava: um toque so disparava os
-- dois sinais, o servidor alternava DUAS vezes
-- (ligou+desligou no mesmo aperto) e o AFK parecia
-- nao funcionar de jeito nenhum. Agora passa pelo
-- aoClicar (trava de 0,35s): um toque = uma troca.
aoClicar(afkButton, alternarAfk)
player:GetAttributeChangedSignal("AFK"):Connect(refreshAfkButton)
refreshAfkButton()

-- ==========================================
-- BOLA DE NEVE DO LOBBY (1.0.9, acrescimo C --
-- ideia do Theo; 1.0.10: redesenho SEM botao,
-- pedido da familia)
-- ==========================================
-- A bolinha NAO tem mais botao na tela: ela fica
-- nos montinhos de neve espalhados pela praca.
-- O jogador pega no montinho (prompt PEGAR do
-- servidor) e fica com a bola NA MAO (atributo
-- ComBola + visual no servidor). Com a bola na
-- mao, o toque/clique NO MUNDO arremessa: a mira
-- sai da camera pelo ponto tocado, com raycast
-- para a bolinha "bater" no que estiver na frente
-- (chao, parede, amiguinho). Quem valida, consome
-- a bola e desenha o voo para todos e o SERVIDOR
-- (comando "BolaDeNeve" no handler de poderes; o
-- efeito "BolaDeNeveFx" e desenhado pelo
-- Poderes.client). Sem dano, sem efeito em
-- jogabilidade. Na partida e no teste o servidor
-- limpa a bola -- aqui o toque simplesmente nao
-- arremessa fora do lobby.
local function arremessarBola(posicaoToque, ehMundo)
	if player:GetAttribute("ComBola") ~= true then return end
	if not inLobby() then return end
	if player:GetAttribute("EmTeste") == true then return end
	local camera = Workspace.CurrentCamera
	if not camera then return end
	-- 1.3.0 (A bola de neve "nao pegava/nao acertava"):
	-- o TouchTapInWorld entrega a posicao NO MUNDO
	-- (Vector3 do ponto tocado), mas esta funcao tratava
	-- TODO argumento como coordenada de TELA e jogava
	-- posicao.X/posicao.Y (coordenadas do mundo!) no
	-- ScreenPointToRay -- o raio saia para um lugar
	-- qualquer e a bola voava para longe do amiguinho,
	-- principalmente no celular, onde esse e o caminho
	-- de toque que funciona. Com ehMundo, o destino e a
	-- propria posicao tocada (o servidor limita o
	-- alcance e desenha o voo ate ela).
	if ehMundo then
		powerEvent:FireServer("BolaDeNeve", posicaoToque)
		return
	end
	local ray = camera:ScreenPointToRay(posicaoToque.X, posicaoToque.Y)
	local destino = ray.Origin + ray.Direction * 45
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	if player.Character then
		params.FilterDescendantsInstances = { player.Character }
	end
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * 60, params)
	if hit then destino = hit.Position end
	powerEvent:FireServer("BolaDeNeve", destino)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	-- Toque em botao da tela chega como gameProcessed:
	-- so vale o toque/clique no MUNDO. E so com a
	-- bola na mao (ComBola), pega no montinho.
	-- MOUSE: mantem a protecao gameProcessed (clique em
	-- botao nao arremessa). TOQUE: NAO retorna aqui --
	-- no celular quase todo toque no mundo chega como
	-- gameProcessed (camera/controles), e o arremesso
	-- nunca saia (relato da familia na 1.0.10). Quem
	-- cobre o toque e o TouchTap logo abaixo, que ja
	-- ignora toques em elementos de GUI.
	if gameProcessed then return end
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
	arremessarBola(input.Position)
end)

-- TOQUE no celular: o TouchTap dispara no toque curto
-- sobre o mundo e NAO dispara quando o toque cai num
-- elemento de GUI (botao/painel) -- e o caminho que
-- faltava para o arremesso funcionar no celular.
UserInputService.TouchTap:Connect(function(touchPositions, gameProcessedEvent)
	if gameProcessedEvent then return end
	local posicao = touchPositions[1]
	if posicao then
		arremessarBola(posicao)
	end
end)

-- 1.2.0 (item 2, auditoria da bola de neve): SEGUNDO
-- caminho de toque, independente do TouchTap -- o
-- TouchTapInWorld dispara quando o toque cai numa
-- superficie do MUNDO (ele ja nasce sabendo que nao
-- foi interface: o segundo retorno e "processado por
-- UI"). Nos testes da familia o ciclo pegar/segurar/
-- mirar/jogar "nao completava" no celular; com dois
-- caminhos de toque, um cobre os casos que o outro
-- perde (arrastar minimo de camera, toque que o
-- controle padrao marca como processado). Disparo em
-- dobro e inofensivo: o servidor consome a bola no
-- primeiro arremesso (ComBola volta a false) e ignora
-- o segundo, e a recarga de 1s segura o resto.
UserInputService.TouchTapInWorld:Connect(function(posicao, processadoPorUI)
	if processadoPorUI then return end
	-- 1.3.0: posicao aqui e Vector3 de MUNDO (nao e
	-- toque de tela): avisa a arremessarBola para usar
	-- o ponto direto como destino.
	arremessarBola(posicao, true)
end)

-- ==========================================
-- MOSTRAR/ESCONDER OS BOTOES DO LOBBY
-- ==========================================
local function refreshLobbyButtons()
	local lobby = inLobby()
	local testando = player:GetAttribute("EmTeste") == true
	watchButton.Visible = lobby and not spectating and not testando
	classesButton.Visible = lobby and not testando
	inventoryButton.Visible = lobby and not testando
	afkButton.Visible = lobby and not testando
	-- 1.0.10: a bolinha de neve nao tem mais botao
	-- (fica nos montinhos da praca); nada para
	-- mostrar/esconder aqui.
	exitTestButton.Visible = testando
	if testando then
		classesPanel.Visible = false
		inventoryPanel.Visible = false
		setFundoHUD(true)
	end
	if not lobby then
		classesPanel.Visible = false
		inventoryPanel.Visible = false
		setFundoHUD(true)
		if spectating then stopSpectating() end
		if mirrorOn then stopMirror() end
	end
	specBar.Visible = spectating
	refreshLoginPanel()
end

player:GetAttributeChangedSignal("Papel"):Connect(refreshLobbyButtons)
player:GetAttributeChangedSignal("EmTeste"):Connect(refreshLobbyButtons)
refreshLobbyButtons()
