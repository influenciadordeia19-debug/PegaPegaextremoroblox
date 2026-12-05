-- ==========================================
-- PEGA-PEGA EXTREMO - PODERES (cliente)
-- VERSAO 0.5
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Direcao de arte: TERROR de verdade, interface limpa e
-- bonita, escura com vermelho contido e letra forte e
-- legivel. Nada de cartoon e nada de botao cinza sem graca.
--
-- Poderes (revisao do filho de Junior):
-- * Assassino: DOIS poderes
--   - VISAO [Q]: ve os inocentes atraves das paredes (5s)
--   - CORRER [E]: corre mais rapido com rastro azul (4s)
-- * Inocente:
--   - RASTEIRA [Q]: desliza e, se acertar, o assassino
--     toma dano e fica tonto por 2,5 segundos
--   - PULO ALTO [E]: pula bem mais alto
-- * Recarga de 15 segundos em todos os poderes.
-- * Barras embaixo: VIDA (assassino 900, inocente 100) e
--   ESTAMINA logo abaixo. Segurar Shift (ou o botao CORRER)
--   corre gastando estamina; o servidor decide tudo.
-- Quem decide se o poder vale e o SERVIDOR. A visao atraves
-- das paredes e desenhada so neste cliente: nenhum outro
-- jogador ve o destaque.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

local POWER_COOLDOWN = 15 -- igual ao servidor, so para pintar o botao

local gui = Instance.new("ScreenGui")
gui.Name = "PoderesHUD"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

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
	label.TextSize = 11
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
	Color3.fromRGB(74, 164, 232), "»»", "CORRER\n[E]")
local jumpButton = makePowerButton("BotaoPuloAlto", 18,
	Color3.fromRGB(96, 176, 112), "^^", "PULO ALTO\n[E]")
local tackleButton = makePowerButton("BotaoRasteira", 104,
	Color3.fromRGB(232, 164, 74), ">>", "RASTEIRA\n[Q]")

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

-- Botao de segurar para correr no celular (no PC e o Shift).
local sprintButton = Instance.new("TextButton")
sprintButton.Name = "BotaoCorrerSegurar"
sprintButton.Size = UDim2.new(0, 128, 0, 34)
sprintButton.AnchorPoint = Vector2.new(0, 1)
sprintButton.Position = UDim2.new(0, 16, 1, -76)
sprintButton.BackgroundColor3 = Color3.fromRGB(16, 14, 20)
sprintButton.BackgroundTransparency = 0.18
sprintButton.Text = "SEGURAR: CORRER"
sprintButton.TextColor3 = Color3.fromRGB(238, 232, 222)
sprintButton.TextStrokeTransparency = 0.35
sprintButton.Font = Enum.Font.GothamBlack
sprintButton.TextSize = 12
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
	local inMatch = (role == "MONSTRO" or role == "FUGITIVO")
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
end

RunService.RenderStepped:Connect(refreshBars)

-- ==========================================
-- QUEM SOU EU AGORA? (atributos que o servidor coloca)
-- ==========================================
local function myRole()
	return player:GetAttribute("Papel")
end

local function canUsePower()
	local state = player:GetAttribute("Estado")
	return state == "NORMAL" or state == "FERIDO"
end

-- Assassino ve Visao + Correr; inocente ve Rasteira + Pulo
-- Alto. No lobby, caido, eliminado ou tonto, nenhum aparece.
local function refreshButtons()
	local role = myRole()
	local usable = canUsePower() and player:GetAttribute("Tonto") ~= true
	visionButton.Button.Visible = usable and role == "MONSTRO"
	runButton.Button.Visible = usable and role == "MONSTRO"
	jumpButton.Button.Visible = usable and role == "FUGITIVO"
	tackleButton.Button.Visible = usable and role == "FUGITIVO"
	if not usable then setSprintHeld(false) end
end

player:GetAttributeChangedSignal("Papel"):Connect(refreshButtons)
player:GetAttributeChangedSignal("Estado"):Connect(refreshButtons)
player:GetAttributeChangedSignal("Tonto"):Connect(refreshButtons)
refreshButtons()

-- Recarga visual de 15s: botao apagado, numero no icone e
-- barrinha enchendo. Apertar de novo nao reinicia a contagem.
local function showCooldown(entry)
	entry.Token += 1
	local token = entry.Token
	entry.ReadyAt = os.clock() + POWER_COOLDOWN
	entry.Button.BackgroundTransparency = 0.5
	entry.Stroke.Color = Color3.fromRGB(105, 100, 112)
	task.spawn(function()
		local started = os.clock()
		while entry.Button.Parent and entry.Token == token do
			local elapsed = os.clock() - started
			if elapsed >= POWER_COOLDOWN then break end
			entry.Icon.Text = tostring(math.ceil(POWER_COOLDOWN - elapsed))
			entry.BarFill.Size = UDim2.fromScale(elapsed / POWER_COOLDOWN, 1)
			task.wait(0.1)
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
	if myRole() == "MONSTRO" then usePower(visionButton, "Visao") end
end)
runButton.Button.MouseButton1Click:Connect(function()
	if myRole() == "MONSTRO" then usePower(runButton, "Correr") end
end)
jumpButton.Button.MouseButton1Click:Connect(function()
	if myRole() == "FUGITIVO" then usePower(jumpButton, "PuloAlto") end
end)
tackleButton.Button.MouseButton1Click:Connect(function()
	if myRole() == "FUGITIVO" then usePower(tackleButton, "Rasteira") end
end)

-- Teclas: assassino Q = visao, E = correr. Inocente
-- Q = rasteira, E = pulo alto. Shift segurado = correr
-- gastando estamina (vale para os dois).
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == Enum.KeyCode.LeftShift
		or input.KeyCode == Enum.KeyCode.RightShift then
		setSprintHeld(true)
		return
	end
	if myRole() == "MONSTRO" then
		if input.KeyCode == Enum.KeyCode.Q then
			usePower(visionButton, "Visao")
		elseif input.KeyCode == Enum.KeyCode.E then
			usePower(runButton, "Correr")
		end
	elseif myRole() == "FUGITIVO" then
		if input.KeyCode == Enum.KeyCode.Q then
			usePower(tackleButton, "Rasteira")
		elseif input.KeyCode == Enum.KeyCode.E then
			usePower(jumpButton, "PuloAlto")
		end
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.LeftShift
		or input.KeyCode == Enum.KeyCode.RightShift then
		setSprintHeld(false)
	end
end)

-- ==========================================
-- VISAO ATRAVES DAS PAREDES (so nesta tela)
-- O servidor avisa so o jogador certo. O Highlight e criado
-- aqui no cliente, entao ele NAO aparece para mais ninguem.
-- Cor contida, sem brilho forte cansando a vista.
-- ==========================================
local function showThroughWalls(target, duration, color, highlightName)
	local character = target.Character
	if not character then return end

	local old = character:FindFirstChild(highlightName)
	if old then old:Destroy() end

	local highlight = Instance.new("Highlight")
	highlight.Name = highlightName
	highlight.FillColor = color
	highlight.FillTransparency = 0.55
	highlight.OutlineColor = color
	highlight.OutlineTransparency = 0.15
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = character

	task.delay(duration, function()
		if highlight.Parent then
			highlight:Destroy()
		end
	end)
end

powerEvent.OnClientEvent:Connect(function(action, duration)
	if action == "PoderAceito" then
		if duration == "Correr" then
			showCooldown(runButton)
		elseif duration == "PuloAlto" then
			showCooldown(jumpButton)
		elseif duration == "Rasteira" then
			showCooldown(tackleButton)
		end
		return
	end
	if type(duration) ~= "number" then return end

	if action == "VisaoInocentes" then
		showCooldown(visionButton)
		-- Poder do assassino: todos os inocentes vivos aparecem
		-- atraves das paredes, so na tela dele.
		for _, other in ipairs(Players:GetPlayers()) do
			local state = other:GetAttribute("Estado")
			if other ~= player
				and other:GetAttribute("Papel") == "FUGITIVO"
				and state ~= "ELIMINADO" then
				showThroughWalls(other, duration,
					Color3.fromRGB(214, 92, 96), "VisaoLocalInocente")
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
	end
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
