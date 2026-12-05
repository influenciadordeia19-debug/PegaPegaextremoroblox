-- ==========================================
-- PEGA-PEGA EXTREMO
-- EXTREMO GAME BR SP
-- VERSAO 0.6
-- ServerScriptService
-- ==========================================
-- O que mudou na 0.3:
-- * Um jogador sorteado vira o MONSTRO. Os outros sao FUGITIVOS.
-- * Quando o monstro pega a primeira vez, a vitima CAI (nao vira pegador).
-- * Um companheiro pode RESGATAR segurando o botao por 3 segundos.
-- * Quem foi resgatado fica FERIDO: metade da vida, anda devagar,
--   nao pode salvar ninguem e, se for pego de novo, e ELIMINADO.
-- * Poderes: rasteira do monstro, correr rapido e pulo duplo das vitimas.
-- Os botoes dos poderes ficam no script do cliente: Poderes.client.luau
-- O que mudou na 0.4:
-- * MISSOES de partida e diarias que pagam moedas (lista em
--   src/shared/Missoes.luau) com painel na tela do jogador.
-- * MOEDAS SALVAS: o total fica guardado na DataStore do Roblox,
--   entao nao some quando o jogador sai e volta.
-- * Ambiente de terror divertido: noite, neblina, letreiros novos,
--   lapides, aboboras e tochas no lobby e na arena.
-- * Skins ORIGINAIS do monstro: "Mascarado do Lago" (gratis) e
--   "Verde Natalino" (premium, bloqueado ate a loja existir).
--   Nada de copiar personagem de filme: nome e visual sao nossos.
-- O que mudou na 0.5 (feedback do teste de Junior e do filho):
-- * Interface limpa: HUD pequena durante a partida, titulo grande
--   so no lobby/contagem, menos texto tapando o jogo.
-- * UM poder por papel: monstro = rasteira; inocente = Pulo Alto.
--   Saem o correr rapido e o pulo duplo.
-- * Vermelho do monstro bem fraquinho (vista sensivel agradece)
--   e mascara do Mascarado do Lago visivel de verdade.
-- * Monstro segurando uma MOTOSSERRA gasta e enferrujada,
--   feita de pecas, clima de terror sem sangue/gore.
-- Revisao do filho ainda na 0.5:
-- * Assassino com DOIS poderes: ver inocentes atraves das
--   paredes por 5s (so na tela dele) e correr mais rapido
--   por 4s com rastro azul de velocidade. A rasteira saiu.
-- * Inocente continua com UM poder: Pulo Alto.
-- * Recarga de 15 segundos em todos os poderes.
-- * GERADORES na arena: inocente conserta segurando o botao
--   e ganha moedas, velocidade temporaria e ve o assassino
--   atraves das paredes por 5s (so na tela de quem consertou).
--   Gerador e objetivo BONUS: nao muda quem vence a rodada.
-- Novas mecanicas ainda na 0.5 (Junior e o filho):
-- * Inocente tambem tem RASTEIRA defensiva: se acertar o
--   assassino, causa 50 de dano e ele fica tonto por 2,5s.
-- * Vida: assassino 900, inocente 100. Se a vida do
--   assassino zerar, os inocentes vencem a rodada.
-- * ESTAMINA para os dois: segurar Shift corre mais rapido
--   gastando energia; acabou, anda normal e recarrega.
-- O que mudou na 0.6 (lancamento Natal de terror):
-- * Lobby refeito: praca/vila natalina sombria com arvore
--   gigante torta, neve caindo, presentes estranhos, treno
--   quebrado, boneco de neve assustador, guirlandas, postes,
--   cerca com portao e areas LOJA / MISSOES / MONSTROS /
--   MIRROR BACKPACK sinalizadas, mais placa de ranking com
--   as moedas de verdade de quem esta no servidor.
-- * Arena no mesmo clima: neve, presentes gigantes como
--   obstaculos, pinheiros sombrios, luzes falhando nas
--   paredes. Rotas, spawns e geradores nao mudaram.
-- * Mecanicas da 0.5 intactas: poderes, recarga 15s, vida
--   900/100, rasteira 50 de dano, stun 2,5s, estamina.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local DataStoreService = game:GetService("DataStoreService")

-- ==========================================
-- CONFIGURACOES DO JOGO (mexa aqui para equilibrar)
-- ==========================================
local INTERMISSION = 15 -- segundos de espera no lobby
local ROUND_TIME = 180 -- segundos de partida
local MIN_PLAYERS = 2 -- minimo para comecar (a partida ideal e com 8)

local DOWN_TIME = 10 -- segundos que a vitima caida aguenta esperando resgate
local RESCUE_TIME = 3 -- segundos segurando para resgatar
local RESCUE_DISTANCE = 12 -- distancia maxima para resgatar

local SPEED_NORMAL = 16 -- velocidade normal do Roblox
local SPEED_MONSTER = 17.5 -- monstro um pouquinho mais rapido
local SPEED_INJURED = 12 -- ferido anda devagar (mancando)

-- Poderes: recarga de 15s para todo mundo (pedido do filho).
local POWER_COOLDOWN = 15
local VISION_TIME = 5 -- segundos vendo atraves das paredes
local MONSTER_BOOST_TIME = 4 -- segundos correndo mais rapido
local MONSTER_BOOST_SPEED = 26 -- velocidade durante o poder
local HIGH_JUMP_SPEED = 80 -- impulso para cima (pulo normal e ~50)
local TACKLE_SPEED = 55 -- velocidade do deslize da rasteira da vitima
local TACKLE_SPEED_INJURED = 42 -- ferido desliza um pouco menos
local TACKLE_TIME = 0.35 -- segundos deslizando
local TACKLE_HIT_DISTANCE = 5.5 -- distancia para acertar o assassino
local TACKLE_DAMAGE = 50 -- dano de cada rasteira que acerta
local STUN_TIME = 2.5 -- segundos que o assassino fica tonto

-- Vida de verdade da rodada. O servidor guarda os pontos e
-- espelha na barra da tela; assim a vida do Roblox nao mata
-- ninguem fora das regras (caido, resgate, eliminacao).
local HEALTH_MONSTER = 900
local HEALTH_VICTIM = 100

-- Estamina: segurar Shift corre gastando energia.
local STAMINA_MAX = 100
local STAMINA_MAX_INJURED = 60 -- ferido cansa mais rapido
local STAMINA_DRAIN = 25 -- por segundo correndo (uns 4s de corrida)
local STAMINA_REGEN = 20 -- por segundo recuperando
local STAMINA_REGEN_DELAY = 0.8 -- pausa antes de comecar a voltar
local SPEED_SPRINT_VICTIM = 22
local SPEED_SPRINT_MONSTER = 23
local SPEED_SPRINT_INJURED = 15

-- Geradores: objetivo bonus do inocente (nao muda a vitoria).
local GENERATOR_REPAIR_TIME = 6 -- segundos segurando para consertar
local GENERATOR_DISTANCE = 12 -- distancia maxima para valer
local GENERATOR_COINS = 50 -- moedas para quem conserta
local GENERATOR_BOOST_TIME = 4 -- segundos de velocidade de premio
local GENERATOR_BOOST_SPEED = 22

local COINS_SURVIVOR = 100 -- fugitivo vivo no fim do tempo
local COINS_MONSTER_WIN = 150 -- monstro que elimina todo mundo
local COINS_RESCUE = 25 -- bonus para quem resgata um companheiro

local GREEN = Color3.fromRGB(38, 74, 48)
local BLUE = Color3.fromRGB(38, 54, 78)
local YELLOW = Color3.fromRGB(146, 112, 44)
local RED = Color3.fromRGB(128, 34, 40)
local PURPLE = Color3.fromRGB(72, 48, 96)
local DARK = Color3.fromRGB(35, 35, 45) -- cor escura do corpo do monstro
local ORANGE = Color3.fromRGB(255, 140, 40) -- destaque do ferido

-- ==========================================
-- EVENTO DOS PODERES
-- O cliente (botoes/teclas) avisa o servidor, e o SERVIDOR decide
-- se o poder pode ser usado. Assim ninguem trapaceia pelo cliente.
-- ==========================================
local powerEvent = ReplicatedStorage:FindFirstChild("PoderesEvento")
if not powerEvent then
	powerEvent = Instance.new("RemoteEvent")
	powerEvent.Name = "PoderesEvento"
	powerEvent.Parent = ReplicatedStorage
end

-- Evento das missoes: servidor manda a lista e os avisos de "+moedas".
local missionsEvent = ReplicatedStorage:FindFirstChild("MissoesEvento")
if not missionsEvent then
	missionsEvent = Instance.new("RemoteEvent")
	missionsEvent.Name = "MissoesEvento"
	missionsEvent.Parent = ReplicatedStorage
end

local MISSION_DEFS = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("Missoes"))

-- ==========================================
-- CLIMA NATAL DE TERROR (noite fria + neblina)
-- ==========================================
Lighting.ClockTime = 0.2 -- meia-noite
Lighting.Brightness = 1.4
Lighting.Ambient = Color3.fromRGB(42, 48, 78)
Lighting.OutdoorAmbient = Color3.fromRGB(55, 55, 95)
Lighting.FogColor = Color3.fromRGB(30, 36, 58)
Lighting.FogStart = 60
Lighting.FogEnd = 220

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
if not atmosphere then
	atmosphere = Instance.new("Atmosphere")
	atmosphere.Parent = Lighting
end
atmosphere.Density = 0.35
atmosphere.Color = Color3.fromRGB(90, 90, 140)
atmosphere.Decay = Color3.fromRGB(30, 30, 60)

-- ==========================================
-- MAPA (lobby e arena refeitos na 0.6: Natal de terror)
-- ==========================================

-- LIMPAR MAPA ANTIGO
local oldMap = Workspace:FindFirstChild("PegaPegaExtremo")
if oldMap then oldMap:Destroy() end

local oldBase = Workspace:FindFirstChild("Baseplate")
if oldBase then oldBase:Destroy() end

local oldSpawn = Workspace:FindFirstChild("SpawnLocation")
if oldSpawn then oldSpawn:Destroy() end

local map = Instance.new("Folder")
map.Name = "PegaPegaExtremo"
map.Parent = Workspace

-- CRIAR PECAS
local function part(name, size, pos, color, material, shape)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Position = pos
	p.Anchored = true
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if shape then p.Shape = shape end
	p.Parent = map
	return p
end

-- PLACA / LETREIRO: tabua escura de terror, letra forte cor
-- de osso e uma linha vermelha contida em cima. Legivel de
-- longe, sem cor berrante e sem cara generica.
local function sign(message, pos, color, size, yaw)
	local p = part("Placa", size or Vector3.new(28, 10, 2), pos, color,
		Enum.Material.WoodPlanks)
	if yaw then
		p.CFrame = CFrame.new(pos) * CFrame.Angles(0, math.rad(yaw), 0)
	end

	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.CanvasSize = Vector2.new(800, 300)
	gui.Parent = p

	local line = Instance.new("Frame")
	line.Size = UDim2.new(0.92, 0, 0, 7)
	line.Position = UDim2.new(0.04, 0, 0.08, 0)
	line.BackgroundColor3 = Color3.fromRGB(150, 44, 52)
	line.BorderSizePixel = 0
	line.Parent = gui

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.94, 0, 0.78, 0)
	label.Position = UDim2.new(0.03, 0, 0.16, 0)
	label.BackgroundTransparency = 1
	label.Text = message
	label.TextColor3 = Color3.fromRGB(238, 232, 222)
	label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	label.TextStrokeTransparency = 0.25
	label.Font = Enum.Font.Creepster
	label.TextScaled = true
	label.Parent = gui
	return label
end

-- ==========================================
-- MAPA 0.6: NATAL DE TERROR
-- Lobby = praca/vila natalina sombria. Arena = o mesmo clima,
-- com neve, presentes e luzes falhando, sem mudar as rotas
-- de fuga, os spawns nem os geradores da 0.5.
-- Tudo feito de pecas por codigo, sem baixar nada de fora.
-- Performance: poucas luzes de verdade (PointLight); o resto
-- e Neon fraquinho. Neve caindo com 2 emissores de particula.
-- ==========================================

local WOOD_DARK = Color3.fromRGB(52, 38, 30)
local WOOD_OLD = Color3.fromRGB(74, 56, 42)
local STONE_DARK = Color3.fromRGB(46, 48, 58)
local SNOW = Color3.fromRGB(214, 224, 238)
local SNOW_SHADOW = Color3.fromRGB(168, 182, 205)
local PINE = Color3.fromRGB(24, 52, 36)
local PINE_DARK = Color3.fromRGB(16, 38, 27)
local BLOOD_RED = Color3.fromRGB(122, 32, 40)
local BONE = Color3.fromRGB(238, 232, 222)
local GOLD_DULL = Color3.fromRGB(168, 132, 62)

-- Luzinhas de Natal que piscam com falha. A lista guarda a
-- pecinha e a cor acesa; um loop troca entre acesa e apagada.
local flickerLights = {}

local function bulb(pos, color, flickers)
	local b = part("Luzinha", Vector3.new(0.85, 0.85, 0.85), pos, color,
		Enum.Material.Neon, Enum.PartType.Ball)
	b.CanCollide = false
	b.CanTouch = false
	if flickers then
		table.insert(flickerLights, { Part = b, Color = color })
	end
	return b
end

local BULB_COLORS = {
	Color3.fromRGB(255, 92, 84),
	Color3.fromRGB(255, 196, 96),
	Color3.fromRGB(110, 220, 170),
	Color3.fromRGB(120, 180, 255),
}

-- Fileira de luzinhas entre dois pontos, com barriga no meio
-- (fio caido, clima de vila abandonada).
local function stringLights(from, to, count, sag)
	for i = 0, count do
		local t = i / count
		local pos = from:Lerp(to, t)
		pos = pos - Vector3.new(0, math.sin(t * math.pi) * (sag or 1.6), 0)
		bulb(pos, BULB_COLORS[(i % #BULB_COLORS) + 1], i % 3 == 0)
	end
end

-- Caixa de presente estranha: caixa escura + fita cruzada.
local function giftBox(x, z, size, color, yaw)
	local y = size / 2
	local box = part("Presente", Vector3.new(size, size, size),
		Vector3.new(x, y, z), color, Enum.Material.WoodPlanks)
	box.CFrame = CFrame.new(x, y, z) * CFrame.Angles(0, math.rad(yaw or 0), 0)
	local ribbon = part("FitaPresente", Vector3.new(size + 0.15, size + 0.15, size * 0.24),
		Vector3.new(x, y, z), GOLD_DULL, Enum.Material.SmoothPlastic)
	ribbon.CFrame = box.CFrame
	ribbon.CanCollide = false
	local ribbon2 = part("FitaPresente", Vector3.new(size * 0.24, size + 0.15, size + 0.15),
		Vector3.new(x, y, z), GOLD_DULL, Enum.Material.SmoothPlastic)
	ribbon2.CFrame = box.CFrame
	ribbon2.CanCollide = false
	-- Neve acumulada em cima da caixa.
	local cap = part("NevePresente", Vector3.new(size * 0.9, 0.5, size * 0.9),
		Vector3.new(x, size + 0.2, z), SNOW, Enum.Material.Snow)
	cap.CFrame = CFrame.new(x, size + 0.2, z) * CFrame.Angles(0, math.rad(yaw or 0), 0)
	cap.CanCollide = false
	return box
end

-- Pinheiro de Natal sombrio: tronco + camadas escuras com neve.
local function pineTree(x, z, scale, ornaments)
	scale = scale or 1
	part("TroncoPinheiro", Vector3.new(2.2 * scale, 7 * scale, 2.2 * scale),
		Vector3.new(x, 3.5 * scale, z), WOOD_DARK, Enum.Material.Wood)
	local layers = {
		{ 15, 6 }, { 12, 10 }, { 9, 14 }, { 6, 18 },
	}
	for i, layer in ipairs(layers) do
		local w = layer[1] * scale
		local y = layer[2] * scale
		part("CopaPinheiro", Vector3.new(w, 5.5 * scale, w),
			Vector3.new(x, y, z), i % 2 == 0 and PINE or PINE_DARK,
			Enum.Material.Grass, Enum.PartType.Ball)
		local cap = part("NevePinheiro", Vector3.new(w * 0.72, 1.1 * scale, w * 0.72),
			Vector3.new(x, y + 2.4 * scale, z), SNOW,
			Enum.Material.Snow, Enum.PartType.Ball)
		cap.CanCollide = false
	end
	if ornaments then
		for i = 1, 10 do
			local angle = (i / 10) * math.pi * 2
			local radius = (6.5 - (i % 3) * 1.6) * scale
			local y = (6 + (i % 4) * 3.4) * scale
			bulb(Vector3.new(x + math.cos(angle) * radius, y,
				z + math.sin(angle) * radius),
				BULB_COLORS[(i % #BULB_COLORS) + 1], i % 4 == 0)
		end
	end
end

-- Arvore seca com enfeites escuros pendurados.
local function deadTree(x, z)
	local trunk = part("ArvoreSeca", Vector3.new(2.4, 15, 2.4),
		Vector3.new(x, 7.5, z), Color3.fromRGB(48, 36, 32), Enum.Material.Wood)
	trunk.CFrame = CFrame.new(x, 7.5, z) * CFrame.Angles(0, 0, math.rad(4))
	for i, side in ipairs({ -1, 1 }) do
		local branch = part("GalhoSeco", Vector3.new(10, 1.3, 1.3),
			Vector3.new(x + side * 3.6, 12 + i * 1.6, z),
			Color3.fromRGB(48, 36, 32), Enum.Material.Wood)
		branch.CFrame = CFrame.new(x + side * 3.6, 12 + i * 1.6, z)
			* CFrame.Angles(0, math.rad(side * 18), math.rad(side * 30))
		-- Bolinha escura pendurada na ponta do galho.
		bulb(Vector3.new(x + side * 7.6, 13.4 + i * 1.6, z + side * 1.4),
			i == 1 and BLOOD_RED or GOLD_DULL, false)
	end
	local snowCap = part("NeveGalho", Vector3.new(4, 0.7, 4),
		Vector3.new(x, 15.2, z), SNOW, Enum.Material.Snow, Enum.PartType.Ball)
	snowCap.CanCollide = false
end

-- Poste de luz de vila: luz fraca e amarelada. So alguns tem
-- PointLight de verdade, para nao pesar no celular.
local function lampPost(x, z, realLight)
	part("Poste", Vector3.new(0.9, 10, 0.9), Vector3.new(x, 5, z),
		Color3.fromRGB(30, 30, 38), Enum.Material.Metal)
	part("BracoPoste", Vector3.new(0.6, 0.6, 3), Vector3.new(x, 10, z),
		Color3.fromRGB(30, 30, 38), Enum.Material.Metal)
	local lamp = part("Lampada", Vector3.new(1.7, 2.1, 1.7),
		Vector3.new(x, 9, z), Color3.fromRGB(255, 205, 140),
		Enum.Material.Neon)
	lamp.CanCollide = false
	local cap = part("NevePoste", Vector3.new(2.2, 0.6, 2.2),
		Vector3.new(x, 10.3, z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
	if realLight then
		local light = Instance.new("PointLight")
		light.Color = Color3.fromRGB(255, 190, 120)
		light.Brightness = 1.1
		light.Range = 30
		light.Parent = lamp
	end
end

-- Guirlanda escura: anel de folhinhas com frutinhas vermelhas.
local function wreath(center, yaw)
	local cf = CFrame.new(center) * CFrame.Angles(0, math.rad(yaw or 0), 0)
	for i = 1, 10 do
		local angle = (i / 10) * math.pi * 2
		local leaf = part("Guirlanda", Vector3.new(1.15, 1.15, 0.7),
			center, PINE_DARK, Enum.Material.Grass, Enum.PartType.Ball)
		leaf.CFrame = cf * CFrame.new(math.cos(angle) * 2.1, math.sin(angle) * 2.1, 0)
		leaf.CanCollide = false
		if i % 3 == 0 then
			local berry = part("Frutinha", Vector3.new(0.55, 0.55, 0.55),
				center, BLOOD_RED, Enum.Material.Neon, Enum.PartType.Ball)
			berry.CFrame = cf * CFrame.new(math.cos(angle) * 2.1,
				math.sin(angle) * 2.1, -0.55)
			berry.CanCollide = false
		end
	end
end

-- Neve acumulada no chao: montinhos achatados, sem colisao.
local function snowPatch(x, z, size)
	local patch = part("NeveChao", Vector3.new(size, 0.7, size * 0.8),
		Vector3.new(x, 0.25, z), SNOW, Enum.Material.Snow, Enum.PartType.Ball)
	patch.CanCollide = false
	patch.CanTouch = false
	return patch
end

-- Neve caindo: um emissor invisivel bem alto sobre a area.
local function snowfall(center, area)
	local emitterPart = part("NeveCaindo", Vector3.new(area, 1, area),
		center, SNOW, Enum.Material.SmoothPlastic)
	emitterPart.Transparency = 1
	emitterPart.CanCollide = false
	emitterPart.CanTouch = false
	emitterPart.CanQuery = false
	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = "rbxasset://textures/particles/snowflake_main.dds"
	emitter.Rate = 55
	emitter.Lifetime = NumberRange.new(7, 10)
	emitter.Speed = NumberRange.new(5, 8)
	emitter.SpreadAngle = Vector2.new(12, 12)
	emitter.Size = NumberSequence.new(0.55)
	emitter.Transparency = NumberSequence.new(0.25)
	emitter.LightEmission = 0.15
	emitter.EmissionDirection = Enum.NormalId.Bottom
	emitter.Shape = Enum.ParticleEmitterShape.Box
	emitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward
	emitter.Parent = emitterPart
end

-- ==========================================
-- ARENA: vila nevada sombria (mesmas rotas da 0.5)
-- ==========================================
part("Chao da Arena", Vector3.new(220, 4, 220),
	Vector3.new(0, -2, 0), Color3.fromRGB(52, 58, 72), Enum.Material.Slate)

-- Caminho de pedra cruzando a arena (so visual, sem tropecar).
for _, strip in ipairs({
	{ Vector3.new(16, 0.3, 220), Vector3.new(0, 0.12, 0) },
	{ Vector3.new(220, 0.3, 16), Vector3.new(0, 0.12, 0) },
}) do
	local path = part("CaminhoArena", strip[1], strip[2],
		Color3.fromRGB(38, 40, 52), Enum.Material.Cobblestone)
	path.CanCollide = false
	path.CanTouch = false
end

for _, pos in ipairs({
	{-60,-70,26},{62,-58,30},{-58,64,28},{66,70,24},{-25,25,20},
	{28,-28,22},{-88,-15,20},{88,20,20},{15,95,26},{-15,-98,24},
}) do
	snowPatch(pos[1], pos[2], pos[3])
end

-- PAREDES de madeira escura com neve em cima e luzinhas falhando
local function arenaWall(name, size, pos, horizontal)
	part(name, size, pos, WOOD_DARK, Enum.Material.WoodPlanks)
	local capSize = horizontal and Vector3.new(size.X, 1.2, size.Z + 1.6)
		or Vector3.new(size.X + 1.6, 1.2, size.Z)
	local cap = part("NeveParede", capSize,
		Vector3.new(pos.X, pos.Y + size.Y / 2 + 0.5, pos.Z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

arenaWall("Parede Norte", Vector3.new(220, 20, 4), Vector3.new(0, 10, -112), true)
arenaWall("Parede Sul", Vector3.new(220, 20, 4), Vector3.new(0, 10, 112), true)
arenaWall("Parede Leste", Vector3.new(4, 20, 220), Vector3.new(112, 10, 0), false)
arenaWall("Parede Oeste", Vector3.new(4, 20, 220), Vector3.new(-112, 10, 0), false)

stringLights(Vector3.new(-108, 18.5, -109), Vector3.new(108, 18.5, -109), 26, 2.2)
stringLights(Vector3.new(-108, 18.5, 109), Vector3.new(108, 18.5, 109), 26, 2.2)
stringLights(Vector3.new(-109, 18.5, -108), Vector3.new(-109, 18.5, 108), 26, 2.2)
stringLights(Vector3.new(109, 18.5, -108), Vector3.new(109, 18.5, 108), 26, 2.2)

-- OBSTACULOS viram presentes gigantes estranhos, nos MESMOS
-- lugares e tamanhos da 0.5 (rotas de fuga nao mudam).
local function giftObstacle(x, z, size, color)
	local box = part("PresenteGigante", size, Vector3.new(x, size.Y / 2, z),
		color, Enum.Material.WoodPlanks)
	local ribbon = part("FitaGigante",
		Vector3.new(size.X + 0.2, size.Y + 0.2, size.Z * 0.22),
		Vector3.new(x, size.Y / 2, z), GOLD_DULL)
	ribbon.CanCollide = false
	local ribbon2 = part("FitaGigante",
		Vector3.new(size.X * 0.22, size.Y + 0.2, size.Z + 0.2),
		Vector3.new(x, size.Y / 2, z), GOLD_DULL)
	ribbon2.CanCollide = false
	local cap = part("NevePresenteGigante",
		Vector3.new(size.X * 0.92, 0.8, size.Z * 0.92),
		Vector3.new(x, size.Y + 0.35, z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
	return box
end

giftObstacle(-45, -40, Vector3.new(18, 12, 18), Color3.fromRGB(88, 44, 52))
giftObstacle(45, -40, Vector3.new(18, 16, 18), Color3.fromRGB(34, 62, 52))
giftObstacle(-45, 45, Vector3.new(22, 10, 16), Color3.fromRGB(52, 44, 84))
giftObstacle(45, 45, Vector3.new(18, 14, 18), Color3.fromRGB(96, 58, 34))

-- Plataformas de pedra com neve (mesmos lugares da 0.5).
local function stonePlatform(name, size, pos)
	part(name, size, pos, STONE_DARK, Enum.Material.Slate)
	local cap = part("NevePlataforma",
		Vector3.new(size.X * 0.96, 0.6, size.Z * 0.96),
		Vector3.new(pos.X, pos.Y + size.Y / 2 + 0.25, pos.Z),
		SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

stonePlatform("Plataforma Central", Vector3.new(30, 3, 30), Vector3.new(0, 3, 0))
stonePlatform("Plataforma Alta", Vector3.new(28, 3, 18), Vector3.new(0, 12, -70))

local ramp = part("Rampa", Vector3.new(18, 2, 35),
	Vector3.new(0, 5, -42), WOOD_OLD, Enum.Material.WoodPlanks)
ramp.CFrame = CFrame.new(0, 5, -42) * CFrame.Angles(math.rad(-12), 0, 0)

-- Pinheiros sombrios nos cantos e arvores secas com enfeites.
for _, pos in ipairs({ {-88,-88}, {-88,88}, {88,-88}, {88,88} }) do
	pineTree(pos[1], pos[2], 1.05, true)
end
for _, pos in ipairs({ {-92,0}, {92,0}, {0,94}, {0,-94} }) do
	deadTree(pos[1], pos[2])
end

-- Lapides com neve (o terror continua), presentes menores e postes.
local function gravestone(x, z, tilt)
	local stone = part("Lapide", Vector3.new(3, 5, 1), Vector3.new(x, 2, z),
		Color3.fromRGB(105, 108, 122), Enum.Material.Slate)
	stone.CFrame = CFrame.new(x, 2, z)
		* CFrame.Angles(0, math.rad(tilt * 7), math.rad(tilt))
	local cap = part("NeveLapide", Vector3.new(3.2, 0.6, 1.3),
		Vector3.new(x, 4.7, z), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end

for _, pos in ipairs({ {-95,-60,2}, {95,60,-3}, {-60,95,1} }) do
	gravestone(pos[1], pos[2], pos[3])
end
giftBox(-30, -85, 4.5, Color3.fromRGB(88, 44, 52), 14)
giftBox(30, 85, 5, Color3.fromRGB(34, 62, 52), -10)
giftBox(-85, 25, 4, Color3.fromRGB(52, 44, 84), 22)
giftBox(85, -25, 4.5, Color3.fromRGB(96, 58, 34), -18)
lampPost(-100, -100, true)
lampPost(100, 100, true)
lampPost(-100, 100, false)
lampPost(100, -100, false)

snowfall(Vector3.new(0, 55, 0), 210)

-- ==========================================
-- LOBBY: praca da vila natalina sombria
-- Centro em (300, 0). Spawn olhando para a arvore gigante.
-- Areas nas laterais: LOJA, MISSOES, MONSTROS, MIRROR BACKPACK.
-- ==========================================
part("Chao do Lobby", Vector3.new(140, 4, 140),
	Vector3.new(300, -2, 0), Color3.fromRGB(56, 60, 76), Enum.Material.Slate)

-- Praca central de pedra + caminhos em cruz.
local plaza = part("Praca", Vector3.new(52, 0.4, 52), Vector3.new(300, 0.15, 6),
	Color3.fromRGB(42, 44, 58), Enum.Material.Cobblestone)
plaza.CanCollide = false
plaza.CanTouch = false
for _, strip in ipairs({
	{ Vector3.new(14, 0.35, 140), Vector3.new(300, 0.12, 0) },
	{ Vector3.new(140, 0.35, 14), Vector3.new(300, 0.12, 6) },
}) do
	local path = part("CaminhoLobby", strip[1], strip[2],
		Color3.fromRGB(40, 42, 56), Enum.Material.Cobblestone)
	path.CanCollide = false
	path.CanTouch = false
end

for _, pos in ipairs({
	{258,-52,30},{342,-50,28},{256,52,26},{344,54,30},{300,58,24},
	{262,14,20},{340,-12,20},{282,-60,22},{320,38,18},
}) do
	snowPatch(pos[1], pos[2], pos[3])
end

-- Cerca de madeira em volta da praca, com portao ao sul.
local function fenceRun(from, to)
	local length = (to - from).Magnitude
	local mid = (from + to) / 2
	local yaw = math.atan2(-(to.Z - from.Z), to.X - from.X)
	for _, y in ipairs({ 2.2, 4.4 }) do
		local rail = part("Cerca", Vector3.new(length, 0.7, 0.5),
			Vector3.new(mid.X, y, mid.Z), WOOD_DARK, Enum.Material.Wood)
		rail.CFrame = CFrame.new(mid.X, y, mid.Z) * CFrame.Angles(0, yaw, 0)
	end
	local posts = math.floor(length / 9)
	for i = 0, posts do
		local pos = from:Lerp(to, i / posts)
		part("MouraoCerca", Vector3.new(0.9, 6.4, 0.9),
			Vector3.new(pos.X, 3.2, pos.Z), WOOD_OLD, Enum.Material.Wood)
		local cap = part("NeveMourao", Vector3.new(1.3, 0.5, 1.3),
			Vector3.new(pos.X, 6.6, pos.Z), SNOW, Enum.Material.Snow)
		cap.CanCollide = false
	end
end

fenceRun(Vector3.new(232, 0, -68), Vector3.new(368, 0, -68))
fenceRun(Vector3.new(232, 0, -68), Vector3.new(232, 0, 68))
fenceRun(Vector3.new(368, 0, -68), Vector3.new(368, 0, 68))
fenceRun(Vector3.new(232, 0, 68), Vector3.new(286, 0, 68))
fenceRun(Vector3.new(314, 0, 68), Vector3.new(368, 0, 68))

-- Portao de entrada ao sul, com arco e letreiro do jogo.
for _, x in ipairs({ 288, 312 }) do
	part("PilarPortao", Vector3.new(3, 17, 3), Vector3.new(x, 8.5, 68),
		STONE_DARK, Enum.Material.Slate)
	local cap = part("NevePilar", Vector3.new(3.8, 0.9, 3.8),
		Vector3.new(x, 17.4, 68), SNOW, Enum.Material.Snow)
	cap.CanCollide = false
end
part("ArcoPortao", Vector3.new(30, 3, 3.4), Vector3.new(300, 17, 68),
	WOOD_DARK, Enum.Material.WoodPlanks)
sign("PEGA-PEGA EXTREMO", Vector3.new(300, 13.2, 69.8),
	Color3.fromRGB(40, 26, 30), Vector3.new(30, 5.4, 1.2), 180)
sign("NATAL DE TERROR", Vector3.new(300, 8.6, 69.8),
	Color3.fromRGB(26, 40, 32), Vector3.new(20, 3.6, 1.2), 180)
-- Mesmo letreiro virado para dentro, para quem ja esta na praca.
sign("PEGA-PEGA EXTREMO", Vector3.new(300, 13.2, 66.2),
	Color3.fromRGB(40, 26, 30), Vector3.new(30, 5.4, 1.2), 0)
wreath(Vector3.new(288, 11, 66.2), 0)
wreath(Vector3.new(312, 11, 66.2), 0)
stringLights(Vector3.new(288, 18.8, 68), Vector3.new(312, 18.8, 68), 12, 2)

-- Casinhas escuras da vila atras da cerca (so silhueta e janela).
local function villageHouse(x, z, yaw)
	local base = part("CasaVila", Vector3.new(24, 15, 20), Vector3.new(x, 7.5, z),
		Color3.fromRGB(38, 36, 50), Enum.Material.WoodPlanks)
	base.CFrame = CFrame.new(x, 7.5, z) * CFrame.Angles(0, math.rad(yaw), 0)
	local roof = Instance.new("WedgePart")
	roof.Name = "TelhadoCasa"
	roof.Size = Vector3.new(20, 9, 27)
	roof.Anchored = true
	roof.Color = Color3.fromRGB(30, 28, 42)
	roof.Material = Enum.Material.Slate
	roof.TopSurface = Enum.SurfaceType.Smooth
	roof.BottomSurface = Enum.SurfaceType.Smooth
	roof.CFrame = CFrame.new(x, 19.5, z)
		* CFrame.Angles(0, math.rad(yaw + 90), 0)
	roof.Parent = map
	for i, offset in ipairs({ -6, 6 }) do
		local window = part("JanelaCasa", Vector3.new(3.4, 4.4, 0.4),
			Vector3.new(x, 8, z), Color3.fromRGB(255, 196, 110), Enum.Material.Neon)
		window.CFrame = CFrame.new(x, 8, z)
			* CFrame.Angles(0, math.rad(yaw), 0)
			* CFrame.new(offset, 0, -10.2)
		window.CanCollide = false
		if i == 2 then
			table.insert(flickerLights,
				{ Part = window, Color = Color3.fromRGB(255, 196, 110) })
		end
	end
end

villageHouse(258, -88, 0)
villageHouse(342, -88, 0)
villageHouse(212, -30, 90)
villageHouse(388, -30, -90)
villageHouse(212, 42, 90)
villageHouse(388, 42, -90)

-- ARVORE DE NATAL GIGANTE TORTA, no fundo da praca.
-- Cada camada desvia um pouco para o lado: arvore cansada,
-- ameacadora, com luzes falhando e estrela torta no topo.
local treeX, treeZ = 300, -38
local trunk = part("TroncoArvoreGigante", Vector3.new(5, 16, 5),
	Vector3.new(treeX, 8, treeZ), WOOD_DARK, Enum.Material.Wood)
trunk.CFrame = CFrame.new(treeX, 8, treeZ) * CFrame.Angles(0, 0, math.rad(3))
local giantLayers = {
	{ 34, 15, 0 }, { 28, 22, 1.6 }, { 22, 29, 3.2 },
	{ 16, 36, 4.8 }, { 10, 42, 6.2 },
}
for i, layer in ipairs(giantLayers) do
	local w, y, lean = layer[1], layer[2], layer[3]
	part("CopaArvoreGigante", Vector3.new(w, 11, w),
		Vector3.new(treeX + lean, y, treeZ),
		i % 2 == 0 and PINE or PINE_DARK, Enum.Material.Grass, Enum.PartType.Ball)
	local cap = part("NeveArvoreGigante", Vector3.new(w * 0.7, 1.8, w * 0.7),
		Vector3.new(treeX + lean, y + 4.6, treeZ), SNOW,
		Enum.Material.Snow, Enum.PartType.Ball)
	cap.CanCollide = false
	-- Anel de luzinhas em cada camada.
	local bulbs = 12 - i
	for j = 1, bulbs do
		local angle = (j / bulbs) * math.pi * 2 + i * 0.7
		local radius = w * 0.46
		bulb(Vector3.new(treeX + lean + math.cos(angle) * radius,
			y - 2.4, treeZ + math.sin(angle) * radius),
			BULB_COLORS[(j % #BULB_COLORS) + 1], j % 3 == 0)
	end
end
-- Estrela torta e apagando no topo.
local star = part("EstrelaArvore", Vector3.new(4.6, 4.6, 1),
	Vector3.new(treeX + 7.4, 49, treeZ), Color3.fromRGB(255, 214, 120),
	Enum.Material.Neon)
star.CFrame = CFrame.new(treeX + 7.4, 49, treeZ)
	* CFrame.Angles(0, 0, math.rad(24))
star.CanCollide = false
table.insert(flickerLights, { Part = star, Color = Color3.fromRGB(255, 214, 120) })
local treeLight = Instance.new("PointLight")
treeLight.Color = Color3.fromRGB(255, 190, 130)
treeLight.Brightness = 1.3
treeLight.Range = 46
treeLight.Parent = star

-- Presentes estranhos em volta da arvore.
giftBox(284, -24, 6, Color3.fromRGB(88, 44, 52), 12)
giftBox(317, -22, 5, Color3.fromRGB(34, 62, 52), -16)
giftBox(292, -18, 4, Color3.fromRGB(52, 44, 84), 26)
giftBox(310, -52, 5.5, Color3.fromRGB(96, 58, 34), 8)
giftBox(282, -50, 4.5, Color3.fromRGB(40, 70, 78), -22)

-- Treno quebrado a leste da praca: patins, ripas tortas e saco.
local sledX, sledZ = 338, 34
for _, side in ipairs({ -1, 1 }) do
	local runner = part("PatimTreno", Vector3.new(1, 1, 15),
		Vector3.new(sledX + side * 3.4, 0.8, sledZ),
		Color3.fromRGB(90, 92, 105), Enum.Material.Metal)
	runner.CFrame = CFrame.new(sledX + side * 3.4, 0.8, sledZ)
		* CFrame.Angles(0, math.rad(-18), 0)
end
for i = 1, 5 do
	local slat = part("RipaTreno", Vector3.new(8.6, 0.7, 2),
		Vector3.new(sledX, 2.1, sledZ - 6 + i * 2.6), WOOD_OLD,
		Enum.Material.WoodPlanks)
	slat.CFrame = CFrame.new(sledX, 2.1, sledZ - 6 + i * 2.6)
		* CFrame.Angles(math.rad(i == 4 and 14 or 2), math.rad(-18), 0)
end
local sack = part("SacoTreno", Vector3.new(6.5, 6, 6.5),
	Vector3.new(sledX - 1, 5.4, sledZ + 2), Color3.fromRGB(96, 40, 46),
	Enum.Material.Fabric, Enum.PartType.Ball)
sack.CFrame = CFrame.new(sledX - 1, 5.4, sledZ + 2)
	* CFrame.Angles(0, 0, math.rad(9))
giftBox(sledX + 6, sledZ - 6, 4, Color3.fromRGB(34, 62, 52), 30)

-- Boneco de neve assustador a oeste: olhos de carvao, chapeu
-- torto, cachecol vermelho e bracos de galho levantados.
local snowX, snowZ = 262, 34
part("BonecoNeveBase", Vector3.new(9, 7.5, 9), Vector3.new(snowX, 3.4, snowZ),
	SNOW, Enum.Material.Snow, Enum.PartType.Ball)
part("BonecoNeveMeio", Vector3.new(6.6, 6, 6.6), Vector3.new(snowX, 9.4, snowZ),
	SNOW, Enum.Material.Snow, Enum.PartType.Ball)
part("BonecoNeveCabeca", Vector3.new(4.6, 4.4, 4.6),
	Vector3.new(snowX, 14.6, snowZ), SNOW, Enum.Material.Snow, Enum.PartType.Ball)
for _, x in ipairs({ -1, 1 }) do
	local eye = part("OlhoBoneco", Vector3.new(0.62, 0.62, 0.62),
		Vector3.new(snowX + x, 15.4, snowZ + 2.05),
		Color3.fromRGB(16, 16, 22), Enum.Material.SmoothPlastic, Enum.PartType.Ball)
	eye.CanCollide = false
end
local nose = part("NarizBoneco", Vector3.new(0.7, 0.7, 3),
	Vector3.new(snowX, 14.7, snowZ + 3.4), Color3.fromRGB(232, 116, 36),
	Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
nose.CFrame = CFrame.new(snowX, 14.7, snowZ + 3.4)
	* CFrame.Angles(math.rad(90), 0, 0)
nose.CanCollide = false
for i = -2, 2 do
	local tooth = part("DenteBoneco", Vector3.new(0.42, 0.8, 0.42),
		Vector3.new(snowX + i * 0.72, 13.7 - math.abs(i) * 0.16, snowZ + 2.15),
		Color3.fromRGB(16, 16, 22))
	tooth.CanCollide = false
end
local scarf = part("CachecolBoneco", Vector3.new(5.2, 1.5, 5.2),
	Vector3.new(snowX, 12.4, snowZ), BLOOD_RED, Enum.Material.Fabric)
scarf.CanCollide = false
local scarfTail = part("CachecolPonta", Vector3.new(1.6, 4.6, 0.7),
	Vector3.new(snowX + 2.2, 9.8, snowZ + 2.2), BLOOD_RED, Enum.Material.Fabric)
scarfTail.CFrame = CFrame.new(snowX + 2.2, 9.8, snowZ + 2.2)
	* CFrame.Angles(0, 0, math.rad(-10))
scarfTail.CanCollide = false
local hatTop = part("ChapeuBoneco", Vector3.new(3.4, 3.6, 3.4),
	Vector3.new(snowX + 0.5, 18.4, snowZ), Color3.fromRGB(24, 24, 34),
	Enum.Material.SmoothPlastic, Enum.PartType.Cylinder)
hatTop.CFrame = CFrame.new(snowX + 0.5, 18.4, snowZ)
	* CFrame.Angles(0, 0, math.rad(90))
local hatBrim = part("AbaChapeuBoneco", Vector3.new(5.4, 0.45, 5.4),
	Vector3.new(snowX + 0.5, 16.7, snowZ), Color3.fromRGB(24, 24, 34))
hatBrim.CFrame = CFrame.new(snowX + 0.5, 16.7, snowZ)
	* CFrame.Angles(0, 0, math.rad(7))
for _, side in ipairs({ -1, 1 }) do
	local arm = part("BracoBoneco", Vector3.new(9, 0.8, 0.8),
		Vector3.new(snowX + side * 5.6, 11.4, snowZ), WOOD_DARK,
		Enum.Material.Wood)
	arm.CFrame = CFrame.new(snowX + side * 5.6, 11.4, snowZ)
		* CFrame.Angles(0, 0, math.rad(side * -32))
end

-- Pinheiros e arvores secas espalhados pela praca.
pineTree(248, -56, 0.95, true)
pineTree(354, -56, 0.95, true)
pineTree(246, 58, 0.8, false)
pineTree(356, 58, 0.8, false)
deadTree(276, -60)
deadTree(328, -60)

-- Postes da praca (4 com luz de verdade, resto so Neon).
lampPost(272, -14, true)
lampPost(328, -14, true)
lampPost(272, 26, true)
lampPost(328, 26, false)
lampPost(252, -38, false)
lampPost(350, -38, false)

-- Barraca/area sinalizada: parede de madeira, telhadinho com
-- neve, balcao, letreiro grande e guirlanda. A placa aponta
-- para o centro da praca (yaw diz para onde ela olha).
local function booth(x, z, yaw, title, subtitle, accent)
	local cf = CFrame.new(x, 0, z) * CFrame.Angles(0, math.rad(yaw), 0)
	local function localPart(name, size, offset, color, material)
		local p = part(name, size, Vector3.new(x, offset.Y, z), color, material)
		p.CFrame = cf * CFrame.new(offset)
		return p
	end
	-- Fundo e laterais
	localPart("BarracaFundo", Vector3.new(30, 17, 2), Vector3.new(0, 8.5, 7),
		WOOD_DARK, Enum.Material.WoodPlanks)
	for _, side in ipairs({ -1, 1 }) do
		localPart("BarracaLateral", Vector3.new(2, 15, 15),
			Vector3.new(side * 14, 7.5, 0), WOOD_OLD, Enum.Material.WoodPlanks)
	end
	-- Telhado inclinado com neve
	local roof = localPart("BarracaTelhado", Vector3.new(34, 1.4, 20),
		Vector3.new(0, 18.4, 0), Color3.fromRGB(66, 34, 40),
		Enum.Material.WoodPlanks)
	roof.CFrame = cf * CFrame.new(0, 18.4, 0)
		* CFrame.Angles(math.rad(-11), 0, 0)
	local roofSnow = localPart("BarracaNeveTelhado", Vector3.new(33, 0.8, 19),
		Vector3.new(0, 19.4, 0), SNOW, Enum.Material.Snow)
	roofSnow.CFrame = cf * CFrame.new(0, 19.4, 0)
		* CFrame.Angles(math.rad(-11), 0, 0)
	roofSnow.CanCollide = false
	-- Balcao
	localPart("BarracaBalcao", Vector3.new(26, 4.6, 3.4),
		Vector3.new(0, 2.3, -5.5), WOOD_OLD, Enum.Material.WoodPlanks)
	local counterTop = localPart("BarracaBalcaoTopo", Vector3.new(27, 0.7, 4.4),
		Vector3.new(0, 4.9, -5.5), WOOD_DARK, Enum.Material.Wood)
	counterTop.CanCollide = false
	-- Letreiro principal + subtitulo, virados para a praca.
	-- A frente local da placa e -Z; o yaw da barraca ja aponta
	-- esse -Z para o centro, entao a placa usa o mesmo yaw.
	local signPos = (cf * CFrame.new(0, 14.6, -7.6)).Position
	sign(title, signPos, accent, Vector3.new(27, 5.6, 1.1), yaw)
	local subPos = (cf * CFrame.new(0, 10.9, -7.6)).Position
	sign(subtitle, subPos, Color3.fromRGB(30, 30, 42),
		Vector3.new(23, 3.1, 1.1), yaw)
	-- Guirlandas nos cantos e luzinhas no telhado.
	local wreathPos = (cf * CFrame.new(-11.5, 8.6, -7.4)).Position
	wreath(wreathPos, yaw)
	local wreathPos2 = (cf * CFrame.new(11.5, 8.6, -7.4)).Position
	wreath(wreathPos2, yaw)
	local lightFrom = (cf * CFrame.new(-15, 17.2, -8.6)).Position
	local lightTo = (cf * CFrame.new(15, 17.2, -8.6)).Position
	stringLights(lightFrom, lightTo, 13, 1.5)
	return cf
end

-- Oeste olhando para leste (yaw -90), leste olhando para oeste.
booth(248, -16, -90, "LOJA", "SKINS E ITENS", Color3.fromRGB(52, 34, 26))
booth(352, -16, 90, "MISSOES", "GANHE MOEDAS", Color3.fromRGB(26, 44, 34))
booth(248, 44, -90, "MONSTROS", "ESCOLHA NO LOBBY", Color3.fromRGB(44, 28, 48))
booth(352, 44, 90, "MIRROR BACKPACK", "ITEM LENDARIO", Color3.fromRGB(24, 44, 52))

-- Vitrines simples nas barracas: presentes na loja, espelho
-- brilhante na Mirror Backpack (so visual, sem compra ainda).
giftBox(252, -24, 3.6, Color3.fromRGB(88, 44, 52), 10)
giftBox(252, -9, 3, Color3.fromRGB(34, 62, 52), -14)
local mirror = part("EspelhoVitrine", Vector3.new(0.7, 8.5, 6),
	Vector3.new(348, 7.5, 44), Color3.fromRGB(196, 224, 238),
	Enum.Material.Glass)
mirror.CanCollide = false
local mirrorFrame = part("MolduraEspelho", Vector3.new(0.5, 9.6, 7),
	Vector3.new(348.5, 7.5, 44), GOLD_DULL, Enum.Material.Metal)
mirrorFrame.CanCollide = false

-- Placa de RANKING perto do portao, com moedas de verdade dos
-- jogadores que estao no servidor (sem nome inventado).
part("PosteRanking1", Vector3.new(1.1, 13, 1.1), Vector3.new(322, 6.5, 60),
	WOOD_DARK, Enum.Material.Wood)
part("PosteRanking2", Vector3.new(1.1, 13, 1.1), Vector3.new(342, 6.5, 60),
	WOOD_DARK, Enum.Material.Wood)
local rankingLabel = sign("RANKING", Vector3.new(332, 12.4, 60),
	Color3.fromRGB(36, 30, 24), Vector3.new(24, 4.6, 1.1), 0)
local rankingBody = sign("AGUARDANDO JOGADORES", Vector3.new(332, 6.8, 60),
	Color3.fromRGB(28, 28, 40), Vector3.new(24, 6.4, 1.1), 0)
rankingBody.Font = Enum.Font.GothamBold
rankingBody.TextScaled = false
rankingBody.TextSize = 30
rankingBody.TextYAlignment = Enum.TextYAlignment.Top

task.spawn(function()
	while true do
		task.wait(5)
		local rows = {}
		for _, player in ipairs(Players:GetPlayers()) do
			local stats = player:FindFirstChild("leaderstats")
			local coins = stats and stats:FindFirstChild("Moedas")
			table.insert(rows, {
				Name = player.DisplayName,
				Coins = coins and coins.Value or 0,
			})
		end
		table.sort(rows, function(a, b) return a.Coins > b.Coins end)
		if #rows == 0 then
			rankingBody.Text = "AGUARDANDO JOGADORES"
		else
			local lines = {}
			for i = 1, math.min(#rows, 5) do
				table.insert(lines, string.format("%d. %s - %d moedas",
					i, rows[i].Name, rows[i].Coins))
			end
			rankingBody.Text = table.concat(lines, "\n")
		end
	end
end)

-- Luzinhas falhando: loop leve trocando poucas pecinhas.
task.spawn(function()
	while true do
		task.wait(0.14)
		for _, entry in ipairs(flickerLights) do
			if entry.Part.Parent then
				if math.random() < 0.22 then
					entry.Part.Material = Enum.Material.SmoothPlastic
					entry.Part.Color = Color3.fromRGB(70, 64, 60)
				else
					entry.Part.Material = Enum.Material.Neon
					entry.Part.Color = entry.Color
				end
			end
		end
	end
end)

snowfall(Vector3.new(300, 55, 0), 135)

-- Lua cheia atras da vila.
local moon = part("Lua", Vector3.new(40, 40, 40), Vector3.new(40, 200, -340),
	Color3.fromRGB(238, 240, 228), Enum.Material.Neon, Enum.PartType.Ball)
moon.CanCollide = false
moon.CanTouch = false


-- POSICOES
local lobbyPosition = Vector3.new(300, 4, 22)

local arenaPositions = {
	Vector3.new(-75, 4, -75),
	Vector3.new(75, 4, -75),
	Vector3.new(-75, 4, 75),
	Vector3.new(75, 4, 75),
	Vector3.new(0, 4, 65),
	Vector3.new(0, 4, -65),
	Vector3.new(-65, 4, 0),
	Vector3.new(65, 4, 0)
}

-- ==========================================
-- INTERFACE (HUD) - pilula pequena na partida, titulo so no lobby
-- ==========================================
-- HUD limpa de terror (0.5): escura, vermelho contido, letra
-- forte e legivel. Durante a partida fica so uma
-- pilulazinha pequena no topo com tempo/vivos/caidos. O titulo
-- grande aparece so no lobby, na contagem e no resultado.
-- "big" = true mostra titulo + faixa maior; sem ele, so a pilula.
local function showStatus(player, message, big)
	local gui = player:FindFirstChild("PlayerGui")
	if not gui then return end

	local screen = gui:FindFirstChild("PegaPegaHUD")
	if not screen then
		screen = Instance.new("ScreenGui")
		screen.Name = "PegaPegaHUD"
		screen.ResetOnSpawn = false
		screen.Parent = gui

		local title = Instance.new("TextLabel")
		title.Name = "GameTitle"
		title.AnchorPoint = Vector2.new(0.5, 0)
		title.BackgroundTransparency = 1
		title.Text = "PEGA-PEGA EXTREMO"
		title.TextColor3 = Color3.fromRGB(238, 232, 222)
		title.TextStrokeColor3 = Color3.fromRGB(92, 18, 24)
		title.TextStrokeTransparency = 0.25
		title.Font = Enum.Font.Creepster
		title.Parent = screen

		local label = Instance.new("TextLabel")
		label.Name = "Status"
		label.AnchorPoint = Vector2.new(0.5, 0)
		label.BackgroundColor3 = Color3.fromRGB(14, 13, 18)
		label.BackgroundTransparency = 0.12
		label.TextColor3 = Color3.new(1, 1, 1)
		label.Font = Enum.Font.GothamBlack
		label.TextTruncate = Enum.TextTruncate.AtEnd
		label.Parent = screen

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = label

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(150, 44, 52)
		stroke.Thickness = 2
		stroke.Parent = label
	end

	local title = screen:FindFirstChild("GameTitle")
	local label = screen:FindFirstChild("Status")
	if not title or not label then return end

	if big then
		-- Lobby/contagem/resultado: titulo grande, faixa maior.
		title.Visible = true
		title.Size = UDim2.new(0.85, 0, 0, 42)
		title.Position = UDim2.new(0.5, 0, 0, 8)
		title.TextSize = 34
		label.Size = UDim2.new(0.7, 0, 0, 38)
		label.Position = UDim2.new(0.5, 0, 0, 54)
		label.TextSize = 19
	else
		-- Partida: sem titulo, so a pilula pequena no topo.
		title.Visible = false
		label.Size = UDim2.new(0.62, 0, 0, 32)
		label.Position = UDim2.new(0.5, 0, 0, 8)
		label.TextSize = 15
	end
	label.Text = message
end

local function broadcast(message, big)
	for _, player in ipairs(Players:GetPlayers()) do
		showStatus(player, message, big)
	end
end

-- ==========================================
-- ESTADO DA RODADA
-- Papel: "MONSTRO", "FUGITIVO" ou "NENHUM" (no lobby)
-- Estado: "NORMAL", "CAIDO", "FERIDO" ou "ELIMINADO"
-- Esses tres valores tambem ficam como Atributos no Player,
-- assim o script do cliente sabe quais botoes mostrar.
-- ==========================================
local roundActive = false
local monster = nil
local participants = {} -- [player] = true, quem esta na rodada
local roles = {} -- [player] = "MONSTRO" / "FUGITIVO"
local states = {} -- [player] = "NORMAL" / "CAIDO" / "FERIDO" / "ELIMINADO"
local rescuedOnce = {} -- [player] = true se ja foi resgatado nesta rodada
local downTokens = {} -- numero que muda a cada queda (cancela contagem antiga)
local downYaw = {} -- direcao que a vitima olhava ao cair (para levantar certo)
local powerCooldowns = {} -- [player] = { Visao = tempo, Correr = tempo, PuloAlto = tempo }
local speedBoosts = {} -- [player] = { Ate = tempo, Velocidade = numero }
local healthPoints = {} -- [player] = vida atual guardada pelo servidor
local healthMax = {} -- [player] = vida maxima (900 assassino, 100 inocente)
local stamina = {} -- [player] = { Valor, Maximo, Cansado, UltimoGasto }
local sprintHeld = {} -- [player] = true se esta segurando Shift/botao
local sprintActive = {} -- [player] = true se a corrida vale agora
local stunnedUntil = {} -- [player] = tempo em que acaba a tontura
local tacklingUntil = {} -- [player] = tempo em que acaba a rasteira
local tackleGraceUntil = {} -- protecao curtinha apos acertar, para fugir
local monsterDefeated = false -- vida do assassino zerou: inocentes vencem
local originalColors = {} -- [player] = cores originais do corpo (para restaurar)
local roundConnections = {} -- conexoes de toque/morte da rodada
local missionState = {} -- [player] = { Partida = {[id]={Progresso,Concluida}}, Diaria = {...} }
local playerData = {} -- [player] = dados salvos (moedas, dia, missoes diarias, skin)
local dataDirty = {} -- [player] = true quando precisa salvar na DataStore

local function setRole(player, role)
	roles[player] = role
	player:SetAttribute("Papel", role)
end

local function setState(player, state)
	states[player] = state
	player:SetAttribute("Estado", state)
end

local function getHumanoid(player)
	local character = player.Character
	if not character then return nil, nil end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	return humanoid, root
end

-- Espelha vida e estamina nos atributos: e daqui que a tela
-- do jogador desenha as barrinhas embaixo.
local function syncBars(player)
	player:SetAttribute("VidaAtual", math.max(0, math.floor(healthPoints[player] or HEALTH_VICTIM)))
	player:SetAttribute("VidaMaxima", healthMax[player] or HEALTH_VICTIM)
	local energy = stamina[player]
	player:SetAttribute("Estamina", energy and math.floor(energy.Valor) or STAMINA_MAX)
	player:SetAttribute("EstaminaMaxima", energy and energy.Maximo or STAMINA_MAX)
	player:SetAttribute("Cansado", energy and energy.Cansado or false)
	player:SetAttribute("Tonto", (stunnedUntil[player] or 0) > os.clock())
end

-- Coloca a vida do servidor no personagem sem deixar zerar o
-- Humanoid: com 0 o Roblox mataria e renasceria o personagem,
-- quebrando os estados do jogo. A barra mostra o valor real
-- (inclusive 0 do assassino derrotado) pelo atributo.
local function applyHealth(player)
	local humanoid = getHumanoid(player)
	if humanoid then
		humanoid.MaxHealth = healthMax[player] or HEALTH_VICTIM
		humanoid.Health = math.max(1, healthPoints[player] or HEALTH_VICTIM)
	end
	syncBars(player)
end

local function setHealth(player, points, maximum)
	if maximum then healthMax[player] = maximum end
	healthPoints[player] = math.clamp(points, 0, healthMax[player] or HEALTH_VICTIM)
	applyHealth(player)
end

local function resetStamina(player, maximum)
	stamina[player] = {
		Valor = maximum or STAMINA_MAX,
		Maximo = maximum or STAMINA_MAX,
		Cansado = false,
		UltimoGasto = 0,
	}
	sprintHeld[player] = false
	sprintActive[player] = false
	syncBars(player)
end

local function isStunned(player)
	return (stunnedUntil[player] or 0) > os.clock()
end

local function reward(player, amount)
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	if coins then
		coins.Value += amount
		dataDirty[player] = true -- salvar o novo total depois
	end
end

-- ==========================================
-- MOEDAS E MISSOES
-- Moeda e dinheiro de mentirinha criado pelo codigo: o servidor
-- soma quando o jogador faz algo bom (sobreviver, salvar, missao)
-- e guarda o total na DataStore, que e o "cofrinho" do Roblox.
-- Ninguem paga moeda de verdade; quem quiser gastar Robux de
-- verdade usa a loja depois (gamepass), que e outra coisa.
-- ==========================================
local function todayKey()
	-- Dia em UTC. Quando muda o dia, as missoes diarias zeram.
	return os.date("!%Y-%m-%d")
end

local function freshMissionState()
	local state = { Partida = {}, Diaria = {} }
	for _, def in ipairs(MISSION_DEFS) do
		state[def.Tipo][def.Id] = { Progresso = 0, Concluida = false }
	end
	return state
end

-- Manda para a tela do jogador as 3 missoes mais perto de completar
-- (incompletas primeiro), para o painel ficar pequeno no celular.
local function sendMissions(player)
	local state = missionState[player]
	if not state then return end

	local list = {}
	for _, def in ipairs(MISSION_DEFS) do
		local entry = state[def.Tipo][def.Id]
		table.insert(list, {
			Titulo = def.Titulo,
			Tipo = def.Tipo,
			Progresso = math.min(entry.Progresso, def.Meta),
			Meta = def.Meta,
			Recompensa = def.Recompensa,
			Concluida = entry.Concluida,
		})
	end
	table.sort(list, function(a, b)
		if a.Concluida ~= b.Concluida then return not a.Concluida end
		return (a.Progresso / a.Meta) > (b.Progresso / b.Meta)
	end)

	local top = {}
	for i = 1, math.min(3, #list) do
		top[i] = list[i]
	end
	missionsEvent:FireClient(player, "Lista", top)
end

-- Avisa que algo aconteceu ("Resgate", "Derrubou", ...) e soma
-- progresso em todas as missoes daquele evento. Completou? Paga
-- as moedas UMA vez so (Concluida trava recompensa duplicada).
local function addMissionProgress(player, eventName, amount)
	local state = missionState[player]
	if not state or player.Parent ~= Players then return end
	amount = amount or 1
	local changed = false
	local completedAny = false

	for _, def in ipairs(MISSION_DEFS) do
		if def.Evento == eventName then
			local entry = state[def.Tipo][def.Id]
			if entry and not entry.Concluida then
				entry.Progresso += amount
				changed = true
				if entry.Progresso >= def.Meta then
					entry.Progresso = def.Meta
					entry.Concluida = true
					completedAny = true
					reward(player, def.Recompensa)
					missionsEvent:FireClient(player, "Completou", {
						Titulo = def.Titulo,
						Recompensa = def.Recompensa,
					})
				end
			end
		end
	end

	if changed then
		dataDirty[player] = true
		-- Sobreviver soma a cada segundo: atualiza a tela de 5 em 5
		-- para nao ficar mandando mensagem sem parar.
		if eventName ~= "SobreviveuSegundo" or completedAny then
			sendMissions(player)
		end
	end
end

local function teleport(player, position)
	local character = player.Character
	if not character then
		character = player.CharacterAdded:Wait()
	end

	local root = character:WaitForChild("HumanoidRootPart", 10)
	if root then
		root.Anchored = false
		character:PivotTo(CFrame.new(position))
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
end

-- Velocidade certa para cada situacao. Toda mudanca de velocidade
-- passa por aqui, para nao ficar velocidade errada esquecida.
local function applySpeed(player)
	local humanoid = getHumanoid(player)
	if not humanoid then return end

	local state = states[player]
	if state == "CAIDO" or isStunned(player) then
		-- Caido nao anda; assassino tonto fica parado sem pular.
		humanoid.WalkSpeed = 0
		humanoid.JumpPower = 0
		humanoid.JumpHeight = 0
		return
	end
	-- ELIMINADO fica no lobby e pode andar normalmente por la.

	humanoid.JumpPower = 50
	humanoid.JumpHeight = 7.2

	if roles[player] == "MONSTRO" then
		humanoid.WalkSpeed = SPEED_MONSTER
	elseif state == "FERIDO" then
		humanoid.WalkSpeed = SPEED_INJURED
	else
		humanoid.WalkSpeed = SPEED_NORMAL
	end

	-- Corrida com Shift gastando estamina (o servidor decide
	-- se vale: sprintActive so liga com energia e sem tontura).
	if sprintActive[player] and roundActive and participants[player] then
		if roles[player] == "MONSTRO" then
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, SPEED_SPRINT_MONSTER)
		elseif state == "FERIDO" then
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, SPEED_SPRINT_INJURED)
		else
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, SPEED_SPRINT_VICTIM)
		end
	end

	-- Poder de correr / premio do gerador: velocidade maior
	-- enquanto o relogio do impulso nao acaba. Esse impulso
	-- especial NAO gasta estamina; quando ele acaba, se o
	-- jogador continuar segurando Shift, a corrida comum volta.
	local boost = speedBoosts[player]
	if boost then
		if os.clock() < boost.Ate then
			humanoid.WalkSpeed = math.max(humanoid.WalkSpeed, boost.Velocidade)
		else
			speedBoosts[player] = nil
		end
	end
end

-- Tira o rastro azul de velocidade do personagem, se existir.
local function clearSpeedTrail(player)
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end
	for _, name in ipairs({ "RastroAzul", "RastroAzulA", "RastroAzulB" }) do
		local object = root:FindFirstChild(name)
		if object then object:Destroy() end
	end
end

-- Rastro azul espectral atras do monstro enquanto ele corre com
-- o poder. Dois pontinhos no corpo e uma fita azul entre eles
-- que vai sumindo: efeito de velocidade sem exagero.
local function addBlueTrail(player, duration)
	local _, root = getHumanoid(player)
	if not root then return end
	clearSpeedTrail(player)

	local top = Instance.new("Attachment")
	top.Name = "RastroAzulA"
	top.Position = Vector3.new(0, 1.1, 0.4)
	top.Parent = root

	local bottom = Instance.new("Attachment")
	bottom.Name = "RastroAzulB"
	bottom.Position = Vector3.new(0, -1.1, 0.4)
	bottom.Parent = root

	local trail = Instance.new("Trail")
	trail.Name = "RastroAzul"
	trail.Attachment0 = top
	trail.Attachment1 = bottom
	trail.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 190, 255)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 90, 255)),
	})
	trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.25),
		NumberSequenceKeypoint.new(1, 1),
	})
	trail.Lifetime = 0.45
	trail.MinLength = 0.1
	trail.FaceCamera = true
	trail.LightEmission = 0.6
	trail.Parent = root

	task.delay(duration, function()
		-- So apaga se for este rastro (nao um mais novo).
		if trail.Parent then
			clearSpeedTrail(player)
		end
	end)
end

-- Da velocidade temporaria e volta ao normal sozinho no fim.
local function grantSpeedBoost(player, duration, speed)
	local untilTime = os.clock() + duration
	speedBoosts[player] = { Ate = untilTime, Velocidade = speed }
	applySpeed(player)
	task.delay(duration, function()
		local boost = speedBoosts[player]
		if boost and boost.Ate == untilTime then
			speedBoosts[player] = nil
			if player.Parent == Players then
				applySpeed(player)
			end
		end
	end)
end

-- ==========================================
-- ESTAMINA (servidor manda)
-- O cliente so avisa "estou segurando Shift". Quem gasta,
-- recarrega e decide a velocidade e o servidor, conferindo
-- estado, tontura, movimento e energia a cada 0,1 segundo.
-- Acabou a energia: anda na velocidade normal, fica "cansado"
-- e so corre de novo depois de recuperar metade da barra.
-- ==========================================
task.spawn(function()
	local lastTick = os.clock()
	while true do
		task.wait(0.1)
		local now = os.clock()
		local delta = math.min(0.25, now - lastTick)
		lastTick = now
		if not roundActive then continue end

		for player in pairs(participants) do
			if player.Parent ~= Players then continue end
			local energy = stamina[player]
			if not energy then
				resetStamina(player, states[player] == "FERIDO"
					and STAMINA_MAX_INJURED or STAMINA_MAX)
				energy = stamina[player]
			end

			local humanoid = getHumanoid(player)
			local boost = speedBoosts[player]
			local boosted = boost and now < boost.Ate
			local canSprint = sprintHeld[player]
				and (states[player] == "NORMAL" or states[player] == "FERIDO")
				and not isStunned(player)
				and not energy.Cansado
				and energy.Valor > 0
			local moving = humanoid
				and humanoid.MoveDirection.Magnitude > 0.1

			-- Impulso especial (poder/gerador) e rasteira nao
			-- gastam estamina.
			local draining = canSprint and moving and not boosted
				and (tacklingUntil[player] or 0) <= now
			if draining then
				energy.Valor = math.max(0, energy.Valor - STAMINA_DRAIN * delta)
				energy.UltimoGasto = now
				if energy.Valor <= 0 then
					energy.Cansado = true
				end
			elseif now - energy.UltimoGasto >= STAMINA_REGEN_DELAY then
				energy.Valor = math.min(energy.Maximo,
					energy.Valor + STAMINA_REGEN * delta)
				if energy.Cansado and energy.Valor >= energy.Maximo * 0.5 then
					energy.Cansado = false
				end
			end

			local wasActive = sprintActive[player]
			sprintActive[player] = canSprint and energy.Valor > 0 or false
			syncBars(player)
			-- Reaplica a velocidade sempre: corrige qualquer
			-- tentativa de mudar WalkSpeed pelo cliente.
			applySpeed(player)
			-- Vida tambem fica travada no valor do servidor.
			if humanoid then
				local expected = math.max(1, healthPoints[player] or HEALTH_VICTIM)
				if math.abs(humanoid.Health - expected) > 0.5
					or humanoid.MaxHealth ~= (healthMax[player] or HEALTH_VICTIM) then
					applyHealth(player)
				end
			end
			if wasActive ~= sprintActive[player] then
				applySpeed(player)
			end
		end
	end
end)

-- ==========================================
-- VISUAL: destaque colorido e corpo escuro do monstro
-- ==========================================
local function setHighlight(player, color)
	local character = player.Character
	if not character then return end

	local old = character:FindFirstChild("DestaquePegaPega")
	if old then old:Destroy() end

	if not color then return end

	local highlight = Instance.new("Highlight")
	highlight.Name = "DestaquePegaPega"
	-- Bem fraquinho de proposito (feedback do filho): so um
	-- toque de cor, sem silhueta vermelha forte e sem enxergar
	-- atraves de parede (Occluded). Quem tem vista sensivel
	-- joga tranquilo e a mascara continua visivel.
	highlight.FillColor = color
	highlight.FillTransparency = 0.88
	highlight.OutlineColor = color
	highlight.OutlineTransparency = 0.65
	highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	highlight.Parent = character
end

-- Pinta o corpo guardando as cores originais, para devolver o
-- avatar do jeitinho que estava depois da rodada.
local function paintBody(player, color)
	local character = player.Character
	if not character then return end

	local saved = {}
	local skinFolder = character:FindFirstChild("SkinMonstroVisual")
	for _, object in ipairs(character:GetDescendants()) do
		if object:IsA("BasePart") and object.Name ~= "HumanoidRootPart"
			and not (skinFolder and object:IsDescendantOf(skinFolder)) then
			if not originalColors[player] or not originalColors[player][object] then
				saved[object] = object.Color
			end
			object.Color = color
		end
	end
	if originalColors[player] then
		for object, original in pairs(saved) do
			originalColors[player][object] = original
		end
	else
		originalColors[player] = saved
	end
end

-- Pecinha grudada no personagem (mascara, gorro...) com WeldConstraint.
local function skinPart(folder, name, size, color, shape)
	local piece = Instance.new("Part")
	piece.Name = name
	piece.Size = size
	piece.Color = color
	piece.Material = Enum.Material.SmoothPlastic
	piece.CanCollide = false
	piece.CanQuery = false
	piece.CanTouch = false -- visual nao captura: captura e corpo + distancia
	piece.Massless = true
	if shape then piece.Shape = shape end
	piece.Parent = folder
	return piece
end

local function weldTo(piece, target, offset)
	piece.CFrame = target.CFrame * offset
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = target
	weld.Part1 = piece
	weld.Parent = piece
end

-- SKINS ORIGINAIS do monstro (nome e visual criados por nos,
-- sem copiar personagem de filme):
-- * MascaradoDoLago (gratis): corpo escuro + mascara clara simples.
-- * VerdeNatalino (premium/bloqueado): corpo verde + gorro vermelho.
-- MOTOSSERRA CARTOON de brinquedo na mao do monstro (pedido do
-- filho): pecas coloridas soldadas na mao direita, lamina cinza
-- com dentinhos, sem sangue e sem nada realista. Fica dentro da
-- pasta SkinMonstroVisual, entao some junto na limpeza da rodada.
-- CanTouch desligado (skinPart): ela NAO captura ninguem.
local function attachChainsaw(folder, character)
	local hand = character:FindFirstChild("RightHand") -- R15
		or character:FindFirstChild("Right Arm") -- R6
		or character:FindFirstChild("RightLowerArm")
	if not hand then return end

	local orange = Color3.fromRGB(154, 74, 30) -- ferrugem
	local yellow = Color3.fromRGB(128, 96, 38) -- tinta gasta
	local darkGrip = Color3.fromRGB(45, 40, 55)
	local bladeColor = Color3.fromRGB(148, 152, 158) -- aco gasto

	-- Cabo na mao + corpo do motor apontando para frente (-Z).
	local grip = skinPart(folder, "MotosserraCabo", Vector3.new(0.42, 0.42, 1.1), darkGrip)
	weldTo(grip, hand, CFrame.new(0, -0.15, -0.35))

	local body = skinPart(folder, "MotosserraCorpo", Vector3.new(1.05, 0.95, 1.7), orange)
	weldTo(body, hand, CFrame.new(0, -0.2, -1.25))

	local cover = skinPart(folder, "MotosserraTampa", Vector3.new(1.12, 0.35, 1.2), yellow)
	weldTo(cover, hand, CFrame.new(0, 0.38, -1.2))

	-- Alca de cima (cilindro deitado) para parecer brinquedo.
	local handle = skinPart(folder, "MotosserraAlca", Vector3.new(1.15, 0.28, 0.28),
		darkGrip, Enum.PartType.Cylinder)
	weldTo(handle, hand, CFrame.new(0, 0.72, -1.55) * CFrame.Angles(0, 0, math.rad(90)))

	-- Lamina achatada para frente, com ponta arredondada (bola).
	local blade = skinPart(folder, "MotosserraLamina", Vector3.new(0.16, 0.62, 2.5), bladeColor)
	weldTo(blade, hand, CFrame.new(0, -0.18, -3.25))

	local tip = skinPart(folder, "MotosserraPonta", Vector3.new(0.18, 0.62, 0.62),
		bladeColor, Enum.PartType.Ball)
	weldTo(tip, hand, CFrame.new(0, -0.18, -4.5))

	-- Dentes da corrente em cima e embaixo da lamina.
	for i = 0, 5 do
		local z = -2.35 - i * 0.38
		local toothTop = skinPart(folder, "MotosserraDente", Vector3.new(0.2, 0.24, 0.24), yellow)
		weldTo(toothTop, hand, CFrame.new(0, 0.22, z) * CFrame.Angles(math.rad(45), 0, 0))
		local toothBottom = skinPart(folder, "MotosserraDente", Vector3.new(0.2, 0.24, 0.24), yellow)
		weldTo(toothBottom, hand, CFrame.new(0, -0.58, z) * CFrame.Angles(math.rad(45), 0, 0))
	end
end

local function applyMonsterSkin(player)
	local character = player.Character
	if not character then return end

	local oldFolder = character:FindFirstChild("SkinMonstroVisual")
	if oldFolder then oldFolder:Destroy() end

	local folder = Instance.new("Folder")
	folder.Name = "SkinMonstroVisual"
	folder.Parent = character

	local head = character:FindFirstChild("Head")
	local skin = player:GetAttribute("SkinMonstro") or "MascaradoDoLago"

	if skin == "VerdeNatalino" then
		paintBody(player, Color3.fromRGB(38, 92, 48))
		setHighlight(player, Color3.fromRGB(72, 150, 92))
		if head then
			-- Gorro maior que a cabeca, para aparecer de verdade.
			local headHalf = head.Size.Y / 2
			local hat = skinPart(folder, "Gorro", Vector3.new(1.7, 1.25, 1.7),
				Color3.fromRGB(200, 40, 50), Enum.PartType.Cylinder)
			weldTo(hat, head, CFrame.new(0, headHalf + 0.45, 0)
				* CFrame.Angles(0, 0, math.rad(90)))
			local pompom = skinPart(folder, "Pompom", Vector3.new(0.7, 0.7, 0.7),
				Color3.fromRGB(250, 250, 250), Enum.PartType.Ball)
			weldTo(pompom, head, CFrame.new(0.5, headHalf + 1.1, 0))
			local brim = skinPart(folder, "BarraGorro", Vector3.new(1.75, 0.38, 1.75),
				Color3.fromRGB(250, 250, 250))
			weldTo(brim, head, CFrame.new(0, headHalf - 0.05, 0)
				* CFrame.Angles(0, 0, math.rad(8)))
			-- Cachecol vermelho gasto no pescoco (tema Natal de
			-- terror da 0.6, visual original nosso).
			local scarf = skinPart(folder, "CachecolVerde",
				Vector3.new(1.65, 0.55, 1.65), Color3.fromRGB(150, 38, 46))
			weldTo(scarf, head, CFrame.new(0, -headHalf - 0.18, 0))
			local scarfTail = skinPart(folder, "CachecolVerdePonta",
				Vector3.new(0.55, 1.5, 0.28), Color3.fromRGB(150, 38, 46))
			weldTo(scarfTail, head, CFrame.new(0.45, -headHalf - 1.05, -0.72)
				* CFrame.Angles(0, 0, math.rad(-9)))
		end
		-- Cinto escuro com fivela dourada no tronco (R6 e R15).
		local torso = character:FindFirstChild("UpperTorso")
			or character:FindFirstChild("Torso")
		if torso then
			local belt = skinPart(folder, "CintoVerde",
				Vector3.new(torso.Size.X + 0.18, 0.5, torso.Size.Z + 0.18),
				Color3.fromRGB(26, 24, 30))
			weldTo(belt, torso, CFrame.new(0, -torso.Size.Y / 2 + 0.42, 0))
			local buckle = skinPart(folder, "FivelaVerde",
				Vector3.new(0.72, 0.52, 0.2), Color3.fromRGB(196, 158, 74))
			weldTo(buckle, torso,
				CFrame.new(0, -torso.Size.Y / 2 + 0.42, -(torso.Size.Z / 2 + 0.14)))
		end
	else
		paintBody(player, DARK)
		-- Vermelho bem fraquinho, so um toque (pedido do filho).
		setHighlight(player, Color3.fromRGB(220, 110, 115))
		if head then
			-- Mascara GRANDE e clara, maior que a frente da cabeca,
			-- com laterais e tira atras: aparece de frente, de
			-- lado e de costas. Posicao calculada pelo tamanho
			-- real da cabeca (vale para R6 e R15).
			local frontZ = -(head.Size.Z / 2 + 0.14)
			local maskColor = Color3.fromRGB(240, 236, 224)

			local mask = skinPart(folder, "Mascara", Vector3.new(1.38, 1.5, 0.26), maskColor)
			weldTo(mask, head, CFrame.new(0, 0.02, frontZ))

			for _, side in ipairs({ -1, 1 }) do
				local cheek = skinPart(folder, "MascaraLateral",
					Vector3.new(0.24, 1.42, 0.95), maskColor)
				weldTo(cheek, head, CFrame.new(side * (head.Size.X / 2 + 0.08), 0.02, -0.18))
			end

			local strap = skinPart(folder, "MascaraTira", Vector3.new(1.34, 0.34, 0.22),
				Color3.fromRGB(180, 35, 45))
			weldTo(strap, head, CFrame.new(0, 0.42, head.Size.Z / 2 + 0.1))

			for _, x in ipairs({ -0.32, 0.32 }) do
				local eye = skinPart(folder, "Olho", Vector3.new(0.26, 0.34, 0.08),
					Color3.fromRGB(18, 18, 26))
				weldTo(eye, head, CFrame.new(x, 0.22, frontZ - 0.16))
			end

			local stripe = skinPart(folder, "Faixa", Vector3.new(1.4, 0.26, 0.28),
				Color3.fromRGB(180, 35, 45))
			weldTo(stripe, head, CFrame.new(0, 0.58, frontZ))

			-- Boca torta costurada (pecinhas escuras), sem gore.
			local mouth = skinPart(folder, "Boca", Vector3.new(0.62, 0.13, 0.08),
				Color3.fromRGB(18, 18, 26))
			weldTo(mouth, head, CFrame.new(0, -0.42, frontZ - 0.16))
			for _, side in ipairs({ -1, 1 }) do
				local corner = skinPart(folder, "BocaCanto", Vector3.new(0.13, 0.26, 0.08),
					Color3.fromRGB(18, 18, 26))
				weldTo(corner, head, CFrame.new(side * 0.36, -0.34, frontZ - 0.16)
					* CFrame.Angles(0, 0, math.rad(side * 25)))
			end
		end
	end

	-- Todo monstro segura a motosserra gasta durante a rodada.
	attachChainsaw(folder, character)
end

local function restoreBody(player)
	local character = player.Character
	if character then
		local folder = character:FindFirstChild("SkinMonstroVisual")
		if folder then folder:Destroy() end
	end
	local saved = originalColors[player]
	if saved then
		for object, color in pairs(saved) do
			if object.Parent then
				object.Color = color
			end
		end
		originalColors[player] = nil
	end
end

-- Mancada simples: inclina um pouquinho o corpo do ferido para o lado.
-- Funciona em R6 e R15 porque mexe no HumanoidRootPart, nao nos bracos.
-- (A animacao de braco quebrado de verdade vem numa versao futura.)
local function setLimp(player, limping)
	local character = player.Character
	if not character then return end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local waist = character:FindFirstChild("Waist", true)
	if waist and waist:IsA("Motor6D") then
		-- R15: inclina a cintura
		waist.Transform = if limping
			then CFrame.Angles(0, 0, math.rad(8))
			else CFrame.new()
	end
end

-- ==========================================
-- LIMPEZA DE UM JOGADOR (volta ao normal, sem apagar moedas)
-- ==========================================
local function clearDownEffects(player)
	local character = player.Character
	if not character then return end

	for _, name in ipairs({ "ResgatePrompt", "BarraDeVida", "DestaquePegaPega", "EfeitoTontura" }) do
		local object = character:FindFirstChild(name, true)
		if object then object:Destroy() end
	end
end

local function resetPlayer(player)
	downTokens[player] = (downTokens[player] or 0) + 1
	rescuedOnce[player] = nil
	speedBoosts[player] = nil
	stunnedUntil[player] = nil
	tacklingUntil[player] = nil
	tackleGraceUntil[player] = nil
	clearSpeedTrail(player)
	player:SetAttribute("JaResgatado", false)

	clearDownEffects(player)
	restoreBody(player)
	setLimp(player, false)

	local humanoid, root = getHumanoid(player)
	if humanoid then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
	end
	if root then
		root.Anchored = false
	end
	setHealth(player, HEALTH_VICTIM, HEALTH_VICTIM)
	resetStamina(player, STAMINA_MAX)

	setRole(player, "NENHUM")
	setState(player, "NORMAL")
	applySpeed(player)
end

-- ==========================================
-- MOEDAS SALVAS (DataStore) E ENTRADA DO JOGADOR
-- DataStore e o cofrinho do Roblox: guarda moedas, missoes
-- diarias e skin escolhida mesmo depois que o jogador sai.
-- No Studio, sem acesso a API ligado, salvar pode falhar:
-- por isso tudo usa pcall e o jogo continua com o valor da sessao.
-- ==========================================
local dataStore = nil
do
	local ok, store = pcall(function()
		return DataStoreService:GetDataStore("PegaPegaExtremo_v1")
	end)
	if ok then dataStore = store end
end

local function savePlayerData(player)
	if not dataStore or not dataDirty[player] then return end
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	local state = missionState[player]
	if not coins or not state then return end

	local daily = {}
	for id, entry in pairs(state.Diaria) do
		daily[id] = { Progresso = entry.Progresso, Concluida = entry.Concluida }
	end

	local data = {
		Moedas = coins.Value,
		Dia = todayKey(),
		Diarias = daily,
		SkinMonstro = player:GetAttribute("SkinMonstro") or "MascaradoDoLago",
		SkinVerdeDesbloqueada = player:GetAttribute("SkinVerdeDesbloqueada") == true,
	}

	local ok = pcall(function()
		dataStore:SetAsync("jogador_" .. player.UserId, data)
	end)
	if ok then
		dataDirty[player] = nil
	end
end

-- Salva todo mundo de tempos em tempos e quando o servidor fecha.
task.spawn(function()
	while true do
		task.wait(60)
		for _, player in ipairs(Players:GetPlayers()) do
			savePlayerData(player)
		end
	end
end)

game:BindToClose(function()
	for _, player in ipairs(Players:GetPlayers()) do
		dataDirty[player] = true
		savePlayerData(player)
	end
end)

local function setupPlayer(player)
	if not player:FindFirstChild("leaderstats") then
		local stats = Instance.new("Folder")
		stats.Name = "leaderstats"
		stats.Parent = player

		local coins = Instance.new("IntValue")
		coins.Name = "Moedas"
		coins.Value = 0
		coins.Parent = stats
	end

	player:SetAttribute("Papel", "NENHUM")
	player:SetAttribute("Estado", "NORMAL")
	player:SetAttribute("JaResgatado", false)
	player:SetAttribute("SkinMonstro", "MascaradoDoLago")
	player:SetAttribute("SkinVerdeDesbloqueada", false)
	healthPoints[player] = HEALTH_VICTIM
	healthMax[player] = HEALTH_VICTIM
	resetStamina(player, STAMINA_MAX)
	syncBars(player)

	-- Carrega moedas/missoes diarias/skin salvos (se existirem).
	missionState[player] = freshMissionState()
	if dataStore then
		local ok, saved = pcall(function()
			return dataStore:GetAsync("jogador_" .. player.UserId)
		end)
		if ok and type(saved) == "table" then
			playerData[player] = saved
			local coins = player.leaderstats:FindFirstChild("Moedas")
			if coins and type(saved.Moedas) == "number" then
				coins.Value = math.max(0, math.floor(saved.Moedas))
			end
			if type(saved.SkinMonstro) == "string" then
				player:SetAttribute("SkinMonstro", saved.SkinMonstro)
			end
			player:SetAttribute("SkinVerdeDesbloqueada",
				saved.SkinVerdeDesbloqueada == true)
			-- Missoes diarias so valem se forem de hoje.
			if saved.Dia == todayKey() and type(saved.Diarias) == "table" then
				for id, entry in pairs(saved.Diarias) do
					local target = missionState[player].Diaria[id]
					if target and type(entry) == "table" then
						target.Progresso = tonumber(entry.Progresso) or 0
						target.Concluida = entry.Concluida == true
					end
				end
			end
		end
	end
	task.defer(function()
		if player.Parent == Players then
			sendMissions(player)
		end
	end)

	player.CharacterAdded:Connect(function(character)
		local root = character:WaitForChild("HumanoidRootPart", 10)
		if not root then return end
		task.wait(0.2)

		-- Quem nasce fora da rodada (ou ja eliminado) vai para o lobby.
		if not roundActive or not participants[player]
			or states[player] == "ELIMINADO" then
			character:PivotTo(CFrame.new(lobbyPosition))
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				humanoid.WalkSpeed = SPEED_NORMAL
				humanoid.JumpPower = 50
				humanoid.JumpHeight = 7.2
			end
			applyHealth(player)
			syncBars(player)
		end
	end)

	if player.Character then
		task.defer(function()
			if player.Character and not roundActive then
				player.Character:PivotTo(CFrame.new(lobbyPosition))
			end
		end)
	end
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
	setupPlayer(player)
end

Players.PlayerRemoving:Connect(function(player)
	dataDirty[player] = true
	savePlayerData(player)
	participants[player] = nil
	missionState[player] = nil
	playerData[player] = nil
	dataDirty[player] = nil
	roles[player] = nil
	states[player] = nil
	rescuedOnce[player] = nil
	downTokens[player] = nil
	powerCooldowns[player] = nil
	speedBoosts[player] = nil
	healthPoints[player] = nil
	healthMax[player] = nil
	stamina[player] = nil
	sprintHeld[player] = nil
	sprintActive[player] = nil
	stunnedUntil[player] = nil
	tacklingUntil[player] = nil
	tackleGraceUntil[player] = nil
	originalColors[player] = nil
	if monster == player then
		monster = nil
	end
end)

-- ==========================================
-- CONTAGEM DE FUGITIVOS
-- Vivo = NORMAL ou FERIDO. Caido ainda esta no jogo ate ser eliminado.
-- ==========================================
local function countFugitives()
	local alive, down = 0, 0
	for player in pairs(participants) do
		if player.Parent == Players and roles[player] == "FUGITIVO" then
			if states[player] == "NORMAL" or states[player] == "FERIDO" then
				alive += 1
			elseif states[player] == "CAIDO" then
				down += 1
			end
		end
	end
	return alive, down
end

-- ==========================================
-- ELIMINAR (segunda captura ou tempo de resgate acabou)
-- ==========================================
local function eliminate(player, message)
	if states[player] == "ELIMINADO" then return end

	downTokens[player] = (downTokens[player] or 0) + 1
	setState(player, "ELIMINADO")
	speedBoosts[player] = nil
	sprintHeld[player] = false
	sprintActive[player] = false
	tacklingUntil[player] = nil
	clearSpeedTrail(player)

	clearDownEffects(player)
	setLimp(player, false)

	local humanoid, root = getHumanoid(player)
	if humanoid then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
	end
	if root then
		root.Anchored = false
	end
	setHealth(player, HEALTH_VICTIM, HEALTH_VICTIM)
	resetStamina(player, STAMINA_MAX)

	applySpeed(player)
	teleport(player, lobbyPosition)
	broadcast(message)
end

-- ==========================================
-- RESGATE
-- O ProximityPrompt ja segura 3 segundos (HoldDuration).
-- Quando termina, o servidor confere tudo de novo antes de valer.
-- ==========================================
local function tryRescue(rescuer, target)
	if not roundActive then return end
	if not participants[rescuer] or not participants[target] then return end
	-- So fugitivo NORMAL salva: monstro nao, ferido nao, caido nao.
	if roles[rescuer] ~= "FUGITIVO" or states[rescuer] ~= "NORMAL" then return end
	if roles[target] ~= "FUGITIVO" or states[target] ~= "CAIDO" then return end
	if rescuedOnce[target] then return end

	local _, rescuerRoot = getHumanoid(rescuer)
	local targetHumanoid, targetRoot = getHumanoid(target)
	if not rescuerRoot or not targetRoot or not targetHumanoid then return end

	-- Confere a distancia no servidor (nao confia so no cliente).
	if (rescuerRoot.Position - targetRoot.Position).Magnitude > RESCUE_DISTANCE then
		return
	end

	-- Resgate valeu!
	downTokens[target] = (downTokens[target] or 0) + 1
	rescuedOnce[target] = true
	target:SetAttribute("JaResgatado", true)
	setState(target, "FERIDO")

	clearDownEffects(target)
	setHighlight(target, ORANGE)
	setLimp(target, true)

	-- Levanta o personagem de volta, em pe, no mesmo lugar.
	local yaw = downYaw[target] or 0
	targetRoot.Anchored = false
	target.Character:PivotTo(
		CFrame.new(targetRoot.Position + Vector3.new(0, 2, 0)) * CFrame.Angles(0, yaw, 0)
	)
	targetHumanoid.PlatformStand = false
	targetHumanoid.AutoRotate = true
	-- Metade da vida: 50 de 100 na barra. O maximo continua
	-- 100 para a barra mostrar a verdade (e uma cura futura
	-- poder encher de novo sem trocar o tamanho da barra).
	setHealth(target, HEALTH_VICTIM / 2, HEALTH_VICTIM)
	-- Ferido tambem cansa mais rapido: estamina maxima menor.
	local energy = stamina[target]
	if energy then
		energy.Maximo = STAMINA_MAX_INJURED
		energy.Valor = math.min(energy.Valor, STAMINA_MAX_INJURED)
		syncBars(target)
	end

	applySpeed(target)
	reward(rescuer, COINS_RESCUE)
	addMissionProgress(rescuer, "Resgate", 1)
	broadcast(rescuer.Name .. " resgatou " .. target.Name .. "! (+" .. COINS_RESCUE .. " moedas)")
end

-- ==========================================
-- DERRUBAR A VITIMA (primeira captura)
-- ==========================================
local function knockDown(player)
	setState(player, "CAIDO")
	speedBoosts[player] = nil
	sprintHeld[player] = false
	sprintActive[player] = false
	clearSpeedTrail(player)
	-- Encostou, caiu e tomou dano: fica com metade da vida.
	-- A barrinha acima da cabeca continua sendo o tempo de
	-- resgate; a vida de verdade aparece na barra embaixo.
	setHealth(player, math.min(healthPoints[player] or HEALTH_VICTIM,
		HEALTH_VICTIM / 2), HEALTH_VICTIM)

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then
		eliminate(player, player.Name .. " foi eliminado!")
		return
	end

	applySpeed(player)
	humanoid.AutoRotate = false
	humanoid.PlatformStand = true

	-- Deita o personagem no chao, mantendo a direcao que ele olhava.
	local look = root.CFrame.LookVector
	local yaw = math.atan2(-look.X, -look.Z)
	downYaw[player] = yaw

	-- Acha o chao embaixo para o corpo nao ficar flutuando.
	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.FilterDescendantsInstances = { player.Character }
	local hit = Workspace:Raycast(root.Position, Vector3.new(0, -12, 0), rayParams)
	local groundY = if hit then hit.Position.Y + 1 else root.Position.Y - 2
	local lyingPosition = Vector3.new(root.Position.X, groundY, root.Position.Z)
	player.Character:PivotTo(
		CFrame.new(lyingPosition) * CFrame.Angles(0, yaw, 0)
			* CFrame.Angles(math.rad(-90), 0, 0)
	)
	root.Anchored = true
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero

	setHighlight(player, YELLOW)

	-- Barra de vida/sangue acima da cabeca, esvaziando em DOWN_TIME.
	local bar = Instance.new("BillboardGui")
	bar.Name = "BarraDeVida"
	bar.Size = UDim2.new(4, 0, 0.6, 0)
	bar.StudsOffset = Vector3.new(0, 3, 0)
	bar.AlwaysOnTop = true
	bar.Adornee = root
	bar.Parent = player.Character

	local background = Instance.new("Frame")
	background.Size = UDim2.fromScale(1, 1)
	background.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	background.BorderSizePixel = 0
	background.Parent = bar

	local fill = Instance.new("Frame")
	fill.Name = "Preenchimento"
	fill.Size = UDim2.fromScale(1, 1)
	fill.BackgroundColor3 = RED
	fill.BorderSizePixel = 0
	fill.Parent = background

	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Text = "SOCORRO!"
	text.TextColor3 = Color3.new(1, 1, 1)
	text.TextStrokeTransparency = 0
	text.Font = Enum.Font.GothamBlack
	text.TextScaled = true
	text.Parent = background

	-- Botao de resgate: segurar por RESCUE_TIME segundos.
	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "ResgatePrompt"
	prompt.ActionText = "Resgatar"
	prompt.ObjectText = player.Name
	prompt.HoldDuration = RESCUE_TIME
	prompt.MaxActivationDistance = RESCUE_DISTANCE
	prompt.RequiresLineOfSight = false
	prompt.Parent = root

	prompt.Triggered:Connect(function(rescuer)
		tryRescue(rescuer, player)
	end)

	broadcast(player.Name .. " CAIU! Alguem resgata em " .. DOWN_TIME .. " segundos!")

	-- Contagem regressiva da barra. O token cancela esta contagem
	-- se a vitima for resgatada/eliminada antes do tempo acabar.
	local token = (downTokens[player] or 0) + 1
	downTokens[player] = token

	task.spawn(function()
		local started = os.clock()
		while roundActive and states[player] == "CAIDO"
			and downTokens[player] == token do
			local remaining = DOWN_TIME - (os.clock() - started)
			if remaining <= 0 then
				eliminate(player, player.Name .. " nao foi resgatado e foi eliminado!")
				break
			end
			if fill.Parent then
				fill.Size = UDim2.fromScale(math.clamp(remaining / DOWN_TIME, 0, 1), 1)
			end
			task.wait(0.1)
		end
	end)
end

-- ==========================================
-- CAPTURA DO MONSTRO
-- Primeira vez derruba. Se ja foi resgatado, elimina direto.
-- ==========================================
local function capture(target)
	if not roundActive then return end
	-- Assassino tonto nao pega ninguem; vitima no meio da
	-- rasteira (e logo depois de acertar) tambem nao e pega,
	-- senao ela cairia no mesmo instante em que acerta.
	if monster and isStunned(monster) then return end
	if (tacklingUntil[target] or 0) > os.clock() then return end
	if (tackleGraceUntil[target] or 0) > os.clock() then return end
	if roles[target] ~= "FUGITIVO" then return end
	if states[target] == "CAIDO" or states[target] == "ELIMINADO" then return end

	if monster then
		addMissionProgress(monster, "Derrubou", 1)
	end
	if rescuedOnce[target] or states[target] == "FERIDO" then
		eliminate(target, "O monstro pegou " .. target.Name .. " de novo! Eliminado!")
	else
		knockDown(target)
	end
end

local function clearRoundConnections()
	for _, connection in ipairs(roundConnections) do
		connection:Disconnect()
	end
	table.clear(roundConnections)
end

-- Toque do corpo do monstro + conferencia de distancia.
-- A conferencia de distancia ajuda quando o monstro esta
-- correndo com o poder de velocidade e passa raspando.
local function connectMonsterTouch()
	if not monster or not monster.Character then return end

	local function onTouch(hit)
		if not roundActive or not monster then return end
		local targetCharacter = hit:FindFirstAncestorOfClass("Model")
		if not targetCharacter then return end
		local target = Players:GetPlayerFromCharacter(targetCharacter)
		if target and target ~= monster then
			capture(target)
		end
	end

	local skinFolder = monster.Character:FindFirstChild("SkinMonstroVisual")
	for _, object in ipairs(monster.Character:GetDescendants()) do
		-- Peca visual (mascara/motosserra) nao captura: so o corpo.
		if object:IsA("BasePart")
			and not (skinFolder and object:IsDescendantOf(skinFolder)) then
			table.insert(roundConnections, object.Touched:Connect(onTouch))
		end
	end

	-- Esta conferencia roda sozinha e para quando a rodada acaba.
	task.spawn(function()
		while roundActive and monster and monster.Parent == Players do
			local _, monsterRoot = getHumanoid(monster)
			if monsterRoot then
				for player in pairs(participants) do
					if roles[player] == "FUGITIVO"
						and (states[player] == "NORMAL" or states[player] == "FERIDO") then
						local _, targetRoot = getHumanoid(player)
						if targetRoot
							and (monsterRoot.Position - targetRoot.Position).Magnitude <= 4.5 then
							capture(player)
						end
					end
				end
			end
			task.wait(0.1)
		end
	end)
end

-- ==========================================
-- GERADORES (objetivo bonus do inocente)
-- Tres geradores na arena. Inocente NORMAL ou FERIDO conserta
-- segurando o botao: ferido pode porque ja anda devagar e cai
-- com um toque, entao o gerador vira uma chance de voltar ao
-- jogo. Monstro, caido e eliminado nao consertam.
-- Premio de quem termina: moedas + velocidade temporaria +
-- ver o assassino atraves das paredes por alguns segundos
-- (so na tela de quem consertou).
-- IMPORTANTE: gerador NAO muda a vitoria. Quem vence continua
-- sendo: monstro elimina todo mundo ou inocentes sobrevivem
-- ate o tempo acabar.
-- ==========================================
local generators = {}

local function generatorEligible(player)
	return roundActive and participants[player]
		and roles[player] == "FUGITIVO"
		and (states[player] == "NORMAL" or states[player] == "FERIDO")
end

local function setGeneratorVisual(generator)
	if generator.Done then
		generator.Lamp.Color = Color3.fromRGB(120, 214, 150)
		generator.Light.Color = Color3.fromRGB(120, 214, 150)
		generator.Light.Brightness = 1.4
		generator.Light.Enabled = true
		generator.Label.Text = "GERADOR LIGADO!"
		generator.Fill.Size = UDim2.fromScale(1, 1)
		generator.Fill.BackgroundColor3 = Color3.fromRGB(120, 214, 150)
		generator.Prompt.Enabled = false
	else
		generator.Lamp.Color = Color3.fromRGB(120, 45, 50)
		generator.Light.Color = Color3.fromRGB(190, 62, 66)
		generator.Light.Brightness = 0.7
		generator.Light.Enabled = true
		generator.Label.Text = "GERADOR"
		generator.Fill.Size = UDim2.fromScale(0, 1)
		generator.Fill.BackgroundColor3 = YELLOW
		generator.Prompt.Enabled = true
	end
end

local function resetGenerators()
	for _, generator in ipairs(generators) do
		generator.Done = false
		generator.RepairingBy = nil
		generator.HoldStarted = nil
		generator.Token += 1
		setGeneratorVisual(generator)
	end
end

local function cancelGeneratorRepair(generator, player)
	if generator.RepairingBy ~= player then return end
	generator.RepairingBy = nil
	generator.HoldStarted = nil
	generator.Token += 1
	if not generator.Done then
		generator.Fill.Size = UDim2.fromScale(0, 1)
	end
end

local function completeGenerator(generator, player)
	if generator.Done or not generatorEligible(player) then return end

	local _, root = getHumanoid(player)
	if not root then return end
	if (root.Position - generator.Position).Magnitude > GENERATOR_DISTANCE then
		return
	end

	-- Marca como pronto ANTES do premio: ninguem ganha duas vezes
	-- do mesmo gerador na mesma rodada.
	generator.Done = true
	generator.RepairingBy = nil
	generator.HoldStarted = nil
	generator.Token += 1
	setGeneratorVisual(generator)

	reward(player, GENERATOR_COINS)
	grantSpeedBoost(player, GENERATOR_BOOST_TIME, GENERATOR_BOOST_SPEED)
	addMissionProgress(player, "ConsertouGerador", 1)

	-- Revela o assassino so para quem consertou: o cliente dessa
	-- pessoa desenha o destaque local, ninguem mais ve.
	if monster and monster.Parent == Players then
		powerEvent:FireClient(player, "RevelarAssassino", VISION_TIME)
	end
	showStatus(player, "Gerador ligado! +" .. GENERATOR_COINS
		.. " moedas, velocidade e visao do assassino!")
end

local function startGeneratorRepair(generator, player)
	if generator.Done or generator.RepairingBy then return end
	if not generatorEligible(player) then return end

	local _, root = getHumanoid(player)
	if not root then return end
	if (root.Position - generator.Position).Magnitude > GENERATOR_DISTANCE then
		return
	end

	generator.RepairingBy = player
	generator.HoldStarted = os.clock()
	generator.Token += 1
	local token = generator.Token

	-- Barrinha de progresso em cima do gerador enquanto segura.
	-- Se soltar, cair, sair de perto ou a rodada acabar, cancela.
	task.spawn(function()
		while generator.Token == token and generator.RepairingBy == player
			and not generator.Done do
			if not generatorEligible(player) or player.Parent ~= Players then
				cancelGeneratorRepair(generator, player)
				return
			end
			local _, currentRoot = getHumanoid(player)
			if not currentRoot
				or (currentRoot.Position - generator.Position).Magnitude
					> GENERATOR_DISTANCE then
				cancelGeneratorRepair(generator, player)
				return
			end
			local progress = (os.clock() - generator.HoldStarted)
				/ GENERATOR_REPAIR_TIME
			generator.Fill.Size = UDim2.fromScale(math.clamp(progress, 0, 1), 1)
			if progress >= 1 then
				return -- o Triggered do prompt fecha o conserto
			end
			task.wait(0.1)
		end
	end)
end

-- Visual de terror, so com pecas: caixa de metal gasto, painel, luzinha,
-- cano em cima e plaquinha. Apagado = luz vermelhinha fraca;
-- consertado = luz verde acesa.
local function createGenerator(index, position)
	local model = Instance.new("Model")
	model.Name = "Gerador" .. index
	model.Parent = map

	-- Vira a frente do gerador para o meio da arena.
	local baseCFrame = CFrame.lookAt(position, Vector3.new(0, position.Y, 0))

	local function genPart(name, size, localPosition, color, material, shape)
		local piece = Instance.new("Part")
		piece.Name = name
		piece.Size = size
		piece.CFrame = baseCFrame * CFrame.new(localPosition)
		piece.Anchored = true
		piece.Color = color
		piece.Material = material or Enum.Material.SmoothPlastic
		piece.TopSurface = Enum.SurfaceType.Smooth
		piece.BottomSurface = Enum.SurfaceType.Smooth
		if shape then piece.Shape = shape end
		piece.Parent = model
		return piece
	end

	local body = genPart("CorpoGerador", Vector3.new(6, 4.4, 4),
		Vector3.new(0, 2.2, 0), Color3.fromRGB(42, 46, 54), Enum.Material.Metal)
	local panel = genPart("PainelGerador", Vector3.new(4.6, 3, 0.4),
		Vector3.new(0, 2.3, -2.1), Color3.fromRGB(18, 19, 26), Enum.Material.Metal)
	panel.CanCollide = false
	genPart("TopoGerador", Vector3.new(6.6, 0.7, 4.6),
		Vector3.new(0, 4.7, 0), YELLOW, Enum.Material.Metal).CanCollide = false
	local pipe = genPart("CanoGerador", Vector3.new(1.4, 3, 1.4),
		Vector3.new(1.8, 6, 0.8), Color3.fromRGB(74, 66, 60),
		Enum.Material.Metal, Enum.PartType.Cylinder)
	pipe.CanCollide = false
	-- Cilindro nasce deitado: gira para ficar em pe.
	pipe.CFrame = baseCFrame * CFrame.new(1.8, 6, 0.8)
		* CFrame.Angles(0, 0, math.rad(90))

	local lamp = genPart("LuzGerador", Vector3.new(1.5, 1.5, 1.5),
		Vector3.new(0, 3.4, -2.5), Color3.fromRGB(120, 45, 50),
		Enum.Material.Neon, Enum.PartType.Ball)
	lamp.CanCollide = false
	local light = Instance.new("PointLight")
	light.Range = 18
	light.Parent = lamp

	-- Plaquinha com nome + barrinha de progresso do conserto.
	local board = Instance.new("BillboardGui")
	board.Name = "PlacaGerador"
	board.Size = UDim2.new(5, 0, 1.1, 0)
	board.StudsOffset = Vector3.new(0, 6.4, 0)
	board.AlwaysOnTop = false
	board.Adornee = body
	board.Parent = model

	local label = Instance.new("TextLabel")
	label.Name = "NomeGerador"
	label.Size = UDim2.new(1, 0, 0, 22)
	label.BackgroundTransparency = 1
	label.Text = "GERADOR"
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextStrokeTransparency = 0.25
	label.Font = Enum.Font.GothamBlack
	label.TextSize = 15
	label.Parent = board

	local barBackground = Instance.new("Frame")
	barBackground.Size = UDim2.new(1, -16, 0, 9)
	barBackground.Position = UDim2.new(0, 8, 0, 24)
	barBackground.BackgroundColor3 = Color3.fromRGB(16, 15, 20)
	barBackground.BackgroundTransparency = 0.25
	barBackground.BorderSizePixel = 0
	barBackground.Parent = board

	local fill = Instance.new("Frame")
	fill.Name = "ProgressoGerador"
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = YELLOW
	fill.BorderSizePixel = 0
	fill.Parent = barBackground

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "GeradorPrompt"
	prompt.ActionText = "Consertar"
	prompt.ObjectText = "Gerador"
	prompt.HoldDuration = GENERATOR_REPAIR_TIME
	prompt.MaxActivationDistance = GENERATOR_DISTANCE
	prompt.RequiresLineOfSight = false
	prompt.Parent = body

	local generator = {
		Model = model,
		Position = position,
		Prompt = prompt,
		Lamp = lamp,
		Light = light,
		Label = label,
		Fill = fill,
		Done = false,
		RepairingBy = nil,
		HoldStarted = nil,
		Token = 0,
	}
	table.insert(generators, generator)
	setGeneratorVisual(generator)

	prompt.PromptButtonHoldBegan:Connect(function(player)
		startGeneratorRepair(generator, player)
	end)
	prompt.PromptButtonHoldEnded:Connect(function(player)
		-- Soltou antes de terminar: progresso zera.
		if not generator.Done then
			cancelGeneratorRepair(generator, player)
		end
	end)
	prompt.Triggered:Connect(function(player)
		-- So vale para quem segurou o tempo todo, perto do gerador.
		if generator.RepairingBy ~= player or not generator.HoldStarted then
			return
		end
		if os.clock() - generator.HoldStarted < GENERATOR_REPAIR_TIME - 0.35 then
			return
		end
		completeGenerator(generator, player)
	end)
end

createGenerator(1, Vector3.new(-78, 0, 18))
createGenerator(2, Vector3.new(78, 0, -18))
createGenerator(3, Vector3.new(20, 0, 82))

-- ==========================================
-- PODERES (validados no servidor) - revisao do filho
-- Assassino: DOIS poderes (Visao + Correr). Inocente: Pulo
-- Alto + Rasteira defensiva. Recarga de 15s em todos.
-- O cliente so pede; quem decide se vale e o servidor.
-- ==========================================

-- Estrelinhas girando na cabeca do assassino tonto.
local function showStunEffect(player, duration)
	local character = player.Character
	local _, root = getHumanoid(player)
	if not character or not root then return end
	local old = character:FindFirstChild("EfeitoTontura")
	if old then old:Destroy() end

	local folder = Instance.new("Folder")
	folder.Name = "EfeitoTontura"
	folder.Parent = character

	local stars = {}
	for i = 1, 3 do
		local star = Instance.new("Part")
		star.Name = "EstrelaTontura" .. i
		star.Shape = Enum.PartType.Ball
		star.Size = Vector3.new(0.45, 0.45, 0.45)
		star.Color = Color3.fromRGB(240, 205, 105)
		star.Material = Enum.Material.Neon
		star.Anchored = true
		star.CanCollide = false
		star.CanTouch = false
		star.CanQuery = false
		star.Parent = folder
		table.insert(stars, star)
	end

	local labelGui = Instance.new("BillboardGui")
	labelGui.Name = "TextoTontura"
	labelGui.Size = UDim2.new(5, 0, 1, 0)
	labelGui.StudsOffset = Vector3.new(0, 4.2, 0)
	labelGui.AlwaysOnTop = true
	labelGui.Adornee = root
	labelGui.Parent = folder
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = "TONTO!"
	label.TextColor3 = Color3.fromRGB(240, 205, 105)
	label.TextStrokeTransparency = 0.2
	label.Font = Enum.Font.Creepster
	label.TextSize = 28
	label.Parent = labelGui

	local untilTime = stunnedUntil[player]
	task.spawn(function()
		local angle = 0
		while folder.Parent and stunnedUntil[player] == untilTime
			and os.clock() < untilTime do
			local _, currentRoot = getHumanoid(player)
			if not currentRoot then break end
			angle += 0.35
			for i, star in ipairs(stars) do
				local a = angle + (i - 1) * (math.pi * 2 / 3)
				star.Position = currentRoot.Position + Vector3.new(
					math.cos(a) * 1.5, 3.1 + math.sin(angle * 2 + i) * 0.18,
					math.sin(a) * 1.5)
			end
			task.wait(0.05)
		end
		if folder.Parent then folder:Destroy() end
		if player.Parent == Players then
			syncBars(player)
			applySpeed(player)
		end
	end)
end

-- Dano no assassino. Zerou a vida (900): inocentes vencem.
-- O Humanoid fica com 1 para o Roblox nao matar/renascer o
-- personagem; a barra mostra 0 pelo atributo do servidor.
local function damageMonster(amount, attacker, alreadyStunned)
	if not monster or monsterDefeated then return end
	local remaining = math.max(0, (healthPoints[monster] or HEALTH_MONSTER) - amount)
	setHealth(monster, remaining, HEALTH_MONSTER)
	if remaining <= 0 then
		monsterDefeated = true
		if not alreadyStunned then
			stunnedUntil[monster] = os.clock() + STUN_TIME
			showStunEffect(monster, STUN_TIME)
		end
		sprintHeld[monster] = false
		sprintActive[monster] = false
		speedBoosts[monster] = nil
		clearSpeedTrail(monster)
		applySpeed(monster)
		broadcast("O ASSASSINO CAIU! OS INOCENTES VENCERAM!", true)
	elseif attacker then
		showStatus(attacker, "Rasteira acertou! Assassino tonto por "
			.. tostring(STUN_TIME):gsub("%.", ",") .. "s (-" .. amount .. " de vida)")
	end
end

-- Deixa o assassino tonto: parado, sem pular e sem poder.
-- Nao acumula: acertar de novo durante a tontura nao renova.
local function stunMonster(attacker)
	if not monster or monsterDefeated or isStunned(monster) then return false end
	stunnedUntil[monster] = os.clock() + STUN_TIME
	sprintHeld[monster] = false
	sprintActive[monster] = false
	speedBoosts[monster] = nil
	clearSpeedTrail(monster)
	showStunEffect(monster, STUN_TIME)
	applySpeed(monster)
	broadcast(attacker.Name .. " derrubou o assassino na rasteira! Ele esta TONTO!")
	damageMonster(TACKLE_DAMAGE, attacker, true)
	return true
end
local function cooldownReady(player, powerName)
	powerCooldowns[player] = powerCooldowns[player] or {}
	local lastUse = powerCooldowns[player][powerName]
	local now = os.clock()
	if lastUse and now - lastUse < POWER_COOLDOWN then
		return false
	end
	powerCooldowns[player][powerName] = now
	return true
end

-- VISAO: o assassino ve os inocentes atraves das paredes por
-- alguns segundos. O servidor so avisa o cliente DELE; o
-- destaque e desenhado localmente, entao nenhum outro jogador
-- ve nada. Bom para iniciante nao ficar sem achar ninguem.
local function monsterVision(player)
	if roles[player] ~= "MONSTRO" or states[player] ~= "NORMAL" then return end
	if isStunned(player) or monsterDefeated then return end
	if not cooldownReady(player, "Visao") then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "VisaoInocentes", VISION_TIME)
end

-- CORRER: assassino corre mais rapido por alguns segundos,
-- com rastro azul de velocidade atras dele.
local function monsterRun(player)
	if roles[player] ~= "MONSTRO" or states[player] ~= "NORMAL" then return end
	if isStunned(player) or monsterDefeated then return end
	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end
	if not cooldownReady(player, "Correr") then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "PoderAceito", "Correr")
	grantSpeedBoost(player, MONSTER_BOOST_TIME, MONSTER_BOOST_SPEED)
	addBlueTrail(player, MONSTER_BOOST_TIME)
end

-- PULO ALTO: unico poder do inocente. Impulso forte para cima,
-- bem mais alto que o pulo normal. So vale com o pe no chao,
-- para nao virar voo apertando sem parar.
local function victimHighJump(player)
	if roles[player] ~= "FUGITIVO" then return end
	if states[player] ~= "NORMAL" and states[player] ~= "FERIDO" then return end

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end
	-- Pe no chao? (FloorMaterial Air = esta no ar)
	if humanoid.FloorMaterial == Enum.Material.Air then return end
	if root.AssemblyLinearVelocity.Y > 8 then return end

	if not cooldownReady(player, "PuloAlto") then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "PoderAceito", "PuloAlto")

	local velocity = root.AssemblyLinearVelocity
	root.AssemblyLinearVelocity = Vector3.new(velocity.X, HIGH_JUMP_SPEED, velocity.Z)
end

-- RASTEIRA DEFENSIVA do inocente: desliza rapido para frente.
-- Se acertar o assassino no deslize, ele toma dano e fica
-- tonto/paralisado, dando tempo de fugir. O servidor confere
-- a distancia durante todo o deslize; acerto durante a
-- tontura nao renova o stun nem causa dano de novo.
local function victimTackle(player)
	if roles[player] ~= "FUGITIVO" then return end
	if states[player] ~= "NORMAL" and states[player] ~= "FERIDO" then return end
	if not monster or monsterDefeated then return end

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end
	if not cooldownReady(player, "Rasteira") then return end
	addMissionProgress(player, "UsouPoder", 1)
	powerEvent:FireClient(player, "PoderAceito", "Rasteira")

	local look = root.CFrame.LookVector
	local direction = Vector3.new(look.X, 0, look.Z)
	if direction.Magnitude < 0.01 then
		direction = Vector3.new(0, 0, -1)
	else
		direction = direction.Unit
	end
	local speed = if states[player] == "FERIDO"
		then TACKLE_SPEED_INJURED else TACKLE_SPEED

	local attachment = Instance.new("Attachment")
	attachment.Name = "RasteiraPonto"
	attachment.Parent = root
	local velocity = Instance.new("LinearVelocity")
	velocity.Name = "RasteiraVelocidade"
	velocity.Attachment0 = attachment
	velocity.RelativeTo = Enum.ActuatorRelativeTo.World
	velocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
	velocity.VectorVelocity = direction * speed
	velocity.MaxForce = 100000
	velocity.Parent = root

	local untilTime = os.clock() + TACKLE_TIME
	tacklingUntil[player] = untilTime
	applySpeed(player)

	task.spawn(function()
		local hitDone = false
		while os.clock() < untilTime and roundActive
			and player.Parent == Players do
			if monster and not hitDone and not isStunned(monster)
				and not monsterDefeated then
				local _, monsterRoot = getHumanoid(monster)
				local _, currentRoot = getHumanoid(player)
				if monsterRoot and currentRoot then
					local offset = monsterRoot.Position - currentRoot.Position
					if offset.Magnitude <= TACKLE_HIT_DISTANCE
						and math.abs(offset.Y) <= 5 then
						hitDone = true
						-- Protecao curtinha para conseguir fugir
						-- sem ser pego no mesmo encostao.
						tackleGraceUntil[player] = os.clock() + 0.8
						stunMonster(player)
						break
					end
				end
			end
			task.wait(0.03)
		end
		if velocity.Parent then velocity:Destroy() end
		if attachment.Parent then attachment:Destroy() end
		if tacklingUntil[player] == untilTime then
			tacklingUntil[player] = nil
		end
		if player.Parent == Players then
			applySpeed(player)
		end
	end)
end

powerEvent.OnServerEvent:Connect(function(player, powerName, extra)
	if type(powerName) ~= "string" then return end

	-- Escolha da skin do monstro (vale para a proxima vez que
	-- o jogador for o monstro; nao troca no meio da rodada).
	if powerName == "Skin:MascaradoDoLago" then
		player:SetAttribute("SkinMonstro", "MascaradoDoLago")
		dataDirty[player] = true
		showStatus(player, "Skin escolhida: Mascarado do Lago")
		return
	elseif powerName == "Skin:VerdeNatalino" then
		if player:GetAttribute("SkinVerdeDesbloqueada") == true then
			player:SetAttribute("SkinMonstro", "VerdeNatalino")
			dataDirty[player] = true
			showStatus(player, "Skin escolhida: Verde Natalino")
		else
			showStatus(player, "Verde Natalino e PREMIUM: desbloqueia na loja (em breve)!")
		end
		return
	end

	if not roundActive or not participants[player] then return end

	-- Segurar Shift/botao de correr: o cliente so avisa, o
	-- servidor gasta a estamina e decide a velocidade.
	if powerName == "EstaminaCorrer" then
		sprintHeld[player] = extra == true
			and states[player] ~= "CAIDO"
			and states[player] ~= "ELIMINADO"
			and not isStunned(player)
		return
	end

	-- Caido, eliminado e assassino tonto nao usam poder.
	if states[player] == "CAIDO" or states[player] == "ELIMINADO" then return end
	if isStunned(player) then return end

	if powerName == "Visao" then
		monsterVision(player)
	elseif powerName == "Correr" then
		monsterRun(player)
	elseif powerName == "PuloAlto" then
		victimHighJump(player)
	elseif powerName == "Rasteira" then
		victimTackle(player)
	end
end)

-- ==========================================
-- LOOP PRINCIPAL DAS RODADAS
-- ==========================================
while true do
	-- Limpeza completa antes de cada rodada.
	roundActive = false
	monster = nil
	monsterDefeated = false
	clearRoundConnections()
	resetGenerators()
	table.clear(participants)
	table.clear(roles)
	table.clear(states)
	table.clear(rescuedOnce)
	table.clear(powerCooldowns)
	table.clear(stunnedUntil)
	table.clear(tacklingUntil)
	table.clear(tackleGraceUntil)
	table.clear(sprintHeld)
	table.clear(sprintActive)

	for _, player in ipairs(Players:GetPlayers()) do
		resetPlayer(player)
		teleport(player, lobbyPosition)
	end

	while #Players:GetPlayers() < MIN_PLAYERS do
		broadcast("AGUARDANDO " .. MIN_PLAYERS .. " JOGADORES...", true)
		task.wait(2)
	end

	for seconds = INTERMISSION, 1, -1 do
		broadcast("PROXIMA RODADA EM " .. seconds .. " SEGUNDOS!", true)
		task.wait(1)
	end

	local playerList = Players:GetPlayers()

	if #playerList >= MIN_PLAYERS then
		-- Sorteia o monstro. Os outros sao fugitivos.
		monster = playerList[math.random(1, #playerList)]
		monsterDefeated = false
		roundActive = true
		resetGenerators()

		for i, player in ipairs(playerList) do
			-- Missoes de partida comecam do zero a cada rodada.
			if missionState[player] then
				for _, def in ipairs(MISSION_DEFS) do
					if def.Tipo == "Partida" then
						missionState[player].Partida[def.Id] =
							{ Progresso = 0, Concluida = false }
					end
				end
			end
			addMissionProgress(player, "JogouRodada", 1)
			participants[player] = true
			rescuedOnce[player] = false
			player:SetAttribute("JaResgatado", false)
			setState(player, "NORMAL")

			if player == monster then
				setRole(player, "MONSTRO")
				setHealth(player, HEALTH_MONSTER, HEALTH_MONSTER)
			else
				setRole(player, "FUGITIVO")
				setHealth(player, HEALTH_VICTIM, HEALTH_VICTIM)
			end
			resetStamina(player, STAMINA_MAX)
			stunnedUntil[player] = nil
			tacklingUntil[player] = nil
			tackleGraceUntil[player] = nil

			teleport(player, arenaPositions[((i - 1) % #arenaPositions) + 1])
			applyHealth(player)
			applySpeed(player)
		end

		-- Visual do monstro conforme a skin escolhida no lobby.
		applyMonsterSkin(monster)
		applySpeed(monster)

		-- Morte fora das regras (queda etc.): fugitivo e
		-- eliminado; se o assassino morrer, inocentes vencem.
		-- Normalmente nao acontece, porque o servidor trava a
		-- vida nos pontos dele e nunca deixa o Humanoid zerar.
		for player in pairs(participants) do
			local humanoid = getHumanoid(player)
			if humanoid then
				table.insert(roundConnections, humanoid.Died:Connect(function()
					if not roundActive then return end
					if roles[player] == "FUGITIVO"
						and states[player] ~= "ELIMINADO" then
						eliminate(player, player.Name .. " foi eliminado!")
					elseif roles[player] == "MONSTRO" then
						monsterDefeated = true
					end
				end))
			end
		end

		task.wait(2)
		connectMonsterTouch()
		broadcast(monster.Name .. " E O MONSTRO! FUJAM!", true)

		local winner = nil
		local monsterDown = false

		for seconds = ROUND_TIME, 1, -1 do
			-- Vida do assassino zerou: inocentes vencem.
			if monsterDefeated then
				winner = "FUGITIVOS"
				monsterDown = true
				break
			end
			-- Monstro saiu do jogo: fugitivos vencem.
			if not monster or monster.Parent ~= Players then
				winner = "FUGITIVOS"
				break
			end

			local alive, down = countFugitives()

			-- Nao sobrou fugitivo vivo nem caido: monstro vence.
			-- Caido conta como ainda no jogo ate ser eliminado.
			if alive == 0 and down == 0 then
				winner = "MONSTRO"
				break
			end

			broadcast("TEMPO: " .. seconds .. "s | VIVOS: " .. alive
				.. " | CAIDOS: " .. down)
			-- Cada segundo vivo conta para a missao de sobreviver.
			for player in pairs(participants) do
				if roles[player] == "FUGITIVO"
					and (states[player] == "NORMAL" or states[player] == "FERIDO") then
					addMissionProgress(player, "SobreviveuSegundo", 1)
				end
			end
			task.wait(1)
		end

		-- Tempo acabou com fugitivo vivo (ou caido): fugitivos vencem.
		if not winner then
			winner = "FUGITIVOS"
		end

		roundActive = false
		clearRoundConnections()

		if winner == "FUGITIVOS" and monsterDown then
			broadcast("O ASSASSINO CAIU! OS INOCENTES VENCERAM!", true)
		elseif winner == "FUGITIVOS" then
			broadcast("OS FUGITIVOS SOBREVIVERAM!", true)
		else
			broadcast("O MONSTRO VENCEU!", true)
		end

		-- Recompensas em moedas + missoes de fim de rodada.
		for player in pairs(participants) do
			if player.Parent == Players then
				if winner == "FUGITIVOS" and roles[player] == "FUGITIVO"
					and (states[player] == "NORMAL" or states[player] == "FERIDO"
						or (monsterDown and states[player] == "CAIDO")) then
					reward(player, COINS_SURVIVOR)
					addMissionProgress(player, "SobreviveuRodada", 1)
					addMissionProgress(player, "VenceuRodada", 1)
					if rescuedOnce[player] then
						addMissionProgress(player, "ResgatadoSobreviveu", 1)
					end
				elseif winner == "MONSTRO" and roles[player] == "MONSTRO" then
					reward(player, COINS_MONSTER_WIN)
					addMissionProgress(player, "VenceuMonstro", 1)
					addMissionProgress(player, "VenceuRodada", 1)
				end
				sendMissions(player)
			end
		end

		task.wait(5)

		-- Volta todo mundo para o lobby, limpo para a proxima rodada.
		for _, player in ipairs(Players:GetPlayers()) do
			resetPlayer(player)
			teleport(player, lobbyPosition)
		end
	end
end
