-- ==========================================
-- PEGA-PEGA EXTREMO - GESTOS PROPRIOS (cliente)
-- VERSAO 1.0.4
-- StarterPlayerScripts (src/client)
-- ==========================================
-- 1.0.2 (REGRESSAO DA 1.0/1.0.1, correcao a pedido do
-- Theo: "ta tudo duro, travado e pisando"): a versao
-- anterior DESLIGAVA o script "Animate" padrao do
-- Roblox e tentava animar a locomocao inteira por
-- matematica (seno nas juntas, quadro a quadro). Na
-- pratica o personagem ficou DURO: as amplitudes/fases
-- procedurais nao batem com a rig de cada avatar, o
-- joelho podia dobrar no sentido estranho ("pisando")
-- e, com o Animate desligado, qualquer atrito deixava
-- o corpo sem animacao nenhuma.
--
-- A CORRECAO: a locomocao volta a ser 100% o ANIMATE
-- PADRAO DO ROBLOX (andar, correr, pular e parado
-- fluidos, como era ate a 0.9.9 e o Theo aprovou).
-- Este script NAO desliga mais o Animate e NAO escreve
-- nas juntas em situacao normal.
--
-- O que continua procedural (so GESTOS CURTOS, por
-- cima da locomocao):
-- * GOLPE da foice/espadas (braco direito levanta e
--   varre para baixo) -- pedido expresso do Theo.
-- * Um gesto por poder/especial de cada personagem,
--   assassinos incluidos (tabela ESPECIAL_GESTOS e os
--   gestos de Visao/Corrida/Rasteira/Glitch).
-- * Corrida NINJA do Ninja Neon: inclinacao do tronco
--   e braco direito para tras enquanto ele corre de
--   verdade (aproximacao visual; as pernas continuam
--   com a animacao padrao).
--
-- TECNICA DOS GESTOS (sem brigar com o Animate):
-- * A escrita roda em BindToRenderStep na prioridade
--   Last (depois que o Animator aplica a pose do
--   quadro), escreve SOMENTE nas juntas do gesto e
--   SOMENTE enquanto o gesto esta ativo.
-- * Cada gesto tem envelope senoidal: comeca e termina
--   em zero, entao entrar/sair do gesto nao da tranco.
-- * Fora de gesto, o script nao escreve NADA: quem
--   manda no corpo e o Animate padrao. Se em alguma
--   rig o Animator cobrir o gesto, o gesto apenas fica
--   discreto -- a locomocao NUNCA trava por causa
--   deste script (a falha e benigna de proposito).
-- * Nos estados em que o servidor manda na pose
--   (CAIDO, PlatformStand, morto), gesto e cancelado e
--   nada e escrito.
-- * Cada cliente anima so o proprio personagem (a pose
--   replica pela posse de rede, como o Roblox faz).
-- * Juntas procuradas pelo nome normalizado; funciona
--   em R6 e R15 (R6 nao tem joelho/cotovelo: a junta
--   simplesmente nao e escrita).

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

-- ==========================================
-- GESTOS (disparados pelas confirmacoes do servidor)
-- ==========================================
local gesture = { Nome = nil, Inicio = 0, Duracao = 0.4 }
local function startGesture(nome, duracao)
	gesture.Nome = nome
	gesture.Inicio = os.clock()
	gesture.Duracao = duracao or 0.4
end

local ESPECIAL_GESTOS = {
	InclusaoTEA = "Foco", -- maos nas orelhas, calmo
	Atleta = "Drible", -- 1.0.1: chutes alternados na bola + disparada
	Militar = "Escudo", -- braco esquerdo a frente
	SkatistaNeon = "Dash", -- inclinado, agachado
	Anjo = "Bencao", -- dois bracos abertos para cima
	Pirata = "Mapa", -- mao na testa, procurando
	Astronauta = "Pulo", -- bracos para cima no salto
	NinjaNeon = "Fumaca", -- bracos cruzados, agachado
	GuardiaoBranco = "Investida", -- escudo a frente
}

powerEvent.OnClientEvent:Connect(function(action, arg)
	if action == "AtaqueAceito" then
		startGesture("Golpe", 0.38)
	elseif action == "GlitchAceito" then
		startGesture("Glitch", 0.6)
	elseif action == "PoderAceito" then
		if arg == "Correr" then
			startGesture("Corrida", 0.7)
		elseif arg == "Rasteira" then
			startGesture("Rasteira", 0.42)
		end
	elseif action == "VisaoInocentes" then
		startGesture("Visao", 1.0)
	elseif action == "EspecialAceito" then
		local emTesteMonstro = player:GetAttribute("EmTeste") == true
			and player:GetAttribute("TesteTipo") == "Monstro"
		if emTesteMonstro
			or player:GetAttribute("SkinMonstro") == "HackerX1" then
			if player:GetAttribute("SkinMonstro") == "HackerX1" then
				startGesture("Glitch", 0.6)
			end
		else
			local g = ESPECIAL_GESTOS[player:GetAttribute("SkinVitima") or ""]
			if g then startGesture(g, if g == "Drible" then 0.9 else 0.55) end
		end
	end
end)

-- ==========================================
-- JUNTAS DO PERSONAGEM ATUAL
-- ==========================================
local currentCharacter = nil
local joints = {} -- [nome normalizado] = Motor6D

local function normalize(name)
	return (name:gsub("%s+", "")):lower()
end

local function collectJoints(character)
	table.clear(joints)
	for _, object in ipairs(character:GetDescendants()) do
		if object:IsA("Motor6D") then
			local key = normalize(object.Name)
			if not joints[key] then
				joints[key] = object
			end
		end
	end
end

local function trunkJoint()
	return joints.waist or joints.rootjoint or joints.root
end

local function setupCharacter(character)
	currentCharacter = nil
	gesture.Nome = nil
	table.clear(joints)
	local humanoid = character:WaitForChild("Humanoid", 10)
	if not humanoid then return end
	task.wait(0.15)
	if character ~= player.Character then return end
	collectJoints(character)
	-- 1.0.2: NADA de desligar o Animate. Ele e a base.
	currentCharacter = character
end

player.CharacterAdded:Connect(function(character)
	task.spawn(setupCharacter, character)
end)
if player.Character then
	task.spawn(setupCharacter, player.Character)
end
player.CharacterRemoving:Connect(function()
	currentCharacter = nil
	table.clear(joints)
end)

-- ==========================================
-- ESCRITA DOS GESTOS (prioridade Last: depois do
-- Animator; so escreve durante gesto ou lean ninja)
-- ==========================================
local ninjaW = 0 -- peso amortecido da corrida ninja

local function writeJoint(key, transform)
	local joint = joints[key]
	if joint then
		joint.Transform = transform
	end
end

RunService:BindToRenderStep("PegaPegaGestos",
	Enum.RenderPriority.Last.Value, function(delta)
		local character = currentCharacter
		if not character or character ~= player.Character then return end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local root = character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root then return end

		local state = player:GetAttribute("Estado")
		-- O servidor manda na pose: nao escreve nada.
		if humanoid.Health <= 0 or state == "CAIDO"
			or humanoid.PlatformStand then
			gesture.Nome = nil
			ninjaW = 0
			return
		end

		-- Corrida ninja: so com a skin, como fugitivo e
		-- correndo de verdade (sprint/poder, > 19 studs/s).
		local velocity = root.AssemblyLinearVelocity
		local speed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
		local ninjaTarget = 0
		if player:GetAttribute("SkinVitima") == "NinjaNeon"
			and player:GetAttribute("Papel") == "FUGITIVO"
			and speed > 19
			and humanoid.FloorMaterial ~= Enum.Material.Air then
			ninjaTarget = 1
		end
		ninjaW = ninjaW + (ninjaTarget - ninjaW)
			* math.min(1, delta * 7)

		-- Valores do gesto atual (absolutos, com envelope).
		local gShoulderR, gShoulderL, gElbowR, gElbowL
		local gHipR, gHipL, gKneeR, gKneeL
		local gTrunkPitch, gTrunkYaw, gNeck = 0, 0, 0
		local gestoAtivo = false
		if gesture.Nome then
			local t = (os.clock() - gesture.Inicio) / gesture.Duracao
			if t >= 1 then
				gesture.Nome = nil
			else
				gestoAtivo = true
				local env = math.sin(math.pi * t)
				local g = gesture.Nome
				if g == "Golpe" then
					gShoulderR = (-2.6 + 2.3 * t) * math.min(1, env * 2)
					gElbowR = -0.3 * env
					gTrunkYaw = -0.35 * env
					gTrunkPitch = -0.18 * env
				elseif g == "Visao" then
					gShoulderR = -2.4 * env
					gShoulderL = -2.4 * env
					gElbowR = -0.9 * env
					gElbowL = -0.9 * env
					gNeck = -0.15 * env
				elseif g == "Corrida" then
					gTrunkPitch = -0.3 * env
					gShoulderR = -0.7 * env
					gShoulderL = 0.7 * env
				elseif g == "Drible" then
					local kick = math.sin(t * math.pi * 3)
					if kick >= 0 then
						gHipR = -0.85 * env * kick
						gKneeR = 0.5 * env * kick
					else
						gHipL = 0.85 * env * kick
						gKneeL = -0.5 * env * kick
					end
					gTrunkPitch = -0.16 * env
				elseif g == "Rasteira" then
					gTrunkPitch = 0.38 * env
					gShoulderR = 1.6 * env
					gShoulderL = 1.6 * env
				elseif g == "Escudo" or g == "Investida" then
					gShoulderL = -1.5 * env
					gElbowL = -0.25 * env
					if g == "Investida" then
						gTrunkPitch = -0.28 * env
					end
				elseif g == "Dash" then
					gTrunkPitch = -0.4 * env
				elseif g == "Bencao" then
					gShoulderR = -2.8 * env
					gShoulderL = -2.8 * env
					gNeck = -0.2 * env
				elseif g == "Foco" then
					gShoulderR = -2.2 * env
					gShoulderL = -2.2 * env
					gElbowR = -1.9 * env
					gElbowL = -1.9 * env
				elseif g == "Mapa" then
					gShoulderR = -2.3 * env
					gElbowR = -1.6 * env
				elseif g == "Pulo" then
					gShoulderR = -2.1 * env
					gShoulderL = -2.1 * env
				elseif g == "Fumaca" then
					gShoulderR = -1.2 * env
					gShoulderL = -1.2 * env
					gElbowR = -2.2 * env
					gElbowL = -2.2 * env
				elseif g == "Glitch" then
					local tremor = math.sin(os.clock() * 55) * 0.16 * env
					gShoulderR = -2.6 * env + tremor
					gShoulderL = -2.6 * env - tremor
					gNeck = tremor * 1.4
					gTrunkYaw = tremor
				end
			end
		end

		-- Sem gesto e sem ninja: NAO escreve nada. O
		-- Animate padrao e o dono do corpo.
		if not gestoAtivo and ninjaW < 0.02 then return end

		if gShoulderR or ninjaW >= 0.02 then
			writeJoint("rightshoulder", CFrame.Angles(
				(gShoulderR or 0) + 2.2 * ninjaW, 0, -0.06))
		end
		if gShoulderL then
			writeJoint("leftshoulder",
				CFrame.Angles(gShoulderL, 0, 0.06))
		end
		if gElbowR then
			writeJoint("rightelbow", CFrame.Angles(gElbowR, 0, 0))
		end
		if gElbowL then
			writeJoint("leftelbow", CFrame.Angles(gElbowL, 0, 0))
		end
		if gHipR then
			writeJoint("righthip", CFrame.Angles(gHipR, 0, 0))
		end
		if gHipL then
			writeJoint("lefthip", CFrame.Angles(gHipL, 0, 0))
		end
		if gKneeR then
			writeJoint("rightknee", CFrame.Angles(gKneeR, 0, 0))
		end
		if gKneeL then
			writeJoint("leftknee", CFrame.Angles(gKneeL, 0, 0))
		end
		if gestoAtivo or ninjaW >= 0.02 then
			local trunk = trunkJoint()
			if trunk then
				trunk.Transform = CFrame.Angles(
					gTrunkPitch - 0.55 * ninjaW, gTrunkYaw, 0)
			end
		end
		if gNeck ~= 0 then
			writeJoint("neck", CFrame.Angles(gNeck, 0, 0))
		end
	end)
