-- ==========================================
-- PEGA-PEGA EXTREMO - ROLETA DE PREMIOS (cliente)
-- VERSAO 1.0.3
-- StarterPlayerScripts (src/client)
-- ==========================================
-- A ROLETA DE PREMIOS do LOBBY (nao confundir com a
-- ROLETA DO ASSASSINO, que e da partida): o jogador
-- gira DE GRACA 1 vez a cada 1 HORA e ganha moedas --
-- ou, com 1% de chance, desbloqueia o HACKER X1 para
-- sempre. Quem SORTEIA e o SERVIDOR (RoletaPremiosEvento):
-- ele manda os segmentos, sorteia o vencedor e este
-- cliente so ANIMA a roda ate parar exatamente no
-- segmento sorteado, com a mesma matematica da roleta
-- do assassino. As CHANCES de cada premio ficam
-- escritas na tela, debaixo da roda. O tempo que falta
-- para o proximo giro gratis vem do atributo
-- RoletaPremiosProximo (salvo no servidor/DataStore).
--
-- O botao da roleta fica na esquerda da tela e SO
-- aparece no lobby (some na partida e na area de teste).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local prizeEvent = ReplicatedStorage:WaitForChild("RoletaPremiosEvento")

local GOLD = Color3.fromRGB(255, 205, 84)
local BONE = Color3.fromRGB(238, 232, 222)
local HACKER_GREEN = Color3.fromRGB(64, 255, 130)

local gui = Instance.new("ScreenGui")
gui.Name = "RoletaPremiosGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function somLocal(nome)
	local evento = ReplicatedStorage:FindFirstChild("SomLocalEvento")
	if evento then evento:Fire(nome) end
end

-- ==========================================
-- BOTAO NO LOBBY (esquerda da tela) + selo de espera.
-- ==========================================
local openButton = Instance.new("TextButton")
openButton.Name = "BotaoRoletaPremios"
openButton.Size = UDim2.fromOffset(178, 56)
openButton.Position = UDim2.new(0, 16, 0.5, -110)
openButton.BackgroundColor3 = Color3.fromRGB(24, 20, 34)
openButton.BackgroundTransparency = 0.08
openButton.Text = "🎡 ROLETA\nDE PRÊMIOS"
openButton.TextColor3 = GOLD
openButton.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
openButton.TextStrokeTransparency = 0.35
openButton.Font = Enum.Font.GothamBlack
openButton.TextSize = 15
openButton.Parent = gui
local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0, 10)
openCorner.Parent = openButton
local openStroke = Instance.new("UIStroke")
openStroke.Color = GOLD
openStroke.Thickness = 1.5
openStroke.Parent = openButton

local waitLabel = Instance.new("TextLabel")
waitLabel.Name = "EsperaRoleta"
waitLabel.Size = UDim2.fromOffset(178, 22)
waitLabel.Position = UDim2.new(0, 16, 0.5, -48)
waitLabel.BackgroundTransparency = 1
waitLabel.Text = ""
waitLabel.TextColor3 = Color3.fromRGB(200, 205, 220)
waitLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
waitLabel.TextStrokeTransparency = 0.4
waitLabel.Font = Enum.Font.GothamBold
waitLabel.TextSize = 13
waitLabel.Parent = gui

local function segundosRestantes()
	local proximo = player:GetAttribute("RoletaPremiosProximo") or 0
	return math.max(0, proximo - os.time())
end

local function formatarEspera(segundos)
	local m = math.floor(segundos / 60)
	local s = segundos % 60
	return string.format("Proximo giro gratis em %d:%02d", m, s)
end

-- ==========================================
-- PAINEL DA ROLETA
-- ==========================================
local panel = Instance.new("Frame")
panel.Name = "PainelRoletaPremios"
panel.Size = UDim2.fromOffset(440, 540)
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.BackgroundColor3 = Color3.fromRGB(18, 16, 26)
panel.BackgroundTransparency = 0.03
panel.BorderSizePixel = 0
panel.Visible = false
panel.ZIndex = 10
panel.Parent = gui
local panelCorner = Instance.new("UICorner")
panelCorner.CornerRadius = UDim.new(0, 14)
panelCorner.Parent = panel
local panelStroke = Instance.new("UIStroke")
panelStroke.Color = GOLD
panelStroke.Thickness = 2
panelStroke.Parent = panel

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 0, 36)
title.Position = UDim2.fromOffset(16, 10)
title.BackgroundTransparency = 1
title.Text = "🎡 ROLETA DE PRÊMIOS"
title.TextColor3 = GOLD
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBlack
title.TextSize = 21
title.ZIndex = 11
title.Parent = panel

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -32, 0, 22)
subtitle.Position = UDim2.fromOffset(16, 46)
subtitle.BackgroundTransparency = 1
subtitle.Text = "1 giro GRÁTIS a cada 1 hora. Boa sorte!"
subtitle.TextColor3 = Color3.fromRGB(190, 195, 210)
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 13
subtitle.ZIndex = 11
subtitle.Parent = panel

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
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

-- A roda: aro + grupo que gira (placas) + miolo + ponteiro.
local wheel = Instance.new("Frame")
wheel.Name = "Roda"
wheel.Size = UDim2.fromOffset(300, 300)
wheel.AnchorPoint = Vector2.new(0.5, 0)
wheel.Position = UDim2.new(0.5, 0, 0, 74)
wheel.BackgroundTransparency = 1
wheel.BorderSizePixel = 0
wheel.ZIndex = 11
wheel.Parent = panel

local rim = Instance.new("Frame")
rim.Name = "Aro"
rim.AnchorPoint = Vector2.new(0.5, 0.5)
rim.Position = UDim2.fromScale(0.5, 0.5)
rim.Size = UDim2.fromOffset(296, 296)
rim.BackgroundColor3 = Color3.fromRGB(46, 34, 22)
rim.BorderSizePixel = 0
rim.ZIndex = 11
rim.Parent = wheel
local rimCorner = Instance.new("UICorner")
rimCorner.CornerRadius = UDim.new(1, 0)
rimCorner.Parent = rim
local rimStroke = Instance.new("UIStroke")
rimStroke.Color = GOLD
rimStroke.Thickness = 3
rimStroke.Parent = rim

local spinGroup = Instance.new("Frame")
spinGroup.Name = "Segmentos"
spinGroup.AnchorPoint = Vector2.new(0.5, 0.5)
spinGroup.Position = UDim2.fromScale(0.5, 0.5)
spinGroup.Size = UDim2.fromScale(1, 1)
spinGroup.BackgroundTransparency = 1
spinGroup.BorderSizePixel = 0
spinGroup.ZIndex = 12
spinGroup.Parent = wheel

local hub = Instance.new("Frame")
hub.Name = "Miolo"
hub.AnchorPoint = Vector2.new(0.5, 0.5)
hub.Position = UDim2.fromScale(0.5, 0.5)
hub.Size = UDim2.fromOffset(64, 64)
hub.BackgroundColor3 = Color3.fromRGB(30, 26, 38)
hub.BorderSizePixel = 0
hub.ZIndex = 14
hub.Parent = wheel
local hubCorner = Instance.new("UICorner")
hubCorner.CornerRadius = UDim.new(1, 0)
hubCorner.Parent = hub
local hubStroke = Instance.new("UIStroke")
hubStroke.Color = GOLD
hubStroke.Thickness = 2.5
hubStroke.Parent = hub
local hubLabel = Instance.new("TextLabel")
hubLabel.Size = UDim2.fromScale(1, 1)
hubLabel.BackgroundTransparency = 1
hubLabel.Text = "🎡"
hubLabel.TextSize = 26
hubLabel.ZIndex = 15
hubLabel.Parent = hub

local pointer = Instance.new("Frame")
pointer.Name = "Ponteiro"
pointer.AnchorPoint = Vector2.new(0.5, 0.5)
pointer.Position = UDim2.fromScale(0.5, 0.01)
pointer.Size = UDim2.fromOffset(28, 28)
pointer.Rotation = 45
pointer.BackgroundColor3 = Color3.fromRGB(200, 40, 48)
pointer.BorderSizePixel = 0
pointer.ZIndex = 16
pointer.Parent = wheel
local pointerStroke = Instance.new("UIStroke")
pointerStroke.Color = BONE
pointerStroke.Thickness = 2
pointerStroke.Parent = pointer

local chancesLabel = Instance.new("TextLabel")
chancesLabel.Name = "Chances"
chancesLabel.Size = UDim2.new(1, -32, 0, 66)
chancesLabel.Position = UDim2.fromOffset(16, 384)
chancesLabel.BackgroundTransparency = 1
chancesLabel.Text = ""
chancesLabel.TextColor3 = Color3.fromRGB(200, 205, 220)
chancesLabel.TextXAlignment = Enum.TextXAlignment.Left
chancesLabel.TextYAlignment = Enum.TextYAlignment.Top
chancesLabel.Font = Enum.Font.GothamBold
chancesLabel.TextSize = 12
chancesLabel.ZIndex = 11
chancesLabel.Parent = panel

local resultLabel = Instance.new("TextLabel")
resultLabel.Name = "Resultado"
resultLabel.Size = UDim2.new(1, -32, 0, 30)
resultLabel.Position = UDim2.fromOffset(16, 452)
resultLabel.BackgroundTransparency = 1
resultLabel.Text = ""
resultLabel.TextColor3 = GOLD
resultLabel.Font = Enum.Font.GothamBlack
resultLabel.TextSize = 17
resultLabel.ZIndex = 11
resultLabel.Parent = panel

local spinButton = Instance.new("TextButton")
spinButton.Name = "Girar"
spinButton.Size = UDim2.fromOffset(220, 44)
spinButton.AnchorPoint = Vector2.new(0.5, 0)
spinButton.Position = UDim2.new(0.5, 0, 0, 486)
spinButton.BackgroundColor3 = Color3.fromRGB(146, 112, 44)
spinButton.Text = "GIRAR GRÁTIS"
spinButton.TextColor3 = Color3.fromRGB(255, 246, 220)
spinButton.Font = Enum.Font.GothamBlack
spinButton.TextSize = 17
spinButton.ZIndex = 11
spinButton.Parent = panel
local spinCorner = Instance.new("UICorner")
spinCorner.CornerRadius = UDim.new(0, 10)
spinCorner.Parent = spinButton

-- ==========================================
-- MONTAGEM DA RODA (mesma tecnica da roleta do
-- assassino: placa ancorada no centro, girando em
-- grupo com AnchorPoint 0.5/0.5 -- a licao da 0.9.6).
-- ==========================================
local segmentosAtuais = nil
local girando = false

local function montarRoda(segmentos)
	segmentosAtuais = segmentos
	for _, child in ipairs(spinGroup:GetChildren()) do
		child:Destroy()
	end
	local count = #segmentos
	local segmentAngle = 360 / count
	local plateHeight = math.clamp(segmentAngle / 360 * 1.35, 0.16, 0.30)
	for i, seg in ipairs(segmentos) do
		local plate = Instance.new("Frame")
		plate.Name = "Segmento" .. i
		plate.AnchorPoint = Vector2.new(0, 0.5)
		plate.Position = UDim2.fromScale(0.5, 0.5)
		plate.Size = UDim2.fromScale(0.47, plateHeight)
		plate.Rotation = (i - 1) * segmentAngle
		plate.BackgroundColor3 = seg.Cor or Color3.fromRGB(80, 80, 100)
		plate.BorderSizePixel = 0
		plate.ZIndex = 12
		plate.Parent = spinGroup
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.35, 0)
		corner.Parent = plate
		local stroke = Instance.new("UIStroke")
		stroke.Color = BONE
		stroke.Transparency = 0.35
		stroke.Thickness = 1.5
		stroke.Parent = plate
		local label = Instance.new("TextLabel")
		label.AnchorPoint = Vector2.new(0, 0.5)
		label.Position = UDim2.fromScale(0.18, 0.5)
		label.Size = UDim2.fromScale(0.8, 0.9)
		label.BackgroundTransparency = 1
		label.Text = seg.Nome or ""
		label.TextColor3 = if seg.Nome == "HACKER X1"
			then HACKER_GREEN else BONE
		label.TextStrokeColor3 = Color3.fromRGB(10, 8, 12)
		label.TextStrokeTransparency = 0.35
		label.Font = Enum.Font.GothamBlack
		label.TextScaled = true
		label.TextTruncate = Enum.TextTruncate.AtEnd
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.ZIndex = 13
		label.Parent = plate
		local size = Instance.new("UITextSizeConstraint")
		size.MinTextSize = 9
		size.MaxTextSize = 14
		size.Parent = label
	end
	-- As chances, escritas na tela (peso = % direto).
	local partes = { "CHANCES:" }
	for _, seg in ipairs(segmentos) do
		partes[#partes + 1] = string.format("%s %d%%",
			seg.Nome or "?", seg.Peso or 0)
	end
	chancesLabel.Text = table.concat(partes, "  •  ")
	spinGroup.Rotation = 0
end

local function atualizarBotaoGirar()
	local falta = segundosRestantes()
	if girando then
		spinButton.Text = "GIRANDO..."
		spinButton.BackgroundColor3 = Color3.fromRGB(90, 84, 70)
	elseif falta > 0 then
		spinButton.Text = formatarEspera(falta)
		spinButton.BackgroundColor3 = Color3.fromRGB(90, 84, 70)
	else
		spinButton.Text = "GIRAR GRÁTIS"
		spinButton.BackgroundColor3 = Color3.fromRGB(146, 112, 44)
	end
	waitLabel.Text = if falta > 0
		then formatarEspera(falta) else "GIRO GRÁTIS PRONTO! 🎉"
end

local function atualizarVisibilidade()
	local noLobby = player:GetAttribute("EmPartida") ~= true
		and player:GetAttribute("EmTeste") ~= true
	openButton.Visible = noLobby
	waitLabel.Visible = noLobby
	if not noLobby then
		panel.Visible = false
	end
end
player:GetAttributeChangedSignal("EmPartida"):Connect(atualizarVisibilidade)
player:GetAttributeChangedSignal("EmTeste"):Connect(atualizarVisibilidade)
player:GetAttributeChangedSignal("RoletaPremiosProximo"):Connect(atualizarBotaoGirar)
atualizarVisibilidade()
atualizarBotaoGirar()

-- Reloginho da espera: atualiza os textos 1x por segundo.
task.spawn(function()
	while true do
		task.wait(1)
		atualizarBotaoGirar()
	end
end)

openButton.MouseButton1Click:Connect(function()
	somLocal("AbrirLoja")
	panel.Visible = true
	resultLabel.Text = ""
	prizeEvent:FireServer("Dados")
end)
closeButton.MouseButton1Click:Connect(function()
	somLocal("Clique")
	panel.Visible = false
end)
spinButton.MouseButton1Click:Connect(function()
	if girando or segundosRestantes() > 0 then return end
	somLocal("Clique")
	prizeEvent:FireServer("Girar")
end)

prizeEvent.OnClientEvent:Connect(function(comando, segmentos, extra1, extra2)
	if comando == "Dados" then
		if type(segmentos) == "table" then
			montarRoda(segmentos)
		end
		atualizarBotaoGirar()
	elseif comando == "Resultado" then
		if type(segmentos) == "table" then
			montarRoda(segmentos)
		end
		local winnerIndex = math.clamp(math.floor(tonumber(extra1) or 1),
			1, #(segmentosAtuais or {}))
		local resultado = extra2
		panel.Visible = true
		girando = true
		atualizarBotaoGirar()
		somLocal("RoletaGirando")
		-- A mesma matematica da roleta do assassino: o
		-- centro do segmento vencedor para no topo (270).
		local count = #segmentosAtuais
		local segmentAngle = 360 / count
		local winnerCenter = (winnerIndex - 1) * segmentAngle
			+ segmentAngle / 2
		local finalRotation = 360 * 5 + ((270 - winnerCenter) % 360)
		spinGroup.Rotation = 0
		local tween = TweenService:Create(spinGroup,
			TweenInfo.new(5, Enum.EasingStyle.Quint,
				Enum.EasingDirection.Out),
			{ Rotation = finalRotation })
		tween:Play()
		tween.Completed:Wait()
		somLocal("RoletaParou")
		girando = false
		resultLabel.Text = resultado or ""
		resultLabel.TextColor3 = if segmentosAtuais[winnerIndex]
			and segmentosAtuais[winnerIndex].Nome == "HACKER X1"
			then HACKER_GREEN else GOLD
		atualizarBotaoGirar()
	end
end)
