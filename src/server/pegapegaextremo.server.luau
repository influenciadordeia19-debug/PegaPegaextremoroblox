
-- ==========================================
-- PEGA-PEGA EXTREMO
-- EXTREMO GAME BR SP
-- VERSAO 0.2
-- ServerScriptService
-- ==========================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local INTERMISSION = 15
local ROUND_TIME = 180
local MIN_PLAYERS = 2

local GREEN = Color3.fromRGB(85, 190, 105)
local BLUE = Color3.fromRGB(45, 155, 230)
local YELLOW = Color3.fromRGB(255, 210, 65)
local RED = Color3.fromRGB(235, 75, 85)
local PURPLE = Color3.fromRGB(155, 90, 220)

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

local roles = {}
local tagConnections = {}
local roundActive = false
local status = "Preparando o jogo..."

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

-- INTERFACE SIMPLES
local function showStatus(player, message)
	
	local gui = player:FindFirstChild("PlayerGui")
	if not gui then return end

	local screen = gui:FindFirstChild("PegaPegaHUD")
	if not screen then
		screen = Instance.new("ScreenGui")
		screen.Name = "PegaPegaHUD"
		screen.ResetOnSpawn = false
		screen.Parent = gui
		
		local title = screen:FindFirstChild("GameTitle")
		if not title then
			title = Instance.new("TextLabel")
			title.Name = "GameTitle"
			title.Size = UDim2.new(0.6, 0, 0, 40)
			title.Position = UDim2.new(0.2, 0, 0, 0)
			title.BackgroundTransparency = 1
			title.Text = "PEGA-PEGA EXTREMO"
			title.TextColor3 = Color3.fromRGB(255, 210, 50)
			title.Font = Enum.Font.GothamBlack
			title.TextScaled = true
			title.Parent = screen
		end
		local title = screen:FindFirstChild("GameTitle")
if not title then
    title = Instance.new("TextLabel")
    title.Name = "GameTitle"
    title.Size = UDim2.new(0.6, 0, 0, 40)
    title.Position = UDim2.new(0.2, 0, 0, 5)
    title.BackgroundTransparency = 1
    title.Text = "PEGA-PEGA EXTREMO"
    title.TextColor3 = Color3.fromRGB(255, 210, 50)
    title.Font = Enum.Font.GothamBlack
    title.TextScaled = true
    title.Parent = screen
end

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
	status = message
	for _, player in ipairs(Players:GetPlayers()) do
		showStatus(player, message)
	end
end

-- MOEDAS
local function setupPlayer(player)
	local stats = Instance.new("Folder")
	stats.Name = "leaderstats"
	stats.Parent = player

	local coins = Instance.new("IntValue")
	coins.Name = "Moedas"
	coins.Value = 0
	coins.Parent = stats

	player.CharacterAdded:Connect(function(character)
		local root = character:WaitForChild("HumanoidRootPart", 10)
		if root then
			task.wait(0.2)
			if not roundActive then
				character:PivotTo(CFrame.new(lobbyPosition))
			end
		end
	end)

	if player.Character then
		task.defer(function()
			if player.Character then
				player.Character:PivotTo(CFrame.new(lobbyPosition))
			end
		end)
	end
end

Players.PlayerAdded:Connect(setupPlayer)

for _, player in ipairs(Players:GetPlayers()) do
	if not player:FindFirstChild("leaderstats") then
		setupPlayer(player)
	end
end

local function reward(player, amount)
	local stats = player:FindFirstChild("leaderstats")
	local coins = stats and stats:FindFirstChild("Moedas")
	if coins then coins.Value += amount end
end

-- TELETRANSPORTE
local function teleport(player, position)
	local character = player.Character
	if not character then
		character = player.CharacterAdded:Wait()
	end

	local root = character:WaitForChild("HumanoidRootPart", 10)
	if root then
		character:PivotTo(CFrame.new(position))
		root.AssemblyLinearVelocity = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
	end
end

-- REMOVER CONEXOES ANTIGAS
local function clearTagConnections()
	for _, connection in pairs(tagConnections) do
		connection:Disconnect()
	end
	table.clear(tagConnections)
end

local function countRunners()
	local count = 0
	for player, role in pairs(roles) do
		if player.Parent == Players and role == "FUGITIVO" then
			count += 1
		end
	end
	return count
end

-- SISTEMA DE PEGAR
local function connectTagger(player)
	local character = player.Character
	if not character then return end

	local function onTouch(hit)
		if not roundActive then return end
		if roles[player] ~= "PEGADOR" then return end

		local targetCharacter = hit:FindFirstAncestorOfClass("Model")
		if not targetCharacter then return end

		local target = Players:GetPlayerFromCharacter(targetCharacter)
		if not target or target == player then return end
		if roles[target] ~= "FUGITIVO" then return end

		roles[target] = "PEGADOR"
		broadcast(target.Name .. " foi pego! Agora e PEGADOR!")

		connectTagger(target)
	end

	for _, object in ipairs(character:GetDescendants()) do
		if object:IsA("BasePart") then
			table.insert(tagConnections,
				object.Touched:Connect(onTouch))
		end
	end
end

-- LOOP PRINCIPAL
while true do
	roundActive = false
	clearTagConnections()
	table.clear(roles)

	for _, player in ipairs(Players:GetPlayers()) do
		teleport(player, lobbyPosition)
	end

	while #Players:GetPlayers() < MIN_PLAYERS do
		broadcast("AGUARDANDO 2 JOGADORES...")
		task.wait(2)
	end

	for seconds = INTERMISSION, 1, -1 do
		broadcast("PROXIMA RODADA EM " .. seconds .. " SEGUNDOS!")
		task.wait(1)
	end

	local participants = Players:GetPlayers()

	if #participants >= MIN_PLAYERS then
		roundActive = true

		local seeker = participants[math.random(1, #participants)]

		for i, player in ipairs(participants) do
			if player == seeker then
				roles[player] = "PEGADOR"
			else
				roles[player] = "FUGITIVO"
			end

			teleport(player, arenaPositions[((i - 1) %
				#arenaPositions) + 1])
		end

		task.wait(2)
		connectTagger(seeker)

		broadcast(seeker.Name .. " E O PEGADOR! FUJAM!")

		local winner = nil

		for seconds = ROUND_TIME, 1, -1 do
			local runners = countRunners()

			if runners == 0 then
				winner = "PEGADORES"
				break
			end

			broadcast("TEMPO: " .. seconds ..
				"s | FUGITIVOS: " .. runners)

			task.wait(1)
		end

		if not winner then
			winner = "FUGITIVOS"
		end

		roundActive = false
		clearTagConnections()

		if winner == "FUGITIVOS" then
			broadcast("OS FUGITIVOS VENCERAM!")
		else
			broadcast("OS PEGADORES VENCERAM!")
		end

		for player, role in pairs(roles) do
			if player.Parent == Players then
				if winner == "FUGITIVOS" and role == "FUGITIVO" then
					reward(player, 100)
				elseif winner == "PEGADORES" and role == "PEGADOR" then
					reward(player, 50)
				end
			end
		end

		task.wait(5)

		for _, player in ipairs(Players:GetPlayers()) do
			roles[player] = nil
			teleport(player, lobbyPosition)
		end
	end
end
