var _fps = game_get_speed(gamespeed_fps);
if (cd_lancar > 0) cd_lancar--;
if (cd_chamar > 0) cd_chamar--;
if (parry_timer > 0) parry_timer--;
if (parry_cd > 0) parry_cd--;
image_speed = 0;
image_index = (parry_timer > 0) ? 1 : 0;
if (!instance_exists(obj_player)) exit;
var _pode = obj_player.pode_agir;
var _clique = _pode && mouse_check_button_pressed(mb_left);

switch (estado) {
	case "mao":
		if (_clique && cd_lancar <= 0) {
			estado = "voando";
			dir = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);
			vel = 10;
			percorrido = 0;
			atingidos = [];
			cd_chamar = 0.3 * _fps;
		} else if (_pode && mouse_check_button_pressed(mb_right) && parry_cd <= 0) {
			parry_timer = 0.35 * _fps;
			parry_cd = 0.9 * _fps * global.mult_cadencia;
		}
		if (parry_timer > 0) {
			var _sx = x;
			var _sy = y;
			with (obj_fala_ruim) {
				if (!refletida && point_distance(x, y, _sx, _sy) < 52) {
					refletida = true;
					direction = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);
					speed = max(speed, 6);
					vida = 3 * game_get_speed(gamespeed_fps);
					audio_play_sound(snd_lanterna, 1, false);
				}
			}
		}
	break;
	case "voando":
		var _nx = x + lengthdir_x(vel, dir);
		var _ny = y + lengthdir_y(vel, dir);
		if (collision_circle(_nx, _ny, 10, obj_wall, false, true) != noone || percorrido >= dist_max) {
			estado = "parado";
			timer_parado = 3 * _fps;
		} else {
			x = _nx;
			y = _ny;
			percorrido += vel;
		}
		acertar();
		if (_clique && cd_chamar <= 0) {
			estado = "voltando";
			atingidos = [];
		}
	break;
	case "parado":
		timer_parado--;
		acertar();
		if ((_clique && cd_chamar <= 0) || timer_parado <= 0) {
			estado = "voltando";
			atingidos = [];
		}
	break;
	case "voltando":
		dir = point_direction(x, y, obj_player.x, obj_player.y);
		var _d = point_distance(x, y, obj_player.x, obj_player.y);
		if (_d <= 14) {
			estado = "mao";
			cd_lancar = 0.35 * _fps * global.mult_cadencia;
		} else {
			x += lengthdir_x(min(12, _d), dir);
			y += lengthdir_y(min(12, _d), dir);
			acertar();
		}
	break;
}
