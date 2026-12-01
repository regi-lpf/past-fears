mask_index = spr_enemy_ghost;
cor = make_color_rgb(90, 40, 130);
image_blend = cor;
image_alpha = 0.85;
vidas = 2;
flash = 0;
estado = "vagando";
timer = 0;
spd = 1.0;
raio_visao = 220;
destino_x = x;
destino_y = y;
dir_investida = 0;

mover = function(_dx, _dy) {
	if (!place_meeting(x + _dx, y, obj_wall)) x += _dx;
	if (!place_meeting(x, y + _dy, obj_wall)) y += _dy;
	x = clamp(x, AREA_X1 - 16, AREA_X2 + 16);
	y = clamp(y, AREA_Y1 - 16, AREA_Y2 + 16);
}
