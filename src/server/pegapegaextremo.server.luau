-- ==========================================
-- PEGA-PEGA EXTREMO
-- EXTREMO GAME BR SP
-- VERSAO 0.3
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

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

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
local SPEED_SPRINT = 24 -- correr rapido da vitima
local SPEED_SPRINT_INJURED = 18 -- ferido correndo ainda e mais lento

local DASH_COOLDOWN = 6 -- recarga da rasteira do monstro
local DASH_SPEED = 55 -- velocidade do deslize da rasteira
local DASH_TIME = 0.35 -- quanto tempo dura o deslize
local SPRINT_COOLDOWN = 8 -- recarga do correr rapido
local SPRINT_TIME = 3 -- quanto tempo dura o correr rapido

local COINS_SURVIVOR = 100 -- fugitivo vivo no fim do tempo
local COINS_MONSTER_WIN = 150 -- monstro que elimina todo mundo
local COINS_RESCUE = 25 -- bonus para quem resgata um companheiro

local GREEN = Color3.fromRGB(85, 190, 105)
local BLUE = Color3.fromRGB(45, 155, 230)
local YELLOW = Color3.fromRGB(255, 210, 65)
local RED = Color3.fromRGB(235, 75, 85)
local PURPLE = Color3.fromRGB(155, 90, 220)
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

-- ==========================================
-- MAPA (igual ao da versao 0.2)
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

-- PLACA
local function sign(message, pos, color)
	local p = part("Placa", Vector3.new(28, 10, 2), pos, color)

	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.CanvasSize = Vector2.new(800, 300)
	gui.Parent = p

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = message
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextStrokeTransparency = 0
	label.Font = Enum.Font.GothamBlack
	label.TextScaled = true
	label.Parent = gui
end

-- ARENA
part("Chao da Arena", Vector3.new(220, 4, 220),
	Vector3.new(0, -2, 0), GREEN, Enum.Material.Grass)

-- PAREDES
part("Parede Norte", Vector3.new(220, 20, 4),
	Vector3.new(0, 10, -112), BLUE)

part("Parede Sul", Vector3.new(220, 20, 4),
	Vector3.new(0, 10, 112), BLUE)

part("Parede Leste", Vector3.new(4, 20, 220),
	Vector3.new(112, 10, 0), BLUE)

part("Parede Oeste", Vector3.new(4, 20, 220),
	Vector3.new(-112, 10, 0), BLUE)

-- OBSTACULOS
part("Bloco Amarelo", Vector3.new(18, 12, 18),
	Vector3.new(-45, 6, -40), YELLOW)

part("Bloco Azul", Vector3.new(18, 16, 18),
	Vector3.new(45, 8, -40), BLUE)

part("Bloco Vermelho", Vector3.new(22, 10, 16),
	Vector3.new(-45, 5, 45), RED)

part("Bloco Roxo", Vector3.new(18, 14, 18),
	Vector3.new(45, 7, 45), PURPLE)

part("Plataforma Central", Vector3.new(30, 3, 30),
	Vector3.new(0, 3, 0), YELLOW)

part("Plataforma Alta", Vector3.new(28, 3, 18),
	Vector3.new(0, 12, -70), PURPLE)

local ramp = part("Rampa", Vector3.new(18, 2, 35),
	Vector3.new(0, 5, -42), BLUE)
ramp.CFrame = CFrame.new(0, 5, -42) *
	CFrame.Angles(math.rad(-12), 0, 0)

-- ARVORES
local function tree(x, z)
	part("Tronco", Vector3.new(4, 12, 4),
		Vector3.new(x, 6, z),
		Color3.fromRGB(120, 75, 40))

	part("Copa", Vector3.new(15, 15, 15),
		Vector3.new(x, 16, z), GREEN,
		Enum.Material.Grass, Enum.PartType.Ball)
end

for _, pos in ipairs({
	{-85,-85}, {-85,85}, {85,-85}, {85,85},
	{-90,0}, {90,0}, {0,90}, {0,-90}
	}) do
	tree(pos[1], pos[2])
end

-- LOBBY
part("Chao do Lobby", Vector3.new(110, 4, 110),
	Vector3.new(300, -2, 0), BLUE)

part("Palco", Vector3.new(35, 3, 20),
	Vector3.new(300, 3, -25), YELLOW)

sign("PEGA-PEGA EXTREMO!", Vector3.new(300, 12, -48), RED)
sign("AGUARDE A PROXIMA RODADA", Vector3.new(300, 12, 48), PURPLE)

-- POSICOES
local lobbyPosition = Vector3.new(300, 4, 0)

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
-- INTERFACE (HUD) - titulo e faixa de status da 0.2
-- ==========================================
local function showStatus(player, message)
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
		title.Size = UDim2.new(0.6, 0, 0, 40)
		title.Position = UDim2.new(0.2, 0, 0, 5)
		title.BackgroundTransparency = 1
		title.Text = "PEGA-PEGA EXTREMO"
		title.TextColor3 = Color3.fromRGB(255, 210, 50)
		title.Font = Enum.Font.GothamBlack
		title.TextScaled = true
		title.Parent = screen

		local label = Instance.new("TextLabel")
		label.Name = "Status"
		label.Size = UDim2.new(0.45, 0, 0, 45)
		label.Position = UDim2.new(0.275, 0, 0.09, 0)
		label.BackgroundColor3 = Color3.fromRGB(25, 30, 45)
		label.BackgroundTransparency = 0.15
		label.TextColor3 = Color3.new(1, 1, 1)
		label.TextStrokeTransparency = 0.5
		label.Font = Enum.Font.GothamBlack
		label.TextScaled = true
		label.Parent = screen

		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 15)
		corner.Parent = label

		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(255, 210, 50)
		stroke.Thickness = 3
		stroke.Parent = label
	end

	screen.Status.Text = message
end

local function broadcast(message)
	for _, player in ipairs(Players:GetPlayers()) do
		showStatus(player, message)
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
local sprintUntil = {} -- [player] = quando acaba o correr rapido
local powerCooldowns = {} -- [player] = { Rasteira = tempo, Correr = tempo }
local originalColors = {} -- [player] = cores originais do corpo (para restaurar)
local roundConnections = {} -- conexoes de toque/morte da rodada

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

local function reward(player, amount)
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	if coins then coins.Value += amount end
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
	if state == "CAIDO" then
		humanoid.WalkSpeed = 0
		humanoid.JumpPower = 0
		humanoid.JumpHeight = 0
		return
	end
	-- ELIMINADO fica no lobby e pode andar normalmente por la.

	humanoid.JumpPower = 50
	humanoid.JumpHeight = 7.2

	local sprinting = sprintUntil[player] and os.clock() < sprintUntil[player]
	if roles[player] == "MONSTRO" then
		humanoid.WalkSpeed = SPEED_MONSTER
	elseif state == "FERIDO" then
		humanoid.WalkSpeed = if sprinting then SPEED_SPRINT_INJURED else SPEED_INJURED
	elseif sprinting then
		humanoid.WalkSpeed = SPEED_SPRINT
	else
		humanoid.WalkSpeed = SPEED_NORMAL
	end
end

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
	highlight.FillColor = color
	highlight.FillTransparency = 0.5
	highlight.OutlineColor = color
	highlight.OutlineTransparency = 0
	highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	highlight.Parent = character
end

-- Escurece o corpo do monstro guardando as cores originais,
-- para devolver o avatar do jeitinho que estava depois.
local function darkenBody(player)
	local character = player.Character
	if not character then return end

	local saved = {}
	for _, object in ipairs(character:GetDescendants()) do
		if object:IsA("BasePart") and object.Name ~= "HumanoidRootPart" then
			saved[object] = object.Color
			object.Color = DARK
		end
	end
	originalColors[player] = saved
end

local function restoreBody(player)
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

	for _, name in ipairs({ "ResgatePrompt", "BarraDeVida", "DestaquePegaPega" }) do
		local object = character:FindFirstChild(name, true)
		if object then object:Destroy() end
	end
end

local function resetPlayer(player)
	downTokens[player] = (downTokens[player] or 0) + 1
	sprintUntil[player] = nil
	rescuedOnce[player] = nil
	player:SetAttribute("JaResgatado", false)

	clearDownEffects(player)
	restoreBody(player)
	setLimp(player, false)

	local humanoid, root = getHumanoid(player)
	if humanoid then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
		humanoid.MaxHealth = 100
		humanoid.Health = 100
	end
	if root then
		root.Anchored = false
	end

	setRole(player, "NENHUM")
	setState(player, "NORMAL")
	applySpeed(player)
end

-- ==========================================
-- MOEDAS E ENTRADA DO JOGADOR
-- ==========================================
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
	participants[player] = nil
	roles[player] = nil
	states[player] = nil
	rescuedOnce[player] = nil
	downTokens[player] = nil
	sprintUntil[player] = nil
	powerCooldowns[player] = nil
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
	sprintUntil[player] = nil

	clearDownEffects(player)
	setLimp(player, false)

	local humanoid, root = getHumanoid(player)
	if humanoid then
		humanoid.PlatformStand = false
		humanoid.AutoRotate = true
		humanoid.MaxHealth = 100
		humanoid.Health = 100
	end
	if root then
		root.Anchored = false
	end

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
	-- Metade da vida: MaxHealth 50 impede "curar" de volta para 100.
	targetHumanoid.MaxHealth = 50
	targetHumanoid.Health = 50

	applySpeed(target)
	reward(rescuer, COINS_RESCUE)
	broadcast(rescuer.Name .. " resgatou " .. target.Name .. "! (+" .. COINS_RESCUE .. " moedas)")
end

-- ==========================================
-- DERRUBAR A VITIMA (primeira captura)
-- ==========================================
local function knockDown(player)
	setState(player, "CAIDO")
	sprintUntil[player] = nil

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
	if roles[target] ~= "FUGITIVO" then return end
	if states[target] == "CAIDO" or states[target] == "ELIMINADO" then return end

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
-- A conferencia de distancia ajuda na rasteira, que e muito rapida
-- e as vezes "atravessa" a vitima sem disparar o toque.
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

	for _, object in ipairs(monster.Character:GetDescendants()) do
		if object:IsA("BasePart") then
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
-- PODERES (validados no servidor)
-- O cliente so pede: "Rasteira" ou "Correr".
-- O pulo duplo fica no cliente, porque e movimento do proprio jogador.
-- ==========================================
local function cooldownReady(player, powerName, cooldown)
	powerCooldowns[player] = powerCooldowns[player] or {}
	local lastUse = powerCooldowns[player][powerName]
	local now = os.clock()
	if lastUse and now - lastUse < cooldown then
		return false
	end
	powerCooldowns[player][powerName] = now
	return true
end

-- RASTEIRA: o monstro desliza rapidinho para frente.
local function monsterDash(player)
	if roles[player] ~= "MONSTRO" or states[player] ~= "NORMAL" then return end
	if not cooldownReady(player, "Rasteira", DASH_COOLDOWN) then return end

	local humanoid, root = getHumanoid(player)
	if not humanoid or not root then return end

	-- Direcao do deslize: para onde o monstro esta olhando (sem voar).
	local look = root.CFrame.LookVector
	local direction = Vector3.new(look.X, 0, look.Z)
	if direction.Magnitude < 0.01 then
		direction = Vector3.new(0, 0, -1)
	end
	direction = direction.Unit

	-- LinearVelocity empurra o personagem na direcao escolhida.
	local attachment = Instance.new("Attachment")
	attachment.Name = "RasteiraAnexo"
	attachment.Parent = root

	local velocity = Instance.new("LinearVelocity")
	velocity.Name = "RasteiraVelocidade"
	velocity.Attachment0 = attachment
	velocity.RelativeTo = Enum.ActuatorRelativeTo.World
	velocity.MaxForce = 100000
	velocity.VectorVelocity = direction * DASH_SPEED
	velocity.Parent = root

	-- A captura continua valendo durante a rasteira (toque + distancia).
	task.delay(DASH_TIME, function()
		if velocity.Parent then velocity:Destroy() end
		if attachment.Parent then attachment:Destroy() end
	end)
end

-- CORRER RAPIDO: a vitima corre mais rapido por alguns segundos.
local function victimSprint(player)
	if roles[player] ~= "FUGITIVO" then return end
	if states[player] ~= "NORMAL" and states[player] ~= "FERIDO" then return end
	if not cooldownReady(player, "Correr", SPRINT_COOLDOWN) then return end

	sprintUntil[player] = os.clock() + SPRINT_TIME
	applySpeed(player)

	task.delay(SPRINT_TIME, function()
		-- Volta para a velocidade certa do estado atual.
		if sprintUntil[player] and os.clock() >= sprintUntil[player] then
			sprintUntil[player] = nil
			applySpeed(player)
		end
	end)
end

powerEvent.OnServerEvent:Connect(function(player, powerName)
	if not roundActive or not participants[player] then return end
	if type(powerName) ~= "string" then return end
	-- Caido e eliminado nao usam poder.
	if states[player] == "CAIDO" or states[player] == "ELIMINADO" then return end

	if powerName == "Rasteira" then
		monsterDash(player)
	elseif powerName == "Correr" then
		victimSprint(player)
	end
end)

-- ==========================================
-- LOOP PRINCIPAL DAS RODADAS
-- ==========================================
while true do
	-- Limpeza completa antes de cada rodada.
	roundActive = false
	monster = nil
	clearRoundConnections()
	table.clear(participants)
	table.clear(roles)
	table.clear(states)
	table.clear(rescuedOnce)
	table.clear(sprintUntil)
	table.clear(powerCooldowns)

	for _, player in ipairs(Players:GetPlayers()) do
		resetPlayer(player)
		teleport(player, lobbyPosition)
	end

	while #Players:GetPlayers() < MIN_PLAYERS do
		broadcast("AGUARDANDO " .. MIN_PLAYERS .. " JOGADORES...")
		task.wait(2)
	end

	for seconds = INTERMISSION, 1, -1 do
		broadcast("PROXIMA RODADA EM " .. seconds .. " SEGUNDOS!")
		task.wait(1)
	end

	local playerList = Players:GetPlayers()

	if #playerList >= MIN_PLAYERS then
		-- Sorteia o monstro. Os outros sao fugitivos.
		monster = playerList[math.random(1, #playerList)]
		roundActive = true

		for i, player in ipairs(playerList) do
			participants[player] = true
			rescuedOnce[player] = false
			player:SetAttribute("JaResgatado", false)
			setState(player, "NORMAL")

			if player == monster then
				setRole(player, "MONSTRO")
			else
				setRole(player, "FUGITIVO")
			end

			teleport(player, arenaPositions[((i - 1) % #arenaPositions) + 1])
			applySpeed(player)
		end

		-- Visual do monstro: corpo escuro + destaque vermelho.
		darkenBody(monster)
		setHighlight(monster, RED)
		applySpeed(monster)

		-- Se um fugitivo morrer de outro jeito (queda, etc.), elimina.
		for player in pairs(participants) do
			local humanoid = getHumanoid(player)
			if humanoid then
				table.insert(roundConnections, humanoid.Died:Connect(function()
					if roundActive and roles[player] == "FUGITIVO"
						and states[player] ~= "ELIMINADO" then
						eliminate(player, player.Name .. " foi eliminado!")
					end
				end))
			end
		end

		task.wait(2)
		connectMonsterTouch()
		broadcast(monster.Name .. " E O MONSTRO! FUJAM!")

		local winner = nil

		for seconds = ROUND_TIME, 1, -1 do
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
			task.wait(1)
		end

		-- Tempo acabou com fugitivo vivo (ou caido): fugitivos vencem.
		if not winner then
			winner = "FUGITIVOS"
		end

		roundActive = false
		clearRoundConnections()

		if winner == "FUGITIVOS" then
			broadcast("OS FUGITIVOS SOBREVIVERAM!")
		else
			broadcast("O MONSTRO VENCEU!")
		end

		-- Recompensas em moedas.
		for player in pairs(participants) do
			if player.Parent == Players then
				if winner == "FUGITIVOS" and roles[player] == "FUGITIVO"
					and (states[player] == "NORMAL" or states[player] == "FERIDO") then
					reward(player, COINS_SURVIVOR)
				elseif winner == "MONSTRO" and roles[player] == "MONSTRO" then
					reward(player, COINS_MONSTER_WIN)
				end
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
