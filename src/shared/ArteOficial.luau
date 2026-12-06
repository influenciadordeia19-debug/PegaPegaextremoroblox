-- ==========================================
-- PEGA-PEGA EXTREMO - ARTE OFICIAL DA LOJA (compartilhado)
-- VERSAO 1.2.0
-- ReplicatedStorage/Shared (src/shared)
-- ==========================================
-- O dono quer os cartoes da LOJA/INVENTARIO com a ARTE
-- OFICIAL (os posteres dos personagens), e nao so o
-- bonequinho 3D de pecinhas. O Roblox nao deixa o
-- codigo "inventar" imagem: cada poster precisa ser
-- SUBIDO como imagem no painel do Roblox (pelo dono da
-- conta), e cada imagem subida ganha um numero unico
-- (o ASSET ID).
--
-- E aqui que esses numeros vao entrar: um ID por
-- personagem/mochila, na linha dele. Enquanto a linha
-- estiver COMENTADA (com -- na frente) ou com 0, o
-- cartao usa a previa 3D de sempre (montarBoneco).
-- No dia em que o numero entrar, o MESMO cartao passa
-- a mostrar a arte oficial sozinho -- LOJA, INVENTARIO
-- e a faixa SEUS PERSONAGENS, porque os tres usam a
-- mesma funcao de previa (criarPrevia no Lobby).
--
-- COMO PREENCHER (depois de subir a imagem no painel):
-- 1. Tire o "--" do comeco da linha do personagem.
-- 2. Troque o 0 pelo numero do asset da imagem dele.
-- 3. Pronto: nenhum outro arquivo precisa mudar.
--
-- Os IDs abaixo sao os MESMOS IDs do catalogo da loja
-- (CATALOG no Lobby e as tabelas do servidor).

local ArteOficial = {
	-- ===== ASSASSINOS =====
	-- MascaradoDoLago = 0,
	-- EspantalhoDaColheita = 0,
	-- VampiraDaLua = 0,
	-- PalhacoDaNeblina = 0,
	-- VerdeNatalino = 0, -- o "Green"
	-- OgroSombrio = 0,
	-- HackerX1 = 0,

	-- ===== SOBREVIVENTES =====
	-- Sobrevivente = 0,
	-- InclusaoTEA = 0,
	-- Atleta = 0, -- Atleta XR7
	-- Militar = 0, -- Militar Extremo
	-- SkatistaNeon = 0,
	-- Anjo = 0, -- Anjo Guerreiro Medieval
	-- Pirata = 0,
	-- Astronauta = 0,
	-- NinjaNeon = 0,
	-- GuardiaoBranco = 0,

	-- ===== MOCHILAS (aba ITENS) =====
	-- MochilaCamera = 0,
	-- MochilaRetrovisor = 0,
	-- MirrorBranca = 0,
	-- MirrorPreta = 0,
}

return ArteOficial
