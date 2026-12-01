var _fps = game_get_speed(gamespeed_fps);

sprite_index = spr_enemy_ghost;
nome = "MONSTRO DO ARMARIO";

vidas_max = 12;
vidas = vidas_max;

// Visual provisório: sombra gigante e distorcida
image_xscale = 3;
image_yscale = 3;
image_blend = c_dkgray;
image_alpha = 0.25;

// Estados: "escondido", "revelado", "investida", "atordoado"
estado = "escondido";
timer_estado = 2 * _fps;
tempo_exposicao_lanterna = 0;

spd_base = 1.4;
spd_investida = 4.2;
dir_investida = 0;

destino_x = x;
destino_y = y;
cooldown_dano_player = 0;
