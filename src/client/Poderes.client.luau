-- ==========================================
-- PEGA-PEGA EXTREMO - PODERES (cliente)
-- VERSAO 1.0.11 (+ EFEITOS ESPECIAIS 1.4.0: o bloco
-- VFX perto do fim do arquivo desenha os efeitos dos
-- poderes para todos os clientes)
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Direcao de arte: TERROR de verdade, interface limpa e
-- bonita, escura com vermelho contido e letra forte e
-- legivel. Nada de cartoon e nada de botao cinza sem graca.
--
-- Poderes (revisao do filho de Junior):
-- * Assassino: DOIS poderes
--   - VISAO [Q]: ve os inocentes atraves das paredes (5s)
--   - CORRER [E]: supervelocidade com RAIOS AMARELOS (4s;
--     0.9.8: o rastro azul saiu, quem faz o efeito e o
--     servidor, com faiscas amarelas e flashes)
-- * Inocente:
--   - RASTEIRA [Q]: desliza e, se acertar, o assassino
--     toma dano e fica tonto por 2,5 segundos
--   - ESPECIAL [E] (0.9.2): o poder da skin equipada
--     (Foco Calmo, Disparada, Escudo Tatico, Dash de
--     Skate, Bencao, Mapa do Tesouro, Pulo Lunar do
--     Astronauta, Fumaca, Investida do Escudo). O Pulo
--     Alto generico ACABOU: so o Astronauta pula alto.
--     Sobrevivente normal nao tem especial.
-- * Recarga de 15 segundos nos poderes comuns; o
--   especial tem a recarga da skin (20s, Pirata 30s).
-- * Barras embaixo: VIDA (assassino 900, inocente 100) e
--   ESTAMINA logo abaixo (0.9.8: assassino 120, inocente
--   100, ferido 60; a barra le o maximo do atributo).
-- * BOTAO DE CORRER (0.9.8): UM botao so, igual para os
--   DOIS papeis - "SEGURAR: CORRER", maior no celular,
--   acende enquanto esta segurando e vira "CANSADO..."
--   quando a estamina acaba. No PC, Shift faz o mesmo.
--   Segurar corre gastando estamina; o servidor decide.
-- Quem decide se o poder vale e o SERVIDOR. A visao atraves
-- das paredes e desenhada so neste cliente: nenhum outro
-- jogador ve o destaque.
--
-- Novidades da 0.9 neste arquivo (Junior e o filho):
-- * CAMERA: na 0.9 ela era travada em PRIMEIRA PESSOA na
--   partida. Na 0.9.4, depois do teste, Junior decidiu
--   voltar para a TERCEIRA PESSOA EM TUDO (lobby e
--   partida): a primeira pessoa ficou ruim de jogar.
--   Detalhes na secao da camera, mais abaixo neste arquivo.
--   O botao ESPELHO (visao traseira) e o modo ASSISTIR
--   continuam funcionando do mesmo jeito.
-- * ESCOLHA DE CAMERA (1.0.3, pedido de Junior e do Theo):
--   a terceira pessoa continua sendo o PADRAO, mas agora
--   o JOGADOR escolhe: botao "CAMERA: 3a/1a" na HUD (ou a
--   tecla C no PC) alterna para PRIMEIRA PESSOA quando
--   ele quiser, no lobby ou na partida, e volta quando
--   quiser. A escolha vale so para a sessao (nao salva).
--   ESPELHO e ASSISTIR mandam na camera enquanto estao
--   ligados e, ao desligar, devolvem a ESCOLHA do jogador.
-- * TENSAO POR PROXIMIDADE: quando o assassino chega
--   perto, o inocente sente o coracao acelerar: som de
--   tensao/coracao (se tiver audio configurado, ver a
--   tabela CONFIG_SONS aqui embaixo) e um PISCA-PISCA
--   DE NATAL em volta da tela (0.9.9: a VINHETA
--   VERMELHA da 0.9 SAIU, pedido do filho -- luz
--   vermelha nas bordas nao combinava mais). As
--   luzinhas piscam devagar e fracas com ele longe e
--   rapido e fortes com ele perto. O pisca-pisca
--   funciona SEMPRE, mesmo sem nenhum audio
--   configurado. Volume contido, nada de som alto
--   nem estridente.
--
-- Correcao 0.9.1 (teste do filho de Junior):
-- * BOTAO ATACAR do assassino, DE VERDADE desta vez: a
--   0.9 anunciou o golpe nos comentarios, mas o botao
--   nunca existiu e o servidor ainda capturava por toque
--   ("encostou, morreu"). Agora o botao ATACAR aparece
--   junto dos poderes do monstro (tela, tecla F ou clique
--   do mouse) e manda o evento "Atacar" para o servidor,
--   que valida alcance, cone de frente e recarga de 1,2s.
--   A barrinha do botao mostra essa recarga curtinha.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

local POWER_COOLDOWN = 15 -- igual ao servidor, so para pintar o botao
local ATTACK_COOLDOWN = 1.2 -- recarga do golpe ATACAR, so para pintar o botao

-- ==========================================
-- CONFIGURACAO DOS SONS DE TENSAO (0.9) - LEIA AQUI
-- ==========================================
-- Quando o assassino se aproxima, o jogo toca dois sons
-- em loop no ouvido do inocente:
-- * Coracao: batimento que ACELERA conforme ele chega perto.
-- * Tensao: um fundo grave de suspense que sobe de volume.
--
-- COMO ESTA AGORA: os IDs estao VAZIOS (""), entao NENHUM
-- som toca e quem avisa da aproximacao e o PISCA-PISCA
-- DE NATAL em volta da tela (ele funciona sempre).
-- Fizemos assim porque nao da para inventar ID de audio:
-- ID errado nao toca nada ou toca outra coisa.
--
-- PARA LIGAR OS SONS DEPOIS (Junior, passo a passo):
-- 1. Abra o site do Roblox > Criar > Marketplace de
--    Criadores (create.roblox.com > Marketplace) e procure
--    audios GRATUITOS de "heartbeat" (coracao) e de
--    "horror tension drone" (tensao).
-- 2. Clique no audio e copie o numero (ID) que aparece
--    no endereco da pagina (ex.: .../audio/123456789).
-- 3. Cole o numero entre as aspas aqui embaixo, no lugar
--    do "" (pode colar o endereco inteiro "rbxassetid://..."
--    tambem, o codigo aceita dos dois jeitos).
-- 4. Salve, sincronize pelo Rojo e teste no Studio.
-- Dica: escolha audios curtos que repitam bem (loop) e
-- NAO muito altos: o volume aqui ja e limitado por codigo
-- (coracao no maximo 0,35 e tensao no maximo 0,23, de
-- proposito, para nao assustar demais nem doer o ouvido).
-- 1.0: a tabela de sons virou UNICA e mora no modulo
-- compartilhado ReplicatedStorage/Shared/Sons (musica,
-- efeitos e os dois loops daqui). Este script le de la;
-- se o modulo nao for encontrado, usa os vazios abaixo
-- e o jogo segue silencioso, sem erro. Como preencher
-- os IDs: passo a passo no arquivo Shared/Sons.luau.
local CONFIG_SONS = { Coracao = "", Tensao = "" }
do
	local sharedFolder = ReplicatedStorage:FindFirstChild("Shared")
	local sonsModule = sharedFolder and sharedFolder:FindFirstChild("Sons")
	if sonsModule then
		local ok, modulo = pcall(require, sonsModule)
		if ok and type(modulo) == "table"
			and type(modulo.CONFIG_SONS) == "table" then
			CONFIG_SONS = modulo.CONFIG_SONS
		end
	end
end

-- Distancias da tensao (em studs, a "regua" do Roblox):
-- o assassino comecou a ser "sentido" nesta distancia e
-- o coracao esta no maximo quando ele chega nesta outra.
local TENSAO_DISTANCIA_MAX = 45 -- longe: nenhuma tensao
local TENSAO_DISTANCIA_MIN = 10 -- colado: tensao maxima

local gui = Instance.new("ScreenGui")
gui.Name = "PoderesHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- ==========================================
-- PISCA-PISCA DE TENSAO (0.9.9, no lugar da vinheta)
-- Pedido do filho: NADA de luz vermelha nas bordas
-- quando o assassino chega perto. No lugar, um
-- PISCA-PISCA DE NATAL em volta da tela: luzinhas
-- coloridas nas quatro bordas que piscam DEVAGAR e
-- fracas com ele longe e RAPIDO e fortes com ele
-- colado em voce. E o aviso garantido da aproximacao:
-- funciona mesmo sem nenhum audio configurado na
-- CONFIG_SONS. A atualizacao (ritmo/forca) fica no
-- loop da tensao, mais abaixo neste arquivo.
-- Sao 50 luzinhas (Frames redondinhos com UICorner),
-- sem imagem externa: leve no celular.
-- ==========================================
local PISCA_CORES = {
	Color3.fromRGB(255, 84, 84), -- vermelho natalino
	Color3.fromRGB(96, 255, 138), -- verde
	Color3.fromRGB(255, 205, 84), -- dourado
	Color3.fromRGB(96, 178, 255), -- azul
	Color3.fromRGB(255, 138, 216), -- rosa
}
local piscaGui = Instance.new("Frame")
piscaGui.Name = "PiscaPiscaTensao"
piscaGui.Size = UDim2.fromScale(1, 1)
piscaGui.BackgroundTransparency = 1
piscaGui.BorderSizePixel = 0
piscaGui.Visible = false -- so aparece com tensao > 0
piscaGui.ZIndex = 5
piscaGui.Parent = gui

local piscaLights = {}
local function makePiscaLight(position, color)
	local light = Instance.new("Frame")
	light.Name = "Luzinha"
	light.Size = UDim2.fromOffset(13, 13)
	light.AnchorPoint = Vector2.new(0.5, 0.5)
	light.Position = position
	light.BackgroundColor3 = color
	light.BackgroundTransparency = 1 -- comeca apagada
	light.BorderSizePixel = 0
	light.ZIndex = 6
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0) -- bolinha
	corner.Parent = light
	light.Parent = piscaGui
	table.insert(piscaLights, light)
	return light
end
-- Topo e base: 16 luzinhas cada. Laterais: 9 cada.
-- As cores alternam seguindo a lista, como um cordao
-- de pisca-pisca de verdade.
for i = 1, 16 do
	local t = i / 17
	makePiscaLight(UDim2.new(t, 0, 0, 10),
		PISCA_CORES[(i - 1) % #PISCA_CORES + 1])
	makePiscaLight(UDim2.new(t, 0, 1, -10),
		PISCA_CORES[i % #PISCA_CORES + 1])
end
for i = 1, 9 do
	local t = i / 10
	makePiscaLight(UDim2.new(0, 10, t, 0),
		PISCA_CORES[(i + 1) % #PISCA_CORES + 1])
	makePiscaLight(UDim2.new(1, -10, t, 0),
		PISCA_CORES[(i + 2) % #PISCA_CORES + 1])
end

-- ==========================================
-- SONS DA TENSAO (0.9)
-- Cria os dois sons em loop a partir da CONFIG_SONS.
-- Se o ID estiver vazio ou nao carregar, o som fica
-- desligado e o pisca-pisca acima continua avisando sozinho.
-- ==========================================
local SoundService = game:GetService("SoundService")

local function makeTensionSound(configId)
	if type(configId) ~= "string" or configId == "" then
		return nil -- sem ID configurado: sem som, so pisca-pisca
	end
	local sound = Instance.new("Sound")
	sound.Name = "SomTensaoPegaPega"
	sound.SoundId = if configId:sub(1, 13) == "rbxassetid://"
		then configId else "rbxassetid://" .. configId
	sound.Looped = true
	sound.Volume = 0
	sound.Parent = SoundService
	return sound
end

local heartSound = makeTensionSound(CONFIG_SONS.Coracao)
local tensionSound = makeTensionSound(CONFIG_SONS.Tensao)

local function setTensionSound(sound, volume, speed)
	if not sound then return end
	if volume <= 0.01 then
		if sound.IsPlaying then sound:Stop() end
		return
	end
	-- Audio que nao carregou (ID invalido/removido) nao
	-- toca: o pisca-pisca segue avisando sozinho.
	if not sound.IsLoaded then return end
	sound.Volume = volume
	if speed then sound.PlaybackSpeed = speed end
	if not sound.IsPlaying then sound:Play() end
end

-- ==========================================
-- BOTOES DE PODER (pequenos, legiveis, clima de terror)
-- Fundo quase preto, borda fina na cor do poder, icone e
-- nome em tamanho fixo: nao estoura nunca, nem no celular.
-- ==========================================
local function makePowerButton(name, rightOffset, accent, iconText, labelText)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 78, 0, 78)
	button.AnchorPoint = Vector2.new(1, 1)
	button.Position = UDim2.new(1, -rightOffset, 1, -104)
	button.BackgroundColor3 = Color3.fromRGB(16, 14, 20)
	button.BackgroundTransparency = 0.12
	button.Text = ""
	button.AutoButtonColor = true
	button.Visible = false
	button.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = button

	local stroke = Instance.new("UIStroke")
	stroke.Name = "Borda"
	stroke.Color = accent
	stroke.Thickness = 2
	stroke.Parent = button

	local icon = Instance.new("TextLabel")
	icon.Name = "Icone"
	icon.Size = UDim2.new(1, 0, 0, 34)
	icon.Position = UDim2.new(0, 0, 0, 5)
	icon.BackgroundTransparency = 1
	icon.Text = iconText
	icon.TextColor3 = accent
	icon.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	icon.TextStrokeTransparency = 0.35
	icon.Font = Enum.Font.GothamBlack
	icon.TextSize = 27
	icon.Parent = button

	local label = Instance.new("TextLabel")
	label.Name = "Nome"
	label.Size = UDim2.new(1, -4, 0, 28)
	label.Position = UDim2.new(0, 2, 0, 40)
	label.BackgroundTransparency = 1
	label.Text = labelText
	label.TextColor3 = Color3.fromRGB(238, 232, 222)
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.TextStrokeTransparency = 0.35
	label.Font = Enum.Font.GothamBlack
	label.TextSize = 12
	label.LineHeight = 1
	label.Parent = button

	local barBackground = Instance.new("Frame")
	barBackground.Name = "RecargaFundo"
	barBackground.Size = UDim2.new(1, -16, 0, 5)
	barBackground.Position = UDim2.new(0, 8, 1, -10)
	barBackground.BackgroundColor3 = Color3.fromRGB(45, 42, 52)
	barBackground.BackgroundTransparency = 0.3
	barBackground.BorderSizePixel = 0
	barBackground.Parent = button

	local barCorner = Instance.new("UICorner")
	barCorner.CornerRadius = UDim.new(1, 0)
	barCorner.Parent = barBackground

	local barFill = Instance.new("Frame")
	barFill.Name = "Recarga"
	barFill.Size = UDim2.fromScale(1, 1)
	barFill.BackgroundColor3 = accent
	barFill.BorderSizePixel = 0
	barFill.Parent = barBackground

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(1, 0)
	fillCorner.Parent = barFill

	return {
		Button = button,
		Icon = icon,
		Label = label,
		Stroke = stroke,
		BarFill = barFill,
		Accent = accent,
		IconText = iconText,
		Token = 0,
		ReadyAt = 0,
	}
end

local visionButton = makePowerButton("BotaoVisao", 104,
	Color3.fromRGB(178, 62, 72), "◉", "VISAO\n[Q]")
local runButton = makePowerButton("BotaoCorrer", 18,
	Color3.fromRGB(255, 196, 64), "»»", "CORRER\n[E]")
-- (0.9.8: a cor do botao CORRER virou AMARELA, combinando
-- com os raios amarelos da supervelocidade. O azul ficou
-- so para a ESTAMINA: barra e botao de segurar.)
-- BOTAO DO ESPECIAL (0.9.2): ocupa o lugar do antigo
-- Pulo Alto. O rotulo muda conforme a skin equipada e
-- ele SO aparece para quem tem especial (Sobrevivente
-- normal fica so com a rasteira).
local specialButton = makePowerButton("BotaoEspecial", 18,
	Color3.fromRGB(255, 205, 64), "★", "ESPECIAL\n[E]")
local SPECIAL_LABELS = {
	InclusaoTEA = "FOCO\n[E]",
	Atleta = "DISPARADA\n[E]",
	Militar = "ESCUDO\n[E]",
	SkatistaNeon = "DASH\n[E]",
	Anjo = "BENCAO\n[E]",
	Pirata = "MAPA\n[E]",
	Astronauta = "PULO LUNAR\n[E]",
	NinjaNeon = "FUMACA\n[E]",
	GuardiaoBranco = "INVESTIDA\n[E]",
}
local tackleButton = makePowerButton("BotaoRasteira", 104,
	Color3.fromRGB(232, 164, 74), ">>", "RASTEIRA\n[Q]")
-- Botao ATACAR do assassino (0.9.1): fica no meio, entre
-- VISAO e CORRER. E o golpe da arma (a foice, 0.9.5):
-- sem apertar, ninguem cai. Recarga curtinha de 1,2s.
local attackButton = makePowerButton("BotaoAtacar", 190,
	Color3.fromRGB(214, 48, 49), "X", "ATACAR\n[F]")
-- BOTAO GLITCH (1.0): o poder EXTRA do HACKER X1, a
-- esquerda do ATACAR. So aparece quando o assassino
-- equipado e ele (quem decide a visibilidade e o
-- refreshButtons, lendo o atributo SkinMonstro).
local glitchButton = makePowerButton("BotaoGlitch", 276,
	Color3.fromRGB(64, 255, 130), "⚠", "GLITCH\n[R]")
-- BOTAO PODER (1.3.0, pedido do Junior): botao NOVO do
-- assassino na PARTIDA, separado do ATACAR e com cor
-- propria (roxo, bem diferente do vermelho do golpe):
-- dispara o pacote de poderes dele (VISAO + CORRER, e
-- GLITCH junto no Hacker X1) com recarga unica de 15s.
-- No sobrevivente, quem faz esse papel e o botao do
-- ESPECIAL (que na partida passa a se chamar PODER).
local powerButton = makePowerButton("BotaoPoder", 104,
	Color3.fromRGB(168, 85, 247), "◆", "PODER")

-- ==========================================
-- BARRAS DE VIDA E ESTAMINA (embaixo, estilo terror)
-- Vida em cima, estamina logo abaixo. Os numeros vem dos
-- atributos que o servidor manda; a estamina desliza suave
-- na tela para nao ficar pulando de 0,1 em 0,1 segundo.
-- ==========================================
local function makeBar(name, bottomOffset, fillColor, labelText)
	local background = Instance.new("Frame")
	background.Name = name
	background.Size = UDim2.new(0.42, 0, 0, 20)
	background.AnchorPoint = Vector2.new(0, 1)
	background.Position = UDim2.new(0, 16, 1, -bottomOffset)
	background.BackgroundColor3 = Color3.fromRGB(14, 12, 18)
	background.BackgroundTransparency = 0.18
	background.BorderSizePixel = 0
	background.Visible = false
	background.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = background

	local sizeLimit = Instance.new("UISizeConstraint")
	sizeLimit.MaxSize = Vector2.new(280, 20)
	sizeLimit.MinSize = Vector2.new(150, 20)
	sizeLimit.Parent = background

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(120, 48, 56)
	stroke.Thickness = 1.5
	stroke.Parent = background

	local fill = Instance.new("Frame")
	fill.Name = "Preenchimento"
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = fillColor
	fill.BorderSizePixel = 0
	fill.Parent = background

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(0, 6)
	fillCorner.Parent = fill

	local label = Instance.new("TextLabel")
	label.Name = "Texto"
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = labelText
	label.TextColor3 = Color3.fromRGB(240, 234, 224)
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.TextStrokeTransparency = 0.25
	label.Font = Enum.Font.GothamBlack
	label.TextSize = 12
	label.Parent = background

	return { Background = background, Fill = fill, Label = label, Shown = 1 }
end

local healthBar = makeBar("BarraVida", 48,
	Color3.fromRGB(168, 42, 52), "VIDA 100/100")
local staminaBar = makeBar("BarraEstamina", 24,
	Color3.fromRGB(74, 164, 232), "ESTAMINA 100/100")

-- BOTAO DE CORRER (0.9.8): segurar para correr no celular
-- (no PC e o Shift). UM botao so para os DOIS papeis, com
-- o MESMO comportamento: aparece na partida para assassino
-- e inocente, em cima das barras, sem encostar nos botoes
-- de poder da direita. Maior que o antigo (128x34 ->
-- 168x48) para o dedo achar no meio da fuga, ACENDE
-- enquanto esta segurando e mostra "CANSADO..." quando a
-- estamina acaba e o personagem esta recuperando.
local sprintButton = Instance.new("TextButton")
sprintButton.Name = "BotaoCorrerSegurar"
sprintButton.Size = UDim2.new(0, 168, 0, 48)
sprintButton.AnchorPoint = Vector2.new(0, 1)
sprintButton.Position = UDim2.new(0, 16, 1, -80)
sprintButton.BackgroundColor3 = Color3.fromRGB(16, 14, 20)
sprintButton.BackgroundTransparency = 0.18
sprintButton.Text = "SEGURAR: CORRER"
sprintButton.TextColor3 = Color3.fromRGB(238, 232, 222)
sprintButton.TextStrokeTransparency = 0.35
sprintButton.Font = Enum.Font.GothamBlack
sprintButton.TextSize = 14
sprintButton.Visible = false
sprintButton.Parent = gui
local sprintCorner = Instance.new("UICorner")
sprintCorner.CornerRadius = UDim.new(0, 8)
sprintCorner.Parent = sprintButton
local sprintStroke = Instance.new("UIStroke")
sprintStroke.Color = Color3.fromRGB(74, 164, 232)
sprintStroke.Thickness = 1.5
sprintStroke.Parent = sprintButton

local sprintSent = false
local function setSprintHeld(held)
	-- Retorno visual imediato: segurando, o botao acende
	-- em azul (a cor da estamina); soltou, volta ao escuro.
	-- Vale mesmo se o servidor ainda nao respondeu.
	sprintButton.BackgroundColor3 = if held
		then Color3.fromRGB(24, 62, 96)
		else Color3.fromRGB(16, 14, 20)
	sprintStroke.Color = if held
		then Color3.fromRGB(140, 210, 255)
		else Color3.fromRGB(74, 164, 232)
	if sprintSent == held then return end
	sprintSent = held
	powerEvent:FireServer("EstaminaCorrer", held)
end
sprintButton.MouseButton1Down:Connect(function() setSprintHeld(true) end)
sprintButton.MouseButton1Up:Connect(function() setSprintHeld(false) end)
sprintButton.MouseLeave:Connect(function() setSprintHeld(false) end)

local function refreshBars(delta)
	local role = player:GetAttribute("Papel")
	local state = player:GetAttribute("Estado")
	-- Barras SO na partida (0.9.2, pedido do filho): a
	-- condicao agora exige EmPartida de verdade. No
	-- LOBBY nao aparece barra de vida nem de estamina:
	-- quem fica em destaque la e o contador de MOEDAS
	-- no topo (script do Lobby).
	local inMatch = player:GetAttribute("EmPartida") == true
		and (role == "MONSTRO" or role == "FUGITIVO")
		and state ~= "ELIMINADO"
	healthBar.Background.Visible = inMatch
	staminaBar.Background.Visible = inMatch
	sprintButton.Visible = inMatch
		and (state == "NORMAL" or state == "FERIDO")
		and player:GetAttribute("Tonto") ~= true
	if not inMatch then
		setSprintHeld(false)
		return
	end

	local health = player:GetAttribute("VidaAtual") or 100
	local healthMax = player:GetAttribute("VidaMaxima") or 100
	local healthFraction = math.clamp(health / math.max(1, healthMax), 0, 1)
	healthBar.Shown += (healthFraction - healthBar.Shown)
		* math.min(1, delta * 10)
	healthBar.Fill.Size = UDim2.fromScale(healthBar.Shown, 1)
	healthBar.Label.Text = "VIDA " .. health .. "/" .. healthMax

	local stamina = player:GetAttribute("Estamina") or 100
	local staminaMax = player:GetAttribute("EstaminaMaxima") or 100
	local staminaFraction = math.clamp(stamina / math.max(1, staminaMax), 0, 1)
	staminaBar.Shown += (staminaFraction - staminaBar.Shown)
		* math.min(1, delta * 12)
	staminaBar.Fill.Size = UDim2.fromScale(staminaBar.Shown, 1)
	local tired = player:GetAttribute("Cansado") == true
	staminaBar.Fill.BackgroundColor3 = if tired
		then Color3.fromRGB(190, 92, 62)
		else Color3.fromRGB(74, 164, 232)
	staminaBar.Label.Text = (if tired then "CANSADO " else "ESTAMINA ")
		.. stamina .. "/" .. staminaMax
	-- 0.9.8: o botao de correr tambem avisa o cansaco,
	-- para o jogador entender por que nao esta correndo.
	local sprintText = if tired then "CANSADO..." else "SEGURAR: CORRER"
	if sprintButton.Text ~= sprintText then
		sprintButton.Text = sprintText
	end
end

RunService.RenderStepped:Connect(refreshBars)

-- ==========================================
-- QUEM SOU EU AGORA? (atributos que o servidor coloca)
-- ==========================================
local function myRole()
	return player:GetAttribute("Papel")
end

-- Papel EFETIVO para os botoes/teclas (1.0): na AREA
-- DE TESTE o jogador nao tem papel de partida, mas
-- precisa dos botoes do tipo que esta testando. Fora
-- do teste, e o papel normal.
local function effectiveRole()
	if player:GetAttribute("EmTeste") == true then
		return if player:GetAttribute("TesteTipo") == "Monstro"
			then "MONSTRO" else "FUGITIVO"
	end
	return myRole()
end

local function canUsePower()
	local state = player:GetAttribute("Estado")
	return state == "NORMAL" or state == "FERIDO"
end

-- Assassino ve Visao + Correr + Atacar; inocente ve
-- Rasteira + Especial (so com skin que tenha poder).
-- No lobby, caido, eliminado ou tonto, nenhum aparece.
local function refreshButtons()
	local role = effectiveRole()
	local usable = canUsePower() and player:GetAttribute("Tonto") ~= true
	local emTeste = player:GetAttribute("EmTeste") == true
	-- 1.3.0 (pedido do Junior): ATACAR x PODER separados
	-- de verdade. NA PARTIDA, cada papel tem SO dois
	-- botoes: ATACAR (golpe basico da arma, recarga de
	-- 1,2s; no inocente, o golpe basico dele e a
	-- rasteira) e PODER (o especial do personagem,
	-- recarga unica de 15s). Os botoes individuais do
	-- assassino (VISAO, CORRER, GLITCH) agora aparecem
	-- SO na AREA DE TESTE, onde testar um por um
	-- continua util; na partida eles viraram o PODER.
	visionButton.Button.Visible = usable and emTeste and role == "MONSTRO"
	runButton.Button.Visible = usable and emTeste and role == "MONSTRO"
	glitchButton.Button.Visible = usable and emTeste and role == "MONSTRO"
		and player:GetAttribute("SkinMonstro") == "HackerX1"
	powerButton.Button.Visible = usable and not emTeste
		and role == "MONSTRO"
	attackButton.Button.Visible = usable
		and (role == "MONSTRO" or (not emTeste and role == "FUGITIVO"))
	attackButton.Button.Position = if emTeste
		then UDim2.new(1, -190, 1, -104)
		else UDim2.new(1, -18, 1, -104)
	attackButton.Label.Text = if role == "FUGITIVO"
		then "ATACAR\n[Q]" else "ATACAR\n[F]"
	local specialLabel = SPECIAL_LABELS[player:GetAttribute("SkinVitima")
		or "NENHUMA"]
	if specialLabel then
		-- Na partida o botao do especial se chama PODER;
		-- na area de teste, mostra o nome do poder da
		-- skin (DISPARADA, ESCUDO...) para testar sabendo
		-- qual e.
		specialButton.Label.Text = if emTeste then specialLabel else "PODER"
	end
	specialButton.Button.Visible = usable and role == "FUGITIVO"
		and specialLabel ~= nil
	specialButton.Button.Position = if emTeste
		then UDim2.new(1, -18, 1, -104)
		else UDim2.new(1, -104, 1, -104)
	tackleButton.Button.Visible = usable and emTeste and role == "FUGITIVO"
	if not usable then setSprintHeld(false) end
end

player:GetAttributeChangedSignal("Papel"):Connect(refreshButtons)
player:GetAttributeChangedSignal("Estado"):Connect(refreshButtons)
player:GetAttributeChangedSignal("Tonto"):Connect(refreshButtons)
player:GetAttributeChangedSignal("SkinVitima"):Connect(refreshButtons)
player:GetAttributeChangedSignal("SkinMonstro"):Connect(refreshButtons)
player:GetAttributeChangedSignal("EmTeste"):Connect(refreshButtons)
player:GetAttributeChangedSignal("TesteTipo"):Connect(refreshButtons)
refreshButtons()

-- ==========================================
-- CAMERA: TERCEIRA PESSOA PADRAO + ESCOLHA DO
-- JOGADOR (0.9.4; escolha nova na 1.0.3)
-- Historico: na 0.9 a camera era travada em PRIMEIRA
-- PESSOA na partida e ficou RUIM de jogar; na 0.9.4
-- Junior desfez isso e tudo virou TERCEIRA PESSOA
-- (CameraMode Classic, zoom liberado de 0,5 a 400).
-- Na 1.0.3, pedido de Junior e do Theo: a terceira
-- pessoa continua o PADRAO, mas o jogador pode trocar
-- para PRIMEIRA PESSOA quando quiser (botao na HUD ou
-- tecla C), no lobby ou na partida, e voltar na hora.
-- A escolha e so da SESSAO: variavel local, nao salva
-- em DataStore; entrou no jogo, comeca em terceira.
--
-- Quem mais mexe na camera e como convive:
-- * ESPELHO (script do Lobby): enquanto ligado, ele
--   comanda a camera em modo Scriptable a cada quadro,
--   por cima de qualquer CameraMode. Ao desligar, ele
--   devolve CameraType Custom com o Humanoid do proprio
--   jogador -- e ai quem vale de novo e o CameraMode,
--   ou seja, a ESCOLHA SALVA aqui (nao um padrao fixo).
-- * ASSISTIR (script do Lobby): espectador precisa de
--   orbita livre em volta do jogador assistido; em
--   primeira pessoa o Roblox grudaria a camera na
--   cabeca DELE. Por isso, enquanto assiste, o Lobby
--   liga o atributo "Assistindo" e aqui a camera fica
--   em Classic TEMPORARIO; ao sair do assistir, o
--   atributo desliga e esta funcao reaplica a escolha.
-- * ROLETA e ABERTURA (script da Roleta): so desenham
--   telas por cima (a tela preta da abertura); nao tocam
--   na camera, entao nao brigam com a escolha.
-- A TENSAO por proximidade (pisca-pisca) continua
-- valendo igual nos dois modos.
-- ==========================================
local cameraChoice = "TERCEIRA" -- "TERCEIRA" ou "PRIMEIRA"

-- 1.0.4 (item 8): CAMERA EM 1a PESSOA ENTRANDO NOS
-- OBJETOS (no teste real, encostar no boneco de neve
-- cobria a tela com uma bola escura gigante). Verifi-
-- cado no codigo inteiro (grep por CameraOffset): NADA
-- nosso mexe em CameraOffset nem empurra a camera --
-- quem decide e o Roblox: em LockFirstPerson a camera
-- fica NA cabeca e qualquer objeto encostando nela
-- aparece gigante, e a transparencia do PROPRIO
-- personagem (comportamento padrao) nao cobre objetos
-- do cenario. LIMITE DO MOTOR, registrado: a mitigacao
-- e a que ja existe -- 3a pessoa e o padrao e a troca
-- para 1a e escolha do jogador, a qualquer momento,
-- pelo botao CAMERA/tecla C.
local function refreshCameraMode()
	if player:GetAttribute("Assistindo") == true then
		-- ASSISTIR tem prioridade temporaria (ver acima).
		player.CameraMode = Enum.CameraMode.Classic
	else
		player.CameraMode = if cameraChoice == "PRIMEIRA"
			then Enum.CameraMode.LockFirstPerson
			else Enum.CameraMode.Classic
	end
	player.CameraMinZoomDistance = 0.5
	player.CameraMaxZoomDistance = 400
end

player:GetAttributeChangedSignal("EmPartida"):Connect(refreshCameraMode)
player:GetAttributeChangedSignal("Estado"):Connect(refreshCameraMode)
player:GetAttributeChangedSignal("Papel"):Connect(refreshCameraMode)
player:GetAttributeChangedSignal("Assistindo"):Connect(refreshCameraMode)
player.CharacterAdded:Connect(function()
	task.defer(refreshCameraMode)
end)
refreshCameraMode()

-- BOTAO DA CAMERA (1.0.3): fica na lateral direita, logo
-- acima da pilula de MOEDAS (que fica acima do ESPELHO
-- e dos botoes de poder), no mesmo estilo escuro da HUD.
-- Visivel SEMPRE (lobby e partida), porque a troca vale
-- nos dois. O texto mostra o modo ATUAL: "CAMERA: 3a"
-- ou "CAMERA: 1a". No PC, a tecla C faz o mesmo (a C
-- nao era usada por nenhum poder: Q/E/R/F/Shift sao os
-- que ja existiam).
local cameraButton = Instance.new("TextButton")
cameraButton.Name = "BotaoCamera"
cameraButton.Size = UDim2.new(0, 150, 0, 40)
cameraButton.AnchorPoint = Vector2.new(1, 1)
-- 1.0.5 (itens 8 e 11): no print do teste o botao
-- estava CORTADO na borda direita. Ele e o TOPO da
-- COLUNA DA DIREITA (de cima para baixo: CAMERA
-- -296..-256, MOEDAS -248..-210, MISSOES -204..-164
-- so no lobby; na partida a coluna segue com ESPELHO
-- e os poderes). Margem direita UNIFICADA em -16 nos
-- tres botoes da coluna (aqui, Lobby e Missoes) e
-- ClipsDescendants ligado: nada pinta fora do botao.
cameraButton.Position = UDim2.new(1, -16, 1, -296)
cameraButton.ClipsDescendants = true
cameraButton.BackgroundColor3 = Color3.fromRGB(16, 14, 20)
cameraButton.BackgroundTransparency = 0.12
cameraButton.TextColor3 = Color3.fromRGB(238, 232, 222)
cameraButton.TextStrokeTransparency = 0.35
cameraButton.Font = Enum.Font.GothamBlack
cameraButton.TextSize = 13
cameraButton.AutoButtonColor = true
cameraButton.Visible = true
cameraButton.Parent = gui
local cameraCorner = Instance.new("UICorner")
cameraCorner.CornerRadius = UDim.new(0, 9)
cameraCorner.Parent = cameraButton
local cameraStroke = Instance.new("UIStroke")
cameraStroke.Color = Color3.fromRGB(120, 200, 255)
cameraStroke.Thickness = 2
cameraStroke.Parent = cameraButton

local function refreshCameraButton()
	cameraButton.Text = if cameraChoice == "PRIMEIRA"
		then "📷 CÂMERA: 1ª"
		else "📷 CÂMERA: 3ª"
end

local ultimoToqueCamera = 0
local function toggleCameraChoice()
	-- 1.0.8 (item 6B): trava de 0,3s -- com o Activated
	-- ligado junto, o mesmo toque poderia alternar a
	-- camera DUAS vezes (ligou e desligou no mesmo
	-- aperto). A trava ignora o segundo sinal.
	if os.clock() - ultimoToqueCamera < 0.3 then return end
	ultimoToqueCamera = os.clock()
	cameraChoice = if cameraChoice == "PRIMEIRA"
		then "TERCEIRA"
		else "PRIMEIRA"
	refreshCameraButton()
	refreshCameraMode()
end

cameraButton.MouseButton1Click:Connect(toggleCameraChoice)
cameraButton.Activated:Connect(toggleCameraChoice)
refreshCameraButton()

-- ==========================================
-- TENSAO POR PROXIMIDADE (0.9; visual novo na 0.9.9)
-- So o INOCENTE sente: de tempos em tempos medimos a
-- distancia ate o assassino e viramos um numero de 0 a 1
-- (0 = longe/seguro, 1 = ele esta colado em voce). Esse
-- numero manda no volume/velocidade dos sons e no
-- ritmo/forca do PISCA-PISCA em volta da tela (a
-- vinheta vermelha saiu na 0.9.9). Caido tambem sente
-- (o assassino rondando o resgate acelera o coracao).
-- O assassino nao recebe tensao nenhuma. Fora da
-- partida, zera tudo.
-- ==========================================
local tensionIntensity = 0 -- 0 a 1, suavizado (nao pula de uma vez)

local function tensionTarget()
	if myRole() ~= "FUGITIVO" then return 0 end
	-- FOCO CALMO (especial do TEA, 0.9.2): enquanto dura,
	-- a tensao do proprio jogador zera por completo.
	if player:GetAttribute("FocoCalmo") == true then return 0 end
	if player:GetAttribute("EmPartida") ~= true then return 0 end
	local state = player:GetAttribute("Estado")
	if state ~= "NORMAL" and state ~= "FERIDO" and state ~= "CAIDO" then
		return 0
	end
	local myCharacter = player.Character
	local myRoot = myCharacter
		and myCharacter:FindFirstChild("HumanoidRootPart")
	if not myRoot then return 0 end

	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= player
			and other:GetAttribute("Papel") == "MONSTRO"
			and other:GetAttribute("Estado") ~= "ELIMINADO"
			and other.Character then
			local monsterRoot = other.Character
				:FindFirstChild("HumanoidRootPart")
			if monsterRoot then
				local distance = (monsterRoot.Position
					- myRoot.Position).Magnitude
				if distance >= TENSAO_DISTANCIA_MAX then return 0 end
				return math.clamp(
					(TENSAO_DISTANCIA_MAX - distance)
					/ (TENSAO_DISTANCIA_MAX - TENSAO_DISTANCIA_MIN),
					0, 1)
			end
		end
	end
	return 0
end

task.spawn(function()
	while true do
		task.wait(0.15)
		-- Suaviza: a tensao sobe e desce aos poucos, sem
		-- tranco no som nem no pisca-pisca.
		local target = tensionTarget()
		tensionIntensity += (target - tensionIntensity) * 0.45
		if tensionIntensity < 0.01 and target == 0 then
			tensionIntensity = 0
		end

		-- Sons contidos de proposito (ouvido sensivel):
		-- coracao no maximo 0,35 de volume, acelerando de
		-- 0,85x ate 1,6x; tensao no maximo 0,23.
		setTensionSound(heartSound,
			if tensionIntensity > 0 then 0.05 + 0.30 * tensionIntensity else 0,
			0.85 + 0.75 * tensionIntensity)
		setTensionSound(tensionSound,
			if tensionIntensity > 0 then 0.03 + 0.20 * tensionIntensity else 0)
	end
end)

-- O pisca-pisca acelera junto com o coracao: quanto
-- maior a tensao, mais RAPIDO ele pisca e mais FORTE
-- a luz. Longe: piscar lento (~1,2x/s) e fraquinho.
-- Colado: piscar rapido (~6x/s) e aceso, impossivel
-- de nao notar. Cada luzinha tem sua fase, entao o
-- piscar "anda" pela borda em vez de piscar tudo
-- junto -- igual a um cordao de Natal de verdade.
RunService.RenderStepped:Connect(function()
	if tensionIntensity <= 0 then
		piscaGui.Visible = false
		return
	end
	piscaGui.Visible = true
	local now = os.clock()
	-- Piscadas por segundo: ~1,2 longe, ~6 colado.
	local rate = 1.2 + tensionIntensity * 4.8
	-- Forca geral da luz: 35% longe, 100% colado.
	local strength = 0.35 + 0.65 * tensionIntensity
	for i, light in ipairs(piscaLights) do
		local wave = 0.5 + 0.5
			* math.sin(now * rate * math.pi * 2 + i * 0.85)
		local lit = wave * wave -- realca o aceso/apagado
		light.BackgroundTransparency = 1 - strength * (0.15 + 0.85 * lit)
		local size = 11 + 5 * lit -- a luzinha "incha" acesa
		light.Size = UDim2.fromOffset(size, size)
	end
end)

-- Recarga visual: botao apagado, numero no icone e
-- barrinha enchendo. Apertar de novo nao reinicia a
-- contagem. A duracao padrao e a dos poderes (15s); o
-- botao ATACAR passa a dele (1,2s, sem numero no icone
-- porque e rapido demais para ler: so a barrinha anda).
local function showCooldown(entry, duration)
	duration = duration or POWER_COOLDOWN
	-- 1.0.11: na AREA DE TESTE o servidor aceita o poder
	-- de novo quase na hora (testar e para repetir), mas
	-- a pintura usava a recarga da PARTIDA (15-20s) e o
	-- botao ficava cinza/meio morto -- um dos motivos de
	-- a familia achar que "o poder nao funciona". No
	-- teste, a pintura e de 1s so.
	if player:GetAttribute("EmTeste") == true then
		duration = math.min(duration, 1)
	end
	entry.Token += 1
	local token = entry.Token
	entry.ReadyAt = os.clock() + duration
	entry.Button.BackgroundTransparency = 0.5
	entry.Stroke.Color = Color3.fromRGB(105, 100, 112)
	task.spawn(function()
		local started = os.clock()
		while entry.Button.Parent and entry.Token == token do
			local elapsed = os.clock() - started
			if elapsed >= duration then break end
			if duration >= 2 then
				entry.Icon.Text = tostring(math.ceil(duration - elapsed))
			end
			entry.BarFill.Size = UDim2.fromScale(elapsed / duration, 1)
			task.wait(0.05)
		end
		if not entry.Button.Parent or entry.Token ~= token then return end
		entry.Icon.Text = entry.IconText
		entry.Button.BackgroundTransparency = 0.12
		entry.BarFill.Size = UDim2.fromScale(1, 1)
		entry.Stroke.Color = entry.Accent
		refreshButtons()
	end)
end

local function usePower(entry, powerName)
	if not canUsePower() then return end
	if os.clock() < entry.ReadyAt then return end
	-- Trava curtinha contra clique duplo. A recarga de 15s so
	-- comeca quando o servidor aceita o poder (PoderAceito),
	-- assim pular no ar nao gasta a recarga a toa.
	entry.ReadyAt = os.clock() + 0.75
	powerEvent:FireServer(powerName)
end

visionButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(visionButton, "Visao") end
end)
runButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(runButton, "Correr") end
end)
glitchButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(glitchButton, "Glitch") end
end)
specialButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "FUGITIVO" then usePower(specialButton, "Especial") end
end)
tackleButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "FUGITIVO" then usePower(tackleButton, "Rasteira") end
end)
-- 1.0.8 (item 6B): os MESMOS comandos tambem pelo
-- evento Activated (o sinal unificado de toque/clique
-- do Roblox). No teste ao vivo em 2 celulares a
-- familia relatou "os poderes nao funcionam"; o
-- MouseButton1Click sozinho e o caminho mais fraco em
-- tela de toque. Disparo em dobro NAO acontece: o
-- usePower tem a trava local de 0,75s e o servidor tem
-- as recargas de cada poder.
visionButton.Button.Activated:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(visionButton, "Visao") end
end)
runButton.Button.Activated:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(runButton, "Correr") end
end)
glitchButton.Button.Activated:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(glitchButton, "Glitch") end
end)
specialButton.Button.Activated:Connect(function()
	if effectiveRole() == "FUGITIVO" then usePower(specialButton, "Especial") end
end)
tackleButton.Button.Activated:Connect(function()
	if effectiveRole() == "FUGITIVO" then usePower(tackleButton, "Rasteira") end
end)
-- 1.3.0: botao PODER do assassino (so na partida; na
-- area de teste ele usa os botoes individuais) e o
-- ATACAR do inocente na partida -- o golpe basico dele
-- e a RASTEIRA, no mesmo botao ATACAR que o assassino
-- usa para o golpe da arma (quem difere e o comando
-- que vai para o servidor, conforme o papel).
powerButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(powerButton, "Poder") end
end)
powerButton.Button.Activated:Connect(function()
	if effectiveRole() == "MONSTRO" then usePower(powerButton, "Poder") end
end)
attackButton.Button.MouseButton1Click:Connect(function()
	if effectiveRole() == "FUGITIVO"
		and player:GetAttribute("EmTeste") ~= true then
		usePower(attackButton, "Rasteira")
	end
end)
attackButton.Button.Activated:Connect(function()
	if effectiveRole() == "FUGITIVO"
		and player:GetAttribute("EmTeste") ~= true then
		usePower(attackButton, "Rasteira")
	end
end)

-- ATACAR (0.9.1): golpe do assassino. Diferente dos
-- poderes, NAO espera confirmacao para travar: a trava
-- local e a recarga de 1,2s, e o servidor confere tudo
-- (papel, tontura, recarga, alcance e cone) antes de
-- derrubar alguem. A barrinha so pinta quando o servidor
-- aceita o golpe ("AtaqueAceito"), igual aos poderes.
local attackReadyAtLocal = 0
local function tryAttack()
	if effectiveRole() ~= "MONSTRO" then return end
	if not canUsePower() then return end
	if player:GetAttribute("Tonto") == true then return end
	if os.clock() < attackReadyAtLocal then return end
	attackReadyAtLocal = os.clock() + ATTACK_COOLDOWN
	powerEvent:FireServer("Atacar")
end

attackButton.Button.MouseButton1Click:Connect(tryAttack)
-- 1.0.8 (item 6B): toque pelo Activated tambem (a
-- trava local de 1,2s do tryAttack absorve o eventual
-- disparo duplo do mesmo toque).
attackButton.Button.Activated:Connect(tryAttack)

-- Teclas: assassino Q = visao, E = correr. Inocente
-- Q = rasteira, E = especial da skin. Shift segurado =
-- correr gastando estamina (vale para os dois).
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.LeftShift
		or input.KeyCode == Enum.KeyCode.RightShift then
		setSprintHeld(true)
		return
	end
	-- Clique do mouse tambem ataca (so o assassino, e so
	-- fora dos botoes: clique em botao da tela chega aqui
	-- como gameProcessed e nao duplica o golpe).
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		tryAttack()
		return
	end
	-- Tecla C (1.0.3): alterna a ESCOLHA DE CAMERA
	-- (terceira <-> primeira pessoa). A C nao era usada
	-- por nenhum poder, entao nao ha conflito.
	if input.KeyCode == Enum.KeyCode.C then
		toggleCameraChoice()
		return
	end
	if effectiveRole() == "MONSTRO" then
		if player:GetAttribute("EmTeste") == true then
			-- Area de teste: um poder por tecla, para
			-- testar cada um separado (Q/E/R/F).
			if input.KeyCode == Enum.KeyCode.Q then
				usePower(visionButton, "Visao")
			elseif input.KeyCode == Enum.KeyCode.E then
				usePower(runButton, "Correr")
			elseif input.KeyCode == Enum.KeyCode.R then
				usePower(glitchButton, "Glitch")
			elseif input.KeyCode == Enum.KeyCode.F then
				tryAttack()
			end
		else
			-- 1.3.0: na partida, Q, E ou R disparam o
			-- botao PODER (o pacote de poderes do
			-- assassino); F (e o clique) e o ATACAR.
			if input.KeyCode == Enum.KeyCode.Q
				or input.KeyCode == Enum.KeyCode.E
				or input.KeyCode == Enum.KeyCode.R then
				usePower(powerButton, "Poder")
			elseif input.KeyCode == Enum.KeyCode.F then
				tryAttack()
			end
		end
	elseif effectiveRole() == "FUGITIVO" then
		if input.KeyCode == Enum.KeyCode.Q then
			-- 1.3.0: na partida a rasteira mora no botao
			-- ATACAR; na area de teste, no botao RASTEIRA.
			if player:GetAttribute("EmTeste") == true then
				usePower(tackleButton, "Rasteira")
			else
				usePower(attackButton, "Rasteira")
			end
		elseif input.KeyCode == Enum.KeyCode.E then
			usePower(specialButton, "Especial")
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift
		or input.KeyCode == Enum.KeyCode.RightShift then
		setSprintHeld(false)
	end
	-- Celular (0.9.8): dedo levantou da tela em qualquer
	-- lugar = soltou o correr. Sem isso, se o dedo escorrega
	-- para fora do botao no meio da fuga, o personagem podia
	-- ficar "correndo" sozinho ate a estamina acabar.
	if input.UserInputType == Enum.UserInputType.Touch then
		setSprintHeld(false)
	end
end)

-- ==========================================
-- MINIGAME DO GERADOR: QUEBRA-CABECA DE FIOS (1.0)
-- ==========================================
-- Quando o servidor abre um conserto ("GeradorMinigame"
-- com o indice e a posicao do gerador), esta tela abre:
-- 5 FIOS coloridos a esquerda e 5 SAIDAS embaralhadas
-- a direita. O jogador clica num fio e depois na saida
-- DA MESMA COR; acertou, o fio liga (uma linha colorida
-- atravessa o painel); ligou os 5, o painel avisa o
-- servidor ("GeradorConcluido") e ele valida tudo
-- (tempo minimo, distancia, quem chamou) antes de
-- consertar de verdade. Fechar no X, cair, ser
-- eliminado ou ANDAR PARA LONGE cancela sem punicao
-- ("GeradorCancelado"); o servidor tambem pode mandar
-- fechar ("GeradorMinigameFecha") quando o conserto
-- acaba por outro motivo. Visual: painel escuro com
-- cantos arredondados e fios grossos coloridos -- nada
-- de quadrado feio.
local MINIGAME_DISTANCIA = 10 -- igual ao GENERATOR_DISTANCE do servidor

local FIOS_CORES = {
	{ Nome = "Vermelho", Cor = Color3.fromRGB(255, 70, 70) },
	{ Nome = "Amarelo", Cor = Color3.fromRGB(255, 205, 64) },
	{ Nome = "Azul", Cor = Color3.fromRGB(80, 160, 255) },
	{ Nome = "Verde", Cor = Color3.fromRGB(90, 220, 120) },
	{ Nome = "Roxo", Cor = Color3.fromRGB(190, 110, 255) },
}

local miniPanel = Instance.new("Frame")
miniPanel.Name = "MinigameGerador"
miniPanel.Size = UDim2.fromOffset(380, 350)
miniPanel.AnchorPoint = Vector2.new(0.5, 0.5)
miniPanel.Position = UDim2.fromScale(0.5, 0.5)
miniPanel.BackgroundColor3 = Color3.fromRGB(18, 16, 26)
miniPanel.BackgroundTransparency = 0.04
miniPanel.BorderSizePixel = 0
miniPanel.Visible = false
miniPanel.ZIndex = 20
miniPanel.Parent = gui
local miniCorner = Instance.new("UICorner")
miniCorner.CornerRadius = UDim.new(0, 14)
miniCorner.Parent = miniPanel
local miniStroke = Instance.new("UIStroke")
miniStroke.Color = Color3.fromRGB(150, 90, 200)
miniStroke.Thickness = 2
miniStroke.Parent = miniPanel

local miniTitle = Instance.new("TextLabel")
miniTitle.Size = UDim2.new(1, -60, 0, 34)
miniTitle.Position = UDim2.fromOffset(16, 8)
miniTitle.BackgroundTransparency = 1
miniTitle.Text = "LIGUE OS FIOS!"
miniTitle.TextColor3 = Color3.fromRGB(240, 234, 224)
miniTitle.TextXAlignment = Enum.TextXAlignment.Left
miniTitle.Font = Enum.Font.GothamBlack
miniTitle.TextSize = 20
miniTitle.ZIndex = 23
miniTitle.Parent = miniPanel

local miniSub = Instance.new("TextLabel")
miniSub.Size = UDim2.new(1, -32, 0, 22)
miniSub.Position = UDim2.fromOffset(16, 42)
miniSub.BackgroundTransparency = 1
miniSub.Text = "Clique num fio e depois na saida da MESMA cor."
miniSub.TextColor3 = Color3.fromRGB(178, 172, 190)
miniSub.TextXAlignment = Enum.TextXAlignment.Left
miniSub.Font = Enum.Font.GothamBold
miniSub.TextSize = 13
miniSub.ZIndex = 23
miniSub.Parent = miniPanel

local miniClose = Instance.new("TextButton")
miniClose.Name = "FecharMinigame"
miniClose.Size = UDim2.fromOffset(34, 34)
miniClose.Position = UDim2.new(1, -44, 0, 8)
miniClose.BackgroundColor3 = Color3.fromRGB(52, 30, 36)
miniClose.Text = "✖"
miniClose.TextColor3 = Color3.fromRGB(240, 200, 200)
miniClose.Font = Enum.Font.GothamBlack
miniClose.TextSize = 15
miniClose.ZIndex = 23
miniClose.Parent = miniPanel
local miniCloseCorner = Instance.new("UICorner")
miniCloseCorner.CornerRadius = UDim.new(0, 8)
miniCloseCorner.Parent = miniClose

local miniLines = Instance.new("Frame")
miniLines.Name = "FiosLigados"
miniLines.Size = UDim2.fromScale(1, 1)
miniLines.BackgroundTransparency = 1
miniLines.BorderSizePixel = 0
miniLines.ZIndex = 21
miniLines.Parent = miniPanel

local miniPlugs = {} -- [i] = { Botao, Stroke }
local miniSockets = {} -- [fio] = { Botao, Stroke }
for i, fio in ipairs(FIOS_CORES) do
	local plug = Instance.new("TextButton")
	plug.Name = "Fio" .. fio.Nome
	plug.Size = UDim2.fromOffset(46, 32)
	plug.Position = UDim2.fromOffset(34, 76 + (i - 1) * 50)
	plug.BackgroundColor3 = fio.Cor
	plug.Text = ""
	plug.AutoButtonColor = true
	plug.ZIndex = 22
	plug.Parent = miniPanel
	local pc = Instance.new("UICorner")
	pc.CornerRadius = UDim.new(0, 9)
	pc.Parent = plug
	local ps = Instance.new("UIStroke")
	ps.Color = Color3.fromRGB(20, 18, 26)
	ps.Thickness = 1.5
	ps.Parent = plug
	miniPlugs[i] = { Botao = plug, Stroke = ps }

	local socket = Instance.new("TextButton")
	socket.Name = "Saida" .. fio.Nome
	socket.Size = UDim2.fromOffset(46, 32)
	socket.BackgroundColor3 = Color3.fromRGB(30, 28, 40)
	socket.Text = ""
	socket.AutoButtonColor = true
	socket.ZIndex = 22
	socket.Parent = miniPanel
	local sc = Instance.new("UICorner")
	sc.CornerRadius = UDim.new(0, 9)
	sc.Parent = socket
	local ss = Instance.new("UIStroke")
	ss.Color = fio.Cor
	ss.Thickness = 2.5
	ss.Parent = socket
	miniSockets[i] = { Botao = socket, Stroke = ss }
end

local miniAberto = false
local miniIndice = nil
local miniPosicao = nil
local miniSelecionado = nil
local miniLigados = {}
local miniToken = 0

local function somLocal(nome)
	-- Som de interface (clique etc.): quem toca e o
	-- cliente Sons, pelo evento local compartilhado.
	local evento = ReplicatedStorage:FindFirstChild("SomLocalEvento")
	if evento then evento:Fire(nome) end
end

local function fecharMinigame(avisarServidor)
	if not miniAberto then return end
	miniAberto = false
	miniToken += 1
	miniPanel.Visible = false
	if avisarServidor and miniIndice then
		powerEvent:FireServer("GeradorCancelado", miniIndice)
	end
	miniIndice = nil
	miniPosicao = nil
	miniSelecionado = nil
end

local function desenharFio(indiceFio, slot)
	local y1 = 92 + (indiceFio - 1) * 50
	local y2 = 92 + slot * 50
	local p1 = Vector2.new(80, y1)
	local p2 = Vector2.new(300, y2)
	local delta = p2 - p1
	local line = Instance.new("Frame")
	line.Name = "FioLigado"
	line.AnchorPoint = Vector2.new(0.5, 0.5)
	line.Position = UDim2.fromOffset((p1.X + p2.X) / 2, (p1.Y + p2.Y) / 2)
	line.Size = UDim2.fromOffset(delta.Magnitude, 7)
	line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
	line.BackgroundColor3 = FIOS_CORES[indiceFio].Cor
	line.BorderSizePixel = 0
	line.ZIndex = 21
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = line
	line.Parent = miniLines
end

local function abrirMinigame(indice, posicao)
	-- Limpa o estado do conserto anterior.
	for _, child in ipairs(miniLines:GetChildren()) do
		child:Destroy()
	end
	miniLigados = {}
	miniSelecionado = nil
	miniTitle.Text = "LIGUE OS FIOS!"
	miniStroke.Color = Color3.fromRGB(150, 90, 200)
	for i, plug in ipairs(miniPlugs) do
		plug.Stroke.Color = Color3.fromRGB(20, 18, 26)
		plug.Stroke.Thickness = 1.5
		miniSockets[i].Botao.BackgroundColor3 = Color3.fromRGB(30, 28, 40)
	end
	-- Embaralha as saidas: cada fio ganha um slot.
	local slots = { 0, 1, 2, 3, 4 }
	for i = #slots, 2, -1 do
		local j = math.random(1, i)
		slots[i], slots[j] = slots[j], slots[i]
	end
	for fioIdx, socket in ipairs(miniSockets) do
		socket.Botao.Position = UDim2.fromOffset(300, 76 + slots[fioIdx] * 50)
		socket.Botao:SetAttribute("Slot", slots[fioIdx])
	end
	miniIndice = indice
	miniPosicao = posicao
	miniAberto = true
	miniPanel.Visible = true
	-- Vigia da distancia: andou para longe do gerador,
	-- o conserto cancela (o servidor confere tambem).
	miniToken += 1
	local token = miniToken
	task.spawn(function()
		while miniAberto and miniToken == token do
			task.wait(0.2)
			local character = player.Character
			local root = character
				and character:FindFirstChild("HumanoidRootPart")
			if root and miniPosicao
				and (root.Position - miniPosicao).Magnitude
					> MINIGAME_DISTANCIA + 4 then
				powerEvent:FireServer("GeradorCancelado", miniIndice)
				fecharMinigame(false)
				break
			end
		end
	end)
end

for i, plug in ipairs(miniPlugs) do
	plug.Botao.MouseButton1Click:Connect(function()
		if not miniAberto or miniLigados[i] then return end
		miniSelecionado = i
		somLocal("Clique")
		for j, outro in ipairs(miniPlugs) do
			outro.Stroke.Color = if j == i
				then Color3.fromRGB(250, 250, 250)
				else Color3.fromRGB(20, 18, 26)
			outro.Stroke.Thickness = if j == i then 3 else 1.5
		end
	end)
end

for fioIdx, socket in ipairs(miniSockets) do
	socket.Botao.MouseButton1Click:Connect(function()
		if not miniAberto or not miniSelecionado then return end
		if miniLigados[miniSelecionado] then return end
		if fioIdx == miniSelecionado then
			local slot = socket.Botao:GetAttribute("Slot") or 0
			desenharFio(fioIdx, slot)
			miniLigados[fioIdx] = true
			socket.Botao.BackgroundColor3 = FIOS_CORES[fioIdx].Cor
			miniPlugs[fioIdx].Stroke.Color = Color3.fromRGB(20, 18, 26)
			miniPlugs[fioIdx].Stroke.Thickness = 1.5
			miniSelecionado = nil
			somLocal("Clique")
			local total = 0
			for _ in pairs(miniLigados) do total += 1 end
			if total >= #FIOS_CORES then
				-- Ligou tudo: avisa o servidor, que VALIDA
				-- e conserta. O painel fecha sozinho.
				miniTitle.Text = "CONECTADO! ⚡"
				local indiceFechando = miniIndice
				task.delay(0.4, function()
					powerEvent:FireServer("GeradorConcluido", indiceFechando)
					fecharMinigame(false)
				end)
			end
		else
			-- Cor errada: o painel pisca vermelho e o fio
			-- desseleciona. Sem punicao nenhuma.
			miniSelecionado = nil
			for _, outro in ipairs(miniPlugs) do
				outro.Stroke.Color = Color3.fromRGB(20, 18, 26)
				outro.Stroke.Thickness = 1.5
			end
			miniStroke.Color = Color3.fromRGB(220, 60, 60)
			task.delay(0.3, function()
				if miniAberto then
					miniStroke.Color = Color3.fromRGB(150, 90, 200)
				end
			end)
		end
	end)
end

miniClose.MouseButton1Click:Connect(function()
	fecharMinigame(true)
end)

player:GetAttributeChangedSignal("Estado"):Connect(function()
	local state = player:GetAttribute("Estado")
	if state == "CAIDO" or state == "ELIMINADO" then
		fecharMinigame(true)
	end
end)

-- ==========================================
-- TELA DE ERRO DO GLITCH (1.0)
-- ==========================================
-- O ATAQUE GLITCH do Hacker X1 manda "GlitchTela" para
-- as vitimas proximas: ESTA tela toma a visao delas por
-- alguns segundos -- um ERRO DE SISTEMA falso, azul
-- escuro, com barras coloridas tremendo e o quadro
-- inteiro tremelicando de leve. E so visual (os frames
-- nao sao Active: os controles continuam funcionando
-- por baixo); quem manda a duracao e o servidor.
-- 1.0.1: junto do erro cai a CHUVA DE NUMEROS MATRIX
-- verde -- a assinatura do Hacker X1 (o efeito Matrix
-- e SO dele; nenhum outro assassino mexe nesta tela,
-- porque so ele tem o Ataque Glitch).
local glitchGui = Instance.new("ScreenGui")
glitchGui.Name = "GlitchTelaGui"
glitchGui.ResetOnSpawn = false
glitchGui.DisplayOrder = 30
glitchGui.Enabled = false
glitchGui.Parent = player:WaitForChild("PlayerGui")

local glitchFrame = Instance.new("Frame")
glitchFrame.Name = "TelaErro"
glitchFrame.Size = UDim2.fromScale(1, 1)
glitchFrame.BackgroundColor3 = Color3.fromRGB(6, 10, 34)
glitchFrame.BackgroundTransparency = 0.07
glitchFrame.BorderSizePixel = 0
glitchFrame.Parent = glitchGui

-- 1.0.4 (item 7b): nos prints do teste real, as barras
-- coloridas do erro falso voavam pela TELA INTEIRA e
-- pareciam detritos de UI quebrada. Agora tudo do erro
-- (titulo, linhas, barras e a chuva Matrix) vive num
-- PAINEL interno centralizado (86% x 66%) com
-- ClipsDescendants: o "erro" e o painel; fora dele, a
-- tela so escurece de leve. As posicoes em escala das
-- barras/digitos passam a ser relativas ao painel.
local glitchPanel = Instance.new("Frame")
glitchPanel.Name = "PainelErro"
glitchPanel.AnchorPoint = Vector2.new(0.5, 0.5)
glitchPanel.Position = UDim2.fromScale(0.5, 0.5)
glitchPanel.Size = UDim2.fromScale(0.86, 0.66)
glitchPanel.BackgroundColor3 = Color3.fromRGB(10, 16, 48)
glitchPanel.BackgroundTransparency = 0.04
glitchPanel.BorderSizePixel = 0
glitchPanel.ClipsDescendants = true
glitchPanel.Parent = glitchFrame
local glitchPanelCorner = Instance.new("UICorner")
glitchPanelCorner.CornerRadius = UDim.new(0, 12)
glitchPanelCorner.Parent = glitchPanel
local glitchPanelStroke = Instance.new("UIStroke")
glitchPanelStroke.Color = Color3.fromRGB(90, 170, 255)
glitchPanelStroke.Thickness = 2
glitchPanelStroke.Parent = glitchPanel

local glitchTitle = Instance.new("TextLabel")
glitchTitle.Size = UDim2.new(1, 0, 0, 70)
glitchTitle.Position = UDim2.fromScale(0, 0.1)
glitchTitle.BackgroundTransparency = 1
glitchTitle.Text = "⚠ ERRO DO SISTEMA"
glitchTitle.TextColor3 = Color3.fromRGB(255, 92, 92)
glitchTitle.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
glitchTitle.TextStrokeTransparency = 0.3
glitchTitle.Font = Enum.Font.GothamBlack
glitchTitle.TextSize = 36
glitchTitle.Parent = glitchPanel

local glitchLines = {
	"PegaPegaExtremo parou de responder...",
	"Codigo do erro: 0xGL1TCH_X1",
	"Nao desligue: e o HACKER X1 bagunçando a sua tela.",
}
for i, text in ipairs(glitchLines) do
	local line = Instance.new("TextLabel")
	line.Size = UDim2.new(1, 0, 0, 26)
	line.Position = UDim2.fromScale(0, 0.3 + (i - 1) * 0.12)
	line.BackgroundTransparency = 1
	line.Text = text
	line.TextColor3 = if i == 3
		then Color3.fromRGB(96, 255, 150)
		else Color3.fromRGB(226, 232, 244)
	line.Font = Enum.Font.Code
	line.TextSize = 17
	line.Parent = glitchPanel
end

local GLITCH_BAR_CORES = {
	Color3.fromRGB(64, 255, 130), Color3.fromRGB(255, 70, 90),
	Color3.fromRGB(90, 170, 255), Color3.fromRGB(255, 220, 90),
	Color3.fromRGB(200, 120, 255),
}
local glitchBars = {}
for i = 1, 10 do
	local bar = Instance.new("Frame")
	bar.Name = "BarraGlitch"
	bar.BackgroundColor3 = GLITCH_BAR_CORES[(i - 1) % #GLITCH_BAR_CORES + 1]
	bar.BorderSizePixel = 0
	bar.Parent = glitchPanel
	table.insert(glitchBars, bar)
end

-- CHUVA DE NUMEROS MATRIX (1.0.1): 14 coluninhas de
-- digitos verdes (fonte Code) que CAEM pela tela de
-- erro enquanto ela dura. Criadas UMA vez aqui; o
-- loop do mostrarGlitch move elas para baixo e
-- recicla no topo com digitos novos. Texto puro:
-- leve no celular, sem pecas 3D nem imagens.
local matrixLabels = {}
local function novoDigito()
	return tostring(math.random(0, 9))
end
for _ = 1, 14 do
	local label = Instance.new("TextLabel")
	label.Name = "NumeroMatrix"
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.Code
	label.TextColor3 = Color3.fromRGB(80, 255, 130)
	label.TextSize = 15
	label.Text = "0\n1\n7\n3"
	label.Size = UDim2.new(0, 16, 0, 76)
	label.Position = UDim2.new(math.random(), 0, math.random(), 0)
	label.Parent = glitchPanel
	table.insert(matrixLabels, {
		Label = label,
		Velocidade = math.random(25, 60) / 100, -- fracao da tela por segundo
	})
end

local glitchAte = 0
local function mostrarGlitch(duracao)
	glitchAte = math.max(glitchAte, os.clock() + (duracao or 3))
	if glitchGui.Enabled then return end
	glitchGui.Enabled = true
	task.spawn(function()
		while os.clock() < glitchAte do
			for _, bar in ipairs(glitchBars) do
				bar.Position = UDim2.new(math.random(), 0, math.random(), 0)
				bar.Size = UDim2.new(math.random() * 0.5 + 0.05, 0, 0,
					math.random(4, 14))
				bar.BackgroundColor3 =
					GLITCH_BAR_CORES[math.random(#GLITCH_BAR_CORES)]
				bar.BackgroundTransparency = math.random() * 0.4
			end
			-- A chuva Matrix cai junto (1.0.1): cada
			-- coluninha desce na sua velocidade e, ao
			-- sair por baixo, volta ao topo com digitos
			-- novos em outra coluna.
			for _, item in ipairs(matrixLabels) do
				local label = item.Label
				local pos = label.Position
				local novoY = pos.Y.Scale + item.Velocidade * 0.08
				if novoY > 1 then
					label.Position = UDim2.new(math.random(), 0, -0.15, 0)
					label.Text = novoDigito() .. "\n" .. novoDigito()
						.. "\n" .. novoDigito() .. "\n" .. novoDigito()
				else
					label.Position = UDim2.new(pos.X.Scale, 0, novoY, 0)
				end
			end
			glitchFrame.Position = UDim2.fromOffset(
				math.random(-3, 3), math.random(-3, 3))
			task.wait(0.08)
		end
		glitchGui.Enabled = false
		glitchFrame.Position = UDim2.fromOffset(0, 0)
	end)
end


-- ==========================================
-- VISAO ATRAVES DAS PAREDES (so nesta tela)
-- O servidor avisa so o jogador certo. O Highlight e criado
-- aqui no cliente, entao ele NAO aparece para mais ninguem.
-- Efeitos revisados na 0.9.5: preenchimento um pouco mais
-- forte e contorno quase cheio, para ler de longe sem
-- esforco (continua sendo um Highlight so: leve no celular).
-- ==========================================
local function showThroughWalls(target, duration, color, highlightName)
	local character = target.Character
	if not character then return end

	local old = character:FindFirstChild(highlightName)
	if old then old:Destroy() end

	local highlight = Instance.new("Highlight")
	highlight.Name = highlightName
	highlight.FillColor = color
	highlight.FillTransparency = 0.5
	highlight.OutlineColor = color
	highlight.OutlineTransparency = 0.05
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = character

	task.delay(duration, function()
		if highlight.Parent then
			highlight:Destroy()
		end
	end)
end

-- ==========================================
-- BOLINHA DE NEVE DO LOBBY (1.0.9, acrescimo C)
-- O servidor valida o arremesso e manda para TODOS
-- ("BolaDeNeveFx", origem, destino): cada cliente
-- desenha a SUA copia do voo -- uma bolinha branca
-- em arco e, na chegada, um espirro de flocos que
-- caem e somem. Tudo local e temporario (as pecas
-- sao destruidas no fim), sem tocar em jogabilidade.
-- ==========================================
local function lancarBolaFx(origem, destino)
	if typeof(origem) ~= "Vector3" or typeof(destino) ~= "Vector3" then
		return
	end
	local ball = Instance.new("Part")
	ball.Name = "BolinhaDeNeveFx"
	ball.Shape = Enum.PartType.Ball
	ball.Size = Vector3.new(0.55, 0.55, 0.55)
	ball.Color = Color3.fromRGB(245, 248, 252)
	ball.Material = Enum.Material.Snow
	ball.Anchored = true
	ball.CanCollide = false
	ball.CanTouch = false
	ball.CanQuery = false
	ball.Position = origem
	ball.Parent = Workspace
	task.spawn(function()
		local distancia = (destino - origem).Magnitude
		local duracao = math.clamp(distancia / 55, 0.3, 0.85)
		local altura = 3 + distancia * 0.07
		local inicio = os.clock()
		while true do
			local t = (os.clock() - inicio) / duracao
			if t >= 1 then break end
			local pos = origem:Lerp(destino, t)
			ball.Position = pos
				+ Vector3.new(0, 4 * altura * t * (1 - t), 0)
			task.wait()
		end
		ball:Destroy()
		-- 1.4.0 (VFX): estouro de flocos com
		-- ParticleEmitter na chegada (a camada de
		-- particulas que faltava no espirro), junto
		-- dos floquinhos de pecas logo abaixo. Escrito
		-- direto aqui (sem usar a tabela VFX, que nasce
		-- mais abaixo neste arquivo).
		local baseNeve = Instance.new("Part")
		baseNeve.Name = "VfxBaseNeve"
		baseNeve.Size = Vector3.new(0.2, 0.2, 0.2)
		baseNeve.Transparency = 1
		baseNeve.Anchored = true
		baseNeve.CanCollide = false
		baseNeve.CanTouch = false
		baseNeve.CanQuery = false
		baseNeve.CFrame = CFrame.new(destino)
		baseNeve.Parent = Workspace
		local attNeve = Instance.new("Attachment")
		attNeve.Parent = baseNeve
		local neve = Instance.new("ParticleEmitter")
		neve.Color = ColorSequence.new(
			Color3.fromRGB(245, 248, 252))
		neve.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.32),
			NumberSequenceKeypoint.new(1, 0.05),
		})
		neve.Lifetime = NumberRange.new(0.45, 0.75)
		neve.Speed = NumberRange.new(4, 6)
		neve.SpreadAngle = Vector2.new(180, 180)
		neve.Acceleration = Vector3.new(0, -16, 0)
		neve.Rate = 0
		neve.Parent = attNeve
		neve:Emit(22)
		task.delay(1.2, function()
			if baseNeve.Parent then baseNeve:Destroy() end
		end)
		-- Espirro de neve no alvo: 10 floquinhos que
		-- voam para os lados, caem e desvanecem.
		local flocos = {}
		for _ = 1, 10 do
			local floco = Instance.new("Part")
			floco.Name = "FlocoFx"
			floco.Shape = Enum.PartType.Ball
			floco.Size = Vector3.new(0.22, 0.22, 0.22)
			floco.Color = Color3.fromRGB(245, 248, 252)
			floco.Material = Enum.Material.Snow
			floco.Anchored = true
			floco.CanCollide = false
			floco.CanTouch = false
			floco.CanQuery = false
			floco.Position = destino
			floco.Parent = Workspace
			flocos[#flocos + 1] = {
				Peca = floco,
				Vel = Vector3.new(math.random(-40, 40) / 10,
					math.random(25, 55) / 10,
					math.random(-40, 40) / 10),
			}
		end
		local inicio2 = os.clock()
		while os.clock() - inicio2 < 0.55 do
			local dt = task.wait()
			local decorrido = os.clock() - inicio2
			for _, f in ipairs(flocos) do
				f.Vel -= Vector3.new(0, 22 * dt, 0)
				f.Peca.Position += f.Vel * dt
				f.Peca.Transparency = math.clamp(decorrido / 0.55, 0, 1)
			end
		end
		for _, f in ipairs(flocos) do
			f.Peca:Destroy()
		end
	end)
end

-- ==========================================
-- EFEITOS ESPECIAIS (VFX) DOS PODERES (1.4.0)
-- Pedido do Junior (08/12/2026), com a referencia do
-- reel "VFX de anime no Roblox" do criador Caua
-- Duarte: poderes com PARTICULAS de brilho/energia,
-- fumaca, faiscas de impacto, cores e movimento em
-- CAMADAS sincronizadas. Tudo com recurso NATIVO do
-- Roblox criado por codigo (ParticleEmitter, Trail,
-- Highlight, PointLight e Tween de escala/
-- transparencia) -- nenhum asset externo, nenhum ID.
-- QUEM MANDA e o servidor, pelo MESMO padrao Fx da
-- bola de neve: ele resolve a acao (dano, recarga e
-- mecanica NAO mudam) e dispara "Vfx" para TODOS os
-- clientes; cada cliente desenha a SUA copia do
-- efeito no personagem/posicao indicada. Efeito e
-- cosmetico: se um cliente perder um pacote, ninguem
-- ganha nem perde nada por isso.
-- Performance de celular: emissores de Rate 0 com
-- Emit() unico (ou Rate baixo por poucos segundos),
-- vida curta e limpeza garantida por task.delay --
-- nada fica vazando para sempre.
-- A tabela VFX guarda TODAS as funcoes do bloco de
-- proposito (o script principal vive perto do limite
-- de variaveis locais do Luau: a tabela gasta UM).
-- ==========================================
local VFX = {}

-- O HumanoidRootPart do personagem de um jogador.
function VFX.rootDe(alvo)
	local character = alvo and alvo.Character
	if not character then return nil end
	return character:FindFirstChild("HumanoidRootPart")
end

-- Um Attachment no ponto certo (filho do root ou de
-- uma pecinha-base): e dele que os emissores nascem.
function VFX.ponto(pai, cframe)
	local att = Instance.new("Attachment")
	if cframe then att.CFrame = cframe end
	att.Parent = pai
	return att
end

-- Emissor de particulas padrao do bloco: nasce com
-- Rate 0 (quem chama dispara com Emit) e os numeros
-- de vida/velocidade ganham uma variacaozinha de
-- +-20% para o efeito nao parecer carimbado.
function VFX.novoEmissor(pai, cor, tamIni, tamFim, vida, velocidade, espalhar)
	local emitter = Instance.new("ParticleEmitter")
	emitter.Color = ColorSequence.new(cor)
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, tamIni),
		NumberSequenceKeypoint.new(1, tamFim),
	})
	emitter.Lifetime = NumberRange.new(vida * 0.8, vida * 1.2)
	emitter.Speed = NumberRange.new(velocidade * 0.8, velocidade * 1.2)
	if espalhar then
		emitter.SpreadAngle = Vector2.new(espalhar, espalhar)
	end
	emitter.Rate = 0
	emitter.Parent = pai
	return emitter
end

-- Flash de luz que apaga sozinho (o "estouro" de luz
-- dos impactos e ligacoes): brilho cheio no comeco,
-- desvanecendo em passos ate sumir e se destruir.
function VFX.flash(pai, cor, brilho, alcance, duracao)
	local light = Instance.new("PointLight")
	light.Color = cor
	light.Brightness = brilho
	light.Range = alcance
	light.Parent = pai
	task.spawn(function()
		local passos = 6
		for i = 1, passos do
			task.wait(duracao / passos)
			if not light.Parent then return end
			light.Brightness = brilho * (1 - i / passos)
		end
		if light.Parent then light:Destroy() end
	end)
	return light
end

-- Pecinha-base invisivel no mundo (para os efeitos
-- que nascem numa POSICAO, nao num jogador: o
-- gerador e a chegada da bola de neve).
function VFX.baseMundo(posicao)
	local base = Instance.new("Part")
	base.Name = "VfxBase"
	base.Size = Vector3.new(0.2, 0.2, 0.2)
	base.Transparency = 1
	base.Anchored = true
	base.CanCollide = false
	base.CanTouch = false
	base.CanQuery = false
	base.CFrame = CFrame.new(posicao)
	base.Parent = Workspace
	return base
end

-- GOLPE DO ASSASSINO: arco de corte com faiscas na
-- direcao do golpe (emissor apontado para a frente)
-- + a "lamina de luz" -- uma pecinha Neon inclinada
-- na frente dele que aparece e some num Tween de
-- transparencia -- + flash curto de luz. No Hacker
-- X1, tudo em verde Matrix (a cor dele, como sempre).
function VFX.golpe(atacante)
	local root = VFX.rootDe(atacante)
	if not root then return end
	local hacker = atacante:GetAttribute("SkinMonstro") == "HackerX1"
	local cor = if hacker
		then Color3.fromRGB(90, 255, 140)
		else Color3.fromRGB(255, 238, 190)

	local att = VFX.ponto(root, CFrame.new(0, 0.4, -1.2)
		* CFrame.Angles(math.rad(-90), 0, 0))
	local faiscas = VFX.novoEmissor(att, cor, 0.42, 0, 0.3, 16, 55)
	faiscas:Emit(26)
	task.delay(0.9, function()
		if att.Parent then att:Destroy() end
	end)

	local lamina = Instance.new("Part")
	lamina.Name = "VfxLaminaGolpe"
	lamina.Size = Vector3.new(2.8, 0.55, 0.12)
	lamina.Color = cor
	lamina.Material = Enum.Material.Neon
	lamina.Transparency = 0.25
	lamina.Anchored = true
	lamina.CanCollide = false
	lamina.CanTouch = false
	lamina.CanQuery = false
	lamina.CFrame = root.CFrame * CFrame.new(0, 0.3, -2.3)
		* CFrame.Angles(0, 0, math.rad(-32))
	lamina.Parent = Workspace
	game:GetService("TweenService"):Create(lamina,
		TweenInfo.new(0.18, Enum.EasingStyle.Quad,
			Enum.EasingDirection.Out),
		{ Transparency = 1 }):Play()
	task.delay(0.25, function()
		if lamina.Parent then lamina:Destroy() end
	end)

	VFX.flash(root, cor, 1.6, 8, 0.22)
end

-- IMPACTO DO GOLPE: estouro de faiscas + flash de luz
-- em quem RECEBEU (captura ou bloqueio do escudo --
-- quem decide e o servidor; aqui so desenha).
function VFX.impacto(alvo)
	local root = VFX.rootDe(alvo)
	if not root then return end
	local att = VFX.ponto(root)
	local faiscas = VFX.novoEmissor(att,
		Color3.fromRGB(255, 150, 90), 0.38, 0, 0.4, 9, 180)
	faiscas:Emit(20)
	task.delay(1, function()
		if att.Parent then att:Destroy() end
	end)
	VFX.flash(root, Color3.fromRGB(255, 150, 90), 2.2, 9, 0.25)
end

-- VISAO DO ASSASSINO: uma ONDA que sai dele pelo chao
-- (cilindro Neon que cresce num Tween de escala e
-- some na transparencia) + brilho no corpo dele
-- (Highlight + luz + energinha subindo) durante os
-- segundos do poder. Roxo do botao PODER; verde
-- Matrix no Hacker X1.
function VFX.visao(monstro, duracao)
	duracao = duracao or 5
	local root = VFX.rootDe(monstro)
	if not root then return end
	local character = monstro.Character
	if not character then return end
	local hacker = monstro:GetAttribute("SkinMonstro") == "HackerX1"
	local cor = if hacker
		then Color3.fromRGB(90, 255, 140)
		else Color3.fromRGB(190, 110, 255)

	local onda = Instance.new("Part")
	onda.Name = "VfxOndaVisao"
	onda.Shape = Enum.PartType.Cylinder
	onda.Size = Vector3.new(0.35, 1.5, 1.5)
	onda.Color = cor
	onda.Material = Enum.Material.Neon
	onda.Transparency = 0.3
	onda.Anchored = true
	onda.CanCollide = false
	onda.CanTouch = false
	onda.CanQuery = false
	onda.CFrame = CFrame.new(root.Position - Vector3.new(0, 2.5, 0))
		* CFrame.Angles(0, 0, math.rad(90))
	onda.Parent = Workspace
	game:GetService("TweenService"):Create(onda,
		TweenInfo.new(0.7, Enum.EasingStyle.Quad,
			Enum.EasingDirection.Out),
		{ Size = Vector3.new(0.35, 17, 17), Transparency = 1 }):Play()
	task.delay(0.8, function()
		if onda.Parent then onda:Destroy() end
	end)

	local brilho = Instance.new("Highlight")
	brilho.Name = "VfxBrilhoVisao"
	brilho.FillColor = cor
	brilho.FillTransparency = 0.55
	brilho.OutlineColor = cor
	brilho.OutlineTransparency = 0.25
	brilho.DepthMode = Enum.HighlightDepthMode.Occluded
	brilho.Parent = character

	local luz = Instance.new("PointLight")
	luz.Name = "VfxLuzVisao"
	luz.Color = cor
	luz.Brightness = 1.1
	luz.Range = 8
	luz.Parent = root

	local att = VFX.ponto(root, CFrame.new(0, -2, 0))
	local energia = VFX.novoEmissor(att, cor, 0.3, 0, 0.8, 3, 40)
	energia.Rate = 14

	task.delay(duracao, function()
		if brilho.Parent then brilho:Destroy() end
		if luz.Parent then luz:Destroy() end
		energia.Rate = 0
		task.delay(1, function()
			if att.Parent then att:Destroy() end
		end)
	end)
end

-- RASTRO DE VELOCIDADE (Correr do assassino e
-- Disparada do XR7): Trail de verdade entre dois
-- pontos nos pes + ventinho de particulas soprando
-- para tras enquanto dura o efeito. A COR vem de
-- quem chamou (amarelo padrao, verde Matrix no
-- Hacker, amarelo-vivo na Disparada).
function VFX.rastro(alvo, duracao, cor)
	local root = VFX.rootDe(alvo)
	if not root then return end
	if root:FindFirstChild("VfxRastro") then return end

	local att0 = Instance.new("Attachment")
	att0.Name = "VfxRastroA"
	att0.Position = Vector3.new(-0.85, -2.35, 0.25)
	att0.Parent = root
	local att1 = Instance.new("Attachment")
	att1.Name = "VfxRastroB"
	att1.Position = Vector3.new(0.85, -2.35, 0.25)
	att1.Parent = root

	local trail = Instance.new("Trail")
	trail.Name = "VfxRastro"
	trail.Attachment0 = att0
	trail.Attachment1 = att1
	trail.Color = ColorSequence.new(cor)
	trail.Lifetime = 0.38
	trail.WidthScale = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(1, 0),
	})
	trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.25),
		NumberSequenceKeypoint.new(1, 1),
	})
	trail.FaceCamera = true
	trail.Parent = root

	local attVento = VFX.ponto(root, CFrame.new(0, -2.3, 0.4)
		* CFrame.Angles(math.rad(90), 0, 0))
	local vento = VFX.novoEmissor(attVento, cor, 0.5, 0.1, 0.45, 5, 35)
	vento.Rate = 42

	task.delay(duracao, function()
		vento.Rate = 0
		task.delay(0.6, function()
			if trail.Parent then trail:Destroy() end
			if att0.Parent then att0:Destroy() end
			if att1.Parent then att1:Destroy() end
			if attVento.Parent then attVento:Destroy() end
		end)
	end)
end

-- Os quadradinhos digitais do GLITCH em volta de UMA
-- vitima: cubinhos Neon verdes que piscam e trocam
-- de lugar ao redor do corpo por ~0,55s.
function VFX.cubosGlitch(rootVitima)
	for _ = 1, 9 do
		local cubo = Instance.new("Part")
		cubo.Name = "VfxCubinhoGlitch"
		local lado = math.random(18, 38) / 100
		cubo.Size = Vector3.new(lado, lado, lado)
		cubo.Color = Color3.fromRGB(70, 255, 120)
		cubo.Material = Enum.Material.Neon
		cubo.Anchored = true
		cubo.CanCollide = false
		cubo.CanTouch = false
		cubo.CanQuery = false
		cubo.Parent = Workspace
		task.spawn(function()
			local t0 = os.clock()
			while cubo.Parent and os.clock() - t0 < 0.55 do
				if not rootVitima.Parent then break end
				cubo.Transparency = if math.random(1, 3) == 1
					then 0.65 else 0
				cubo.CFrame = rootVitima.CFrame * CFrame.new(
					math.random(-16, 16) / 10,
					math.random(-14, 20) / 10,
					math.random(-16, 16) / 10)
				task.wait(0.07)
			end
			if cubo.Parent then cubo:Destroy() end
		end)
	end
end

-- GLITCH DO HACKER X1: aura de glitch NELE (Highlight
-- verde PISCANDO + luz verde tremendo, pela duracao
-- da tela de erro -- 3,5s, o GLITCH_DURATION do
-- servidor) + explosao de quadradinhos verdes em
-- volta de cada vitima dentro do raio que o
-- servidor mandou.
function VFX.glitch(hacker, raio)
	local root = VFX.rootDe(hacker)
	if not root then return end
	local character = hacker.Character
	if not character then return end

	local aura = Instance.new("Highlight")
	aura.Name = "VfxAuraGlitch"
	aura.FillColor = Color3.fromRGB(70, 255, 120)
	aura.FillTransparency = 0.5
	aura.OutlineColor = Color3.fromRGB(70, 255, 120)
	aura.OutlineTransparency = 0.1
	aura.DepthMode = Enum.HighlightDepthMode.Occluded
	aura.Parent = character

	local luz = Instance.new("PointLight")
	luz.Name = "VfxLuzGlitch"
	luz.Color = Color3.fromRGB(70, 255, 120)
	luz.Brightness = 1.4
	luz.Range = 10
	luz.Parent = root

	task.spawn(function()
		local t0 = os.clock()
		local forte = false
		while os.clock() - t0 < 3.5 do
			if not aura.Parent then break end
			forte = not forte
			aura.FillTransparency = if forte then 0.3 else 0.7
			if luz.Parent then
				luz.Brightness = if forte then 1.9 else 0.6
			end
			task.wait(0.09)
		end
		if aura.Parent then aura:Destroy() end
		if luz.Parent then luz:Destroy() end
	end)

	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= hacker
			and other:GetAttribute("Papel") == "FUGITIVO"
			and other:GetAttribute("Escondido") ~= true then
			local estado = other:GetAttribute("Estado")
			if estado == "NORMAL" or estado == "FERIDO" then
				local rootVitima = VFX.rootDe(other)
				if rootVitima
					and (rootVitima.Position - root.Position).Magnitude
						<= raio then
					VFX.cubosGlitch(rootVitima)
				end
			end
		end
	end
end

-- RASTEIRA: nuvem de POEIRA no chao (particulas cor
-- de osso que crescem e desvanecem) + faiscas do
-- arrasto soprando para tras.
function VFX.rasteira(alvo)
	local root = VFX.rootDe(alvo)
	if not root then return end

	local att = VFX.ponto(root, CFrame.new(0, -2.45, 0))
	local poeira = Instance.new("ParticleEmitter")
	poeira.Color = ColorSequence.new(Color3.fromRGB(215, 208, 195))
	poeira.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.9),
		NumberSequenceKeypoint.new(1, 2.4),
	})
	poeira.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.35),
		NumberSequenceKeypoint.new(1, 1),
	})
	poeira.Lifetime = NumberRange.new(0.5, 0.8)
	poeira.Speed = NumberRange.new(2, 4)
	poeira.SpreadAngle = Vector2.new(80, 80)
	poeira.Drag = 3
	poeira.Rate = 0
	poeira.Parent = att
	poeira:Emit(22)

	local attTras = VFX.ponto(root, CFrame.new(0, -2.2, 0.3)
		* CFrame.Angles(math.rad(90), 0, 0))
	local faiscas = VFX.novoEmissor(attTras,
		Color3.fromRGB(255, 230, 170), 0.22, 0, 0.35, 8, 30)
	faiscas:Emit(10)

	task.delay(1.2, function()
		if att.Parent then att:Destroy() end
		if attTras.Parent then attTras:Destroy() end
	end)
end

-- FUMACA DO NINJA: explosao de fumaca GRANDE, que
-- cresce e preenche a area (dois emissores: o sopro
-- forte que abre a nuvem e um segundo, mais lento,
-- para ela "ficar" um instante no ar). Cinza-roxa,
-- sem brilho -- fumaca de verdade, como a referencia.
function VFX.fumaca(alvo)
	local root = VFX.rootDe(alvo)
	if not root then return end
	local att = VFX.ponto(root, CFrame.new(0, -1.6, 0))

	local function sopro(tamIni, tamFim, vida, velocidade, quantidade)
		local emitter = Instance.new("ParticleEmitter")
		emitter.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0,
				Color3.fromRGB(120, 112, 145)),
			ColorSequenceKeypoint.new(1,
				Color3.fromRGB(70, 64, 88)),
		})
		emitter.Size = NumberSequence.new({
			NumberSequenceKeypoint.new(0, tamIni),
			NumberSequenceKeypoint.new(1, tamFim),
		})
		emitter.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.22),
			NumberSequenceKeypoint.new(0.7, 0.55),
			NumberSequenceKeypoint.new(1, 1),
		})
		emitter.Lifetime = NumberRange.new(vida * 0.85, vida * 1.15)
		emitter.Speed = NumberRange.new(velocidade * 0.8,
			velocidade * 1.2)
		emitter.SpreadAngle = Vector2.new(180, 180)
		emitter.Drag = 2
		emitter.Rate = 0
		emitter.Parent = att
		emitter:Emit(quantidade)
	end
	sopro(2.6, 7, 1.25, 3, 46)
	sopro(1.8, 5, 1.6, 1.2, 18)

	task.delay(2.4, function()
		if att.Parent then att:Destroy() end
	end)
end

-- ESCUDO TATICO DO MILITAR: 6 bolinhas de luz azul
-- ORBITANDO o personagem enquanto o escudo estiver
-- armado (o atributo EscudoTatico manda; a bolha do
-- servidor continua como estava). Graca de 1,5s
-- esperando o atributo replicar e teto de 90s: a
-- orbita NUNCA vaza para sempre.
function VFX.orbitaEscudo(alvo)
	local character = alvo.Character
	if not character then return end
	if character:FindFirstChild("VfxOrbitaEscudo") then return end

	local pasta = Instance.new("Folder")
	pasta.Name = "VfxOrbitaEscudo"
	pasta.Parent = character

	local orbes = {}
	for i = 1, 6 do
		local orbe = Instance.new("Part")
		orbe.Name = "VfxOrbeEscudo"
		orbe.Shape = Enum.PartType.Ball
		orbe.Size = Vector3.new(0.42, 0.42, 0.42)
		orbe.Color = Color3.fromRGB(140, 210, 255)
		orbe.Material = Enum.Material.Neon
		orbe.Anchored = true
		orbe.CanCollide = false
		orbe.CanTouch = false
		orbe.CanQuery = false
		orbe.Parent = pasta
		orbes[i] = orbe
	end

	task.spawn(function()
		local inicio = os.clock()
		local angulo = 0
		while pasta.Parent do
			local decorrido = os.clock() - inicio
			local armado = alvo:GetAttribute("EscudoTatico") == true
			if (not armado and decorrido > 1.5) or decorrido > 90 then
				break
			end
			local root = VFX.rootDe(alvo)
			if not root then break end
			angulo += 5
			for i, orbe in ipairs(orbes) do
				local fase = angulo + (i - 1) * 60
				orbe.CFrame = root.CFrame
					* CFrame.Angles(0, math.rad(fase), 0)
					* CFrame.new(2.3,
						math.sin(os.clock() * 3 + i) * 0.35, 0)
			end
			task.wait(0.03)
		end
		if pasta.Parent then pasta:Destroy() end
	end)
end

-- RESGATE CONCLUIDO: faiscas DOURADAS subindo em
-- quem levantou (o momento "ele voltou!" da partida)
-- + flash dourado curto.
function VFX.resgate(alvo)
	local root = VFX.rootDe(alvo)
	if not root then return end
	local att = VFX.ponto(root, CFrame.new(0, -2.2, 0))
	local faiscas = VFX.novoEmissor(att,
		Color3.fromRGB(255, 215, 110), 0.38, 0, 0.9, 5.5, 30)
	faiscas.Acceleration = Vector3.new(0, 7, 0)
	faiscas:Emit(26)
	task.delay(1.6, function()
		if att.Parent then att:Destroy() end
	end)
	VFX.flash(root, Color3.fromRGB(255, 215, 110), 1.5, 8, 0.35)
end

-- GERADOR LIGADO: estouro de faiscas ELETRICAS
-- amarelas na posicao do gerador (o servidor manda a
-- posicao; cada cliente desenha o seu estouro la).
function VFX.gerador(posicao)
	if typeof(posicao) ~= "Vector3" then return end
	local base = VFX.baseMundo(posicao + Vector3.new(0, 1.2, 0))
	local att = VFX.ponto(base)
	local faiscas = VFX.novoEmissor(att,
		Color3.fromRGB(255, 230, 120), 0.3, 0, 0.35, 10, 180)
	faiscas:Emit(32)
	VFX.flash(base, Color3.fromRGB(255, 225, 90), 2.4, 12, 0.35)
	task.delay(1.6, function()
		if base.Parent then base:Destroy() end
	end)
end

-- A cor de cada especial "generico" (os que nao tem
-- desenho proprio aqui): o estouro de particulas sai
-- NA COR do personagem.
VFX.CORES_ESPECIAL = {
	InclusaoTEA = Color3.fromRGB(130, 200, 255),
	Pirata = Color3.fromRGB(255, 200, 80),
	Astronauta = Color3.fromRGB(200, 230, 255),
	Anjo = Color3.fromRGB(255, 215, 110),
	SkatistaNeon = Color3.fromRGB(255, 120, 220),
	GuardiaoBranco = Color3.fromRGB(245, 245, 255),
}

-- ESPECIAL DO SOBREVIVENTE: cada skin com o seu
-- desenho -- Disparada = rastro, Fumaca = nuvem
-- grande, Escudo = orbita; os demais ganham o
-- estouro de particulas na cor do personagem.
function VFX.especial(alvo, skinId)
	if skinId == "Atleta" then
		VFX.rastro(alvo, 2, Color3.fromRGB(255, 216, 60))
		return
	elseif skinId == "NinjaNeon" then
		VFX.fumaca(alvo)
		return
	elseif skinId == "Militar" then
		VFX.orbitaEscudo(alvo)
		return
	end
	local cor = VFX.CORES_ESPECIAL[skinId]
	if not cor then return end
	local root = VFX.rootDe(alvo)
	if not root then return end
	local att = VFX.ponto(root)
	local faiscas = VFX.novoEmissor(att, cor, 0.4, 0, 0.6, 5.5, 120)
	faiscas:Emit(22)
	task.delay(1.2, function()
		if att.Parent then att:Destroy() end
	end)
	VFX.flash(root, cor, 1.2, 7, 0.3)
end

-- O despachante dos VFX: tipo -> desenho. alvo e um
-- jogador (Player) ou uma posicao (Vector3, no
-- gerador); dado e o numero/texto extra que o
-- servidor mandou (duracao, raio ou a skin).
function VFX.aplicar(tipo, alvo, dado)
	if tipo == "Golpe" then
		if typeof(alvo) == "Instance" then VFX.golpe(alvo) end
	elseif tipo == "Impacto" then
		if typeof(alvo) == "Instance" then VFX.impacto(alvo) end
	elseif tipo == "Visao" then
		if typeof(alvo) == "Instance" then
			VFX.visao(alvo, tonumber(dado) or 5)
		end
	elseif tipo == "Correr" then
		if typeof(alvo) == "Instance" then
			local cor = if alvo:GetAttribute("SkinMonstro") == "HackerX1"
				then Color3.fromRGB(90, 255, 140)
				else Color3.fromRGB(255, 216, 60)
			VFX.rastro(alvo, tonumber(dado) or 4, cor)
		end
	elseif tipo == "Glitch" then
		if typeof(alvo) == "Instance" then
			VFX.glitch(alvo, tonumber(dado) or 18)
		end
	elseif tipo == "Rasteira" then
		if typeof(alvo) == "Instance" then VFX.rasteira(alvo) end
	elseif tipo == "Especial" then
		if typeof(alvo) == "Instance" then
			VFX.especial(alvo, dado)
		end
	elseif tipo == "Resgate" then
		if typeof(alvo) == "Instance" then VFX.resgate(alvo) end
	elseif tipo == "Gerador" then
		VFX.gerador(alvo)
	end
end

powerEvent.OnClientEvent:Connect(function(action, duration, extra, extra2)
	if action == "Vfx" then
		-- 1.4.0: duration = o TIPO do efeito, extra = o
		-- jogador/posicao, extra2 = duracao/raio/skin.
		-- TODOS os clientes desenham (o servidor ja
		-- disparou com FireAllClients).
		VFX.aplicar(duration, extra, extra2)
		return
	end
	if action == "BolaDeNeveFx" then
		-- duration = origem, extra = destino (o
		-- servidor reutiliza os dois campos do evento).
		lancarBolaFx(duration, extra)
		return
	end
	if action == "AtaqueAceito" then
		-- O servidor aceitou o golpe: pinta a recarga de
		-- 1,2s no botao ATACAR (golpe no vazio tambem conta).
		showCooldown(attackButton, ATTACK_COOLDOWN)
		return
	end
	if action == "PoderAceito" then
		if duration == "Correr" then
			showCooldown(runButton)
		elseif duration == "Rasteira" then
			-- 1.3.0: na partida a rasteira mora no botao
			-- ATACAR; na area de teste, no botao RASTEIRA.
			if player:GetAttribute("EmTeste") == true then
				showCooldown(tackleButton)
			else
				showCooldown(attackButton)
			end
		elseif duration == "Poder" then
			-- 1.3.0: o servidor aceitou o PODER do
			-- assassino: pinta a recarga unica de 15s no
			-- botao PODER.
			showCooldown(powerButton, 15)
		end
		return
	end
	if action == "EspecialAceito" then
		-- O servidor aceitou o especial e mandou a recarga
		-- da skin (1.3.0: 15s para todos): pinta no botao
		-- PODER do sobrevivente (o antigo ESPECIAL).
		showCooldown(specialButton, duration)
		return
	end
	if action == "GlitchAceito" then
		-- 1.0: o servidor aceitou o ATAQUE GLITCH e mandou
		-- a recarga (1.3.0: 15s): pinta no botao GLITCH.
		showCooldown(glitchButton, duration)
		return
	end
	if action == "GlitchTela" then
		-- 1.0: uma VITIMA do glitch: a tela de erro falsa
		-- toma a visao dela pela duracao que o servidor
		-- mandou. 1.0.4 (item 13b): guarda extra no
		-- cliente -- se quem recebeu e o MONSTRO (o
		-- hacker), ignora: a tela de erro NUNCA aparece
		-- para ele, nem por engano do servidor.
		if effectiveRole() == "MONSTRO" then return end
		mostrarGlitch(duration)
		return
	end
	if action == "GeradorMinigame" then
		-- 1.0: comecou um conserto: abre o quebra-cabeca
		-- de fios (duration = indice do gerador, extra =
		-- posicao dele no mundo).
		abrirMinigame(duration, extra)
		return
	end
	if action == "GeradorMinigameFecha" then
		-- 1.0: o servidor encerrou o conserto (interrompido
		-- ou alguem terminou): fecha o painel sem avisar
		-- de volta.
		fecharMinigame(false)
		return
	end
	if type(duration) ~= "number" then return end

	if action == "VisaoInocentes" then
		showCooldown(visionButton)
		-- Poder do assassino: todos os inocentes vivos aparecem
		-- atraves das paredes, so na tela dele. Quem esta com
		-- FOCO CALMO (TEA) ou FUMACA (Ninja) NAO aparece.
		-- COR (0.9.5): VERDE BEM CLARO, nao vermelho -- o filho
		-- pediu porque ja tem vermelho demais no jogo (monstro,
		-- HUD). Verde claro tambem separa a visao do
		-- assassino da MARCA VERDE do caido? Nao: a marca do
		-- caido e verde mais escuro e fica acesa o tempo todo
		-- para os INOCENTES; esta aqui e verde-limao brilhante
		-- e so aparece para o assassino durante o poder.
		for _, other in ipairs(Players:GetPlayers()) do
			local state = other:GetAttribute("Estado")
			if other ~= player
				and other:GetAttribute("Papel") == "FUGITIVO"
				and other:GetAttribute("Escondido") ~= true
				and other:GetAttribute("FocoCalmo") ~= true
				and other:GetAttribute("FumacaAtiva") ~= true
				and state ~= "ELIMINADO" then
				showThroughWalls(other, duration,
					Color3.fromRGB(140, 255, 120), "VisaoLocalInocente")
			end
		end
	elseif action == "RevelarAssassino" then
		-- Premio do gerador: quem consertou ve o assassino
		-- atraves das paredes, so na tela dele.
		for _, other in ipairs(Players:GetPlayers()) do
			if other:GetAttribute("Papel") == "MONSTRO" then
				showThroughWalls(other, duration,
					Color3.fromRGB(168, 92, 214), "VisaoLocalAssassino")
			end
		end
	elseif action == "RevelarGeradores" then
		-- MAPA DO TESOURO (especial do Pirata, 0.9.2): os
		-- geradores brilham em dourado, so na tela dele.
		for _, object in ipairs(Workspace:GetDescendants()) do
			if object:IsA("Model") and object.Name:sub(1, 7) == "Gerador" then
				local old = object:FindFirstChild("VisaoLocalGerador")
				if old then old:Destroy() end
				local highlight = Instance.new("Highlight")
				highlight.Name = "VisaoLocalGerador"
				highlight.FillColor = Color3.fromRGB(255, 205, 64)
				highlight.FillTransparency = 0.5
				highlight.OutlineColor = Color3.fromRGB(255, 205, 64)
				highlight.OutlineTransparency = 0.1
				highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				highlight.Parent = object
				task.delay(duration, function()
					if highlight.Parent then highlight:Destroy() end
				end)
			end
		end
	end
end)

-- ==========================================
-- FUMACA DO NINJA (0.9.2): so o cliente do ASSASSINO
-- esconde quem esta com a fumaca ativa (o corpo some
-- da tela dele por 3s). LocalTransparency e so local:
-- para todo o resto, o ninja aparece normal.
-- (0.9.9: nome e barra de vida ficam desligados para
-- TODO MUNDO o jogo inteiro, direto no servidor --
-- a fumaca nao precisa mais mexer no Humanoid.)
-- ==========================================
local fumacaApplied = {}
task.spawn(function()
	while true do
		task.wait(0.25)
		local iAmMonster = myRole() == "MONSTRO"
		for _, other in ipairs(Players:GetPlayers()) do
			if other ~= player and other.Character then
				local hide = iAmMonster
					and other:GetAttribute("FumacaAtiva") == true
				if fumacaApplied[other] ~= hide then
					fumacaApplied[other] = hide
					for _, part in ipairs(other.Character:GetDescendants()) do
						if part:IsA("BasePart") then
							part.LocalTransparencyModifier = if hide then 1 else 0
						elseif part:IsA("BillboardGui") then
							part.Enabled = not hide
						end
					end
					-- Nome/barra: desde a 0.9.9 ficam SEMPRE
					-- desligados pelo servidor (ninguem ve
					-- nome nem barra de ninguem), entao a
					-- fumaca nao mexe mais no Humanoid.
				end
			end
		end
	end
end)

-- ==========================================
-- MARCA VERDE DO CAIDO (0.9, REFORCADA na 0.9.5)
-- Quem caiu precisa ser ACHADO de longe pelos amigos:
-- na tela de cada INOCENTE, o companheiro CAIDO ganha
-- um Highlight VERDE AlwaysOnTop (atravessa parede),
-- aceso enquanto ele estiver caido. E local (criado
-- neste cliente): o ASSASSINO nunca ve essa marca.
-- Reforco da 0.9.5: antes so existia o destaque
-- amarelo fraco do servidor (Occluded, some atras da
-- parede e e igual para todo mundo). Agora a marca e
-- verde vivo (preenchimento 0.45, contorno cheio),
-- legivel do outro lado da arena, e some sozinha
-- quando o caido levanta, e eliminado ou a rodada acaba
-- (o atributo Estado muda e o loop limpa em 0,25s).
-- Um Highlight por caido: leve no celular.
-- ==========================================
local downedMarks = {}
local function clearDownedMark(other)
	local mark = downedMarks[other]
	if mark then
		mark:Destroy()
		downedMarks[other] = nil
	end
end

task.spawn(function()
	while true do
		task.wait(0.25)
		-- So inocente ve a marca (para ir resgatar).
		local iAmInnocent = myRole() == "FUGITIVO"
		for _, other in ipairs(Players:GetPlayers()) do
			if other ~= player then
				local shouldShow = iAmInnocent
					and other:GetAttribute("Papel") == "FUGITIVO"
					and other:GetAttribute("Estado") == "CAIDO"
					and other.Character ~= nil
				local mark = downedMarks[other]
				if shouldShow then
					if not mark or mark.Parent ~= other.Character then
						clearDownedMark(other)
						local highlight = Instance.new("Highlight")
						highlight.Name = "MarcaVerdeCaido"
						highlight.FillColor = Color3.fromRGB(64, 255, 120)
						highlight.FillTransparency = 0.45
						highlight.OutlineColor = Color3.fromRGB(64, 255, 120)
						highlight.OutlineTransparency = 0
						highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						highlight.Parent = other.Character
						downedMarks[other] = highlight
					end
				elseif mark then
					clearDownedMark(other)
				end
			end
		end
	end
end)

Players.PlayerRemoving:Connect(function(other)
	clearDownedMark(other)
end)

-- ==========================================
-- ESCONDER BOTOES DE QUEM NAO PODE USAR
-- Resgate: so inocente NORMAL. Gerador: inocente NORMAL ou
-- FERIDO. O servidor confere tudo de novo, mas e melhor nem
-- mostrar o botao para quem nao pode.
-- ==========================================
task.spawn(function()
	while true do
		local role = myRole()
		local state = player:GetAttribute("Estado")
		local canRescue = role == "FUGITIVO" and state == "NORMAL"
		local canRepair = role == "FUGITIVO"
			and (state == "NORMAL" or state == "FERIDO")
		for _, object in ipairs(Workspace:GetDescendants()) do
			if object:IsA("ProximityPrompt") then
				if object.Name == "ResgatePrompt" then
					object.Enabled = canRescue
				elseif object.Name == "ArmarioPrompt" then
					-- Armario (0.9.1): inocente NORMAL ou
					-- FERIDO ve o prompt — inclusive quem ja
					-- esta escondido, para poder SAIR.
					-- Assassino nao ve prompt de armario.
					object.Enabled = canRepair
				elseif object.Name == "ArmarioAbrirPrompt" then
					-- Abrir armario (0.9.9): prompt PROPRIO
					-- do assassino, para abrir e revelar quem
					-- estiver escondido. So ele ve; inocente
					-- nunca ve. O servidor confere de novo.
					object.Enabled = role == "MONSTRO"
				elseif object.Name == "GeradorPrompt" then
					-- Nao religa gerador ja consertado: o servidor
					-- marca o modelo e o prompt volta so na rodada
					-- seguinte, quando a luz apaga de novo.
					local model = object:FindFirstAncestorOfClass("Model")
					local lamp = model and model:FindFirstChild("LuzGerador")
					local done = lamp
						and lamp.Color == Color3.fromRGB(120, 214, 150)
					object.Enabled = canRepair and not done
				end
			end
		end
		task.wait(0.5)
	end
end)
