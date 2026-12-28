# Past Fears — normalização da arte

A pixel art do protagonista, do fantasma e da lanterna define a linguagem visual do jogo. A caligrafia branca continua nos menus e o papel pautado identifica a escola. Não aplicar traços de giz sobre os personagens.

[Abrir a prancha dos 59 sprites](REFERENCIAS_ARTE.html) no navegador. O botão de ampliação alterna entre 4×, 1× e 2×. Compare cada figura sobre os três fundos. Use “Só alterados” para filtrar a seleção e “Arte atual” para alternar entre as versões. As setas avançam pelos frames dos recursos alterados, sem os efeitos de iluminação do jogo.

## Fundos dos capítulos

Os três fundos em 1280 × 720 elevam o total para 42 sprites atualizados. Cada piso usa uma imagem estática e uma animação desenhada por `obj_fundo_animado` a 10 passos por segundo. O efeito fica entre o fundo e as paredes, abaixo dos personagens e da iluminação.

- **Quarto.** Tábuas de madeira com veios, juntas e pregos. A luz da lanterna revela partículas de poeira.
- **Escola.** Papel azul-claro com pauta, margem vermelha e rabiscos. Pequenos traços de lápis aparecem e se apagam entre as linhas.
- **Espelho.** Ladrilhos violetas com reflexos diagonais que percorrem o interior de algumas peças.

## Versão 1.0.1.5

A segunda rodada atualizou 15 sprites, incluindo a sombra já revisada, com 53 frames. Ao todo, 39 dos 59 recursos receberam arte nova desde o início da normalização. Use o botão **Animar** na prancha para conferir os ciclos desta rodada. A velocidade de reprodução no jogo também depende do objeto.

- A protagonista respira e pisca em repouso. Os passos e o cabelo preservam a direção de movimento.
- A lanterna tem quatro momentos de chama. O fantasma flutua e a sombra mantém só os olhos vermelhos visíveis sob a camada escura.
- A prova tem quatro frames com variação da dobra e do carimbo. O papel, os corações, o número e os cartões acompanham a paleta dos demais objetos.
- A caligrafia dos menus, os cenários de fundo e os recursos técnicos foram preservados.

## Primeira rodada de normalização

Foram redesenhados 25 dos 59 sprites, com 48 frames. Esse total inclui o clone e a sombra, concluídos antes da revisão dos demais grupos. Os 34 recursos restantes mantêm a arte da revisão de referência.

| Grupo | Sprites alterados | Frames | Decisão |
| --- | ---: | ---: | --- |
| Personagens e inimigos | 6 | 14 | Usar a silhueta do jogador no clone e no reflexo. Diferenciar os estados do armário pelas portas e pelos olhos. |
| Escola | 7 | 13 | Unificar as borrachas e destacar os objetos sobre a pauta. Preservar o papel e a prova. |
| Combate | 4 | 12 | Distinguir os disparos pela silhueta e marcar a defesa perfeita com um anel ciano. |
| Cenário | 6 | 7 | Compartilhar as bordas dos obstáculos e alinhar os cantos das paredes. |
| Interface | 2 | 2 | Atualizar a barra e o marcador de volume. Manter títulos, botões, cartões, número e corações. |

### Verificações

O projeto compilou para Windows VM no GameMaker 2026.1.1.30. Os 48 PNGs de frame coincidem com os arquivos das respectivas camadas. O código e os metadados do projeto permaneceram intactos.

Uma cópia temporária instrumentada desenhou os frames, abriu menu, opções, história com dois cartões e as nove salas dos capítulos. O teste comparou dimensões, contagens de frames, origens e caixas de colisão dos 59 sprites com a versão original. Não houve divergências. A passagem breve pelas salas não cobre uma partida completa, as transições de cada chefe em combate nem a interação manual com o controle de volume.

## Como desenhar

- **Personagens.** No primeiro frame das quatro poses de 32 × 32 do protagonista, cada bloco de 2 × 2 tem cor uniforme. Para o clone, desenhar primeiro numa grade de 16 × 16 e ampliar sem interpolação. Manter o volume do cabelo, a posição dos pés e o contorno escuro. Usar a postura e os olhos para distinguir a ameaça mesmo em tons de cinza.
- **Inimigos.** Seguir o fantasma na economia de detalhes. Construir uma silhueta própria, separar sombra e base em áreas contínuas e reservar pixels isolados para olhos e brilhos. Conferir a leitura da borda escura sobre a madeira do capítulo 1.
- **Objetos.** A lanterna usa detalhes de 1 px para separar alça, metal e chama. Usar essa escala quando blocos de 2 px apagarem a função do objeto. Evitar suavização nas bordas e gradientes automáticos.
- **Cor.** Escolher as cores por material e função. Os valores abaixo foram extraídos dos primeiros frames. São amostras para reaproveitar, sem limitar todos os capítulos à mesma paleta.

| Referência | Cores observadas |
| --- | --- |
| Protagonista | Contorno `#000000`, cabelo `#1E0827` e `#3C134F`, pele `#C7623D` e `#C78C3D`, roupa `#091242` e `#195176` |
| Fantasma | Borda `#352828`, sombra `#4C4242`, corpo `#736565`, olhos `#9B1212` |
| Lanterna | Metal `#6B6B6B` e `#B8B8B8`, chama `#C9591C`, `#FF9800` e `#FFDCC9` |

## Plano de referência

1. **Personagens e inimigos.** Começar pelo clone para comparar diretamente com o jogador. Dar à sombra uma massa irregular que se reconheça sem os olhos. Substituir o círculo e o retângulo do pai por uma figura de ombros tensos e sobrancelhas baixas. No armário, usar portas e fresta como rosto. No espelho, repetir a moldura do gerador e distorcer o reflexo.
2. **Escola.** Aproveitar a inclinação e os dois materiais de `spr_enemy_eraser` para redesenhar `spr_enemy_borracha`. Simplificar as transições de cor na versão pequena. Manter a leitura dos símbolos e a nota vermelha da prova. Conferir avião, lápis, papel, questão e balão contra a pauta clara.
3. **Combate.** Diferenciar os disparos pela forma e pela cor. Usar o âmbar da lanterna no tiro de luz, com núcleo claro e borda visível sobre o papel. Revisar o arco do golpe e o escudo em movimento.
4. **Cenário.** Testar primeiro a porta com batente e maçaneta legíveis. Reaproveitar cantos e bordas nos três obstáculos. Conferir emendas das paredes e evitar detalhe que esconda projéteis.
5. **Interface.** Preservar títulos e botões. Comparar os quatro frames dos três corações antes de alterar o terceiro. Alinhar a barra e o marcador de volume e conferir o número e os cartões no tamanho de uso.

Cada grupo inclui peças de comparação. Redesenhar apenas o que destoar ao lado das referências. Esta ordem substitui a fila inicial de 30 redesenhos da auditoria de 09/12/2026.

## Recursos técnicos e legados

- `Sprite26` corresponde a `obj_wall1` e `Sprite30` a `obj_wall`. As instâncias diretas aparecem em `rm_sala1` e `rm_sala2`, fora das nove salas dos capítulos. A movimentação consulta colisões com `obj_wall`. Os dois recursos foram preservados sem renomeação.
- `Sprite28` fica em `Sprites/legado`, sem referência direta encontrada fora do cadastro e da ordenação. Deixar fora da produção até confirmar uso.
- `spr_black` está associado a `obj_tele1` e `obj_tele2`. Preservar sua função. Manter os fundos como contexto para testes de contraste.

## Lista de verificação para futuras alterações

- [ ] Comparar com a referência lado a lado em 1× e na escala real da sala.
- [ ] Verificar contraste, transparência e silhueta em todos os frames.
- [ ] Preservar dimensões, origem, ordem e duração dos frames. Conferir se mudanças no alfa alteraram a máscara de colisão.
- [ ] Conferir no GameMaker o movimento, as colisões e os estados visuais relevantes.

## Inventário

Os nomes e as dimensões seguem a revisão [master · a087ff5](https://github.com/regi-lpf/past-fears/tree/a087ff5578a8607307fefb05985ec90a9cef07df). A coluna de frames reflete a versão 1.0.1.5.

### Referências de pixel art

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_player_idle` | 32 × 32 | 8 | Atualizado |
| `spr_player_downwalk` | 32 × 32 | 2 | Atualizado |
| `spr_player_hwalk` | 32 × 32 | 2 | Atualizado |
| `spr_player_upwalk` | 32 × 32 | 2 | Atualizado |
| `spr_player2_hwalk` | 39 × 39 | 4 | Atualizado |
| `spr_enemy_ghost` | 32 × 32 | 5 | Atualizado |
| `spr_lanterna` | 32 × 32 | 4 | Atualizado |

### 01 · Personagens e inimigos

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_clone` | 32 × 32 | 2 | Atualizado |
| `spr_enemy_sombra` | 48 × 48 | 3 | Atualizado |
| `spr_pai_bravo` | 64 × 64 | 2 | Atualizado |
| `spr_boss_armario` | 96 × 96 | 3 | Atualizado |
| `spr_boss_espelho` | 96 × 96 | 2 | Atualizado |
| `spr_espelho_spawner` | 44 × 64 | 2 | Atualizado |

### 02 · Escola

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_enemy_eraser` | 20 × 20 | 1 | Atualizado |
| `spr_enemy_borracha` | 44 × 30 | 2 | Atualizado |
| `spr_enemy_simbolo` | 32 × 32 | 4 | Atualizado |
| `spr_aviao_papel` | 24 × 20 | 1 | Atualizado |
| `spr_papel` | 16 × 20 | 2 | Atualizado |
| `spr_lapis` | 36 × 12 | 1 | Atualizado |
| `spr_questao` | 68 × 68 | 2 | Atualizado |
| `spr_boss_prova` | 154 × 192 | 4 | Atualizado |
| `spr_fala_ruim` | 96 × 44 | 2 | Atualizado |

### 03 · Combate

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_tiro_luz` | 32 × 32 | 5 | Atualizado |
| `spr_tiro_inimigo` | 16 × 16 | 2 | Atualizado |
| `spr_escudo` | 36 × 36 | 2 | Atualizado |
| `spr_slash` | 80 × 80 | 3 | Atualizado |

### 04 · Cenário

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_porta` | 64 × 64 | 2 | Atualizado |
| `spr_obstaculo` | 60 × 60 | 1 | Atualizado |
| `spr_obstaculo_h` | 160 × 40 | 1 | Atualizado |
| `spr_obstaculo_v` | 40 × 160 | 1 | Atualizado |
| `spr_wall_side` | 64 × 608 | 1 | Atualizado |
| `spr_wall_top` | 1280 × 64 | 1 | Atualizado |

### 05 · Interface e menus

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_heart` | 64 × 64 | 4 | Atualizado |
| `spr_heart2` | 64 × 64 | 4 | Atualizado |
| `spr_heart3` | 64 × 64 | 4 | Atualizado |
| `spr_numero1` | 20 × 20 | 2 | Atualizado |
| `spr_card_upgrade` | 480 × 130 | 3 | Atualizado |
| `spr_slider` | 350 × 197 | 1 | Atualizado |
| `spr_marcador` | 48 × 48 | 1 | Atualizado |
| `spr_menu_title` | 1366 × 768 | 3 | Preservado |
| `spr_menu_jogar` | 350 × 197 | 3 | Preservado |
| `spr_menu_opcoes` | 350 × 197 | 3 | Preservado |
| `spr_menu_sair` | 350 × 197 | 3 | Preservado |
| `spr_pause_title` | 1366 × 768 | 3 | Preservado |
| `spr_gameover_title` | 1366 × 768 | 3 | Preservado |
| `spr_btn_reiniciar` | 350 × 197 | 3 | Preservado |
| `spr_continue` | 350 × 197 | 3 | Preservado |
| `spr_main` | 350 × 197 | 3 | Preservado |
| `spr_resolucao` | 350 × 197 | 3 | Preservado |
| `spr_resolucao1` | 350 × 197 | 3 | Preservado |
| `spr_volume` | 350 × 197 | 4 | Preservado |

### Fundos, colisão e legado

| Sprite | Dimensões (px) | Frames | Arte |
| --- | :---: | ---: | --- |
| `spr_bg_cap1` | 1280 × 720 | 1 | Atualizado |
| `spr_bg_cap2` | 1280 × 720 | 1 | Atualizado |
| `spr_bg_cap3` | 1280 × 720 | 1 | Atualizado |
| `spr_room` | 1280 × 720 | 1 | Preservado |
| `Sprite26` | 32 × 32 | 1 | Preservado |
| `Sprite28` | 438 × 180 | 1 | Preservado |
| `Sprite30` | 20 × 20 | 1 | Preservado |
| `spr_black` | 64 × 64 | 1 | Preservado |
