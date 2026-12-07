-- ==========================================
-- PEGA-PEGA EXTREMO - ROLETA DO ASSASSINO (cliente)
-- VERSAO 1.2.2
-- StarterPlayerScripts (src/client)
-- ==========================================
-- 1.2.2 (reteste da familia no celular): os nomes
-- ficaram certos (1.0.12), mas "as cores nao ficou
-- separada": com 2 jogadores o disco aparecia quase
-- todo escuro e a fatia de um jogador sumia no fundo.
-- Causa: o segmento era uma PLACA RETANGULAR estreita
-- (altura maxima 0,30 do diametro) sobre um disco
-- quase preto, com paleta apagada (vermelho gasto,
-- osso escuro). Agora cada segmento e uma FATIA DE
-- VERDADE: um leque de barrinhas radiais finas que
-- preenche o arco inteiro do jogador, do centro ate
-- perto da borda, numa cor viva propria (paleta fixa
-- de 8 cores bem separadas), com uma folguinha do
-- disco escuro entre uma fatia e outra. Sorteio,
-- parada, faca e anuncio NAO mudaram.
-- 1.0.12 (reteste da familia no celular): os nomes
-- dos jogadores ficavam COLADOS uns nos outros --
-- o nome era filho da placa, comecava colado no
-- miolo e vazava para o segmento vizinho. Agora o
-- nome e um rotulo SOLTO no grupo giratorio (o
-- mesmo desenho da roleta de premios): centrado na
-- linha do proprio segmento, na metade de fora da
-- placa, com a largura calculada pelo espaco ate o
-- vizinho e truncamento elegante para nome longo.
-- Sorteio, parada, faca e anuncio NAO mudaram.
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
-- 0.9.5: este script tambem mostra a TELA DE ABERTURA
-- (tela preta "PEGA-PEGA EXTREMO / COMECOU!" com o nome
-- do jogador) logo depois da roleta -- ver o fim do
-- arquivo.
-- Visual da roda (0.9.5): ROLETA DE CASSINO de verdade,
-- inspirada na roleta do video de propaganda -- aro
-- dourado com bolinhas em volta, disco elegante,
-- miolo metalico e ponteiro dourado. Desde a 1.2.2 as
-- fatias sao cheias, cada uma na cor viva do jogador,
-- separadas por uma folga do disco escuro. Os nomes
-- entram EM ORDEM nos segmentos (a ordem que o
-- servidor mandou, um nome por segmento, sem
-- embaralhar), centrados e legiveis em cada segmento
-- (desde a 1.0.12, como rotulos soltos no grupo).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local rouletteEvent = ReplicatedStorage:WaitForChild("RoletaEvento")
local aberturaEvent = ReplicatedStorage:WaitForChild("AberturaEvento")
local playerGui = player:WaitForChild("PlayerGui")

local SPINS = 5 -- voltas completas antes de parar no sorteado
local REVEAL_HOLD = 1.9 -- segundos lendo o anuncio (servidor espera o resto)

local BONE = Color3.fromRGB(238, 232, 222)
local GOLD = Color3.fromRGB(255, 196, 64)
local DARK_RED = Color3.fromRGB(92, 18, 24)
-- Paleta das fatias (1.2.2): 8 cores VIVAS e bem
-- separadas entre si, uma por jogador (pelo indice
-- dele no sorteio). Ate a 1.0.12 a paleta era apagada
-- (vermelho gasto, osso escuro...) e, somada a placa
-- estreita, a fatia se confundia com o disco escuro.
-- Cores vizinhas na roda nunca sao parecidas: a ordem
-- da paleta ja intercala tons quentes e frios.
local SEGMENT_COLORS = {
	Color3.fromRGB(35, 200, 85), -- 1 verde vivo
	Color3.fromRGB(238, 45, 62), -- 2 vermelho vivo
	Color3.fromRGB(40, 135, 255), -- 3 azul vivo
	Color3.fromRGB(255, 205, 25), -- 4 amarelo
	Color3.fromRGB(155, 70, 225), -- 5 roxo
	Color3.fromRGB(255, 125, 25), -- 6 laranja
	Color3.fromRGB(255, 70, 165), -- 7 rosa
	Color3.fromRGB(25, 200, 215), -- 8 ciano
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

-- ARO DOURADO da roleta de cassino (0.9.5): um anel
-- maior atras do disco, em madeira escura com filete
-- dourado, e bolinhas metalicas em volta -- o visual
-- premium de sorteio que o filho viu no video.
local rim = Instance.new("Frame")
rim.Name = "Aro"
rim.AnchorPoint = Vector2.new(0.5, 0.5)
rim.Position = UDim2.fromScale(0.5, 0.5)
rim.Size = UDim2.fromScale(1.1, 1.1)
rim.BackgroundColor3 = Color3.fromRGB(96, 62, 30) -- madeira do aro
rim.BorderSizePixel = 0
rim.ZIndex = 1
rim.Parent = centerFrame
local rimCorner = Instance.new("UICorner")
rimCorner.CornerRadius = UDim.new(0.5, 0)
rimCorner.Parent = rim
local rimStroke = Instance.new("UIStroke")
rimStroke.Color = GOLD
rimStroke.Thickness = 3
rimStroke.Parent = rim

-- Bolinhas do aro: 12 esferinhas douradas igualmente
-- espacadas sobre o anel, como os pinos da roleta real.
-- 1.0.9 (item F): elas ficam guardadas na lista
-- aroStuds -- durante o giro, piscam alternadas
-- (perseguicao de luz de cassino); ao parar, voltam
-- ao dourado firme.
local aroStuds = {}
for i = 0, 11 do
	local angle = math.rad(i * 30)
	local stud = Instance.new("Frame")
	stud.Name = "BolinhaAro"
	stud.AnchorPoint = Vector2.new(0.5, 0.5)
	stud.Position = UDim2.fromScale(
		0.5 + math.cos(angle) * 0.522,
		0.5 + math.sin(angle) * 0.522)
	stud.Size = UDim2.fromOffset(13, 13)
	stud.BackgroundColor3 = GOLD
	stud.BorderSizePixel = 0
	stud.ZIndex = 2
	stud.Parent = centerFrame
	aroStuds[#aroStuds + 1] = stud
	local studCorner = Instance.new("UICorner")
	studCorner.CornerRadius = UDim.new(0.5, 0)
	studCorner.Parent = stud
end

-- Disco da roda.
local disc = Instance.new("Frame")
disc.Name = "Disco"
disc.Size = UDim2.fromScale(1, 1)
disc.BackgroundColor3 = Color3.fromRGB(16, 14, 22)
disc.BorderSizePixel = 0
disc.ZIndex = 2
disc.Parent = centerFrame
local discCorner = Instance.new("UICorner")
discCorner.CornerRadius = UDim.new(0.5, 0)
discCorner.Parent = disc
local discStroke = Instance.new("UIStroke")
discStroke.Color = Color3.fromRGB(150, 44, 52)
discStroke.Thickness = 4
discStroke.Parent = disc

-- Grupo que gira: os segmentos (fatias com os nomes).
-- ZIndex 3: acima do disco (2) e do aro (1).
-- CORRECAO 0.9.6 (o bug do "redondo todo cinza"): o
-- grupo PRECISA ter AnchorPoint (0.5, 0.5) e Position
-- (0.5, 0.5). Sem isso, o Roblox gira o grupo em torno
-- do CANTO superior esquerdo dele: durante o giro as
-- placas coloridas orbitavam para fora do disco e, ao
-- parar, ficavam deslocadas para fora da roda -- na
-- tela sobrava so o disco escuro/cinza, sem segmento
-- e sem nome nenhum. Com a ancora no centro, o grupo
-- cobre a moldura igual a antes, mas gira em torno do
-- miolo da roleta, que e o certo.
local spinGroup = Instance.new("Frame")
spinGroup.Name = "Segmentos"
spinGroup.AnchorPoint = Vector2.new(0.5, 0.5)
spinGroup.Position = UDim2.fromScale(0.5, 0.5)
spinGroup.Size = UDim2.fromScale(1, 1)
spinGroup.BackgroundTransparency = 1
spinGroup.BorderSizePixel = 0
spinGroup.ZIndex = 3
spinGroup.Parent = centerFrame

-- Miolo da roda.
local hub = Instance.new("TextLabel")
hub.Name = "Miolo"
hub.AnchorPoint = Vector2.new(0.5, 0.5)
hub.Position = UDim2.fromScale(0.5, 0.5)
hub.Size = UDim2.fromScale(0.2, 0.2)
hub.BackgroundColor3 = Color3.fromRGB(24, 20, 30)
hub.BorderSizePixel = 0
hub.ZIndex = 6 -- 0.9.6: acima das placas (3) e dos nomes (4)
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
pointer.ZIndex = 7 -- 0.9.6: acima do miolo (6)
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
knife.ZIndex = 8
knife.Parent = centerFrame

local handle = Instance.new("Frame")
handle.AnchorPoint = Vector2.new(0.5, 0)
handle.Position = UDim2.fromScale(0.5, 0)
handle.Size = UDim2.fromScale(0.62, 0.34)
handle.BackgroundColor3 = Color3.fromRGB(74, 48, 30)
handle.BorderSizePixel = 0
handle.ZIndex = 8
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
guard.ZIndex = 8
guard.Parent = knife

local blade = Instance.new("Frame")
blade.AnchorPoint = Vector2.new(0.5, 0)
blade.Position = UDim2.fromScale(0.5, 0.43)
blade.Size = UDim2.fromScale(0.46, 0.44)
blade.BackgroundColor3 = Color3.fromRGB(205, 208, 216)
blade.BorderSizePixel = 0
blade.ZIndex = 8
blade.Parent = knife

local tip = Instance.new("Frame")
tip.AnchorPoint = Vector2.new(0.5, 0.5)
tip.Position = UDim2.fromScale(0.5, 0.93)
tip.Size = UDim2.fromOffset(15, 15)
tip.Rotation = 45
tip.BackgroundColor3 = Color3.fromRGB(205, 208, 216)
tip.BorderSizePixel = 0
tip.ZIndex = 8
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

-- Monta um segmento: a FATIA do jogador (1.2.2).
-- Ate a 1.0.12 o segmento era UMA placa retangular
-- estreita (altura maxima 0,30 do diametro): ela so
-- pintava uma faixa no meio do arco do jogador e o
-- resto do arco ficava com o fundo do disco, quase
-- preto -- com a paleta apagada da epoca, a fatia de
-- um jogador sumia no fundo ("as cores nao ficou
-- separada", no relato da familia com o print).
-- Agora a fatia e um LEQUE de barrinhas radiais
-- finas (uma a cada 3 graus, com altura de sobra para
-- se sobreporem na borda): juntas, elas preenchem o
-- arco INTEIRO do jogador, do centro ate o raio 0,47
-- (perto da borda do disco), na cor viva dele. Entre
-- uma fatia e a vizinha fica uma folga de 6 graus sem
-- pintar: mesmo descontando o quanto a barrinha
-- avanca para os lados na borda, sobra faixa do disco
-- escuro separando uma fatia da outra.
-- Retorna a lista de barrinhas da fatia: o pulso
-- dourado do vencedor (1.0.9) pinta a lista inteira.
-- O NOME nao mora aqui: ver makeNameLabel (1.0.12).
local FATIA_RAIO = 0.47 -- mesmo comprimento da placa antiga
local FATIA_PASSO = 3 -- graus entre uma barrinha e outra
local FATIA_FOLGA = 6 -- graus de disco escuro entre fatias vizinhas
local function makeSegment(index, startAngle, segmentAngle)
	local color = SEGMENT_COLORS[((index - 1) % #SEGMENT_COLORS) + 1]
	-- Altura da barrinha: o espaco que ela precisa
	-- cobrir na borda (raio maximo) + 30% de sobra,
	-- para nenhuma fresta abrir entre barrinhas.
	local barHeight = 2 * FATIA_RAIO
		* math.tan(math.rad(FATIA_PASSO / 2)) * 1.3
	local bars = {}
	local first = startAngle + FATIA_FOLGA / 2
	local last = startAngle + segmentAngle - FATIA_FOLGA / 2
	local angle = first
	while angle <= last + 0.01 do
		local bar = Instance.new("Frame")
		bar.Name = "Segmento" .. index
		bar.AnchorPoint = Vector2.new(0, 0.5)
		bar.Position = UDim2.fromScale(0.5, 0.5)
		bar.Size = UDim2.fromScale(FATIA_RAIO, barHeight)
		bar.Rotation = angle
		bar.BackgroundColor3 = color
		bar.BorderSizePixel = 0
		-- 0.9.6: ZIndex explicito na fatia (3) e no
		-- nome (4): o disco (2) nunca cobre a fatia.
		bar.ZIndex = 3
		bar.Parent = spinGroup
		bars[#bars + 1] = bar
		angle += FATIA_PASSO
	end
	return bars
end

-- O NOME do jogador (1.0.12): rotulo SOLTO no grupo
-- que gira -- NAO e mais filho da placa. Ate a 1.0.9
-- o nome era filho da placa: comecava a 20% do
-- centro (colado no miolo, que cobria o comeco dos
-- nomes) e a caixa dele seguia a placa reta, entao
-- em roda cheia os nomes se encostavam e liam como
-- uma coisa so ("chapolin boladao e o mini theo ta
-- muito junto", no relato da familia). Agora:
-- * o rotulo senta CENTRADO na linha central do
--   proprio segmento (o mesmo angulo da placa), no
--   raio 0,31 do diametro -- longe do miolo (raio
--   0,10) e dentro do comprimento da placa (0,47);
-- * a LARGURA dele e ~92% do arco ate o vizinho
--   naquele raio: com 2 jogadores a caixa e larga e
--   os nomes ficam em lados opostos; com 8, cada
--   nome tem o seu espaco contado e NUNCA encosta
--   no do lado;
-- * nome comprido demais ENCOLHE (TextScaled) e, no
--   limite, trunca com "..." (TextTruncate) -- nunca
--   vaza para o segmento vizinho;
-- * nos segmentos da metade esquerda (90 a 270
--   graus), o rotulo ganha +180 graus: nome nunca
--   fica de cabeca para baixo (o mesmo truque da
--   roleta de premios).
-- * 1.2.2: a cor do texto segue a cor da fatia --
--   fatia clara (amarelo, ciano, verde, laranja,
--   rosa) leva texto bem escuro com contorno claro;
--   fatia escura (vermelho, azul, roxo) leva o texto
--   osso de sempre com contorno escuro. Nome legivel
--   em qualquer uma das 8 cores.
local function makeNameLabel(index, name, angle, segmentAngle)
	local rad = math.rad(angle)
	local raio = 0.31
	local arco = 2 * math.pi * raio * (segmentAngle / 360)
	local label = Instance.new("TextLabel")
	label.Name = "Nome" .. index
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.Position = UDim2.fromScale(
		0.5 + raio * math.cos(rad),
		0.5 + raio * math.sin(rad))
	label.Size = UDim2.fromScale(
		math.clamp(arco * 0.92, 0.15, 0.36), 0.13)
	local rotuloRot = angle % 360
	if rotuloRot > 90 and rotuloRot < 270 then
		rotuloRot += 180 -- nunca de cabeca para baixo
	end
	label.Rotation = rotuloRot
	label.BackgroundTransparency = 1
	label.Text = name
	-- 1.2.2: texto claro ou escuro conforme o brilho
	-- da cor da fatia (luminancia percebida).
	local segColor = SEGMENT_COLORS[((index - 1) % #SEGMENT_COLORS) + 1]
	local brilho = 0.299 * segColor.R + 0.587 * segColor.G
		+ 0.114 * segColor.B
	if brilho > 0.55 then
		label.TextColor3 = Color3.fromRGB(18, 14, 10)
		label.TextStrokeColor3 = Color3.fromRGB(255, 250, 238)
	else
		label.TextColor3 = BONE
		label.TextStrokeColor3 = Color3.fromRGB(10, 8, 12)
	end
	label.TextStrokeTransparency = 0.35 -- contorno p/ ler em qualquer cor de segmento
	label.ZIndex = 4 -- 0.9.6: nome sempre acima da placa (3)
	label.Font = Enum.Font.GothamBlack
	label.TextScaled = true
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.TextXAlignment = Enum.TextXAlignment.Center
	label.Parent = spinGroup
	local labelSize = Instance.new("UITextSizeConstraint")
	labelSize.MinTextSize = 10
	labelSize.MaxTextSize = 18 -- 1.0.9: nome um tico maior
	labelSize.Parent = label
	return label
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
	-- FALLBACK de nomes (0.9.6): se algum nome vier vazio
	-- ou nao for texto, usa o nome do jogador de mesmo
	-- indice na lista de jogadores; se nem isso existir,
	-- "Jogador N". Segmento sem nome nunca mais.
	local displayNames = {}
	local currentPlayers = Players:GetPlayers()
	for i = 1, count do
		local name = names[i]
		if type(name) ~= "string" or name == "" then
			local fallbackPlayer = currentPlayers[i]
			name = (fallbackPlayer and fallbackPlayer.Name)
				or ("Jogador " .. i)
		end
		displayNames[i] = name
	end
	-- 1.2.2: cada segmento e uma FATIA cheia na cor do
	-- jogador (ver makeSegment); plates[i] guarda a
	-- lista de barrinhas da fatia, para o pulso
	-- dourado do vencedor pintar a fatia inteira.
	local plates = {}
	for i, name in ipairs(displayNames) do
		plates[i] = makeSegment(i, (i - 1) * segmentAngle, segmentAngle)
		-- 1.0.12: o nome vai SOLTO no grupo, centrado
		-- na linha do proprio segmento (ver makeNameLabel).
		makeNameLabel(i, name, (i - 1) * segmentAngle, segmentAngle)
	end

	spinGroup.Rotation = 0
	knife.Visible = false
	announce.Visible = false
	gui.Enabled = true

	-- 1.0.9 (item F): as bolinhas do aro PISCAM em
	-- perseguicao enquanto a roda gira (duas fases
	-- alternadas a cada 0,16s) e apagam de volta ao
	-- dourado firme quando o giro termina.
	task.spawn(function()
		local fase = false
		while spinning do
			fase = not fase
			for idx, stud in ipairs(aroStuds) do
				local aceso = (idx % 2 == 0) == fase
				stud.BackgroundColor3 = if aceso then GOLD
					else Color3.fromRGB(120, 88, 34)
			end
			task.wait(0.16)
		end
		for _, stud in ipairs(aroStuds) do
			stud.BackgroundColor3 = GOLD
		end
	end)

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
	-- 1.0.9 (item F): e BRILHA -- o fundo pulsa entre o
	-- dourado queimado e o dourado vivo durante a
	-- leitura do anuncio (o REVEAL_HOLD), para o olho
	-- nao sair do nome sorteado.
	-- 1.2.2: a fatia agora e um LEQUE de barrinhas --
	-- o pulso pinta a lista inteira da fatia vencedora,
	-- por cima da cor dela, como antes.
	local winnerBars = plates[winnerIndex]
	if winnerBars and #winnerBars > 0 then
		task.spawn(function()
			local fim = os.clock() + REVEAL_HOLD + 0.4
			local vivo = false
			while os.clock() < fim and winnerBars[1].Parent do
				vivo = not vivo
				local cor = if vivo
					then Color3.fromRGB(232, 178, 60)
					else Color3.fromRGB(146, 112, 44)
				for _, bar in ipairs(winnerBars) do
					bar.BackgroundColor3 = cor
				end
				task.wait(0.22)
			end
		end)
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
	announceName.Text = tostring(displayNames[winnerIndex])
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

-- ==========================================
-- TELA DE ABERTURA DA PARTIDA (0.9.5)
-- Pedido do filho: quando a partida comeca, a tela fica
-- TODA PRETA por um instante cinematografico e aparece
-- "PEGA-PEGA EXTREMO", "COMECOU!" e, embaixo, o nome do
-- jogador (cada um ve o PROPRIO nome: usamos o
-- LocalPlayer.Name, o servidor nao manda nome nenhum).
-- O servidor dispara o AberturaEvento DEPOIS da roleta
-- e segura todo mundo CONGELADO durante a abertura:
-- quando esta tela abre (fade no fim), a perseguicao
-- comeca para todos ao mesmo tempo. DisplayOrder 30:
-- por cima da roleta e de tudo. Some sozinha.
-- ==========================================
local openingGui = Instance.new("ScreenGui")
openingGui.Name = "AberturaHUD"
openingGui.ResetOnSpawn = false
openingGui.DisplayOrder = 30
openingGui.Enabled = false
openingGui.Parent = playerGui

local openingBg = Instance.new("Frame")
openingBg.Name = "FundoPreto"
openingBg.Size = UDim2.fromScale(1, 1)
openingBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
openingBg.BackgroundTransparency = 1 -- entra com fade
openingBg.BorderSizePixel = 0
openingBg.Parent = openingGui

local function openingLabel(name, yScale, heightScale, text, color, maxSize)
	local label = Instance.new("TextLabel")
	label.Name = name
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.Position = UDim2.fromScale(0.5, yScale)
	label.Size = UDim2.fromScale(0.94, heightScale)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = color
	label.TextStrokeColor3 = DARK_RED
	label.TextStrokeTransparency = 0.2
	label.TextTransparency = 1 -- entra com fade junto
	label.Font = Enum.Font.Creepster
	label.TextScaled = true
	label.Parent = openingBg
	local constraint = Instance.new("UITextSizeConstraint")
	constraint.MinTextSize = 18
	constraint.MaxTextSize = maxSize
	constraint.Parent = label
	return label
end

local openingTitle = openingLabel("TituloJogo", 0.4, 0.14,
	"PEGA-PEGA EXTREMO", BONE, 54)
local openingStart = openingLabel("Comecou", 0.56, 0.12,
	"COMEÇOU!", GOLD, 46)
local openingName = openingLabel("NomeJogador", 0.78, 0.08,
	player.Name, Color3.fromRGB(160, 220, 170), 30)
openingName.Font = Enum.Font.GothamBlack

local openingRunning = false
local function showOpening(duration)
	if openingRunning then return end
	duration = tonumber(duration) or 2
	openingRunning = true

	openingName.Text = player.Name
	openingBg.BackgroundTransparency = 1
	openingTitle.TextTransparency = 1
	openingStart.TextTransparency = 1
	openingName.TextTransparency = 1
	openingGui.Enabled = true

	-- Fade de entrada rapido (0,25s): a tela fica preta.
	local fadeIn = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	TweenService:Create(openingBg, fadeIn, { BackgroundTransparency = 0 }):Play()
	for _, label in ipairs({ openingTitle, openingStart, openingName }) do
		TweenService:Create(label, fadeIn, { TextTransparency = 0 }):Play()
	end

	-- Segura o texto e, no fim, abre a tela com um fade
	-- de 0,45s que termina JUNTO com o fim da abertura
	-- (o servidor solta os jogadores nesse instante).
	local holdTime = math.max(duration - 0.25 - 0.45, 0)
	task.wait(0.25 + holdTime)
	local fadeOut = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
	TweenService:Create(openingBg, fadeOut, { BackgroundTransparency = 1 }):Play()
	for _, label in ipairs({ openingTitle, openingStart, openingName }) do
		TweenService:Create(label, fadeOut, { TextTransparency = 1 }):Play()
	end
	task.wait(0.45)

	openingGui.Enabled = false
	openingRunning = false
end

aberturaEvent.OnClientEvent:Connect(function(duration)
	task.spawn(showOpening, duration)
end)
