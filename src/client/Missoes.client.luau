-- ==========================================
-- PEGA-PEGA EXTREMO - MISSOES (cliente)
-- VERSAO 1.0.5
-- StarterPlayerScripts (src/client)
-- ==========================================
-- 1.0.4 (item 20, pedido da familia): MISSOES REFEITAS.
-- O painel fixo de texto na ESQUERDA acabou (ele vivia
-- colidindo com a roleta de premios e cortando no
-- celular). No lugar:
-- * Um BOTAO "MISSOES" com icone desenhado (as tres
--   linhazinhas de uma lista) no lado DIREITO da tela,
--   logo ABAIXO da pilula de MOEDAS -- visivel so no
--   lobby. Um selinho vermelho no botao mostra quantas
--   missoes estao esperando resgate.
-- * Clicar abre um CARTAZ central com TODAS as missoes,
--   uma por linha, espacadas e legiveis, com botao X
--   para fechar. Abrir o cartaz esconde a HUD de fundo.
-- * Missao CONCLUIDA ganha o botao RESGATAR do lado:
--   o resgate e MANUAL -- a recompensa so cai quando o
--   jogador toca em RESGATAR (o servidor valida e paga
--   uma vez so; missao ja resgatada mostra RESGATADO).
-- Diretriz do Junior para a 1.0.4: TELA LIMPA -- menos
-- texto fixo, mais icones que abrem paineis sob demanda.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local missionsEvent = ReplicatedStorage:WaitForChild("MissoesEvento")

local gui = Instance.new("ScreenGui")
gui.Name = "MissoesHUD"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local GOLD = Color3.fromRGB(255, 205, 84)
local BONE = Color3.fromRGB(238, 232, 222)

local function rounded(object, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = object
end

local function somLocal(nome)
	local evento = ReplicatedStorage:FindFirstChild("SomLocalEvento")
	if evento then evento:Fire(nome) end
end

-- Clique unificado (1.0.9, item 7): um toque dispara
-- MouseButton1Click E Activated -- os dois sinais com
-- trava de 0,35s por botao, para um toque = uma acao
-- (o bug do AFK na 1.0.8; ver Lobby.client).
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

-- Esconde/mostra a HUD de fundo enquanto o cartaz esta
-- aberto (nil-safe, mesmo padrao da Roleta de Premios).
local function setFundoHUD(visivel)
	for _, nome in ipairs({ "RoletaPremiosGui", "PegaPegaHUD" }) do
		local outro = playerGui:FindFirstChild(nome)
		if outro and outro:IsA("ScreenGui") then
			outro.Enabled = visivel
		end
	end
end

-- ==========================================
-- BOTAO MISSOES (direita, abaixo da pilula de moedas)
-- A coluna da direita ja tem, de baixo para cima:
-- poderes (so na partida), ESPELHO (so na partida),
-- MOEDAS (-248..-210) e CAMERA (-296..-256). O botao
-- MISSOES ocupa -204..-164 e so aparece no LOBBY:
-- nunca divide espaco com ESPELHO/poderes da partida.
-- ==========================================
local openButton = Instance.new("TextButton")
openButton.Name = "BotaoMissoes"
openButton.AnchorPoint = Vector2.new(1, 1)
-- 1.0.5 (itens 7 e 11): o botao e a BASE da COLUNA DA
-- DIREITA (CAMERA -296..-256, MOEDAS -248..-210,
-- MISSOES aqui -204..-164), margem direita unificada
-- em -16. A familia aprovou o botao pequeno e pediu
-- ele na direita junto das moedas: no LOBBY ele fica
-- exatamente aqui. Na PARTIDA ele continua ESCONDIDO
-- (decisao registrada na 1.0.5): a coluna da partida
-- pertence ao ESPELHO e aos botoes de poder -- o
-- slot -204..-164 brigaria com o ESPELHO (-196..-156)
-- e o jogador nao abre missoes no meio da fuga.
openButton.Position = UDim2.new(1, -16, 1, -204)
openButton.Size = UDim2.fromOffset(150, 40)
openButton.BackgroundColor3 = Color3.fromRGB(24, 20, 34)
openButton.BackgroundTransparency = 0.08
openButton.Text = ""
openButton.AutoButtonColor = true
openButton.Parent = gui
rounded(openButton, 10)
local openStroke = Instance.new("UIStroke")
openStroke.Color = Color3.fromRGB(150, 44, 52)
openStroke.Thickness = 1.5
openStroke.Parent = openButton

-- O icone da lista, DESENHADO com pecinhas de UI (tres
-- linhas com bolinha), sem depender de emoji.
local iconFrame = Instance.new("Frame")
iconFrame.Name = "IconeLista"
iconFrame.Size = UDim2.fromOffset(18, 18)
iconFrame.Position = UDim2.new(0, 10, 0.5, -9)
iconFrame.BackgroundTransparency = 1
iconFrame.Parent = openButton
for i = 0, 2 do
	local dot = Instance.new("Frame")
	dot.Size = UDim2.fromOffset(3, 3)
	dot.Position = UDim2.fromOffset(0, 1 + i * 7)
	dot.BackgroundColor3 = GOLD
	dot.BorderSizePixel = 0
	dot.Parent = iconFrame
	rounded(dot, 2)
	local line = Instance.new("Frame")
	line.Size = UDim2.fromOffset(11, 3)
	line.Position = UDim2.fromOffset(6, 1 + i * 7)
	line.BackgroundColor3 = BONE
	line.BorderSizePixel = 0
	line.Parent = iconFrame
	rounded(line, 2)
end

local openLabel = Instance.new("TextLabel")
openLabel.Size = UDim2.new(1, -36, 1, 0)
openLabel.Position = UDim2.fromOffset(34, 0)
openLabel.BackgroundTransparency = 1
openLabel.Text = "MISSÕES"
openLabel.TextColor3 = BONE
openLabel.Font = Enum.Font.GothamBlack
openLabel.TextSize = 14
openLabel.TextXAlignment = Enum.TextXAlignment.Left
openLabel.Parent = openButton

-- Selinho de resgates esperando (some quando e zero).
local badge = Instance.new("TextLabel")
badge.Name = "SeloResgate"
badge.AnchorPoint = Vector2.new(1, 0)
badge.Position = UDim2.new(1, 4, 0, -6)
badge.Size = UDim2.fromOffset(20, 20)
badge.BackgroundColor3 = Color3.fromRGB(200, 40, 48)
badge.Text = ""
badge.TextColor3 = Color3.new(1, 1, 1)
badge.Font = Enum.Font.GothamBlack
badge.TextSize = 12
badge.Visible = false
badge.ZIndex = 3
badge.Parent = openButton
rounded(badge, 10)

-- ==========================================
-- CARTAZ DE MISSOES (painel central)
-- ==========================================
local panel = Instance.new("Frame")
panel.Name = "CartazMissoes"
panel.Size = UDim2.fromOffset(470, 460)
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.BackgroundColor3 = Color3.fromRGB(16, 14, 22)
panel.BackgroundTransparency = 0.03
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 10
panel.Parent = gui
rounded(panel, 14)
local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(150, 44, 52)
panelStroke.Thickness = 2
panelStroke.Parent = panel

-- O cartaz encolhe com UIScale ate caber na tela do
-- celular com folga (mesmo padrao da Roleta de Premios).
local panelScale = Instance.new("UIScale")
panelScale.Parent = panel
local function ajustarPainel()
	local camera = Workspace.CurrentCamera
	if not camera then return end
	local vp = camera.ViewportSize
	panelScale.Scale = math.min(1, (vp.X - 16) / 470, (vp.Y - 16) / 460)
end
local function ligarAjustePainel()
	local camera = Workspace.CurrentCamera
	if not camera then return end
	ajustarPainel()
	camera:GetPropertyChangedSignal("ViewportSize"):Connect(ajustarPainel)
end
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(ligarAjustePainel)
ligarAjustePainel()

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 0, 38)
title.Position = UDim2.fromOffset(18, 10)
title.BackgroundTransparency = 1
title.Text = "🎯 MISSÕES"
title.TextColor3 = BONE
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBlack
title.TextSize = 22
title.ZIndex = 11
title.Parent = panel

local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -36, 0, 20)
hint.Position = UDim2.fromOffset(18, 48)
hint.BackgroundTransparency = 1
hint.Text = "Complete a missão e toque em RESGATAR para pegar as moedas."
hint.TextColor3 = Color3.fromRGB(190, 195, 210)
hint.TextXAlignment = Enum.TextXAlignment.Left
hint.Font = Enum.Font.GothamBold
hint.TextSize = 12
hint.ZIndex = 11
hint.Parent = panel

local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.fromOffset(34, 34)
closeButton.Position = UDim2.new(1, -44, 0, 10)
closeButton.BackgroundColor3 = Color3.fromRGB(52, 30, 36)
closeButton.Text = "✖"
closeButton.TextColor3 = Color3.fromRGB(240, 200, 200)
closeButton.Font = Enum.Font.GothamBlack
closeButton.TextSize = 15
closeButton.ZIndex = 11
closeButton.Parent = panel
rounded(closeButton, 8)

local scroll = Instance.new("ScrollingFrame")
scroll.Name = "ListaMissoes"
scroll.Size = UDim2.new(1, -24, 1, -86)
scroll.Position = UDim2.fromOffset(12, 74)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 5
scroll.ScrollBarImageColor3 = Color3.fromRGB(150, 44, 52)
scroll.CanvasSize = UDim2.fromOffset(0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ZIndex = 11
scroll.Parent = panel
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 8)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = scroll

-- ==========================================
-- LINHAS DAS MISSOES (uma por missao, espacadas)
-- ==========================================
local lastMissions = {}

local function rebuildRows()
	for _, child in ipairs(scroll:GetChildren()) do
		if child:IsA("Frame") then child:Destroy() end
	end
	local esperando = 0
	for i, mission in ipairs(lastMissions) do
		if mission.Concluida and not mission.Resgatada then
			esperando += 1
		end
		local row = Instance.new("Frame")
		row.Name = "Missao_" .. tostring(mission.Id or i)
		row.Size = UDim2.new(1, -6, 0, 56)
		row.BackgroundColor3 = if mission.Concluida
			then Color3.fromRGB(24, 42, 30)
			else Color3.fromRGB(28, 26, 38)
		row.BorderSizePixel = 0
		row.LayoutOrder = i
		row.ZIndex = 12
		row.Parent = scroll
		rounded(row, 10)

		local tag = if mission.Tipo == "Diaria" then "📅 " else "🎮 "
		local titleRow = Instance.new("TextLabel")
		titleRow.Size = UDim2.new(1, -130, 0, 26)
		titleRow.Position = UDim2.fromOffset(12, 5)
		titleRow.BackgroundTransparency = 1
		titleRow.Text = tag .. (mission.Titulo or "")
		titleRow.TextColor3 = BONE
		titleRow.Font = Enum.Font.GothamBlack
		titleRow.TextSize = 14
		titleRow.TextXAlignment = Enum.TextXAlignment.Left
		titleRow.TextTruncate = Enum.TextTruncate.AtEnd
		titleRow.ZIndex = 13
		titleRow.Parent = row

		local detail = Instance.new("TextLabel")
		detail.Size = UDim2.new(1, -130, 0, 20)
		detail.Position = UDim2.fromOffset(12, 30)
		detail.BackgroundTransparency = 1
		detail.Text = string.format("Progresso %d/%d   •   +%d moedas",
			mission.Progresso or 0, mission.Meta or 0,
			mission.Recompensa or 0)
		detail.TextColor3 = Color3.fromRGB(200, 205, 220)
		detail.Font = Enum.Font.GothamBold
		detail.TextSize = 12
		detail.TextXAlignment = Enum.TextXAlignment.Left
		detail.ZIndex = 13
		detail.Parent = row

		if mission.Concluida and not mission.Resgatada then
			local claim = Instance.new("TextButton")
			claim.Name = "Resgatar"
			claim.AnchorPoint = Vector2.new(1, 0.5)
			claim.Position = UDim2.new(1, -10, 0.5, 0)
			claim.Size = UDim2.fromOffset(106, 36)
			claim.BackgroundColor3 = Color3.fromRGB(46, 160, 80)
			claim.Text = "RESGATAR"
			claim.TextColor3 = Color3.new(1, 1, 1)
			claim.Font = Enum.Font.GothamBlack
			claim.TextSize = 13
			claim.ZIndex = 13
			claim.Parent = row
			rounded(claim, 9)
			local tipo, id = mission.Tipo, mission.Id
			aoClicar(claim, function()
				somLocal("Clique")
				missionsEvent:FireServer("Resgatar", tipo, id)
			end)
		elseif mission.Resgatada then
			local done = Instance.new("TextLabel")
			done.AnchorPoint = Vector2.new(1, 0.5)
			done.Position = UDim2.new(1, -12, 0.5, 0)
			done.Size = UDim2.fromOffset(106, 36)
			done.BackgroundTransparency = 1
			done.Text = "RESGATADO ✓"
			done.TextColor3 = Color3.fromRGB(140, 255, 160)
			done.Font = Enum.Font.GothamBlack
			done.TextSize = 12
			done.ZIndex = 13
			done.Parent = row
		end
	end
	badge.Visible = esperando > 0
	badge.Text = tostring(esperando)
end

-- ==========================================
-- AVISO CURTO (toast)
-- ==========================================
local toast = Instance.new("TextLabel")
toast.Name = "AvisoMissao"
toast.Size = UDim2.new(0, 320, 0, 34)
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 0, 100)
toast.BackgroundColor3 = Color3.fromRGB(24, 42, 30)
toast.BackgroundTransparency = 0.08
toast.Text = ""
toast.TextColor3 = Color3.new(1, 1, 1)
toast.TextStrokeTransparency = 0.5
toast.Font = Enum.Font.GothamBlack
toast.TextSize = 13
toast.TextTruncate = Enum.TextTruncate.AtEnd
toast.Visible = false
toast.Parent = gui
rounded(toast, 8)

local toastToken = 0
local function showToast(text)
	toastToken += 1
	local token = toastToken
	toast.Text = text
	toast.Visible = true
	task.delay(3.5, function()
		if toastToken == token then
			toast.Visible = false
		end
	end)
end

-- ==========================================
-- ABRIR / FECHAR / VISIBILIDADE
-- ==========================================
local function setPanelOpen(open)
	panel.Visible = open
	setFundoHUD(not open)
end

aoClicar(openButton, function()
	somLocal("AbrirLoja")
	setPanelOpen(true)
end)
aoClicar(closeButton, function()
	somLocal("Clique")
	setPanelOpen(false)
end)

-- O botao so existe no LOBBY (na partida e no teste a
-- direita da tela e dos poderes/ESPELHO).
local function refreshVisibility()
	local role = player:GetAttribute("Papel")
	-- 1.0.5 (item 7): cinto e suspensorio -- alem do
	-- Papel, o atributo EmPartida tambem esconde o
	-- botao. O botao MISSOES e do LOBBY (na direita,
	-- abaixo das moedas); na partida ele NUNCA aparece
	-- (a coluna da direita vira ESPELHO + poderes).
	local inLobby = (role == "NENHUM" or role == nil)
		and player:GetAttribute("EmTeste") ~= true
		and player:GetAttribute("EmPartida") ~= true
	openButton.Visible = inLobby
	if not inLobby and panel.Visible then
		setPanelOpen(false)
	end
end
player:GetAttributeChangedSignal("Papel"):Connect(refreshVisibility)
player:GetAttributeChangedSignal("EmTeste"):Connect(refreshVisibility)
player:GetAttributeChangedSignal("EmPartida"):Connect(refreshVisibility)
refreshVisibility()

-- O servidor manda a lista inteira; aqui desenhamos.
missionsEvent.OnClientEvent:Connect(function(action, data)
	if action == "Lista" and type(data) == "table" then
		lastMissions = data
		rebuildRows()
	elseif action == "Completou" and type(data) == "table" then
		-- 1.0.4: completar nao paga na hora -- avisa
		-- que a recompensa esta esperando o RESGATAR.
		showToast("Missão completa! Abra MISSÕES e toque em RESGATAR 🏆")
	elseif action == "Resgatado" and type(data) == "table" then
		showToast("+" .. tostring(data.Recompensa) .. " moedas resgatadas!")
	end
end)
