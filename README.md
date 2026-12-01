# Past Fears

**Past Fears** é um jogo 2D *top-down* de ação em arena com elementos *roguelike-lite* e *RPG-lite*, desenvolvido em **GameMaker Studio 2 (GML)** para a disciplina de **Desenvolvimento de Projeto** do curso Técnico em Informática Integrado ao Ensino Médio (Prof. Dr. Luiz Ricardo Uriarte).

---

## Sobre o Jogo

O jogo acompanha uma criança enfrentando seus medos e traumas ao longo de três fases da vida. Cada capítulo muda a idade do protagonista, a atmosfera da arena, os inimigos e o chefe final — mostrando, de forma simbólica, como esses medos afetam seu desenvolvimento até a autoaceitação.

### Estrutura da Partida

- **3 capítulos**, cada um composto por **3 salas de combate aleatórias** (com posição inicial do jogador, obstáculos e inimigos sorteados) seguidas por **1 sala de chefe**.
- **Morte permanente (roguelike-lite)**: ao perder todos os corações, a partida termina em *Game Over* e recomeça do início.
- **Progressão (RPG-lite)**:
  - Limpar uma sala normal restaura **1 coração** e concede pontos extras.
  - Ao avançar de capítulo, a vida é totalmente restaurada e o jogador escolhe **1 entre 2 melhorias aleatórias**:
    - `+1 CORAÇÃO MÁXIMO` (até 6 corações)
    - `LANTERNA DISPARA MAIS RÁPIDO`
    - `LUZ MAIS FORTE (CONE MAIOR)`
    - `CORRER MAIS RÁPIDO`
- **Persistência**: configurações de áudio, resolução e o **recorde de pontuação** são salvos localmente em `settings.ini`.

---

## Capítulos

| Capítulo | Idade | Tema | Atmosfera | Inimigos | Chefe |
| :--- | :---: | :--- | :--- | :--- | :--- |
| **1** | 4 anos | **O Medo do Escuro** | Escuridão intensa (`0.95`), iluminação dinâmica pela lanterna | Fantasmas | **Monstro do Armário** (`obj_boss_armario`) — oculto nas sombras, revelado pela lanterna ou tiro de luz; fica atordoado ao colidir com paredes durante a investida |
| **2** | 8 anos | **O Medo da Escola** | Sala iluminada com tonalidade azulada | Notas vermelhas e Borrachas | **A Prova** (`obj_boss_prova`) — dispara leques de projéteis e invoca notas durante o combate |
| **3** | 12 anos | **O Reflexo** | Penumbra roxa (`0.55`) | Comentários (atiradores) e Pensamentos | **Ele Mesmo** (`obj_boss_espelho`) — movimentação espelhada em relação ao jogador, rajadas de 3 tiros e ataque radial abaixo de 50% de vida |

---

## Controles

| Tecla / Ação | Função |
| :--- | :--- |
| `W`, `A`, `S`, `D` | Movimentação |
| `Mouse` (mover) | Mirar a lanterna |
| `Clique Esquerdo` | Disparar tiro de luz |
| `ESC` | Pausar / continuar na própria sala |
| `M` (pausado) | Voltar ao menu principal |
| `ENTER` ou `ESPAÇO` | Avançar telas de história e sair de salas limpas |
| `1` ou `2` | Escolher melhoria entre capítulos |
| `F` | Alternar tela cheia |
| `K` *(modo debug `F6`)* | Eliminar todos os inimigos da sala atual |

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

- **`scripts/scr_jogo/`**: estado global da partida, definição dos capítulos, sistema de melhorias, dano ao jogador, barra de chefe e salvamento de recorde.
- **`scripts/move_state/` e `scripts/get_input/`**: leitura de controles, movimentação 8 direções com *knockback* e colisão com paredes (`obj_wall` / `obj_wall1`).
- **`objects/obj_fase/`**: controlador da arena (`rm_sala1`), responsável por posicionar o jogador em pontos variados, gerar obstáculos e inimigos, gerenciar telas de história/melhorias e transitar entre salas e capítulos.
- **`objects/obj_game/`**: controle de pausa na própria sala (captura de `application_surface`), áudio ambiente, *Game Over* e exibição de recorde.
- **`objects/obj_player/` e `objects/obj_lanterna/`**: protagonista, invulnerabilidade pós-dano e lanterna equipada permanentemente.
- **`objects/obj_iluminacao/`**: sistema de iluminação em *surface* com cone de lanterna e pontos de luz dinâmicos.
- **`objects/obj_inimigo/`**: objeto pai para inimigos (`obj_enemy_ghost`) e chefes (`obj_boss_armario`, `obj_boss_prova`, `obj_boss_espelho`), além de projéteis inimigos (`obj_tiro_inimigo`).

> **Nota:** Recursos de protótipos anteriores (`rm_sala2`, `obj_player2`, `obj_enemy_eraser`, `obj_numero1`, `obj_tele1`, `obj_tele2`, `rm_pause`, `obj_continue`) permanecem no projeto sem uso no fluxo principal.

---

## Como Executar

1. Abra `REGIS202DP.yyp` no **GameMaker Studio 2**.
2. Pressione **`F5`** para executar normalmente (ou **`F6`** para modo debug).

---

## Próximos Passos (Arte e Polimento)

- Sprites dedicados para os chefes (`obj_boss_armario`, `obj_boss_prova`, `obj_boss_espelho`) e inimigos dos capítulos 2 e 3.
- Cenários temáticos exclusivos para cada capítulo (quarto escuro, ambiente escolar e quarto com espelho).
- Fonte adicional em tamanho menor com suporte completo a acentuação para textos narrativos e HUD.

---

## Equipe

- **Parte criativa e enredo**: Enzo G. Miranda
- **Desenvolvimento (código)**: Reginaldo L. Plácido Filho
- **Desenvolvimento gráfico e apresentações**: Amanda Eyng
