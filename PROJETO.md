# PEGA-PEGA EXTREMO — documento do projeto

Projeto de Junior e do filho no Roblox Studio. Repositório: `influenciadordeia19-debug/PegaPegaextremoroblox` (criado em 05/12/2026, vazio na criação).

## Identidade
- Estilo: perseguição, terror divertido, sobrevivência e poderes especiais.
- Plataforma: Roblox (Luau).
- Nome do projeto citado: Extremo Game BR SP.

## Ideia central
Jogadores entram no lobby, o jogo sorteia um monstro, o monstro persegue e derruba fugitivos, companheiros podem resgatar feridos, quem não é salvo a tempo é eliminado e sobreviventes recebem recompensas.

## Fluxo da partida
1. Lobby com contagem de 15 segundos.
2. Sorteio aleatório do monstro; demais são fugitivos.
3. Teletransporte para a arena; partida planejada de 180 segundos.
4. Monstro ataca e derruba fugitivos.
5. Ferimentos e resgate.
6. Resultado, moedas e retorno ao lobby.

## Regras de ferimento e resgate (mecânica criada por Junior e o filho)
- Monstro acerta: fugitivo cai.
- Tempo para resgate: 10 segundos.
- Resgate leva 3 segundos, com o salvador perto do companheiro.
- Resgatado volta machucado: anda mais devagar, braço machucado/quebrado (animação mancando segurando o braço), não pode salvar outro jogador.
- Só um resgate por jogador por rodada; segunda captura elimina.
- Sem resgate em 10 segundos: eliminado.

## Monstros (conceitos próprios, inspirados em arquétipos)
- Perseguidor mascarado: ataques físicos e perseguição.
- Monstro verde natalino: habilidades especiais e movimentos rápidos.
- Observação: criar nomes, visual e habilidades originais, sem copiar personagens protegidos.

## Poderes planejados
Fugitivos: Impulso, Rasteira, Invisibilidade, Superpulo, Escudo, Distração.
Monstros: Ataque especial, Corrida monstruosa, Rastreamento, Grito de terror, Armadilha.
Todos com tempo de recarga.

## Economia
Moedas por sobreviver, participar, salvar companheiros, vencer como monstro e desafios. Loja para personagens, skins, efeitos, animações e melhorias equilibradas. Progresso salvo entre sessões.

## O que já funciona (segundo o documento trazido por Junior em 05/12/2026)
- Arena e lobby criados pelo script, obstáculos e árvores, teletransporte básico.
- Lobby com contagem, partida de 180 segundos, papéis de pegador e fugitivo, captura por contato.
- HUD: faixa de status, cronômetro, fugitivos em amarelo, título PEGA-PEGA EXTREMO acima da faixa, faixa redimensionada com borda amarela (testado e confirmado).
- Base de moedas e recompensas no código inicial.

## A fazer
- Sorteio aleatório definitivo do monstro e aparência do monstro.
- Ataque com detecção de acerto e queda.
- Resgate (10s/3s), limite de um por rodada, eliminação na segunda captura.
- Ferimento: lentidão, animação, estado de ferido, recuperação entre rodadas.
- Poderes com botões e recarga.
- Modelos, skins, animações, sons e efeitos.
- Loja, desbloqueios, inventário e salvamento.
- Menu, lobby, testes multiplayer, publicação.

## Estrutura atual no Studio
- Workspace: mapa criado pelo script (lobby, arena, obstáculos).
- ServerScriptService: script `PegaPegaExtremo` (mapa, rodadas, jogadores, captura).
- Players > PlayerGui: `PegaPegaHUD`.

## Código completo
O texto integral da versão atual (0.2) não foi recuperado no documento trazido; só trechos da HUD. Não inventar substituto como se fosse o original. Próximo passo obrigatório: preservar o script atual que está no Studio (copiar o código integral ou exportar o lugar) e guardar como base antes de adicionar mecânicas.

## Roteiro
1. Preservar/backup do script atual e subir no GitHub via Rojo.
2. Sorteio aleatório do monstro.
3. Ataque e queda.
4. Resgate e ferimento.
5. Poderes.
6. Personagens/skins/sons.
7. Loja e salvamento.
8. Acabamento e testes.
9. Publicação.

## Garantias técnicas
- Sorteio não escolhe quem saiu; monstro não salva; caído não corre nem usa poder.
- Resgate validado pelo servidor; um resgate por rodada.
- Poderes com limites/recarga; moedas e desbloqueios persistentes.
- Funcionar em computador e celular.
