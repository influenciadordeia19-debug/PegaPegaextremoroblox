-- ==========================================
-- PEGA-PEGA EXTREMO - ANIMACOES PROPRIAS (cliente)
-- VERSAO 1.0.1
-- StarterPlayerScripts (src/client)
-- ==========================================
-- Pedido do filho de Junior: o jogo ganha ANIMACOES
-- DE LOCOMOCAO PROPRIAS (andar, correr e pular com
-- estilo de terror/divertido), no lugar da animacao
-- padrao do Roblox, no lobby E na partida.
--
-- TECNICA (sem nenhum AnimationId externo):
-- * Tudo e PROCEDURAL por codigo, igual aos efeitos
--   do jogo: este script gira as juntas (Motor6D) do
--   personagem por matematica (seno do passo, inclinacao
--   do corpo, dobra de joelho), quadro a quadro.
-- * Cada cliente anima SO O PROPRIO personagem. E assim
--   que o Roblox funciona: quem tem a posse de rede do
--   personagem e o dono dele, entao a pose que este
--   script escreve nas juntas REPLICA sozinha para os
--   outros jogadores verem. Custo de rede: zero alem do
--   que o Roblox ja replica do personagem.
-- * Funciona em R6 e R15: as juntas sao procuradas pelo
--   NOME (sem espaco): "righthip", "rightshoulder",
--   "waist" (R15) ou "rootjoint" (R6), "rightknee" etc.
--   Junta que nao existe na rig e simplesmente pulada
--   (R6 nao tem joelho/cotovelo: a perna mexe inteira).
-- * Leve no celular: um loop so, poucas contas por
--   quadro, nenhum asset, nenhuma textura.
--
-- O QUE ACONTECE COM O "Animate" PADRAO DO ROBLOX:
-- * Ele e DESLIGADO (Disabled) no personagem do jogador
--   e as trilhas dele sao paradas, senao os dois brigam
--   pelas mesmas juntas e o corpo treme. Isso e LOCAL e
--   seguro: mexe so no personagem do proprio jogador,
--   neste cliente. O servidor nunca toca nisso.
-- * Quando o personagem morre/renasce, o Roblox cria um
--   personagem novo e este script recomeca nele (o
--   Animate novo tambem e desligado).
-- * Nos estados em que o SERVIDOR manda na pose (CAIDO
--   deitado esperando resgate, PlatformStand), este
--   script SOLTA as juntas: devolve tudo para a pose
--   neutra e nao briga com o servidor.
--
-- POSES:
-- * PARADO: respiracao leve (ombros e cintura quase
--   parados, balanco minimo).
-- * ANDAR: pernas e bracos balancando em oposicao, com
--   leve balanco do corpo a cada passo.
-- * CORRER (estamina, poder, disparada, dash): balanco
--   maior, corpo INCLINADO PARA A FRENTE, joelhos
--   dobrando mais, cotovelos bombeando.
-- * PULAR/NO AR: pernas ENCOLHIDAS (joelhos dobrados,
--   uma perna mais a frente) e bracos levantados.
-- * FERIDO MANCANDO: harmonizado com o setLimp do
--   servidor (que inclinava a cintura em 8 graus no R15):
--   aqui a inclinacao de 8 graus entra na pose junto com
--   oscilacao a cada passo, a perna direita balanca menos
--   (e a machucada), o braco direito fica PARADO junto ao
--   corpo com o cotovelo dobrado (o "braco quebrado",
--   segurando a barriga) e so o esquerdo balanca.
-- * NINJA NEON (so com a skin equipada, correndo):
--   corrida ESTILO NINJA - corpo bem inclinado para a
--   frente e mais baixo, UM BRACO PARA TRAS, o outro
--   bombeando curto, passos mais rapidos e curtos.
--
-- LIMITACOES (documentadas de proposito):
-- * Os sinais de rotacao seguem a convencao padrao das
--   rigs do Roblox (X negativo = membro para a frente).
--   Se no Studio algum joelho parecer dobrar para o
--   lado errado na sua rig, e inverter UM sinal na
--   secao POSE deste arquivo (esta marcado onde).
-- * Tornozelos nao sao animados (pezinho acompanha a
--   perna): imperceptivel na velocidade do jogo.
-- * Emotes/dancas do Roblox param de funcionar neste
--   personagem enquanto o script estiver ativo: o jogo
--   nao usa emotes na partida nem no lobby.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- ==========================================
-- ESTADO DA POSE (numeros amortecidos)
-- Em vez de pular de uma pose para outra, guardamos os
-- "ingredientes" da pose (amplitudes, inclinacao...) e
-- aproximamos eles do alvo a cada quadro: a troca andar
-- -> correr -> pular fica suave, sem tranco.
-- ==========================================
local damped = {
	hipAmp = 0, -- balanco das pernas
	armAmp = 0, -- balanco dos bracos
	kneeAmp = 0, -- quanto o joelho dobra no passo
	lean = 0, -- inclinacao do corpo para a frente
	bobAmp = 0, -- sobe/desce do corpo a cada passo
	airW = 0, -- peso da pose de pulo (0 = chao, 1 = no ar)
	limpW = 0, -- peso do mancando de ferido
	ninjaW = 0, -- peso da corrida ninja (so correndo)
	runW = 0, -- peso de "correndo" (0 = andando, 1 = sprint)
	moveW = 0, -- peso de "se mexendo"
}
local phase = 0 -- relogio do passo (anda com a velocidade)

-- ==========================================
-- GESTOS DE ACAO (1.0)
-- ==========================================
-- Ate a 0.9.9 este script so animava a LOCOMOCAO. A
-- 1.0 soma GESTOS CURTOS por cima dela, disparados
-- pelas confirmacoes que o servidor ja mandava:
-- * "AtaqueAceito" -> GOLPE: o braco direito varre de
--   cima para baixo -- E A ANIMACAO DO GOLPE DA FOICE
--   (e das espadas do Hacker): a arma esta soldada na
--   mao direita, entao ela desce junto com o braco e
--   TODO MUNDO ve (a pose replica pela posse de rede).
-- * "PoderAceito" Correr/Rasteira -> disparada e o
--   deslize da rasteira (corpo para tras, agachado).
-- * "VisaoInocentes" -> os dois bracos sobem aos olhos.
-- * "EspecialAceito" -> o gesto do especial da skin
--   (tabela ESPECIAL_GESTOS) e, no Hacker X1, o GLITCH
--   (bracos para cima TREMENDO rapido).
-- * "GlitchAceito" -> o mesmo gesto de glitch.
-- Os ASSASSINOS, que nao tinham gesto nenhum, ganham:
-- golpe (todos), visao (todos), corrida (todos) e
-- glitch (so o Hacker X1). Cada gesto dura menos de 1s
-- e entra/sai com um envelope senoidal (sem tranco).
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local powerEvent = ReplicatedStorage:WaitForChild("PoderesEvento")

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
			-- No teste de assassino (e no Hacker), o
			-- "especial" dele e o glitch.
			if player:GetAttribute("SkinMonstro") == "HackerX1" then
				startGesture("Glitch", 0.6)
			end
		else
			local g = ESPECIAL_GESTOS[player:GetAttribute("SkinVitima") or ""]
			-- O Drible do Atleta dura mais (0,9s): sao
			-- 3 toques alternados na bola antes de sair.
			if g then startGesture(g, if g == "Drible" then 0.9 else 0.55) end
		end
	end
end)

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

-- Junta do tronco para inclinacao/balanco: Waist (R15)
-- ou RootJoint (R6); "Root" (R15) como ultimo recurso.
local function trunkJoint()
	return joints.waist or joints.rootjoint or joints.root
end

-- Desliga o Animate padrao e para as trilhas dele:
-- sem isso, ele e este script brigam pelas juntas.
local function disableDefaultAnimate(character)
	local animate = character:WaitForChild("Animate", 5)
	if animate and animate:IsA("LocalScript") then
		animate.Disabled = true
	end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		for _, track in ipairs(humanoid:GetPlayingAnimationTracks()) do
			track:Stop(0)
		end
	end
end

local function setupCharacter(character)
	currentCharacter = nil
	gesture.Nome = nil
	table.clear(joints)
	for key in pairs(damped) do damped[key] = 0 end
	phase = 0

	local humanoid = character:WaitForChild("Humanoid", 10)
	if not humanoid then return end
	-- As juntas podem demorar um suspiro a existir na rig.
	task.wait(0.15)
	if character ~= player.Character then return end
	collectJoints(character)
	disableDefaultAnimate(character)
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

local function damp(current, target, speed, delta)
	return current + (target - current) * math.min(1, delta * speed)
end

-- Devolve todas as juntas para a pose neutra (usado nos
-- estados em que o servidor manda: caido, morto...).
local function easeToIdentity(delta)
	local alpha = math.min(1, delta * 10)
	for _, joint in pairs(joints) do
		joint.Transform = joint.Transform:Lerp(CFrame.new(), alpha)
	end
	for key in pairs(damped) do damped[key] = 0 end
end

-- ==========================================
-- O LOOP DA POSE
-- ==========================================
RunService.RenderStepped:Connect(function(delta)
	delta = math.min(delta, 1 / 20)
	local character = currentCharacter
	if not character or character ~= player.Character then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local root = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not root then return end

	local state = player:GetAttribute("Estado")
	-- Estados em que o SERVIDOR manda na pose: caido
	-- (deitado, PlatformStand) e morto. Solta as juntas.
	if humanoid.Health <= 0 or state == "CAIDO"
		or humanoid.PlatformStand then
		easeToIdentity(delta)
		return
	end

	-- Velocidade horizontal de verdade (vale para andar,
	-- sprint, poderes e dashes: a pose le o corpo).
	local velocity = root.AssemblyLinearVelocity
	local speed = Vector3.new(velocity.X, 0, velocity.Z).Magnitude
	local moving = speed > 0.4

	local airborne = humanoid.FloorMaterial == Enum.Material.Air
		or humanoid:GetState() == Enum.HumanoidStateType.Freefall
		or humanoid:GetState() == Enum.HumanoidStateType.Jumping

	local injured = state == "FERIDO"
	local ninjaSkin = player:GetAttribute("SkinVitima") == "NinjaNeon"
		and player:GetAttribute("Papel") == "FUGITIVO"

	-- Alvos dos ingredientes da pose.
	local moveTarget = if moving and not airborne then 1 else 0
	local runTarget = if moving and not airborne
		then math.clamp((speed - 18.2) / 6.5, 0, 1) else 0
	local ninjaTarget = if ninjaSkin then runTarget else 0

	damped.moveW = damp(damped.moveW, moveTarget, 10, delta)
	damped.runW = damp(damped.runW, runTarget, 8, delta)
	damped.ninjaW = damp(damped.ninjaW, ninjaTarget, 7, delta)
	damped.airW = damp(damped.airW, if airborne then 1 else 0, 12, delta)
	damped.limpW = damp(damped.limpW, if injured then 1 else 0, 8, delta)

	local runW = damped.runW
	local ninjaW = damped.ninjaW
	local limpW = damped.limpW
	local airW = damped.airW

	-- Amplitudes: andar -> correr (ninja encurta e acelera).
	damped.hipAmp = damp(damped.hipAmp,
		(0.55 + 0.4 * runW) * (1 - 0.2 * ninjaW), 10, delta)
	damped.armAmp = damp(damped.armAmp,
		0.45 + 0.4 * runW, 10, delta)
	damped.kneeAmp = damp(damped.kneeAmp,
		(0.55 + 0.35 * runW) * (1 + 0.25 * ninjaW), 10, delta)
	-- Inclinacao para a frente: andar quase nada, correr
	-- bastante, ninja MUITO (e o corpo abaixa junto).
	damped.lean = damp(damped.lean,
		0.04 + 0.18 * runW + 0.33 * ninjaW, 8, delta)
	damped.bobAmp = damp(damped.bobAmp,
		(0.05 + 0.045 * runW) * (1 - 0.4 * ninjaW), 10, delta)

	-- Relogio do passo: anda conforme a velocidade real
	-- (ninja pisa ~35% mais rapido).
	if moving and not airborne then
		phase += delta * (3.2 + speed * 0.58) * (1 + 0.35 * ninjaW)
	end
	local swing = math.sin(phase)
	local swingLeft = math.sin(phase + math.pi)

	-- Pernas: balanco em oposicao. No mancando, a perna
	-- DIREITA (machucada) balanca so 55%.
	local rightLegFactor = 1 - 0.45 * limpW
	local hipR = -swing * damped.hipAmp * damped.moveW * rightLegFactor
	local hipL = -swingLeft * damped.hipAmp * damped.moveW
	-- Joelho dobra quando a perna esta voltando para a
	-- frente (meio do passo). Sinal: X positivo dobra o
	-- joelho para tras (o natural). Se na sua rig parecer
	-- invertido, troque o sinal destas duas linhas.
	local kneeR = math.max(0, math.sin(phase - 0.7))
		* damped.kneeAmp * damped.moveW
	local kneeL = math.max(0, math.sin(phase + math.pi - 0.7))
		* damped.kneeAmp * damped.moveW
	-- No ar: pernas encolhidas (frente dobrada, tras menos).
	hipR = hipR * (1 - airW) + (-0.55) * airW
	hipL = hipL * (1 - airW) + (-0.30) * airW
	kneeR = kneeR * (1 - airW) + 0.85 * airW
	kneeL = kneeL * (1 - airW) + 0.50 * airW

	-- Bracos: balanco oposto ao da perna do mesmo lado.
	local shoulderR = swing * damped.armAmp * damped.moveW
	local shoulderL = swingLeft * damped.armAmp * damped.moveW
	-- Ninja: braco DIREITO vai para tras e fica la.
	shoulderR = shoulderR * (1 - ninjaW) + 2.2 * ninjaW
	-- Ferido: braco DIREITO (quebrado) para de balancar e
	-- fica junto ao corpo; o esquerdo balanca mais fraco.
	shoulderR = shoulderR * (1 - limpW) + 0.35 * limpW
	shoulderL = shoulderL * (1 - 0.4 * limpW)
	-- No ar: os dois bracos sobem.
	shoulderR = shoulderR * (1 - airW) + (-2.1) * airW
	shoulderL = shoulderL * (1 - airW) + (-2.1) * airW

	-- Cotovelos (so R15): dobra de base + bombeio na
	-- corrida; o do braco quebrado fica dobrado na barriga.
	local elbowR = -0.28 - 0.25 * runW
		+ math.max(0, -swing) * 0.3 * damped.moveW
	local elbowL = -0.28 - 0.25 * runW
		+ math.max(0, swing) * 0.3 * damped.moveW
	elbowR = elbowR * (1 - limpW) + (-0.55) * limpW
	elbowR = elbowR * (1 - ninjaW) + (-0.35) * ninjaW

	-- Tronco: inclinacao para a frente, balanco do passo
	-- e a MANCADA (8 graus para o lado, igual ao setLimp
	-- do servidor, agora com oscilacao junto).
	local bobY = -math.abs(math.sin(phase)) * damped.bobAmp * damped.moveW
		- 0.12 * ninjaW -- corrida ninja e mais baixa
		+ math.sin(os.clock() * 1.7) * 0.015 -- respiracao parado
	local trunkTilt = -damped.lean + 0.12 * airW
	local trunkRoll = math.rad(8) * limpW
		+ math.sin(phase) * 0.05 * limpW * damped.moveW
		+ math.sin(os.clock() * 0.9) * 0.008 -- respiro parado

	-- Pescoco: compensa a inclinacao para a cabeca nao
	-- afundar no peito; no mancando, inclina um tiquinho.
	local neckTilt = damped.lean * 0.55 - 0.1 * airW

	-- GESTO DE ACAO (1.0): envelope senoidal (sobe e
	-- desce) somado por cima da pose de locomocao.
	-- Sinais: ombro X negativo = braco para a frente/
	-- cima; tronco X positivo = inclinar para tras.
	local gShoulderR, gShoulderL, gElbowR, gElbowL = 0, 0, 0, 0
	local gHipR, gHipL, gKneeR, gKneeL = 0, 0, 0, 0
	local gTrunkPitch, gTrunkYaw, gBobY, gNeck = 0, 0, 0, 0
	if gesture.Nome then
		local t = (os.clock() - gesture.Inicio) / gesture.Duracao
		if t >= 1 then
			gesture.Nome = nil
		else
			local env = math.sin(math.pi * t)
			local g = gesture.Nome
			if g == "Golpe" then
				-- A foice desce: braco direito levanta
				-- rapido e varre para baixo, tronco gira.
				gShoulderR = (-2.6 + 2.3 * t) * math.min(1, env * 2)
				gElbowR = -0.3 * env
				gTrunkYaw = -0.35 * env
				gTrunkPitch = -0.18 * env
			elseif g == "Visao" then
				-- Dois bracos sobem aos olhos (binoculo).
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
				-- DRIBLE DO XR7 (1.0.1): 3 toques alternados
				-- na bola (perna da frente chuta, a outra
				-- apoia), corpo agachado e inclinado,
				-- pronto para a disparada. A BOLA quicando
				-- de verdade e animada pelo SERVIDOR
				-- (animateDribbleBall mexe na solda dela).
				local kick = math.sin(t * math.pi * 3)
				if kick >= 0 then
					gHipR = -0.85 * env * kick
					gKneeR = 0.5 * env * kick
				else
					gHipL = 0.85 * env * kick
					gKneeL = -0.5 * env * kick
				end
				gBobY = -0.22 * env
				gTrunkPitch = -0.16 * env
			elseif g == "Rasteira" then
				-- Deslize: corpo para tras e agachado,
				-- bracos abertos para tras (equilibrio).
				gTrunkPitch = 0.38 * env
				gBobY = -0.5 * env
				gShoulderR = 1.6 * env
				gShoulderL = 1.6 * env
			elseif g == "Escudo" or g == "Investida" then
				-- Braco esquerdo (o do escudo) a frente.
				gShoulderL = -1.5 * env
				gElbowL = -0.25 * env
				if g == "Investida" then
					gTrunkPitch = -0.28 * env
				end
			elseif g == "Dash" then
				gTrunkPitch = -0.4 * env
				gBobY = -0.25 * env
			elseif g == "Bencao" then
				-- Dois bracos abertos para o alto.
				gShoulderR = -2.8 * env
				gShoulderL = -2.8 * env
				gNeck = -0.2 * env
			elseif g == "Foco" then
				-- Maos nas orelhas (o fone do TEA).
				gShoulderR = -2.2 * env
				gShoulderL = -2.2 * env
				gElbowR = -1.9 * env
				gElbowL = -1.9 * env
			elseif g == "Mapa" then
				-- Mao direita na testa, olhando longe.
				gShoulderR = -2.3 * env
				gElbowR = -1.6 * env
			elseif g == "Pulo" then
				gShoulderR = -2.1 * env
				gShoulderL = -2.1 * env
			elseif g == "Fumaca" then
				-- Bracos cruzados na frente, agachado.
				gShoulderR = -1.2 * env
				gShoulderL = -1.2 * env
				gElbowR = -2.2 * env
				gElbowL = -2.2 * env
				gBobY = -0.4 * env
			elseif g == "Glitch" then
				-- Bracos para cima TREMENDO (o erro dele).
				local tremor = math.sin(os.clock() * 55) * 0.16 * env
				gShoulderR = -2.6 * env + tremor
				gShoulderL = -2.6 * env - tremor
				gNeck = tremor * 1.4
				gTrunkYaw = tremor
			end
		end
	end

	local alpha = math.min(1, delta * 16)
	local function pose(key, transform)
		local joint = joints[key]
		if joint then
			joint.Transform = joint.Transform:Lerp(transform, alpha)
		end
	end

	pose("righthip", CFrame.Angles(hipR + gHipR, 0, 0))
	pose("lefthip", CFrame.Angles(hipL + gHipL, 0, 0))
	pose("rightknee", CFrame.Angles(kneeR + gKneeR, 0, 0))
	pose("leftknee", CFrame.Angles(kneeL + gKneeL, 0, 0))
	pose("rightshoulder", CFrame.Angles(shoulderR + gShoulderR, 0,
		-0.06 - 0.12 * limpW + 0.25 * airW))
	pose("leftshoulder", CFrame.Angles(shoulderL + gShoulderL, 0,
		0.06 - 0.2 * airW))
	pose("rightelbow", CFrame.Angles(elbowR + gElbowR, 0, 0))
	pose("leftelbow", CFrame.Angles(elbowL + gElbowL, 0, 0))
	local trunk = trunkJoint()
	if trunk then
		trunk.Transform = trunk.Transform:Lerp(
			CFrame.new(0, bobY + gBobY, 0)
				* CFrame.Angles(trunkTilt + gTrunkPitch,
					gTrunkYaw, trunkRoll),
			alpha)
	end
	pose("neck", CFrame.Angles(neckTilt + gNeck, 0, 0.05 * limpW))
end)
