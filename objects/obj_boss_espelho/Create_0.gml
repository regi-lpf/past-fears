var _fps = game_get_speed(gamespeed_fps);

sprite_index = spr_player_idle;
mask_index = spr_enemy_ghost;
cor_base = make_color_rgb(170, 110, 230);
image_blend = cor_base;
image_xscale = 3;
image_yscale = 3;

vidas_max = 28;
vidas = vidas_max;
nome = "VOCE MESMO";

flash = 0;
timer_tiro = 1.5 * _fps;
timer_radial = 4 * _fps;
timer_clone = 6 * _fps;
rot_radial = 0;
