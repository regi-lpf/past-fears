# Guia de Desenvolvimento — Past Fears

Este documento reúne informações técnicas para quem precisa executar, manter ou editar o projeto **Past Fears** no GameMaker Studio 2.

## Ambiente e execução

1. Abra o arquivo `past-fears.yyp` no **GameMaker Studio 2**.
2. Pressione **F5** para executar normalmente ou **F6** para iniciar em modo debug.

No modo debug, a tecla **K** conclui o nível atual e abre a porta, facilitando testes de progressão.

## Organização do projeto

Os recursos são organizados principalmente pelas pastas abaixo:

| Pasta | Conteúdo |
| :--- | :--- |
| `folders/Rooms/menus` | `rm_menu`, `rm_historia`, `rm_pause`, `rm_options`, `rm_gameover`. |
| `folders/Rooms/fases` | As nove salas dos três capítulos: `rm_cap1_1`, `rm_cap1_2`, `rm_cap1_boss`, `rm_cap2_1`, `rm_cap2_2`, `rm_cap2_boss`, `rm_cap3_1`, `rm_cap3_2`, `rm_cap3_boss`. |
| `folders/Objects/core` | Sistemas centrais: `obj_game`, `obj_fase`, `obj_porta`, `obj_iluminacao`, `obj_health`. |
| `folders/Objects/player` e `armas` | Jogador, armas, ataques e projéteis. |
| `folders/Objects/inimigos` e `chefes` | Classes-base de inimigos, inimigos específicos e chefes. |
| `folders/Objects/cenario` | Paredes, obstáculos e objetos interativos do cenário. |
| `folders/Objects/menus` | Objetos responsáveis pelos menus, opções, botões e cartas de melhoria. |

### Salas e fluxo de jogo

- O jogo possui **nove salas de fase**, distribuídas em três capítulos com três níveis cada: dois níveis regulares e um nível de chefe.
- Cada sala possui seu próprio fundo, paredes e obstáculos, editáveis pelo Room Editor.
- Ao cumprir o objetivo da sala, a porta superior é aberta. Atravessá-la inicia a transição para o próximo nível.
- Um HUD persistente apresenta a vida e o progresso; banners identificam o capítulo e o nível atual.
- A tela de fim de jogo apresenta pontuação, recorde e opções para reiniciar, voltar ao menu ou sair.

### Sistemas de jogo

- **Vida:** o HUD representa corações inteiros, meios corações e espaços vazios. O sistema aceita dano fracionado, como os ataques de 2,5 pontos da borracha no capítulo 2.
- **Progressão:** concluir um nível regular restaura um coração e concede pontos extras.
- **Melhorias:** ao avançar de capítulo, a vida é restaurada e o jogador escolhe uma entre duas melhorias. As opções possíveis são aumentar a vida máxima (até seis corações), acelerar os disparos da lanterna, aumentar o dano ou aumentar a velocidade de movimento.
- **Persistência:** configurações de áudio, resolução e recorde são armazenados localmente em `settings.ini`.

## Guia de arte: substituição de sprites e edição de salas

Os elementos utilizam sprites dedicados. Em geral, o código chama `draw_self()` sem aplicar tinturas; a exceção visual é o flash vermelho ao receber dano.

Ao substituir sprites, preserve **dimensões, origem, máscara de colisão e quantidade/ordem de quadros** sempre que indicadas abaixo.

### Fundos, paredes e obstáculos

- **Fundos:** `spr_bg_cap1`, `spr_bg_cap2`, `spr_bg_cap3` — **1280×720**, origem `(0, 0)`.
- **Paredes:** origem `(0, 0)`, máscara *Full Image*:
  - `spr_wall_top` — **1280×64**
  - `spr_wall_side` — **64×608**
- **Obstáculos:** origem `(0, 0)`:
  - `spr_obstaculo` — **60×60**
  - `spr_obstaculo_h` — **160×40**
  - `spr_obstaculo_v` — **40×160**

Os obstáculos podem ser movidos, duplicados ou adicionados diretamente às camadas `Walls` das nove salas pelo Room Editor. Ao editar o layout, mantenha áreas livres para o surgimento do jogador e dos inimigos.

### Cenário interativo

Origem `Center`:

| Sprite | Dimensões | Quadros |
| :--- | :---: | :--- |
| `spr_porta` | 64×64 | 2: fechada, aberta |
| `spr_questao` | 68×68 | 2: pendente, resolvida |
| `spr_espelho_spawner` | 44×64 | 2: intacto, rachado |

### Armas e projéteis

Origem `Center`; sprites direcionais apontam para a direita (`0°`):

| Sprite | Dimensões | Quadros |
| :--- | :---: | :---: |
| `spr_lanterna` | 32×32 | — |
| `spr_tiro_luz` | 32×32 | 5 |
| `spr_lapis` | 36×12 | — |
| `spr_slash` | 80×80 | 3 |
| `spr_aviao_papel` | 24×20 | — |
| `spr_papel` | 16×20 | 2 |
| `spr_escudo` | 36×36 | 2: normal, *parry* |
| `spr_tiro_inimigo` | 16×16 | 2 |
| `spr_fala_ruim` | 96×44 | 2: hostil, rebatida |

### Inimigos e chefes

Origem `Center`:

| Sprite | Dimensões | Quadros |
| :--- | :---: | :--- |
| `spr_enemy_ghost` | 32×32 | 5 |
| `spr_enemy_sombra` | 48×48 | 3 |
| `spr_enemy_simbolo` | 32×32 | 4: `+`, `-`, `x`, `/` |
| `spr_enemy_borracha` | 44×30 | 2 |
| `spr_clone` | 32×32 | 2 |
| `spr_pai_bravo` | 64×64 | 2 |
| `spr_boss_armario` | 96×96 | 3: oculto, revelado/investida, atordoado |
| `spr_boss_prova` | 154×192 | — |
| `spr_boss_espelho` | 96×96 | 2 |

### Elementos de menu

Os sprites abaixo usam animações de três quadros, a **4–6 FPS**:

- `spr_gameover_title` — **1366×768**
- `spr_btn_reiniciar` — **350×197**
- `spr_card_upgrade` — **480×130**

Também existem `spr_menu_title`, `spr_pause_title`, `spr_continue`, `spr_main`, `spr_menu_jogar`, `spr_menu_opcoes` e `spr_menu_sair`.

## Convenções e observações

- As nove salas de fase ficam em `folders/Rooms/fases`; telas e menus ficam em `folders/Rooms/menus`.
- Os objetos de inimigos compartilham uma classe-base: `obj_inimigo` é pai de `obj_enemy_ghost`, que por sua vez é pai de `obj_enemy_sombra`, `obj_enemy_simbolo` e `obj_enemy_borracha`.
- `obj_wall` é pai de `obj_wall_top`, `obj_wall_side`, `obj_obstaculo`, `obj_obstaculo_h` e `obj_obstaculo_v`.
- Recursos de protótipos anteriores — `rm_sala1`, `rm_sala2`, `obj_player2`, `obj_enemy_eraser`, `obj_numero1`, `obj_tele1` e `obj_tele2` — permanecem preservados nas pastas `legado`.
