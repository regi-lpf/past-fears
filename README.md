# Past Fears

**Past Fears** é um jogo 2D *top-down* de ação em arena com elementos *roguelike-lite* e *RPG-lite*, desenvolvido em **GameMaker Studio 2 (GML)** para a disciplina de **Desenvolvimento de Projeto** do curso Técnico em Informática Integrado ao Ensino Médio (Prof. Dr. Luiz Ricardo Uriarte).

---

## Sobre o Jogo

O jogo acompanha uma criança enfrentando seus medos e traumas ao longo de três fases da vida. Cada capítulo muda a idade do protagonista, a atmosfera da arena, a arma, o objetivo da sala, os inimigos e o chefe final — mostrando, de forma simbólica, como esses medos afetam seu desenvolvimento até a autoaceitação.

### Estrutura da Partida

- **3 capítulos com 3 níveis cada** (Nível 1 introdutório, Nível 2 intermediário e Nível 3 com chefe — **9 salas no total**). Cada nível conta com um **layout próprio** de obstáculos (`sala_layout`, espelhado aleatoriamente) e ponto inicial variado do jogador livre de paredes.
- **Portas, transição e HUD persistente**: ao cumprir o objetivo da sala, a **porta (`obj_porta`)** na parede superior se abre com destaque luminoso; atravessá-la inicia um *fade* para o próximo nível. Ao entrar em cada sala, um banner anuncia a fase e o nível, e um painel persistente no topo da tela mostra a fase atual e o progresso do objetivo.
- **Game Over híbrido e morte permanente**: ao perder todos os corações, a partida termina em `rm_gameover` exibindo uma frase dramática específica da idade em que o jogador caiu, junto à pontuação, ao recorde e ao atalho `[R]` para tentar novamente.
- **Vida com meios corações**: o HUD (`obj_health`) exibe corações cheios (`spr_heart`), meios corações (`spr_heart2`) e espaços vazios, permitindo ataques de `2.5` de dano (como as borrachas na Fase 2).
- **Progressão (RPG-lite)**:
  - Concluir um nível normal restaura **1 coração** e concede pontos extras.
  - Ao avançar de capítulo, a vida é totalmente restaurada e o jogador escolhe **1 entre 2 melhorias aleatórias**:
    - `+1 CORAÇÃO MÁXIMO` (até 6 corações)
    - `LANTERNA DISPARA MAIS RÁPIDO` (reduz *cooldown* dos ataques)
    - `ATAQUES MAIS FORTES` (aumenta o dano causado)
    - `CORRER MAIS RÁPIDO`
- **Persistência**: configurações de áudio, resolução e o **recorde de pontuação** são salvos localmente em `settings.ini`.

---

## Capítulos

| Capítulo | Idade | Tema | Arma e Objetivo da Sala | Curva de Níveis (1 → 2 → 3 Chefe) | Chefe |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **1** | 4 anos | **O Medo do Escuro** | **Lanterna (`obj_lanterna`)**: dispare tiros de luz para acender as **4 lanternas dos cantos**. Você pode arremessar sua lanterna (`3` de dano / abate imediato se vida ≤ 3) e pegar qualquer lanterna acesa com as mãos vazias (retirando-a do canto). Acender os 4 cantos ilumina a sala e abre a porta. | Nível 1: fantasmas · Nível 2: fantasmas + sombras mais rápidas · Nível 3: chefe + fantasmas/sombras | **Monstro do Armário** (`obj_boss_armario`) — oculto nas sombras, revelado pela lanterna ou tiro/arremesso; atordoado ao bater na parede |
| **2** | 8 anos | **O Medo da Escola** | **Lápis (`obj_lapis`) + Aviões de Papel (`obj_aviao_papel`)**: corte com o lápis e colete folhas (`obj_papel`) acumuladas entre as salas do capítulo para lançar aviões perfurantes. **Objetivo**: permanecer sobre os pontos de **questões (`obj_questao`)** até resolvê-las para abrir a porta. | Nível 1: símbolos matemáticos (`+`, `-`, `x`, `/`, alto *knockback*, soltam papel) + 3 questões · Nível 2: símbolos + borrachas (`2.5` de dano) + 4 questões · Nível 3: chefe + símbolos/borrachas | **A Prova** (`obj_boss_prova`) — dispara leques de projéteis e invoca símbolos matemáticos |
| **3** | 12 anos | **O Reflexo** | **Escudo de Espelho (`obj_escudo`)**: lance o escudo e chame-o de volta (`Clique Esquerdo`), ou apare (*parry*) xingamentos (`Clique Direito`) para refleti-los de volta com dano alto. **Objetivo**: quebrar todos os **espelhos escuros (`obj_espelho_spawner`)** para abrir a porta. | Nível 1: 2 espelhos escuros (clones malignos `obj_clone` que imitam 1.5s do seu movimento e dão *dash* com *stun*) · Nível 2: 3 espelhos + pais bravos (`obj_pai_bravo`) com balões de *grawlix* (`obj_fala_ruim`) · Nível 3: chefe + clones e pais bravos | **Você Mesmo** (`obj_boss_espelho`) — movimentação espelhada, dispara falas rebatíveis, rajadas radiais e invoca clones |

---

## Controles

| Tecla / Ação | Função |
| :--- | :--- |
| `W`, `A`, `S`, `D` | Movimentação |
| `Mouse` (mover) | Mirar arma / direção do ataque |
| `Clique Esquerdo` | Fase 1: atirar luz · Fase 2: riscar com o lápis · Fase 3: lançar / chamar escudo |
| `Clique Direito` | Fase 1: arremessar lanterna · Fase 2: lançar avião de papel · Fase 3: aparar (*parry*) xingamentos |
| `Q` | Arremessar lanterna (Fase 1) |
| `ESC` | Pausar / continuar na própria sala (overlay com botões clicáveis **Continuar**, **Reiniciar** e **Menu**) |
| `R` | Reiniciar partida (no menu de pausa ou na tela de *Game Over*) |
| `M` (pausado) | Voltar ao menu principal |
| `ENTER` ou `ESPAÇO` | Avançar telas de história |
| `1` ou `2` | Escolher melhoria entre capítulos |
| `F` | Alternar tela cheia |
| `K` *(modo debug `F6`)* | Concluir o nível atual e abrir a porta para testes |

---

## Inspirações

- **The Binding of Isaac**: combate em salas fechadas contra monstros simbólicos sob a perspectiva de uma criança.
- **Enter the Gungeon**: ritmo de *arena shooter* com projéteis, esquiva e reinício completo ao morrer.
- **Little Fears (RPG de Mesa)**: a ideia de materializar medos infantis e traumas como criaturas únicas de cada fase.

---

## Tecnologias

- **GameMaker Studio 2** (GML)
- **Piskel** (criação de *pixel art* e animações)
- **INI (`settings.ini`)** (persistência local de volume, resolução e recorde)

---

## Arquitetura do Projeto

- **`scripts/scr_jogo/`**: estado global da partida (`global.papel`, `global.mult_dano`, etc.), definição dos capítulos, `sala_inimigos` e `sala_layout` (3 níveis por capítulo), sistema de melhorias, `dano_player` / `dano_inimigo`, *grawlix*, barra de chefe e salvamento de recorde.
- **`scripts/move_state/` e `scripts/get_input/`**: leitura de controles, movimentação 8 direções com *knockback* e colisão com paredes (`obj_wall` / `obj_wall1`).
- **`objects/obj_fase/` e `objects/obj_porta/`**: controlador da arena (`rm_sala1`), posicionamento variado do jogador, geração de layouts/objetivos, banners e HUD persistente, *fade* e porta de saída.
- **`objects/obj_game/`**: controle de pausa na própria sala (overlay com `spr_pause_title`, botões **Continuar** / **Reiniciar** / **Menu** e captura de `application_surface`), áudio ambiente, tela de *Game Over* híbrida e exibição de recorde.
- **`objects/obj_player/` e `objects/obj_health/`**: protagonista (arma por capítulo, *stun*, histórico de 1.5s para clones) e HUD com suporte a meios corações.
- **Armas e mecânicas por fase**:
  - Fase 1: `obj_lanterna`, `obj_tiro_luz`, `obj_iluminacao`.
  - Fase 2: `obj_lapis`, `obj_aviao_papel`, `obj_papel`, `obj_questao`.
  - Fase 3: `obj_escudo`, `obj_espelho_spawner`, `obj_clone`, `obj_pai_bravo`, `obj_fala_ruim`.
- **`objects/obj_inimigo/`**: objeto pai para inimigos (`obj_enemy_ghost`, `obj_clone`, `obj_espelho_spawner`) e chefes (`obj_boss_armario`, `obj_boss_prova`, `obj_boss_espelho`), além de projéteis (`obj_tiro_inimigo`).

> **Nota:** Recursos de protótipos anteriores (`rm_sala2`, `obj_player2`, `obj_enemy_eraser`, `obj_numero1`, `obj_tele1`, `obj_tele2`, `rm_pause`, `obj_continue`) permanecem no projeto sem uso no fluxo principal.

---

## Como Executar

1. Abra `past-fears.yyp` no **GameMaker Studio 2**.
2. Pressione **`F5`** para executar normalmente (ou **`F6`** para modo debug).

---

## Próximos Passos (Arte e Polimento)

- Sprites dedicados para os chefes (`obj_boss_armario`, `obj_boss_prova`, `obj_boss_espelho`), armas (`obj_lapis`, `obj_escudo`, `obj_aviao_papel`) e inimigos dos capítulos 2 e 3.
- Cenários temáticos exclusivos para cada capítulo (quarto escuro, ambiente escolar e quarto com espelho).
- Fonte adicional em tamanho menor com suporte completo a acentuação para textos narrativos e HUD.

---

## Equipe

- **Parte criativa e enredo**: Enzo G. Miranda
- **Desenvolvimento (código)**: Reginaldo L. Plácido Filho
- **Desenvolvimento gráfico e apresentações**: Amanda Eyng
