-- ==========================================
-- PEGA-PEGA EXTREMO - ROLETA DO ASSASSINO (cliente)
-- VERSAO 0.9.4
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Quando o lobby acaba, o SERVIDOR sorteia o assassino
-- e manda para cada participante: a lista de nomes (na
-- ordem dos segmentos), o INDICE do sorteado e o tempo
-- de giro. Este script SO ANIMA a roleta: gira a roda
-- desacelerando ate parar exatamente no indice que o
-- servidor mandou, crava a faca no nome e anuncia
-- "O ASSASSINO E: <nome>".
-- O cliente NUNCA decide o resultado: se o servidor
-- mandou o indice 3, a roda para no 3, sempre.
-- Quem nao e participante (entrou depois do sorteio)
-- nao recebe o evento, nao ve a roleta e nao trava a
-- rodada: so ve o aviso do assassino e joga na proxima.
-- Direcao de arte: terror natalino, tela limpa, texto
-- grande so nesta revelacao, some sozinha no fim.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local rouletteEvent = ReplicatedStorage:WaitForChild("RoletaEvento")
local playerGui = player:WaitForChild("PlayerGui")

local SPINS = 5 -- voltas completas antes de parar no sorteado
local REVEAL_HOLD = 1.9 -- segundos lendo o anuncio (servidor espera o resto)

local BONE = Color3.fromRGB(238, 232, 222)
local GOLD = Color3.fromRGB(255, 196, 64)
local DARK_RED = Color3.fromRGB(92, 18, 24)
-- Cores alternadas dos segmentos (terror natalino contido).
local SEGMENT_COLORS = {
	Color3.fromRGB(128, 34, 40), -- vermelho gasto
	Color3.fromRGB(38, 74, 48), -- verde pinheiro
	Color3.fromRGB(72, 48, 96), -- roxo sombrio
	Color3.fromRGB(84, 70, 44), -- osso escuro/dourado gasto
}

local gui = Instance.new("ScreenGui")
gui.Name = "RoletaHUD"
gui.ResetOnSpawn = false
gui.DisplayOrder = 20 -- por cima das outras telas
gui.Enabled = false
gui.Parent = playerGui

-- Fundo escurecido: segura o clima e destaca a roda.
local dim = Instance.new("Frame")
dim.Name = "Fundo"
dim.Size = UDim2.fromScale(1, 1)
dim.BackgroundColor3 = Color3.fromRGB(5, 4, 8)
dim.BackgroundTransparency = 0.35
dim.BorderSizePixel = 0
dim.Parent = gui

local title = Instance.new("TextLabel")
title.Name = "Titulo"
title.AnchorPoint = Vector2.new(0.5, 0)
title.Position = UDim2.fromScale(0.5, 0.05)
title.Size = UDim2.fromScale(0.94, 0.09)
title.BackgroundTransparency = 1
title.Text = "ROLETA DO ASSASSINO"
title.TextColor3 = BONE
title.TextStrokeColor3 = DARK_RED
title.TextStrokeTransparency = 0.2
title.Font = Enum.Font.Creepster
title.TextScaled = true
title.Parent = gui
local titleSize = Instance.new("UITextSizeConstraint")
titleSize.MinTextSize = 20
titleSize.MaxTextSize = 38
titleSize.Parent = title

-- Moldura central: segura disco, segmentos, ponteiro e
-- faca SEM girar (quem gira e so o grupo de segmentos).
local centerFrame = Instance.new("Frame")
centerFrame.Name = "MolduraRoleta"
centerFrame.AnchorPoint = Vector2.new(0.5, 0.5)
centerFrame.Position = UDim2.fromScale(0.5, 0.47)
centerFrame.Size = UDim2.fromScale(0.62, 0.62)
centerFrame.BackgroundTransparency = 1
centerFrame.BorderSizePixel = 0
centerFrame.Parent = gui
local aspect = Instance.new("UIAspectRatioConstraint")
aspect.AspectRatio = 1
aspect.Parent = centerFrame
local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(250, 250)
sizeLimit.MaxSize = Vector2.new(460, 460)
sizeLimit.Parent = centerFrame

-- Disco da roda.
local disc = Instance.new("Frame")
disc.Name = "Disco"
disc.Size = UDim2.fromScale(1, 1)
disc.BackgroundColor3 = Color3.fromRGB(16, 14, 22)
disc.BorderSizePixel = 0
disc.Parent = centerFrame
local discCorner = Instance.new("UICorner")
discCorner.CornerRadius = UDim.new(0.5, 0)
discCorner.Parent = disc
local discStroke = Instance.new("UIStroke")
discStroke.Color = Color3.fromRGB(150, 44, 52)
discStroke.Thickness = 4
discStroke.Parent = disc

-- Grupo que gira: os segmentos (placas com os nomes).
local spinGroup = Instance.new("Frame")
spinGroup.Name = "Segmentos"
spinGroup.Size = UDim2.fromScale(1, 1)
spinGroup.BackgroundTransparency = 1
spinGroup.BorderSizePixel = 0
spinGroup.Parent = centerFrame

-- Miolo da roda.
local hub = Instance.new("TextLabel")
hub.Name = "Miolo"
hub.AnchorPoint = Vector2.new(0.5, 0.5)
hub.Position = UDim2.fromScale(0.5, 0.5)
hub.Size = UDim2.fromScale(0.2, 0.2)
hub.BackgroundColor3 = Color3.fromRGB(24, 20, 30)
hub.BorderSizePixel = 0
hub.Text = "💀"
hub.TextScaled = true
hub.Font = Enum.Font.GothamBlack
hub.Parent = centerFrame
local hubCorner = Instance.new("UICorner")
hubCorner.CornerRadius = UDim.new(0.5, 0)
hubCorner.Parent = hub
local hubStroke = Instance.new("UIStroke")
hubStroke.Color = GOLD
hubStroke.Thickness = 2
hubStroke.Parent = hub

-- Ponteiro no topo: e nele que o segmento vencedor para.
local pointer = Instance.new("Frame")
pointer.Name = "Ponteiro"
pointer.AnchorPoint = Vector2.new(0.5, 0.5)
pointer.Position = UDim2.fromScale(0.5, 0.01)
pointer.Size = UDim2.fromOffset(30, 30)
pointer.Rotation = 45
pointer.BackgroundColor3 = Color3.fromRGB(200, 40, 48)
pointer.BorderSizePixel = 0
pointer.ZIndex = 5
pointer.Parent = centerFrame
local pointerStroke = Instance.new("UIStroke")
pointerStroke.Color = BONE
pointerStroke.Thickness = 2
pointerStroke.Parent = pointer

-- FACA: cabo + guarda + lamina, montada de pecinhas.
-- Fica escondida acima da roda e "voa" cravando no
-- segmento vencedor quando a roda para.
local knife = Instance.new("Frame")
knife.Name = "Faca"
knife.AnchorPoint = Vector2.new(0.5, 1)
knife.Position = UDim2.fromScale(0.5, -0.6)
knife.Size = UDim2.fromOffset(30, 118)
knife.BackgroundTransparency = 1
knife.BorderSizePixel = 0
knife.Visible = false
knife.ZIndex = 6
knife.Parent = centerFrame

local handle = Instance.new("Frame")
handle.AnchorPoint = Vector2.new(0.5, 0)
handle.Position = UDim2.fromScale(0.5, 0)
handle.Size = UDim2.fromScale(0.62, 0.34)
handle.BackgroundColor3 = Color3.fromRGB(74, 48, 30)
handle.BorderSizePixel = 0
handle.ZIndex = 6
handle.Parent = knife
local handleCorner = Instance.new("UICorner")
handleCorner.CornerRadius = UDim.new(0, 5)
handleCorner.Parent = handle

local guard = Instance.new("Frame")
guard.AnchorPoint = Vector2.new(0.5, 0)
guard.Position = UDim2.fromScale(0.5, 0.34)
guard.Size = UDim2.fromScale(1, 0.09)
guard.BackgroundColor3 = GOLD
guard.BorderSizePixel = 0
guard.ZIndex = 6
guard.Parent = knife

local blade = Instance.new("Frame")
blade.AnchorPoint = Vector2.new(0.5, 0)
blade.Position = UDim2.fromScale(0.5, 0.43)
blade.Size = UDim2.fromScale(0.46, 0.44)
blade.BackgroundColor3 = Color3.fromRGB(205, 208, 216)
blade.BorderSizePixel = 0
blade.ZIndex = 6
blade.Parent = knife

local tip = Instance.new("Frame")
tip.AnchorPoint = Vector2.new(0.5, 0.5)
tip.Position = UDim2.fromScale(0.5, 0.93)
tip.Size = UDim2.fromOffset(15, 15)
tip.Rotation = 45
tip.BackgroundColor3 = Color3.fromRGB(205, 208, 216)
tip.BorderSizePixel = 0
tip.ZIndex = 6
tip.Parent = knife

-- Anuncio do resultado, embaixo da roda.
local announce = Instance.new("Frame")
announce.Name = "Anuncio"
announce.AnchorPoint = Vector2.new(0.5, 0)
announce.Position = UDim2.fromScale(0.5, 0.8)
announce.Size = UDim2.fromScale(0.94, 0.16)
announce.BackgroundTransparency = 1
announce.BorderSizePixel = 0
announce.Visible = false
announce.Parent = gui

local announceTop = Instance.new("TextLabel")
announceTop.Size = UDim2.fromScale(1, 0.38)
announceTop.BackgroundTransparency = 1
announceTop.Text = "O ASSASSINO É:"
announceTop.TextColor3 = BONE
announceTop.TextStrokeColor3 = DARK_RED
announceTop.TextStrokeTransparency = 0.2
announceTop.Font = Enum.Font.Creepster
announceTop.TextScaled = true
announceTop.Parent = announce
local announceTopSize = Instance.new("UITextSizeConstraint")
announceTopSize.MinTextSize = 16
announceTopSize.MaxTextSize = 30
announceTopSize.Parent = announceTop

local announceName = Instance.new("TextLabel")
announceName.Position = UDim2.fromScale(0, 0.38)
announceName.Size = UDim2.fromScale(1, 0.62)
announceName.BackgroundTransparency = 1
announceName.Text = ""
announceName.TextColor3 = GOLD
announceName.TextStrokeColor3 = DARK_RED
announceName.TextStrokeTransparency = 0.1
announceName.Font = Enum.Font.Creepster
announceName.TextScaled = true
announceName.Parent = announce
local announceNameSize = Instance.new("UITextSizeConstraint")
announceNameSize.MinTextSize = 22
announceNameSize.MaxTextSize = 52
announceNameSize.Parent = announceName

local spinning = false

-- Monta um segmento (placa radial com o nome). A placa
-- nasce no centro da roda e aponta para o seu angulo;
-- quando o grupo gira, ela gira junto ao redor do miolo.
local function makeSegment(index, name, angle)
	local plate = Instance.new("Frame")
	plate.Name = "Segmento" .. index
	plate.AnchorPoint = Vector2.new(0, 0.5)
	plate.Position = UDim2.fromScale(0.5, 0.5)
	plate.Size = UDim2.fromScale(0.47, 0.15)
	plate.Rotation = angle
	plate.BackgroundColor3 = SEGMENT_COLORS[((index - 1) % #SEGMENT_COLORS) + 1]
	plate.BorderSizePixel = 0
	plate.Parent = spinGroup
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.35, 0)
	corner.Parent = plate

	local label = Instance.new("TextLabel")
	label.AnchorPoint = Vector2.new(0, 0.5)
	label.Position = UDim2.fromScale(0.2, 0.5)
	label.Size = UDim2.fromScale(0.78, 0.9)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = BONE
	label.Font = Enum.Font.GothamBlack
	label.TextScaled = true
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = plate
	local labelSize = Instance.new("UITextSizeConstraint")
	labelSize.MinTextSize = 9
	labelSize.MaxTextSize = 15
	labelSize.Parent = label
	return plate
end

local function spin(names, winnerIndex, spinTime)
	if spinning then return end
	if type(names) ~= "table" or #names == 0 then return end
	winnerIndex = math.clamp(math.floor(tonumber(winnerIndex) or 1), 1, #names)
	spinTime = tonumber(spinTime) or 5
	spinning = true

	-- Limpa os segmentos da rodada anterior e monta os novos.
	for _, child in ipairs(spinGroup:GetChildren()) do
		child:Destroy()
	end
	local count = #names
	local segmentAngle = 360 / count
	local plates = {}
	for i, name in ipairs(names) do
		plates[i] = makeSegment(i, tostring(name), (i - 1) * segmentAngle)
	end

	spinGroup.Rotation = 0
	knife.Visible = false
	announce.Visible = false
	gui.Enabled = true

	-- Matematica da parada: o centro do segmento vencedor
	-- tem angulo (indice-1)*segmento + segmento/2 na roda.
	-- Girando a roda de R, ele vai para esse angulo + R.
	-- Queremos ele no TOPO (270 graus, onde esta o
	-- ponteiro). R = voltas completas + o ajuste exato.
	local winnerCenter = (winnerIndex - 1) * segmentAngle + segmentAngle / 2
	local finalRotation = 360 * SPINS + ((270 - winnerCenter) % 360)
	local tween = TweenService:Create(spinGroup,
		TweenInfo.new(spinTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Rotation = finalRotation })
	tween:Play()
	tween.Completed:Wait()

	-- Vencedor acende em dourado.
	local winnerPlate = plates[winnerIndex]
	if winnerPlate then
		winnerPlate.BackgroundColor3 = Color3.fromRGB(146, 112, 44)
		local stroke = Instance.new("UIStroke")
		stroke.Color = GOLD
		stroke.Thickness = 3
		stroke.Parent = winnerPlate
	end

	-- A FACA voa de cima e crava no segmento vencedor.
	knife.Position = UDim2.fromScale(0.5, -0.6)
	knife.Visible = true
	local knifeTween = TweenService:Create(knife,
		TweenInfo.new(0.38, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ Position = UDim2.fromScale(0.5, -0.02) })
	knifeTween:Play()
	knifeTween.Completed:Wait()

	-- Anuncio grande do resultado.
	announceName.Text = tostring(names[winnerIndex])
	announce.Visible = true
	task.wait(REVEAL_HOLD)

	-- Some sozinha: a partida comeca (o servidor solta
	-- todo mundo logo depois da revelacao).
	gui.Enabled = false
	spinning = false
end

rouletteEvent.OnClientEvent:Connect(function(names, winnerIndex, spinTime)
	task.spawn(spin, names, winnerIndex, spinTime)
end)
