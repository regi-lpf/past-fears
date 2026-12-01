var _fps = game_get_speed(gamespeed_fps);

if (vidas <= 0) {
	audio_play_sound(snd_death, 1, false);
	global.pontos += 400;
	with (obj_tiro_inimigo) instance_destroy();
	with (obj_enemy_ghost) instance_destroy();
	instance_destroy();
	exit;
}

x += spd * dir_mov;
if (x <= 220) {
	x = 220;
	dir_mov = 1;
} else if (x >= room_width - 220) {
	x = room_width - 220;
	dir_mov = -1;
}

var _t = instance_place(x, y, obj_tiro_luz);
if (_t != noone) {
	instance_destroy(_t);
	vidas--;
	flash = 5;
	global.pontos += 5;
	audio_play_sound(snd_hit, 1, false);
}
if (flash > 0) flash--;
image_blend = (flash > 0) ? c_red : c_white;

if (instance_exists(obj_player) && place_meeting(x, y, obj_player)) {
	dano_player(x, y, 8);
}

var _furioso = (vidas < vidas_max * 0.5);
timer_tiro--;
if (timer_tiro <= 0) {
	var _n = _furioso ? 7 : 5;
	var _base = instance_exists(obj_player) ? point_direction(x, bbox_bottom, obj_player.x, obj_player.y) : 270;
	for (var i = 0; i < _n; i++) {
		inimigo_atirar(x, bbox_bottom, _base + (i - (_n - 1) * 0.5) * 14, 3.2);
	}
	timer_tiro = (_furioso ? 1.1 : 1.6) * _fps;
}

timer_invoca--;
if (timer_invoca <= 0) {
	if (instance_number(obj_enemy_simbolo) < 4) {
		repeat (2) {
			var _ex = clamp(x + irandom_range(-140, 140), AREA_X1, AREA_X2);
			var _ey = min(bbox_bottom + 60, AREA_Y2);
			instance_create_layer(_ex, _ey, "Instances", obj_enemy_simbolo);
		}
	}
	timer_invoca = 7 * _fps;
}
