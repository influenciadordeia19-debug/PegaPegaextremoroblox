-- ==========================================
-- PEGA-PEGA EXTREMO - PODERES (cliente)
-- VERSAO 0.3
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Este script roda no aparelho de cada jogador.
-- Ele mostra os botoes de poder na tela (bom para celular),
-- escuta as teclas no computador e faz o pulo duplo.
-- Quem decide se o poder vale e o SERVIDOR (script principal).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

-- Recargas (iguais as do servidor, so para pintar o botao)
local DASH_COOLDOWN = 6
local SPRINT_COOLDOWN = 8

-- ==========================================
-- BOTOES NA TELA
-- ==========================================
local gui = Instance.new("ScreenGui")
gui.Name = "PoderesHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function makeButton(name, text, position, color)
	local button = Instance.new("TextButton")
	button.Name = name
	button.Size = UDim2.new(0, 110, 0, 110)
	button.Position = position
	button.AnchorPoint = Vector2.new(1, 1)
	button.BackgroundColor3 = color
	button.BackgroundTransparency = 0.15
	button.TextColor3 = Color3.new(1, 1, 1)
	button.TextStrokeTransparency = 0.5
	button.Font = Enum.Font.GothamBlack
	button.TextScaled = true
	button.Text = text
	button.AutoButtonColor = true
	button.Parent = gui

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 25)
	corner.Parent = button

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.new(1, 1, 1)
	stroke.Thickness = 3
	stroke.Parent = button

	return button
end

-- Canto inferior direito, um do lado do outro.
local dashButton = makeButton("BotaoRasteira", "RASTEIRA",
	UDim2.new(1, -20, 1, -20), Color3.fromRGB(200, 50, 60))
local sprintButton = makeButton("BotaoCorrer", "CORRER",
	UDim2.new(1, -145, 1, -20), Color3.fromRGB(45, 155, 230))
local jumpButton = makeButton("BotaoPuloDuplo", "PULO\nDUPLO",
	UDim2.new(1, -270, 1, -20), Color3.fromRGB(85, 190, 105))

-- ==========================================
-- QUEM SOU EU AGORA? (atributos que o servidor coloca no Player)
-- ==========================================
local function myRole()
	return player:GetAttribute("Papel")
end

local function myState()
	return player:GetAttribute("Estado")
end

local function canUsePower()
	local state = myState()
	return state == "NORMAL" or state == "FERIDO"
end

-- Mostra so os botoes do papel atual. Caido/eliminado nao ve botao.
local function refreshButtons()
	local role = myRole()
	local canUse = canUsePower()

	dashButton.Visible = canUse and role == "MONSTRO"
	sprintButton.Visible = canUse and role == "FUGITIVO"
	jumpButton.Visible = canUse and role == "FUGITIVO"
end

player:GetAttributeChangedSignal("Papel"):Connect(refreshButtons)
player:GetAttributeChangedSignal("Estado"):Connect(refreshButtons)
refreshButtons()

-- Pinta o botao de cinza enquanto o poder recarrega.
local function showCooldown(button, text, cooldown)
	button.Text = text
	button.BackgroundTransparency = 0.6
	task.spawn(function()
		for remaining = cooldown, 1, -1 do
			if not button.Parent then return end
			button.Text = text .. "\n" .. remaining
			task.wait(1)
		end
		button.Text = text
		button.BackgroundTransparency = 0.15
	end)
end

-- ==========================================
-- PULO DUPLO (so fugitivo)
-- Primeiro pulo e o normal. No ar, pode pular mais uma vez.
-- ==========================================
local extraJumpAvailable = false
local jumpCooldownUntil = 0

local function tryDoubleJump()
	if myRole() ~= "FUGITIVO" or not canUsePower() then return end
	if not extraJumpAvailable then return end
	if os.clock() < jumpCooldownUntil then return end

	local character = player.Character
	if not character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root then return end
	if humanoid.FloorMaterial ~= Enum.Material.Air then return end

	extraJumpAvailable = false
	jumpCooldownUntil = os.clock() + 0.5

	local velocity = root.AssemblyLinearVelocity
	root.AssemblyLinearVelocity = Vector3.new(velocity.X, 50, velocity.Z)
end

local function watchCharacter(character)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if not humanoid then return end

	humanoid.StateChanged:Connect(function(_, newState)
		if newState == Enum.HumanoidStateType.Landed
			or newState == Enum.HumanoidStateType.Running then
			-- Pisou no chao: o pulo extra volta.
			extraJumpAvailable = true
		elseif newState == Enum.HumanoidStateType.Jumping then
			extraJumpAvailable = true
		end
	end)
end

if player.Character then
	watchCharacter(player.Character)
end
player.CharacterAdded:Connect(watchCharacter)

-- ==========================================
-- CLIQUES NOS BOTOES E TECLAS
-- Monstro: Q ou E = rasteira. Vitima: Shift ou E = correr.
-- Pulo duplo: apertar pular de novo no ar (Espaco no computador).
-- ==========================================
dashButton.MouseButton1Click:Connect(function()
	powerEvent:FireServer("Rasteira")
	showCooldown(dashButton, "RASTEIRA", DASH_COOLDOWN)
end)

sprintButton.MouseButton1Click:Connect(function()
	powerEvent:FireServer("Correr")
	showCooldown(sprintButton, "CORRER", SPRINT_COOLDOWN)
end)

jumpButton.MouseButton1Click:Connect(function()
	tryDoubleJump()
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.Q or input.KeyCode == Enum.KeyCode.E then
		if myRole() == "MONSTRO" then
			powerEvent:FireServer("Rasteira")
			showCooldown(dashButton, "RASTEIRA", DASH_COOLDOWN)
		elseif myRole() == "FUGITIVO" then
			powerEvent:FireServer("Correr")
			showCooldown(sprintButton, "CORRER", SPRINT_COOLDOWN)
		end
	elseif input.KeyCode == Enum.KeyCode.LeftShift
		or input.KeyCode == Enum.KeyCode.RightShift then
		if myRole() == "FUGITIVO" then
			powerEvent:FireServer("Correr")
			showCooldown(sprintButton, "CORRER", SPRINT_COOLDOWN)
		end
	end
end)

-- JumpRequest acontece quando o jogador aperta para pular
-- (Espaco, botao de pulo do celular, controle...).
UserInputService.JumpRequest:Connect(function()
	tryDoubleJump()
end)

-- ==========================================
-- ESCONDER O BOTAO DE RESGATE DE QUEM NAO PODE SALVAR
-- O servidor ja barra monstro/ferido, mas e melhor nem mostrar.
-- Isto mexe so na tela deste jogador, nao muda nada para os outros.
-- ==========================================
task.spawn(function()
	while true do
		local canRescue = myRole() == "FUGITIVO" and myState() == "NORMAL"
		for _, object in ipairs(Workspace:GetDescendants()) do
			if object:IsA("ProximityPrompt") and object.Name == "ResgatePrompt" then
				object.Enabled = canRescue
			end
		end
		task.wait(0.5)
	end
end)
