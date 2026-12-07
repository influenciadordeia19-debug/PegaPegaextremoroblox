-- ==========================================
-- PEGA-PEGA EXTREMO - ROLETA DE PREMIOS (cliente)
-- VERSAO 1.0.12 (+ correcao 1.3.1 em montarRoda)
-- StarterPlayerScripts (src/client)
-- ==========================================
-- 1.0.12 (reteste da familia no celular): o painel
-- ficou MENOR e a escala agora desconta a barra
-- superior do Roblox -- titulo, roda, chances,
-- resultado e botoes (GIRAR e o novo RECOLHER)
-- cabem juntos em qualquer celular, sem corte. Os
-- rotulos dos segmentos ganharam largura pela
-- largura do proprio arco (nome e % sem colar no
-- vizinho). A tabela de premios NAO mudou.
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
local Workspace = game:GetService("Workspace")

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

-- ==========================================
-- BOTAO NO LOBBY (esquerda da tela) + selo de espera.
-- 1.0.4 (PRIMEIRO TESTE REAL no celular): o botao ficava
-- no MEIO da esquerda (0.5 da altura), que em celular
-- deitado cai EXATAMENTE em cima do painel de MISSOES:
-- os textos dos dois se atropelavam em todas as telas.
-- Agora a esquerda e UMA COLUNA so (ver Missoes.client):
-- MISSOES em y=50, este botao em y=162 e o LOGIN DE
-- NATAL em y=220. O botao ficou COMPACTO (uma linha) e
-- o selo de espera ("GIRO GRATIS PRONTO!" ou a contagem)
-- virou uma linhazinha DENTRO do proprio botao: um
-- elemento so, impossivel de sobrepor qualquer coisa.
-- ==========================================
local openButton = Instance.new("TextButton")
openButton.Name = "BotaoRoletaPremios"
openButton.Size = UDim2.fromOffset(56, 56)
openButton.Position = UDim2.new(0, 12, 0, 52)
openButton.BackgroundColor3 = Color3.fromRGB(24, 20, 34)
openButton.BackgroundTransparency = 0.08
openButton.Text = "🎡"
openButton.TextColor3 = GOLD
openButton.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
openButton.TextStrokeTransparency = 0.35
openButton.Font = Enum.Font.GothamBlack
openButton.TextSize = 30
openButton.Parent = gui
local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0, 14)
openCorner.Parent = openButton
local openStroke = Instance.new("UIStroke")
openStroke.Color = GOLD
openStroke.Thickness = 1.5
openStroke.Parent = openButton

local waitLabel = Instance.new("TextLabel")
waitLabel.Name = "EsperaRoleta"
waitLabel.Size = UDim2.new(0, 170, 0, 14)
waitLabel.Position = UDim2.new(0, 12, 0, 110)
waitLabel.BackgroundTransparency = 1
waitLabel.Text = ""
waitLabel.TextColor3 = Color3.fromRGB(200, 205, 220)
waitLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
waitLabel.TextStrokeTransparency = 0.4
waitLabel.Font = Enum.Font.GothamBold
waitLabel.TextSize = 10
waitLabel.TextXAlignment = Enum.TextXAlignment.Left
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
local PANEL_W, PANEL_H = 420, 500 -- 1.0.12: painel compacto (era 440x540)

local panel = Instance.new("Frame")
panel.Name = "PainelRoletaPremios"
panel.Size = UDim2.fromOffset(PANEL_W, PANEL_H)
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
panelStroke.Thickness = 3
panelStroke.Parent = panel
-- 1.0.9 (item E): brilho de cassino no fundo do
-- painel -- um degradê roxo suave de cima para baixo.
local panelGradient = Instance.new("UIGradient")
panelGradient.Rotation = 90
panelGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(196, 178, 235)),
})
panelGradient.Parent = panel

-- 1.0.4: o painel media 440x540, maior que a tela de um
-- celular deitado (~360px de altura logica): no teste
-- real ele nascia CORTADO em cima e embaixo. Um UIScale
-- encolhe o painel INTEIRO (roda, textos e botoes
-- juntos, sem mexer no layout interno) ate caber na
-- tela com folga, e acompanha a tela se ela mudar
-- (rotacao, outro aparelho) -- o mesmo padrao dos
-- paineis da LOJA (1.0.4, Lobby.client).
-- 1.0.12: a familia voltou a ver o painel gigante no
-- celular, com o fim do painel (resultado e botao)
-- FORA da tela. Alem de o painel ter encolhido para
-- 420x500, a conta da altura agora DESCONTA 64px: a
-- ViewportSize conta a tela inteira, mas a ScreenGui
-- comeca ABAIXO da barra superior do Roblox (menu,
-- chat, mochila) -- era esse pedaco que empurrava o
-- fim do painel para fora. Sobra folga de verdade:
-- titulo, roda, chances, resultado e botao, tudo
-- visivel ao mesmo tempo, sem rolagem.
local panelScale = Instance.new("UIScale")
panelScale.Parent = panel
local function ajustarPainel()
	local camera = Workspace.CurrentCamera
	if not camera then return end
	local vp = camera.ViewportSize
	panelScale.Scale = math.min(1,
		(vp.X - 24) / PANEL_W, (vp.Y - 64) / PANEL_H)
end
local function ligarAjustePainel()
	local camera = Workspace.CurrentCamera
	if not camera then return end
	ajustarPainel()
	camera:GetPropertyChangedSignal("ViewportSize")
		:Connect(ajustarPainel)
end
Workspace:GetPropertyChangedSignal("CurrentCamera")
	:Connect(ligarAjustePainel)
ligarAjustePainel()

-- 1.0.4: com o painel da roleta ABERTO, a HUD de fundo
-- (missoes e a pilula de status) some, para nenhum
-- painel ficar desenhado por cima do outro; ao fechar,
-- tudo volta. Nil-safe: se a outra HUD ainda nao
-- existe, simplesmente nao ha o que esconder.
local function setFundoHUD(visivel)
	local playerGui = player:FindFirstChild("PlayerGui")
	if not playerGui then return end
	for _, nome in ipairs({ "MissoesHUD", "PegaPegaHUD" }) do
		local outro = playerGui:FindFirstChild(nome)
		if outro and outro:IsA("ScreenGui") then
			outro.Enabled = visivel
		end
	end
end

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 0, 32)
title.Position = UDim2.fromOffset(16, 8)
title.BackgroundTransparency = 1
title.Text = "🎡 ROLETA DE PRÊMIOS"
title.TextColor3 = GOLD
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBlack
title.TextSize = 20
title.ZIndex = 11
title.Parent = panel

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -32, 0, 20)
subtitle.Position = UDim2.fromOffset(16, 42)
subtitle.BackgroundTransparency = 1
subtitle.Text = "1 giro GRÁTIS a cada 1 hora. Boa sorte!"
subtitle.TextColor3 = Color3.fromRGB(190, 195, 210)
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 12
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
wheel.Size = UDim2.fromOffset(280, 280)
wheel.AnchorPoint = Vector2.new(0.5, 0)
wheel.Position = UDim2.new(0.5, 0, 0, 64)
wheel.BackgroundTransparency = 1
wheel.BorderSizePixel = 0
wheel.ZIndex = 11
wheel.Parent = panel

local rim = Instance.new("Frame")
rim.Name = "Aro"
rim.AnchorPoint = Vector2.new(0.5, 0.5)
rim.Position = UDim2.fromScale(0.5, 0.5)
rim.Size = UDim2.fromOffset(276, 276)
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
hub.Size = UDim2.fromOffset(60, 60)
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

-- ==========================================
-- LUZINHAS DO ARO (1.0.9, item E -- visual
-- "tigrinho"): 16 bolinhas coloridas em volta da
-- roda, piscando alternadas sem parar (o pisca so
-- roda com o painel aberto). E o enfeite classico
-- de cassino que faltava para a roda parecer premio
-- de verdade -- o mesmo espirito das luzinhas da
-- arvore do lobby.
-- ==========================================
local aroLuzes = {}
do
	local coresAro = {
		Color3.fromRGB(255, 205, 64), Color3.fromRGB(255, 84, 112),
		Color3.fromRGB(96, 200, 255), Color3.fromRGB(110, 255, 150),
	}
	for i = 0, 15 do
		local ang = math.rad(i * 22.5)
		local luz = Instance.new("Frame")
		luz.Name = "LuzAro" .. i
		luz.AnchorPoint = Vector2.new(0.5, 0.5)
		luz.Position = UDim2.fromScale(
			0.5 + 0.485 * math.cos(ang), 0.5 + 0.485 * math.sin(ang))
		luz.Size = UDim2.fromOffset(13, 13)
		luz.BackgroundColor3 = coresAro[(i % #coresAro) + 1]
		luz.BorderSizePixel = 0
		luz.ZIndex = 13
		luz.Parent = wheel
		local canto = Instance.new("UICorner")
		canto.CornerRadius = UDim.new(1, 0)
		canto.Parent = luz
		aroLuzes[#aroLuzes + 1] = {
			Frame = luz, Cor = coresAro[(i % #coresAro) + 1],
			Fase = i % 2,
		}
	end
	task.spawn(function()
		local fase = false
		while true do
			task.wait(0.45)
			if panel.Visible then
				fase = not fase
				for _, l in ipairs(aroLuzes) do
					local acesa = (l.Fase == 0) == fase
					l.Frame.BackgroundColor3 = if acesa then l.Cor
						else Color3.fromRGB(70, 62, 52)
				end
			end
		end
	end)
end

local chancesLabel = Instance.new("TextLabel")
chancesLabel.Name = "Chances"
chancesLabel.Size = UDim2.new(1, -32, 0, 60)
chancesLabel.Position = UDim2.fromOffset(16, 352)
chancesLabel.BackgroundTransparency = 1
chancesLabel.Text = ""
chancesLabel.TextColor3 = Color3.fromRGB(200, 205, 220)
chancesLabel.TextXAlignment = Enum.TextXAlignment.Left
chancesLabel.TextYAlignment = Enum.TextYAlignment.Top
chancesLabel.Font = Enum.Font.GothamBold
chancesLabel.TextSize = 12
chancesLabel.LineHeight = 1.15 -- 1.0.12: respiro entre as linhas
chancesLabel.ZIndex = 11
chancesLabel.Parent = panel

local resultLabel = Instance.new("TextLabel")
resultLabel.Name = "Resultado"
resultLabel.Size = UDim2.new(1, -32, 0, 28)
resultLabel.Position = UDim2.fromOffset(16, 416)
resultLabel.BackgroundTransparency = 1
resultLabel.Text = ""
resultLabel.TextColor3 = GOLD
resultLabel.Font = Enum.Font.GothamBlack
resultLabel.TextSize = 16
resultLabel.ZIndex = 11
resultLabel.Parent = panel

local spinButton = Instance.new("TextButton")
spinButton.Name = "Girar"
spinButton.Size = UDim2.fromOffset(210, 42)
spinButton.AnchorPoint = Vector2.new(0.5, 0)
spinButton.Position = UDim2.new(0.5, 0, 0, 448)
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

-- 1.0.12: o botao RECOLHER que a familia procurou no
-- print ("ganhei 400 moedas e nao vi o botao de
-- recolher"). O premio ja cai na conta no mesmo
-- instante em que o servidor sorteia (nada fica
-- "preso" esperando clique); o RECOLHER e o gesto de
-- comemorar e fechar: ele aparece NO LUGAR do GIRAR
-- quando a roda para, sempre dentro do painel, e um
-- toque fecha a roleta com o premio ja no bolso.
local collectButton = Instance.new("TextButton")
collectButton.Name = "Recolher"
collectButton.Size = UDim2.fromOffset(210, 42)
collectButton.AnchorPoint = Vector2.new(0.5, 0)
collectButton.Position = UDim2.new(0.5, 0, 0, 448)
collectButton.BackgroundColor3 = Color3.fromRGB(46, 150, 74)
collectButton.Text = "RECOLHER 🎉"
collectButton.TextColor3 = Color3.fromRGB(240, 255, 244)
collectButton.Font = Enum.Font.GothamBlack
collectButton.TextSize = 17
collectButton.ZIndex = 11
collectButton.Visible = false
collectButton.Parent = panel
local collectCorner = Instance.new("UICorner")
collectCorner.CornerRadius = UDim.new(0, 10)
collectCorner.Parent = collectButton

-- Estado: ha um resultado na tela esperando o
-- RECOLHER. Enquanto ele dura, o GIRAR fica escondido
-- (o reloginho da espera continua no selo do lobby).
local aguardandoRecolher = false

-- ==========================================
-- MONTAGEM DA RODA
-- 1.0.4 (PRIMEIRO TESTE REAL no celular): a roda antiga
-- dividia o disco em fatias IGUAIS (360/quantidade) e
-- desenhava UMA placa grossa por premio. No print do
-- teste as placas nasceram amontoadas num canto do
-- disco, com os textos tortos, uns de cabeca para baixo
-- (pareciam espelhados) e 2/3 do disco vazio marrom.
-- A roda nova e um LEQUE DE VERDADE:
-- * Cada premio ocupa um arco PROPORCIONAL a chance
--   dele (peso/total x 360 graus): 30% = 108 graus,
--   1% = 3,6 graus, e assim por diante.
-- * O arco e desenhado com barrinhas radiais finas
--   (a cada 3 graus, o metodo da roleta do assassino
--   1.2.2 -- ver a nota 1.3.1 dentro de montarRoda;
--   as sub-laminas grossas de ate 15 graus com
--   UICorner/UIStroke amontoaram no celular),
--   ancoradas no centro do disco e giradas ate a
--   posicao delas: juntas, elas preenchem o disco
--   inteiro, sem buraco e sem amontoar.
-- * O texto de cada premio e um rotulo SOLTO no grupo
--   (nao e filho da lamina), sentado a 63% do raio na
--   direcao do centro do arco, girado RADIALMENTE --
--   e, nos arcos do lado esquerdo (centro entre 90 e
--   270 graus), ele ganha +180 graus para NUNCA ficar
--   de cabeca para baixo. Rotacao nao espelha letra;
--   o que parecia espelho era texto virado ao contrario.
-- * Arco menor que 12 graus nao ganha rotulo (nao cabe
--   letra legivel numa fatia de 3,6 graus): o premio
--   continua escrito na linha de CHANCES embaixo da
--   roda, com a porcentagem dele.
-- O centro angular de cada segmento fica guardado em
-- segmentosCentros: e ele que a animacao do giro usa
-- para parar EXATAMENTE no premio sorteado.
-- ==========================================
local segmentosAtuais = nil
local segmentosCentros = {}
local segmentosRotulos = {} -- 1.0.9: rotulo de cada segmento (pulso do vencedor)
local girando = false

local function montarRoda(segmentos)
	segmentosAtuais = segmentos
	for _, child in ipairs(spinGroup:GetChildren()) do
		child:Destroy()
	end
	table.clear(segmentosCentros)
	table.clear(segmentosRotulos)
	local totalPeso = 0
	for _, seg in ipairs(segmentos) do
		totalPeso += math.max(0, seg.Peso or 0)
	end
	if totalPeso <= 0 then totalPeso = 100 end
	local angulo = 0 -- graus, horario a partir das 3h (a convencao do giro)
	for i, seg in ipairs(segmentos) do
		local varredura = (math.max(0, seg.Peso or 0) / totalPeso) * 360
		local centro = angulo + varredura / 2
		segmentosCentros[i] = centro
		local cor = seg.Cor or Color3.fromRGB(80, 80, 100)
		-- 1.3.1 (print do Junior, 07/12/2026): as placas
		-- grossas com UICorner/UIStroke nasceram
		-- AMONTOADAS num canto do disco no celular --
		-- o disco inteiro ficava marrom e so um leque
		-- de tirinhas coloridas aparecia no topo, com
		-- os rotulos flutuando sobre o vazio. O desenho
		-- agora e o MESMO da roleta do assassino
		-- (1.2.2, aprovada pela familia): barrinhas
		-- radiais finas a cada 3 graus, altura pela
		-- tangente com 30% de sobra, SEM UICorner e
		-- SEM UIStroke -- juntas, elas preenchem o
		-- arco inteiro do premio, do centro ate perto
		-- da borda, sem buraco e sem amontoar. Entre
		-- um premio e o vizinho fica uma folguinha do
		-- disco escuro (a mesma separacao da roleta
		-- do assassino).
		local passo = 3 -- graus entre uma barrinha e outra
		local alturaBarra = 2 * 0.46
			* math.tan(math.rad(passo / 2)) * 1.3
		local folga = math.min(2, varredura / 4)
		local a = angulo + folga / 2
		local fim = angulo + varredura - folga / 2
		local s = 0
		while a <= fim + 0.01 do
			s += 1
			local plate = Instance.new("Frame")
			plate.Name = "Segmento" .. i .. "_" .. s
			plate.AnchorPoint = Vector2.new(0, 0.5)
			plate.Position = UDim2.fromScale(0.5, 0.5)
			plate.Size = UDim2.fromScale(0.46, alturaBarra)
			plate.Rotation = a
			plate.BackgroundColor3 = cor
			plate.BorderSizePixel = 0
			plate.ZIndex = 12
			plate.Parent = spinGroup
			a += passo
		end
		-- O rotulo radial do premio (so se o arco cabe
		-- uma letra legivel; ver a nota da secao).
		-- 1.0.12: a LARGURA do rotulo agora sai da
		-- largura do PROPRIO arco no raio dele (antes
		-- era 110px fixos para todos: nos arcos medios
		-- a caixa de um invadia a do vizinho e os
		-- textos liam COLADOS, a queixa da familia).
		-- Caixa ~95% do arco = o texto de um segmento
		-- nunca encosta no do lado; e o raio subiu um
		-- pouco (0,315 -> 0,35), onde o arco e mais
		-- largo e a letra respira melhor.
		if varredura >= 12 then
			local rad = math.rad(centro)
			local label = Instance.new("TextLabel")
			label.Name = "Rotulo" .. i
			label.AnchorPoint = Vector2.new(0.5, 0.5)
			label.Position = UDim2.fromScale(
				0.5 + 0.35 * math.cos(rad),
				0.5 + 0.35 * math.sin(rad))
			local arcoPx = 2 * math.pi * (0.35 * 280)
				* (varredura / 360)
			label.Size = UDim2.fromOffset(
				math.clamp(arcoPx * 0.95, 46, 122), 42)
			local rotuloRot = centro % 360
			if rotuloRot > 90 and rotuloRot < 270 then
				rotuloRot += 180 -- nunca de cabeca para baixo
			end
			label.Rotation = rotuloRot
			label.BackgroundTransparency = 1
			-- Item 9: premio E a porcentagem dele,
			-- escritos juntos no segmento da roda.
			label.Text = string.format("%s\n%d%%",
				seg.Nome or "", math.floor(seg.Peso or 0))
			label.TextColor3 = if seg.Nome == "HACKER X1"
				then HACKER_GREEN else BONE
			label.TextStrokeColor3 = Color3.fromRGB(10, 8, 12)
			label.TextStrokeTransparency = 0.35
			label.Font = Enum.Font.GothamBlack
			label.LineHeight = 1.15 -- respiro nome x %
			label.TextScaled = true
			label.TextTruncate = Enum.TextTruncate.AtEnd
			label.TextXAlignment = Enum.TextXAlignment.Center
			label.ZIndex = 13
			label.Parent = spinGroup
			segmentosRotulos[i] = label
			local size = Instance.new("UITextSizeConstraint")
			size.MinTextSize = 9
			size.MaxTextSize = 14
			size.Parent = label
		end
		angulo += varredura
	end
	-- As chances, escritas na tela (peso = % direto).
	-- 1.0.9 (item E): CADA premio com a porcentagem ao
	-- lado, e o HACKER X1 destacado numa linha propria
	-- como o PERSONAGEM ESPECIAL da roleta.
	local partes = { "CHANCES:" }
	for _, seg in ipairs(segmentos) do
		partes[#partes + 1] = string.format("%s %d%%",
			seg.Nome or "?", seg.Peso or 0)
	end
	chancesLabel.Text = table.concat(partes, "  •  ")
		.. "\n⭐ PERSONAGEM ESPECIAL: HACKER X1 — 1%"
		.. " (a skin premium, PARA SEMPRE!)"
	spinGroup.Rotation = 0
end

local function atualizarBotaoGirar()
	-- 1.0.12: com um resultado esperando na tela, quem
	-- manda no rodape do painel e o RECOLHER; o GIRAR
	-- volta quando o jogador recolhe (ou reabre).
	spinButton.Visible = not aguardandoRecolher
	collectButton.Visible = aguardandoRecolher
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
	if not noLobby and panel.Visible then
		panel.Visible = false
		setFundoHUD(true)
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

aoClicar(openButton, function()
	somLocal("AbrirLoja")
	panel.Visible = true
	setFundoHUD(false)
	-- 1.0.12: se ha um premio esperando o RECOLHER
	-- (fechou no X sem recolher), o resultado fica.
	if not aguardandoRecolher then
		resultLabel.Text = ""
	end
	atualizarBotaoGirar()
	prizeEvent:FireServer("Dados")
end)
aoClicar(closeButton, function()
	somLocal("Clique")
	panel.Visible = false
	setFundoHUD(true)
end)
aoClicar(spinButton, function()
	if girando or segundosRestantes() > 0 then return end
	somLocal("Clique")
	prizeEvent:FireServer("Girar")
end)
-- 1.0.12: RECOLHER = comemorar e fechar. O premio ja
-- esta na conta (o servidor credita no sorteio); o
-- clique so encerra a comemoracao e devolve o GIRAR
-- (que ai mostra a espera do proximo giro gratis).
aoClicar(collectButton, function()
	somLocal("Clique")
	aguardandoRecolher = false
	panel.Visible = false
	setFundoHUD(true)
	atualizarBotaoGirar()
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
		setFundoHUD(false)
		girando = true
		atualizarBotaoGirar()
		somLocal("RoletaGirando")
		-- O centro do segmento vencedor para no topo
		-- (270). 1.0.4: os segmentos NAO sao mais iguais,
		-- entao o centro vem da tabela que a montarRoda
		-- guardou (angulo proporcional a chance), nao de
		-- 360/quantidade.
		local winnerCenter = segmentosCentros[winnerIndex] or 0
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
		-- 1.0.12: a roda parou = entra o RECOLHER no
		-- lugar do GIRAR, com o resultado na tela.
		aguardandoRecolher = true
		resultLabel.Text = resultado or ""
		local ehHacker = segmentosAtuais[winnerIndex]
			and segmentosAtuais[winnerIndex].Nome == "HACKER X1"
		resultLabel.TextColor3 = if ehHacker
			then HACKER_GREEN else GOLD
		-- 1.0.9 (item E): o rotulo do segmento vencedor
		-- PULSA (dourado/verde <-> branco) por ~2s --
		-- o olho vai direto para onde a roda parou.
		local rotuloVencedor = segmentosRotulos[winnerIndex]
		if rotuloVencedor then
			local corBase = rotuloVencedor.TextColor3
			task.spawn(function()
				for _ = 1, 6 do
					if not rotuloVencedor.Parent then break end
					rotuloVencedor.TextColor3 =
						Color3.fromRGB(255, 255, 255)
					task.wait(0.18)
					if not rotuloVencedor.Parent then break end
					rotuloVencedor.TextColor3 = corBase
					task.wait(0.18)
				end
			end)
		end
		atualizarBotaoGirar()
	end
end)
