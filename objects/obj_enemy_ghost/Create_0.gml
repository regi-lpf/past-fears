var _fps = game_get_speed(gamespeed_fps);

delay_dano = 0;
cooldown_dano = 1.5 * _fps;
spd = 1.2;
vidas = 2;
raio_visao = 160;

escala_base = (object_index == obj_enemy_ghost) ? 2 : 1;
image_xscale = escala_base;
image_yscale = escala_base;

destino_x = x;
destino_y = y;
timer_estado = 2 * _fps;

forca_kb = 6;
dano = 1;
solta_papel = false;
flash = 0;

estado_parado = function()
{
	timer_estado--;
	if (timer_estado <= 0) {
		destino_x = clamp(x + irandom_range(-120, 120), 80, room_width - 80);
		destino_y = clamp(y + irandom_range(-120, 120), 80, room_height - 80);
		timer_estado = 4 * game_get_speed(gamespeed_fps);
		estado = estado_passeando;
	}
}

estado_passeando = function()
{
	var _dist = point_distance(x, y, destino_x, destino_y);
	var _dir = point_direction(x, y, destino_x, destino_y);
	
	x += lengthdir_x(spd, _dir);
	y += lengthdir_y(spd, _dir);
	
	timer_estado--;
	if (_dist < 16 || timer_estado <= 0) {
		timer_estado = irandom_range(1, 3) * game_get_speed(gamespeed_fps);
		estado = estado_parado;
	}
}

estado_atacando = function()
{
	if (!instance_exists(obj_player)) {
		estado = estado_parado;
		return;
	}
	
	var _dir = point_direction(x, y, obj_player.x, obj_player.y);
	x += lengthdir_x(spd * 0.9, _dir);
	y += lengthdir_y(spd * 0.9, _dir);
	
	if (obj_player.x != x) {
		image_xscale = sign(obj_player.x - x) * escala_base;
	}
}

estado = estado_parado;
