-- ==========================================
-- PEGA-PEGA EXTREMO - LOBBY (cliente)
-- VERSAO 0.8
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Este arquivo cuida destas coisas do lobby/partida:
-- * Botao ASSISTIR: quem esta no lobby assiste a partida
--   em andamento, trocando a camera entre os jogadores
--   vivos da arena. A camera e so deste cliente: o
--   espectador nao usa poder nem atrapalha ninguem.
-- * Botao CLASSES: painel com abas ASSASSINOS,
--   SOBREVIVENTES e ITENS, categorias GRATIS /
--   MOEDINHAS / ROBUX. Quem decide compra e desbloqueio
--   e o SERVIDOR; aqui a gente so mostra e manda o pedido.
--   Na aba ITENS ficam as MOCHILAS: Camera (gratis, do
--   evento de login), Retrovisor (moedinhas) e a Mirror
--   Backpack de espelho (lendaria premium, branca/preta).
-- * Painel do LOGIN DIARIO DE NATAL: mostra os dias de
--   login do evento, a recompensa de hoje e o progresso
--   para ganhar a Mochila Camera gratis (12 dias).
-- * Botao ESPELHO: quem esta com QUALQUER mochila
--   equipada vira a camera para tras durante a partida
--   (visao traseira). NAO e reflexo de verdade no
--   espelho: reflexo em tempo real pesa demais no Roblox.
--
-- Direcao de arte: TERROR de verdade. Interface limpa,
-- escura, vermelho contido, letra forte e legivel.
-- Botoes do lobby SO aparecem no lobby.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")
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

-- ==========================================
-- BOTOES DO LOBBY: ASSISTIR e CLASSES
-- Ficam embaixo, no meio, pequenos e discretos.
-- ==========================================
local function lobbyButton(name, text, xOffset, accent)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 128, 0, 42)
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

local watchButton = lobbyButton("BotaoAssistir", "👁 ASSISTIR", -70, RED)
local classesButton = lobbyButton("BotaoClasses", "☰ CLASSES", 70, GOLD)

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

watchButton.MouseButton1Click:Connect(function()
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
	applySpectate()
end)

prevButton.MouseButton1Click:Connect(function()
	spectateIndex -= 1
	applySpectate()
end)

nextButton.MouseButton1Click:Connect(function()
	spectateIndex += 1
	applySpectate()
end)

exitSpecButton.MouseButton1Click:Connect(function()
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
-- PAINEL DE CLASSES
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
		Categoria = "MOEDAS", Preco = 4000, Pronto = false, Tipo = "Monstro" },
	{ Id = "VerdeNatalino", Aba = "Assassinos", Nome = "Green",
		Categoria = "ROBUX", Pronto = true, Tipo = "Monstro" },
	{ Id = "OgroSombrio", Aba = "Assassinos", Nome = "Ogro Sombrio",
		Categoria = "ROBUX", Pronto = false, Tipo = "Monstro" },
	{ Id = "HackerX1", Aba = "Assassinos", Nome = "Hacker X1",
		Categoria = "ROBUX", Detalhe = "raro - 499 Robux", Pronto = true, Tipo = "Monstro" },
	-- SOBREVIVENTES (a maioria das skins ainda nao tem
	-- visual modelado: fica EM BREVE de verdade, sem
	-- prometer o que nao tem. Excecao: o Inclusao TEA,
	-- que ja esta pronto e e gratis para todo mundo)
	{ Id = "Sobrevivente", Aba = "Sobreviventes", Nome = "Sobrevivente",
		Categoria = "GRATIS", Detalhe = "seu avatar", Pronto = false, Tipo = "Base" },
	{ Id = "InclusaoTEA", Aba = "Sobreviventes", Nome = "Inclusão TEA",
		Categoria = "GRATIS", Detalhe = "inclusão: cordão de girassol + fone abafador",
		Pronto = true, Tipo = "Vitima" },
	{ Id = "Atleta", Aba = "Sobreviventes", Nome = "Atleta XR7",
		Categoria = "GRATIS", Detalhe = "jogar 3 rodadas", Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "Militar", Aba = "Sobreviventes", Nome = "Militar Extremo",
		Categoria = "GRATIS", Detalhe = "salvar 1 companheiro", Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "SkatistaNeon", Aba = "Sobreviventes", Nome = "Skatista Neon",
		Categoria = "MOEDAS", Preco = 1200, Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "Anjo", Aba = "Sobreviventes", Nome = "Anjo",
		Categoria = "MOEDAS", Preco = 2000, Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "Pirata", Aba = "Sobreviventes", Nome = "Pirata",
		Categoria = "MOEDAS", Preco = 3000, Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "Astronauta", Aba = "Sobreviventes", Nome = "Astronauta",
		Categoria = "ROBUX", Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "NinjaNeon", Aba = "Sobreviventes", Nome = "Ninja Neon",
		Categoria = "ROBUX", Pronto = false, Tipo = "Sobrevivente" },
	{ Id = "GuardiaoBranco", Aba = "Sobreviventes", Nome = "Guardião Branco",
		Categoria = "ROBUX", Pronto = false, Tipo = "Sobrevivente" },
	-- ITENS: as MOCHILAS classificadas (0.8). Uma equipada
	-- por vez; todas dao a visao traseira (botao ESPELHO).
	{ Id = "MochilaCamera", Aba = "Itens", Nome = "Mochila Câmera",
		Categoria = "GRATIS", Detalhe = "evento: 12 dias de login", Pronto = true, Tipo = "Mochila" },
	{ Id = "MochilaRetrovisor", Aba = "Itens", Nome = "Mochila Retrovisor (telinha)",
		Categoria = "MOEDAS", Preco = 5000, Pronto = true, Tipo = "Mochila" },
	{ Id = "MirrorBranca", Aba = "Itens", Nome = "Mirror Backpack BRANCA",
		Categoria = "ROBUX", Detalhe = "lendária - principal", Pronto = true, Tipo = "Mochila" },
	{ Id = "MirrorPreta", Aba = "Itens", Nome = "Mirror Backpack PRETA",
		Categoria = "ROBUX", Detalhe = "lendária - variante", Pronto = true, Tipo = "Mochila" },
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

local classesTitle = Instance.new("TextLabel")
classesTitle.Size = UDim2.new(1, -50, 0, 34)
classesTitle.Position = UDim2.new(0, 12, 0, 4)
classesTitle.BackgroundTransparency = 1
classesTitle.Text = "CLASSES"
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
coinsLabel.Size = UDim2.new(1, -24, 0, 18)
coinsLabel.Position = UDim2.new(0, 12, 0, 38)
coinsLabel.BackgroundTransparency = 1
coinsLabel.Text = "Moedas: 0"
coinsLabel.TextColor3 = GOLD
coinsLabel.Font = Enum.Font.GothamBold
coinsLabel.TextSize = 12
coinsLabel.TextXAlignment = Enum.TextXAlignment.Left
coinsLabel.Parent = classesPanel

local currentTab = "Assassinos"
local tabButtons = {}
local function makeTab(name, text, x)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 142, 0, 30)
	button.Position = UDim2.new(0, x, 0, 60)
	button.BackgroundColor3 = Color3.fromRGB(30, 27, 38)
	button.Text = text
	button.TextColor3 = BONE
	button.Font = Enum.Font.GothamBlack
	button.TextSize = 12
	button.AutoButtonColor = true
	button.Parent = classesPanel
	rounded(button, 8)
	stroke(button, RED, 1.5)
	tabButtons[text] = button
	return button
end
local tabAssassins = makeTab("AbaAssassinos", "ASSASSINOS", 12)
local tabSurvivors = makeTab("AbaSobreviventes", "SOBREVIVENTES", 160)
local tabItems = makeTab("AbaItens", "ITENS", 308)

local listFrame = Instance.new("ScrollingFrame")
listFrame.Name = "ListaClasses"
listFrame.Size = UDim2.new(1, -24, 1, -108)
listFrame.Position = UDim2.new(0, 12, 0, 98)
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
	if entry.Tipo == "Vitima" then
		-- Personagem de sobrevivente GRATIS (Inclusao TEA):
		-- equipa para todo mundo; clicar de novo guarda.
		if player:GetAttribute("SkinVitima") == entry.Id then
			return "✓ EQUIPADO", true
		end
		return "EQUIPAR", true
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
		else -- ROBUX
			local unlocked = player:GetAttribute("Skin" .. entry.Id .. "Desbloqueada") == true
				or (entry.Id == "VerdeNatalino"
					and player:GetAttribute("SkinVerdeDesbloqueada") == true)
			if unlocked then
				if equippedSkin == entry.Id then return "✓ EQUIPADO", false end
				return "EQUIPAR", true
			end
			return "🔒 PREMIUM", false
		end
	elseif entry.Tipo == "Mochila" then
		-- Cada mochila tem o seu desbloqueio (servidor confere):
		-- Camera = evento de login; Retrovisor = moedinhas;
		-- Mirror (branca/preta) = pacote lendario premium.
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
			return "🔒 LOGIN " .. dias .. "/12", false
		end
		if entry.Id == "MochilaRetrovisor" then
			if myCoins() >= (entry.Preco or 0) then
				return "COMPRAR " .. entry.Preco, true
			end
			return entry.Preco .. " MOEDAS", false
		end
		return "🔒 LENDÁRIA", false
	end
	return "EM BREVE", false
end

local function entryAction(entry)
	if entry.Tipo == "Monstro" then
		local unlocked = player:GetAttribute("Skin" .. entry.Id .. "Desbloqueada") == true
			or (entry.Id == "VampiraDaLua"
				and player:GetAttribute("SkinVampiraDesbloqueada") == true)
		if entry.Categoria == "MOEDAS" and not unlocked then
			powerEvent:FireServer("Comprar:" .. entry.Id)
		else
			powerEvent:FireServer("Skin:" .. entry.Id)
		end
	elseif entry.Tipo == "Mochila" then
		if entry.Id == "MochilaRetrovisor"
			and player:GetAttribute("MochilaRetrovisorDesbloqueada") ~= true then
			powerEvent:FireServer("Comprar:MochilaRetrovisor")
		else
			powerEvent:FireServer("EquiparMochila:" .. entry.Id)
		end
	elseif entry.Tipo == "Vitima" then
		powerEvent:FireServer("Vitima:" .. entry.Id)
	end
end

local entryFrames = {}
local function buildList()
	for _, frame in ipairs(entryFrames) do
		frame:Destroy()
	end
	table.clear(entryFrames)

	coinsLabel.Text = "Moedas: " .. myCoins()
	tabAssassins.BackgroundColor3 = if currentTab == "Assassinos"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)
	tabSurvivors.BackgroundColor3 = if currentTab == "Sobreviventes"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)
	tabItems.BackgroundColor3 = if currentTab == "Itens"
		then Color3.fromRGB(74, 30, 38) else Color3.fromRGB(30, 27, 38)

	local order = 0
	for _, entry in ipairs(CATALOG) do
		if entry.Aba == currentTab then
			order += 1
			local frame = Instance.new("Frame")
			frame.Name = "Item" .. entry.Id
			frame.Size = UDim2.new(1, -6, 0, 52)
			frame.BackgroundColor3 = Color3.fromRGB(24, 22, 31)
			frame.BackgroundTransparency = 0.15
			frame.BorderSizePixel = 0
			frame.LayoutOrder = order
			frame.Parent = listFrame
			rounded(frame, 8)

			local nameLabel = Instance.new("TextLabel")
			nameLabel.Size = UDim2.new(1, -140, 0, 24)
			nameLabel.Position = UDim2.new(0, 10, 0, 4)
			nameLabel.BackgroundTransparency = 1
			nameLabel.Text = entry.Nome
			nameLabel.TextColor3 = BONE
			nameLabel.Font = Enum.Font.GothamBlack
			nameLabel.TextSize = 13
			nameLabel.TextXAlignment = Enum.TextXAlignment.Left
			nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
			nameLabel.Parent = frame

			local catLabel = Instance.new("TextLabel")
			catLabel.Size = UDim2.new(1, -140, 0, 18)
			catLabel.Position = UDim2.new(0, 10, 0, 28)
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
			catLabel.TextSize = 11
			catLabel.TextXAlignment = Enum.TextXAlignment.Left
			catLabel.TextTruncate = Enum.TextTruncate.AtEnd
			catLabel.Parent = frame

			local action = Instance.new("TextButton")
			action.Name = "Acao"
			action.Size = UDim2.new(0, 118, 0, 36)
			action.AnchorPoint = Vector2.new(1, 0.5)
			action.Position = UDim2.new(1, -8, 0.5, 0)
			action.BackgroundColor3 = Color3.fromRGB(46, 42, 56)
			action.Font = Enum.Font.GothamBlack
			action.TextSize = 11
			action.AutoButtonColor = true
			action.Parent = frame
			rounded(action, 8)

			local text, clickable = entryState(entry)
			action.Text = text
			action.TextColor3 = if clickable then BONE
				else Color3.fromRGB(160, 155, 165)
			if clickable then
				action.MouseButton1Click:Connect(function()
					entryAction(entry)
					task.delay(0.3, buildList)
				end)
			end

			table.insert(entryFrames, frame)
		end
	end
	listFrame.CanvasSize = UDim2.new(0, 0, 0, order * 58 + 6)
end

tabAssassins.MouseButton1Click:Connect(function()
	currentTab = "Assassinos"
	buildList()
end)
tabSurvivors.MouseButton1Click:Connect(function()
	currentTab = "Sobreviventes"
	buildList()
end)
tabItems.MouseButton1Click:Connect(function()
	currentTab = "Itens"
	buildList()
end)
closeButton.MouseButton1Click:Connect(function()
	classesPanel.Visible = false
end)
classesButton.MouseButton1Click:Connect(function()
	if not inLobby() then return end
	classesPanel.Visible = not classesPanel.Visible
	if classesPanel.Visible then buildList() end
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
player:GetAttributeChangedSignal("MochilaEquipada"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
player:GetAttributeChangedSignal("SkinVitima"):Connect(function()
	if classesPanel.Visible then buildList() end
end)
task.spawn(function()
	local stats = player:WaitForChild("leaderstats", 10)
	local coins = stats and stats:WaitForChild("Moedas", 10)
	if coins then
		coins.Changed:Connect(function()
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

mirrorButton.MouseButton1Click:Connect(function()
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
-- a Mochila Camera gratis (meta de 12 dias). Quem
-- manda nos numeros e o SERVIDOR (atributos Login*).
-- So aparece no lobby e com o evento valendo.
-- ==========================================
local LOGIN_META = 12

local loginPanel = Instance.new("Frame")
loginPanel.Name = "PainelLoginNatal"
loginPanel.Size = UDim2.new(0, 198, 0, 110)
loginPanel.Position = UDim2.new(0, 10, 0, 164)
loginPanel.BackgroundColor3 = PANEL_COLOR
loginPanel.BackgroundTransparency = 0.12
loginPanel.BorderSizePixel = 0
loginPanel.Visible = false
loginPanel.Parent = gui
rounded(loginPanel, 8)
stroke(loginPanel, Color3.fromRGB(46, 110, 60), 2)

local loginTitle = Instance.new("TextLabel")
loginTitle.Size = UDim2.new(1, -14, 0, 22)
loginTitle.Position = UDim2.new(0, 7, 0, 3)
loginTitle.BackgroundTransparency = 1
loginTitle.Text = "🎄 LOGIN DE NATAL"
loginTitle.TextColor3 = BONE
loginTitle.Font = Enum.Font.GothamBlack
loginTitle.TextSize = 12
loginTitle.TextXAlignment = Enum.TextXAlignment.Left
loginTitle.Parent = loginPanel

local loginDays = Instance.new("TextLabel")
loginDays.Size = UDim2.new(1, -14, 0, 18)
loginDays.Position = UDim2.new(0, 7, 0, 26)
loginDays.BackgroundTransparency = 1
loginDays.Text = "Dias de login: 0/" .. LOGIN_META
loginDays.TextColor3 = BONE
loginDays.Font = Enum.Font.GothamBold
loginDays.TextSize = 11
loginDays.TextXAlignment = Enum.TextXAlignment.Left
loginDays.Parent = loginPanel

local loginReward = Instance.new("TextLabel")
loginReward.Size = UDim2.new(1, -14, 0, 18)
loginReward.Position = UDim2.new(0, 7, 0, 44)
loginReward.BackgroundTransparency = 1
loginReward.Text = ""
loginReward.TextColor3 = GOLD
loginReward.Font = Enum.Font.GothamBold
loginReward.TextSize = 11
loginReward.TextXAlignment = Enum.TextXAlignment.Left
loginReward.Parent = loginPanel

local loginBarBack = Instance.new("Frame")
loginBarBack.Size = UDim2.new(1, -14, 0, 10)
loginBarBack.Position = UDim2.new(0, 7, 0, 66)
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
loginPack.Size = UDim2.new(1, -14, 0, 24)
loginPack.Position = UDim2.new(0, 7, 0, 80)
loginPack.BackgroundTransparency = 1
loginPack.Text = "🎒 12 dias = Mochila Câmera GRÁTIS"
loginPack.TextColor3 = BONE
loginPack.Font = Enum.Font.GothamBold
loginPack.TextSize = 10
loginPack.TextXAlignment = Enum.TextXAlignment.Left
loginPack.TextWrapped = true
loginPack.Parent = loginPanel

local function refreshLoginPanel()
	local dias = player:GetAttribute("LoginEventoDias") or 0
	loginDays.Text = "Dias de login: " .. dias .. "/" .. LOGIN_META
	local ganho = player:GetAttribute("LoginRecompensaHoje") or 0
	if player:GetAttribute("LoginHojeColetado") == true and ganho > 0 then
		loginReward.Text = "Hoje: +" .. ganho .. " moedas ✔"
	else
		loginReward.Text = "Entre todo dia e ganhe moedas!"
	end
	loginBarFill.Size = UDim2.new(
		math.clamp(dias / LOGIN_META, 0, 1), 0, 1, 0)
	if player:GetAttribute("MochilaCameraDesbloqueada") == true then
		loginPack.Text = "🎒 Mochila Câmera: SUA! Equipa na aba ITENS"
	else
		loginPack.Text = "🎒 12 dias = Mochila Câmera GRÁTIS"
	end
	loginPanel.Visible = inLobby()
		and player:GetAttribute("LoginEventoAtivo") == true
end

player:GetAttributeChangedSignal("LoginEventoDias"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginEventoAtivo"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginRecompensaHoje"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("LoginHojeColetado"):Connect(refreshLoginPanel)
player:GetAttributeChangedSignal("MochilaCameraDesbloqueada"):Connect(refreshLoginPanel)

-- ==========================================
-- MOSTRAR/ESCONDER OS BOTOES DO LOBBY
-- ==========================================
local function refreshLobbyButtons()
	local lobby = inLobby()
	watchButton.Visible = lobby and not spectating
	classesButton.Visible = lobby
	if not lobby then
		classesPanel.Visible = false
		if spectating then stopSpectating() end
		if mirrorOn then stopMirror() end
	end
	specBar.Visible = spectating
	refreshLoginPanel()
end

player:GetAttributeChangedSignal("Papel"):Connect(refreshLobbyButtons)
refreshLobbyButtons()
