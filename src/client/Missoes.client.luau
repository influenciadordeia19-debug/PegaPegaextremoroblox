-- ==========================================
-- PEGA-PEGA EXTREMO - MISSOES E SKINS (cliente)
-- VERSAO 0.4
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Mostra o painel compacto de missoes (canto esquerdo, sem poluir
-- a tela do celular) e os botoes de escolha da skin do monstro
-- enquanto o jogador esta no lobby. Quem valida tudo e o servidor.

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

-- ==========================================
-- PAINEL DE MISSOES (3 ativas, canto esquerdo)
-- ==========================================
local panel = Instance.new("Frame")
panel.Name = "PainelMissoes"
panel.Size = UDim2.new(0, 230, 0, 132)
panel.Position = UDim2.new(0, 10, 0, 110)
panel.BackgroundColor3 = Color3.fromRGB(20, 18, 38)
panel.BackgroundTransparency = 0.2
panel.BorderSizePixel = 0
panel.Parent = gui
rounded(panel, 12)

local panelStroke = Instance.new("UIStroke")
panelStroke.Color = Color3.fromRGB(255, 210, 50)
panelStroke.Thickness = 2
panelStroke.Parent = panel

local panelTitle = Instance.new("TextLabel")
panelTitle.Size = UDim2.new(1, -12, 0, 24)
panelTitle.Position = UDim2.new(0, 6, 0, 4)
panelTitle.BackgroundTransparency = 1
panelTitle.Text = "MISSOES  (ganhe moedas!)"
panelTitle.TextColor3 = Color3.fromRGB(255, 210, 50)
panelTitle.Font = Enum.Font.GothamBlack
panelTitle.TextSize = 14
panelTitle.TextXAlignment = Enum.TextXAlignment.Left
panelTitle.Parent = panel

local rows = {}
for i = 1, 3 do
	local row = Instance.new("TextLabel")
	row.Name = "Missao" .. i
	row.Size = UDim2.new(1, -12, 0, 32)
	row.Position = UDim2.new(0, 6, 0, 28 + (i - 1) * 34)
	row.BackgroundTransparency = 1
	row.Text = "..."
	row.TextColor3 = Color3.new(1, 1, 1)
	row.TextStrokeTransparency = 0.6
	row.Font = Enum.Font.GothamBold
	row.TextSize = 13
	row.TextXAlignment = Enum.TextXAlignment.Left
	row.TextYAlignment = Enum.TextYAlignment.Top
	row.TextWrapped = true
	row.Parent = panel
	rows[i] = row
end

-- Aviso rapido quando uma missao completa ("+50 moedas!").
local toast = Instance.new("TextLabel")
toast.Name = "AvisoMissao"
toast.Size = UDim2.new(0, 340, 0, 44)
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 0, 165)
toast.BackgroundColor3 = Color3.fromRGB(35, 90, 45)
toast.BackgroundTransparency = 0.1
toast.Text = ""
toast.TextColor3 = Color3.new(1, 1, 1)
toast.TextStrokeTransparency = 0.4
toast.Font = Enum.Font.GothamBlack
toast.TextSize = 18
toast.Visible = false
toast.Parent = gui
rounded(toast, 14)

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

-- O servidor manda a lista pronta; aqui so desenhamos.
missionsEvent.OnClientEvent:Connect(function(action, data)
	if action == "Lista" and type(data) == "table" then
		for i, row in ipairs(rows) do
			local mission = data[i]
			if mission then
				local tag = if mission.Tipo == "Diaria" then "[DIA] " else ""
				row.Text = tag .. mission.Titulo .. "\n"
					.. mission.Progresso .. "/" .. mission.Meta
					.. "  ->  +" .. mission.Recompensa .. " moedas"
				row.TextColor3 = if mission.Concluida
					then Color3.fromRGB(130, 255, 150)
					else Color3.new(1, 1, 1)
			else
				row.Text = ""
			end
		end
	elseif action == "Completou" and type(data) == "table" then
		showToast("MISSAO COMPLETA: " .. tostring(data.Titulo)
			.. "  +" .. tostring(data.Recompensa) .. " moedas!")
	end
end)

-- ==========================================
-- ESCOLHA DA SKIN DO MONSTRO (so no lobby)
-- Personagens ORIGINAIS nossos, sem copiar filme nenhum:
-- * Mascarado do Lago: gratis.
-- * Verde Natalino: premium, bloqueado por enquanto (loja depois).
-- ==========================================
local skinPanel = Instance.new("Frame")
skinPanel.Name = "PainelSkins"
skinPanel.Size = UDim2.new(0, 230, 0, 118)
skinPanel.Position = UDim2.new(0, 10, 1, -128)
skinPanel.BackgroundColor3 = Color3.fromRGB(20, 18, 38)
skinPanel.BackgroundTransparency = 0.2
skinPanel.BorderSizePixel = 0
skinPanel.Parent = gui
rounded(skinPanel, 12)

local skinStroke = Instance.new("UIStroke")
skinStroke.Color = Color3.fromRGB(155, 90, 220)
skinStroke.Thickness = 2
skinStroke.Parent = skinPanel

local skinTitle = Instance.new("TextLabel")
skinTitle.Size = UDim2.new(1, -12, 0, 24)
skinTitle.Position = UDim2.new(0, 6, 0, 4)
skinTitle.BackgroundTransparency = 1
skinTitle.Text = "SEU MONSTRO"
skinTitle.TextColor3 = Color3.fromRGB(220, 180, 255)
skinTitle.Font = Enum.Font.GothamBlack
skinTitle.TextSize = 14
skinTitle.TextXAlignment = Enum.TextXAlignment.Left
skinTitle.Parent = skinPanel

local function skinButton(name, text, y, color)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(1, -12, 0, 38)
	button.Position = UDim2.new(0, 6, 0, y)
	button.BackgroundColor3 = color
	button.BackgroundTransparency = 0.15
	button.Text = text
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextStrokeTransparency = 0.5
	button.Font = Enum.Font.GothamBlack
	button.TextSize = 14
	button.AutoButtonColor = true
	button.Parent = skinPanel
	rounded(button, 10)
	return button
end

local maskedButton = skinButton("SkinMascarado", "Mascarado do Lago (GRATIS)",
	30, Color3.fromRGB(70, 70, 90))
local greenButton = skinButton("SkinVerde", "Verde Natalino (PREMIUM)",
	74, Color3.fromRGB(35, 110, 55))

maskedButton.MouseButton1Click:Connect(function()
	powerEvent:FireServer("Skin:MascaradoDoLago")
end)

greenButton.MouseButton1Click:Connect(function()
	-- O servidor confere se esta desbloqueado. Se nao estiver,
	-- ele avisa e a skin nao muda.
	powerEvent:FireServer("Skin:VerdeNatalino")
end)

-- Marca com [X] a skin escolhida e mostra o cadeado da premium.
local function refreshSkins()
	local chosen = player:GetAttribute("SkinMonstro")
	local unlocked = player:GetAttribute("SkinVerdeDesbloqueada") == true

	maskedButton.Text = (if chosen == "MascaradoDoLago" then "[X] " else "")
		.. "Mascarado do Lago (GRATIS)"
	greenButton.Text = (if chosen == "VerdeNatalino" then "[X] " else "")
		.. "Verde Natalino "
		.. (if unlocked then "(PREMIUM)" else "(BLOQUEADO)")

	-- Painel de skins so aparece no lobby (fora da rodada).
	skinPanel.Visible = player:GetAttribute("Papel") == "NENHUM"
		or player:GetAttribute("Papel") == nil
end

player:GetAttributeChangedSignal("SkinMonstro"):Connect(refreshSkins)
player:GetAttributeChangedSignal("SkinVerdeDesbloqueada"):Connect(refreshSkins)
player:GetAttributeChangedSignal("Papel"):Connect(refreshSkins)
refreshSkins()
