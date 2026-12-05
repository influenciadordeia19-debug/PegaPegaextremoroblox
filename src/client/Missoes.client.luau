-- ==========================================
-- PEGA-PEGA EXTREMO - MISSOES E SKINS (cliente)
-- VERSAO 0.5
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Direcao de arte: TERROR de verdade. Interface limpa,
-- bonita e escura, vermelho contido, letra forte e legivel.
-- Painel de missoes pequeno e recolhivel, aviso curto,
-- escolha de monstro discreta. Pouco texto, mais jogo.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local missionsEvent = ReplicatedStorage:WaitForChild("MissoesEvento")
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

local gui = Instance.new("ScreenGui")
gui.Name = "MissoesHUD"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local function rounded(object, radius)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, radius)
	corner.Parent = object
end

local PANEL_COLOR = Color3.fromRGB(14, 13, 18)

-- ==========================================
-- PAINEL DE MISSOES (pequeno, recolhivel)
-- Aberto no lobby, fechado sozinho na partida.
-- ==========================================
local panel = Instance.new("Frame")
panel.Name = "PainelMissoes"
panel.Size = UDim2.new(0, 198, 0, 104)
panel.Position = UDim2.new(0, 10, 0, 52)
panel.BackgroundColor3 = PANEL_COLOR
panel.BackgroundTransparency = 0.18
panel.BorderSizePixel = 0
panel.Parent = gui
rounded(panel, 8)

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(150, 44, 52)
panelStroke.Thickness = 2
panelStroke.Parent = panel

local header = Instance.new("TextButton")
header.Name = "CabecalhoMissoes"
header.Size = UDim2.new(1, 0, 0, 26)
header.BackgroundTransparency = 1
header.Text = "MISSOES  ▾"
header.TextColor3 = Color3.fromRGB(238, 232, 222)
header.Font = Enum.Font.GothamBlack
header.TextSize = 12
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = panel

local rows = {}
for i = 1, 3 do
	local row = Instance.new("TextLabel")
	row.Name = "Missao" .. i
	row.Size = UDim2.new(1, -14, 0, 24)
	row.Position = UDim2.new(0, 7, 0, 27 + (i - 1) * 25)
	row.BackgroundTransparency = 1
	row.Text = "..."
	row.TextColor3 = Color3.new(1, 1, 1)
	row.TextStrokeTransparency = 0.65
	row.Font = Enum.Font.GothamBold
	row.TextSize = 11
	row.LineHeight = 1
	row.TextXAlignment = Enum.TextXAlignment.Left
	row.TextYAlignment = Enum.TextYAlignment.Top
	row.TextWrapped = true
	row.Parent = panel
	rows[i] = row
end

local panelOpen = true
local function setPanelOpen(open)
	panelOpen = open
	for _, row in ipairs(rows) do
		row.Visible = open
	end
	panel.Size = UDim2.new(0, 198, 0, if open then 104 else 26)
	header.Text = if open then "MISSOES  ▾" else "MISSOES  ▸"
end

header.MouseButton1Click:Connect(function()
	setPanelOpen(not panelOpen)
end)

-- Aviso curto quando uma missao completa.
local toast = Instance.new("TextLabel")
toast.Name = "AvisoMissao"
toast.Size = UDim2.new(0, 300, 0, 34)
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 0, 48)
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
	task.delay(3, function()
		if toastToken == token then
			toast.Visible = false
		end
	end)
end

-- O servidor manda a lista pronta; aqui so desenhamos.
missionsEvent.OnClientEvent:Connect(function(action, data)
	if action == "Lista" and type(data) == "table" then
		for i, row in ipairs(rows) do
			local mission = data[i]
			if mission then
				local tag = if mission.Tipo == "Diaria" then "[DIA] " else ""
				row.Text = tag .. mission.Titulo .. "  "
					.. mission.Progresso .. "/" .. mission.Meta
					.. "  +" .. mission.Recompensa
				row.TextColor3 = if mission.Concluida
					then Color3.fromRGB(140, 255, 160)
					else Color3.new(1, 1, 1)
			else
				row.Text = ""
			end
		end
	elseif action == "Completou" and type(data) == "table" then
		showToast("+" .. tostring(data.Recompensa) .. " moedas")
	end
end)

-- ==========================================
-- ESCOLHA DA SKIN DO MONSTRO (so no lobby, discreta)
-- Personagens ORIGINAIS nossos, sem copiar filme nenhum.
-- ==========================================
local skinPanel = Instance.new("Frame")
skinPanel.Name = "PainelSkins"
skinPanel.Size = UDim2.new(0, 198, 0, 96)
skinPanel.Position = UDim2.new(0, 10, 1, -106)
skinPanel.BackgroundColor3 = PANEL_COLOR
skinPanel.BackgroundTransparency = 0.18
skinPanel.BorderSizePixel = 0
skinPanel.Parent = gui
rounded(skinPanel, 8)

local skinStroke = Instance.new("UIStroke")
skinStroke.Color = Color3.fromRGB(150, 44, 52)
skinStroke.Thickness = 2
skinStroke.Parent = skinPanel

local skinTitle = Instance.new("TextLabel")
skinTitle.Size = UDim2.new(1, -14, 0, 20)
skinTitle.Position = UDim2.new(0, 7, 0, 3)
skinTitle.BackgroundTransparency = 1
skinTitle.Text = "SEU MONSTRO"
skinTitle.TextColor3 = Color3.fromRGB(238, 232, 222)
skinTitle.Font = Enum.Font.GothamBlack
skinTitle.TextSize = 12
skinTitle.TextXAlignment = Enum.TextXAlignment.Left
skinTitle.Parent = skinPanel

local function skinButton(name, text, y, color)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(1, -14, 0, 31)
	button.Position = UDim2.new(0, 7, 0, y)
	button.BackgroundColor3 = color
	button.BackgroundTransparency = 0.1
	button.Text = text
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextStrokeTransparency = 0.5
	button.Font = Enum.Font.GothamBlack
	button.TextSize = 11
	button.AutoButtonColor = true
	button.Parent = skinPanel
	rounded(button, 9)
	return button
end

local maskedButton = skinButton("SkinMascarado", "Mascarado do Lago (GRATIS)",
	24, Color3.fromRGB(34, 32, 42))
local greenButton = skinButton("SkinVerde", "Verde Natalino (PREMIUM)",
	59, Color3.fromRGB(24, 48, 32))

maskedButton.MouseButton1Click:Connect(function()
	powerEvent:FireServer("Skin:MascaradoDoLago")
end)

greenButton.MouseButton1Click:Connect(function()
	-- O servidor confere se esta desbloqueado.
	powerEvent:FireServer("Skin:VerdeNatalino")
end)

-- Marca a skin escolhida; painel de skins so no lobby e
-- painel de missoes recolhe sozinho quando a partida comeca.
local function refreshPanels()
	local chosen = player:GetAttribute("SkinMonstro")
	local unlocked = player:GetAttribute("SkinVerdeDesbloqueada") == true
	local role = player:GetAttribute("Papel")
	local inLobby = role == "NENHUM" or role == nil

	maskedButton.Text = (if chosen == "MascaradoDoLago" then "✓ " else "")
		.. "Mascarado do Lago (GRATIS)"
	greenButton.Text = (if chosen == "VerdeNatalino" then "✓ " else "")
		.. "Verde Natalino "
		.. (if unlocked then "(PREMIUM)" else "(BLOQUEADO)")

	skinPanel.Visible = inLobby
	setPanelOpen(inLobby)
end

player:GetAttributeChangedSignal("SkinMonstro"):Connect(refreshPanels)
player:GetAttributeChangedSignal("SkinVerdeDesbloqueada"):Connect(refreshPanels)
player:GetAttributeChangedSignal("Papel"):Connect(refreshPanels)
refreshPanels()
