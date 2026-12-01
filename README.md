# Past Fears

**Past Fears** é um jogo 2D *top-down* de ação em arena com elementos *roguelike-lite* e *RPG-lite*, desenvolvido em **GameMaker Studio 2 (GML)** para a disciplina de **Desenvolvimento de Projeto** do curso Técnico em Informática Integrado ao Ensino Médio (Prof. Dr. Luiz Ricardo Uriarte).

---

## Sobre o Jogo

O jogo acompanha uma criança enfrentando seus medos e traumas ao longo de três fases da vida. Cada capítulo muda a idade do protagonista, a atmosfera da arena, a arma, o objetivo da sala, os inimigos e o chefe final — mostrando, de forma simbólica, como esses medos afetam seu desenvolvimento até a autoaceitação.

### Estrutura da Partida

- **9 salas visuais independentes (`rm_cap1_1` a `rm_cap3_boss`) + menus padrão**:
  - **Menus e telas dedicadas (`folders/Rooms/menus`)**: `rm_menu`, `rm_historia` (narrativa, cartas de melhoria e tela final), `rm_pause` (pausa com captura da sala em `0.30` de opacidade e botões animados), `rm_options` (retorna para `rm_menu` ou `rm_pause`) e `rm_gameover`.
  - **3 capítulos com 3 níveis cada (`folders/Rooms/fases`)**: Nível 1 introdutório, Nível 2 intermediário e Nível 3 com chefe. Cada sala possui seu próprio fundo, paredes `1:1` e obstáculos editáveis diretamente no Room Editor, mantendo pontos aleatórios livres de parede para o jogador e inimigos.
- **Portas, transição e HUD persistente**: ao cumprir o objetivo da sala, a **porta (`obj_porta`)** na parede superior se abre; atravessá-la inicia um *fade* para o próximo nível. Ao entrar em cada sala, um banner anuncia a fase e o nível, e um painel persistente no topo da tela mostra o progresso.
- **Game Over híbrido**: ao perder todos os corações, `rm_gameover` exibe o título animado (`spr_gameover_title`), uma frase dramática específica da idade em que o jogador caiu, pontuação, recorde e botões animados (**Reiniciar**, **Menu**, **Sair**).
- **Vida com meios corações**: o HUD (`obj_health`) exibe corações cheios (`spr_heart`), meios corações (`spr_heart2`) e espaços vazios, permitindo ataques de `2.5` de dano (como as borrachas na Fase 2).
- **Progressão (RPG-lite)**:
  - Concluir um nível normal restaura **1 coração** e concede pontos extras.
  - Ao avançar de capítulo, a vida é totalmente restaurada em `rm_historia` e o jogador escolhe **1 entre 2 cartas clicáveis (`obj_card_upgrade`)**:
    - `+1 CORAÇÃO MÁXIMO` (até 6 corações)
    - `LANTERNA DISPARA MAIS RÁPIDO` (reduz *cooldown* dos ataques)
    - `ATAQUES MAIS FORTES` (aumenta o dano causado)
    - `CORRER MAIS RÁPIDO`
- **Persistência**: configurações de áudio, resolução e o **recorde de pontuação** são salvos localmente em `settings.ini`.

---

## Capítulos

| Capítulo | Idade | Tema | Arma e Objetivo da Sala | Curva de Níveis (1 → 2 → 3 Chefe) | Chefe |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **1** | 4 anos | **O Medo do Escuro** | **Lanterna (`obj_lanterna`)**: dispare tiros de luz para acender as **4 lanternas dos cantos**. Arremesse a lanterna (`3` de dano / abate imediato se vida ≤ 3) e pegue qualquer lanterna acesa com as mãos vazias (retirando-a do canto). | `rm_cap1_1`: `obj_enemy_ghost` · `rm_cap1_2`: + `obj_enemy_sombra` · `rm_cap1_boss`: chefe + fantasmas/sombras | **Monstro do Armário** (`obj_boss_armario`, `spr_boss_armario`) |
| **2** | 8 anos | **O Medo da Escola** | **Lápis (`obj_lapis`) + Aviões de Papel (`obj_aviao_papel`)**: corte com o lápis e colete folhas (`obj_papel`) acumuladas entre as salas do capítulo para lançar aviões perfurantes. **Objetivo**: permanecer sobre os pontos de **questões (`obj_questao`)** para abrir a porta. | `rm_cap2_1`: `obj_enemy_simbolo` (`+ - x /`, alto *knockback*, solta papel) + 3 questões · `rm_cap2_2`: + `obj_enemy_borracha` (`2.5` dano) + 4 questões · `rm_cap2_boss`: chefe + símbolos/borrachas | **A Prova** (`obj_boss_prova`, `spr_boss_prova`) |
| **3** | 12 anos | **O Reflexo** | **Escudo de Espelho (`obj_escudo`)**: lance e chame de volta (`Clique Esquerdo`), ou apare (*parry*) xingamentos (`Clique Direito`) para refleti-los de volta com dano alto. **Objetivo**: quebrar todos os **espelhos escuros (`obj_espelho_spawner`)**. | `rm_cap3_1`: 2 espelhos (`obj_clone` imita 1.5s do movimento e dá *dash* com *stun*) · `rm_cap3_2`: 3 espelhos + `obj_pai_bravo` com balões de *grawlix* (`obj_fala_ruim`) · `rm_cap3_boss`: chefe + clones e pais bravos | **Você Mesmo** (`obj_boss_espelho`, `spr_boss_espelho`) |

---

## Controles

| Tecla / Ação | Função |
| :--- | :--- |
| `W`, `A`, `S`, `D` | Movimentação |
| `Mouse` (mover) | Mirar arma / direção do ataque |
| `Clique Esquerdo` | Fase 1: atirar luz · Fase 2: riscar com o lápis (`obj_slash`) · Fase 3: lançar / chamar escudo |
| `Clique Direito` | Fase 1: arremessar lanterna · Fase 2: lançar avião de papel · Fase 3: aparar (*parry*) xingamentos |
| `Q` | Arremessar lanterna (Fase 1) |
| `ESC` | Pausar (`rm_pause`) / continuar |
| `R` | Reiniciar partida (em `rm_pause` ou `rm_gameover`) |
| `M` | Voltar ao menu principal (em `rm_pause`) |
| `ENTER` ou `ESPAÇO` | Avançar `rm_historia` |
| `1` ou `2` | Escolher carta de melhoria em `rm_historia` |
| `F` | Alternar tela cheia |
| `K` *(modo debug `F6`)* | Concluir o nível atual e abrir a porta para testes |

---

## Arquitetura do Projeto

- **`folders/Rooms/menus`**: `rm_menu`, `rm_historia`, `rm_pause`, `rm_options`, `rm_gameover`.
- **`folders/Rooms/fases`**: `rm_cap1_1`, `rm_cap1_2`, `rm_cap1_boss`, `rm_cap2_1`, `rm_cap2_2`, `rm_cap2_boss`, `rm_cap3_1`, `rm_cap3_2`, `rm_cap3_boss`.
- **`folders/Objects/core`**: `obj_game`, `obj_fase`, `obj_porta`, `obj_iluminacao`, `obj_health`.
- **`folders/Objects/player` e `armas`**: `obj_player`, `obj_lanterna`, `obj_tiro_luz`, `obj_lapis`, `obj_slash`, `obj_aviao_papel`, `obj_papel`, `obj_escudo`.
- **`folders/Objects/inimigos` e `chefes`**: `obj_inimigo`, `obj_enemy_ghost` (pai de `obj_enemy_sombra`, `obj_enemy_simbolo`, `obj_enemy_borracha`), `obj_clone`, `obj_pai_bravo`, `obj_fala_ruim`, `obj_tiro_inimigo`, `obj_boss_armario`, `obj_boss_prova`, `obj_boss_espelho`.
- **`folders/Objects/cenario`**: `obj_wall` (pai de `obj_wall_top`, `obj_wall_side`, `obj_obstaculo`, `obj_obstaculo_h`, `obj_obstaculo_v`), `obj_questao`, `obj_espelho_spawner`.
- **`folders/Objects/menus`**: `obj_jogar`, `obj_opcoes`, `obj_sair`, `obj_continue`, `obj_reiniciar`, `obj_main`, `obj_slider`, `obj_resolucao`, `obj_historia`, `obj_card_upgrade`.

> **Nota:** Recursos de protótipos anteriores (`rm_sala1`, `rm_sala2`, `obj_player2`, `obj_enemy_eraser`, `obj_numero1`, `obj_tele1`, `obj_tele2`) permanecem preservados nas pastas `legado`.

---

## Guia para Equipe de Arte (Substituição de Sprites e Salas)

Todos os elementos do jogo usam **sprites dedicados** (`draw_self()` sem tinturas forçadas no código — apenas flash vermelho ao receber dano). Para atualizar a arte **sem editar nenhum código**:

1. **Edição direta de sprites** (mantenha tamanho, origem e *Collision Mask*):
   - **Fundos (`1280×720`, origem `0,0`)**: `spr_bg_cap1`, `spr_bg_cap2`, `spr_bg_cap3`.
   - **Paredes e obstáculos (origem `0,0`, *Full Image mask*)**: `spr_wall_top` (`1280×64`), `spr_wall_side` (`64×608`), `spr_obstaculo` (`60×60`), `spr_obstaculo_h` (`160×40`), `spr_obstaculo_v` (`40×160`). Você pode mover, duplicar ou adicionar obstáculos diretamente nas camadas `Walls` das 9 salas no Room Editor!
   - **Cenário interativo (origem `Center`)**: `spr_porta` (`64×64`, 2 quadros: `0` fechada, `1` aberta), `spr_questao` (`68×68`, 2 quadros: `0` pendente, `1` resolvida), `spr_espelho_spawner` (`44×64`, 2 quadros: `0` intacto, `1` rachado).
   - **Armas e projéteis (origem `Center`, apontando para a direita `0°`)**: `spr_lanterna` (`32×32`), `spr_tiro_luz` (`32×32`, 5 quadros), `spr_lapis` (`36×12`), `spr_slash` (`80×80`, 3 quadros), `spr_aviao_papel` (`24×20`), `spr_papel` (`16×20`, 2 quadros), `spr_escudo` (`36×36`, 2 quadros: `0` normal, `1` *parry*), `spr_tiro_inimigo` (`16×16`, 2 quadros), `spr_fala_ruim` (`96×44`, 2 quadros: `0` hostil, `1` rebatida).
   - **Inimigos e Chefes (origem `Center`)**: `spr_enemy_ghost` (`32×32`, 5 quadros), `spr_enemy_sombra` (`48×48`, 3 quadros), `spr_enemy_simbolo` (`32×32`, 4 quadros: `+`, `-`, `x`, `/`), `spr_enemy_borracha` (`44×30`, 2 quadros), `spr_clone` (`32×32`, 2 quadros), `spr_pai_bravo` (`64×64`, 2 quadros), `spr_boss_armario` (`96×96`, 3 quadros: `0` oculto, `1` revelado/investida, `2` atordoado), `spr_boss_prova` (`154×192`), `spr_boss_espelho` (`96×96`, 2 quadros).
   - **Menus desenhados à mão (3 quadros em `4–6 FPS`)**: `spr_gameover_title` (`1366×768`), `spr_btn_reiniciar` (`350×197`), `spr_card_upgrade` (`480×130`), além dos existentes `spr_menu_title`, `spr_pause_title`, `spr_continue`, `spr_main`, `spr_menu_jogar`, `spr_menu_opcoes`, `spr_menu_sair`.

---

## Como Executar

1. Abra `past-fears.yyp` no **GameMaker Studio 2**.
2. Pressione **`F5`** para executar normalmente (ou **`F6`** para modo debug).

---

## Equipe

- **Parte criativa e enredo**: Enzo G. Miranda
- **Desenvolvimento (código)**: Reginaldo L. Plácido Filho
- **Desenvolvimento gráfico e apresentações**: Amanda Eyng
