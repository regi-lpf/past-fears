var _fps = game_get_speed(gamespeed_fps);

vidas_max = 12;
vidas = vidas_max;
nome = "MONSTRO DO ARMARIO";

image_speed = 0;
image_index = 0;
image_xscale = 1;
image_yscale = 1;
image_blend = c_white;
image_alpha = 0.45;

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
