var _fps = game_get_speed(gamespeed_fps);
if (vidas <= 0) {
	audio_play_sound(snd_death, 1, false);
	global.pontos += 15;
	instance_destroy();
	exit;
}
if (flash > 0) flash--;
if (!instance_exists(obj_player)) exit;
var _p = instance_find(obj_player, 0);

switch (estado) {
	case "vagando":
		if (point_distance(x, y, destino_x, destino_y) < 12) {
			destino_x = irandom_range(AREA_X1, AREA_X2);
			destino_y = irandom_range(AREA_Y1, AREA_Y2);
		}
		var _d = point_direction(x, y, destino_x, destino_y);
		mover(lengthdir_x(spd, _d), lengthdir_y(spd, _d));
		if (point_distance(x, y, _p.x, _p.y) < raio_visao) {
			estado = "imitando";
			timer = 1.5 * _fps;
		}
	break;
	case "imitando":
		mover(_p.hist_dx[_p.hist_i], _p.hist_dy[_p.hist_i]);
		timer--;
		if (timer <= 0) {
			estado = "preparando";
			timer = 0.3 * _fps;
		}
	break;
	case "preparando":
		timer--;
		if (timer <= 0) {
			estado = "investida";
			timer = 0.8 * _fps;
			dir_investida = point_direction(x, y, _p.x, _p.y);
		}
	break;
	case "investida":
		mover(lengthdir_x(7, dir_investida), lengthdir_y(7, dir_investida));
		if (point_distance(x, y, _p.x, _p.y) < 22) {
			dano_player(x, y, 6, 1);
			_p.stun = 0.5 * _fps;
			instance_destroy();
			exit;
		}
		timer--;
		if (timer <= 0) {
			estado = "vagando";
			destino_x = x;
			destino_y = y;
		}
	break;
}

image_blend = (flash > 0 || estado == "preparando") ? c_red : c_white;
if (_p.x != x) image_xscale = sign(_p.x - x);
