var _fps = game_get_speed(gamespeed_fps);

if (vidas <= 0) {
	audio_play_sound(snd_death, 1, false);
	global.pontos += 600;
	with (obj_tiro_inimigo) instance_destroy();
	with (obj_fala_ruim) instance_destroy();
	with (obj_clone) instance_destroy();
	instance_destroy();
	exit;
}

if (!instance_exists(obj_player)) exit;

var _px = obj_player.x;
var _py = obj_player.y;

var _tx = room_width - _px;
var _ty = (AREA_Y1 + AREA_Y2) - _py;
if (point_distance(_px, _py, _tx, _ty) < 160) {
	var _d = point_direction(_px, _py, x, y);
	_tx = _px + lengthdir_x(160, _d);
	_ty = _py + lengthdir_y(160, _d);
}
_tx = clamp(_tx, AREA_X1, AREA_X2);
_ty = clamp(_ty, AREA_Y1, AREA_Y2);
x = lerp(x, _tx, 0.04);
y = lerp(y, _ty, 0.04);

if (_px != x) image_xscale = 3 * sign(_px - x);

var _t = instance_place(x, y, obj_tiro_luz);
if (_t != noone) {
	instance_destroy(_t);
	vidas--;
	flash = 5;
	global.pontos += 5;
	audio_play_sound(snd_hit, 1, false);
}
if (flash > 0) flash--;
image_blend = (flash > 0) ? c_white : cor_base;

if (place_meeting(x, y, obj_player)) {
	dano_player(x, y, 8);
}

var _furioso = (vidas < vidas_max * 0.5);
timer_tiro--;
if (timer_tiro <= 0) {
	var _ang = point_direction(x, y, _px, _py);
	for (var i = -1; i <= 1; i++) {
		inimigo_falar(x, y, _ang + i * 15, 3);
	}
	timer_tiro = (_furioso ? 0.9 : 1.4) * _fps;
}

if (_furioso) {
	timer_radial--;
	if (timer_radial <= 0) {
		for (var j = 0; j < 10; j++) {
			inimigo_atirar(x, y, rot_radial + j * 36, 2.5);
		}
		rot_radial += 13;
		timer_radial = 3.5 * _fps;
	}
}

timer_clone--;
if (timer_clone <= 0) {
	if (instance_number(obj_clone) < 2) {
		instance_create_layer(x, y + 40, "Instances", obj_clone);
	}
	timer_clone = 8 * _fps;
}
