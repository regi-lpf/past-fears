var _fps = game_get_speed(gamespeed_fps);
if (cd > 0) cd--;
if (cd_aviao > 0) cd_aviao--;
if (slash_timer > 0) slash_timer--;
if (!instance_exists(obj_player) || !obj_player.pode_agir) exit;

if (mouse_check_button(mb_left) && cd <= 0) {
	cd = 0.3 * _fps * global.mult_cadencia;
	slash_timer = 8;
	slash_dir = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);
	var _s = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_slash);
	_s.image_angle = slash_dir;
	var _cx = obj_player.x + lengthdir_x(26, slash_dir);
	var _cy = obj_player.y + lengthdir_y(26, slash_dir);
	var _lista = ds_list_create();
	var _n = collision_circle_list(_cx, _cy, 30, obj_inimigo, false, true, _lista, false);
	for (var i = 0; i < _n; i++) {
		dano_inimigo(_lista[| i], 1 * global.mult_dano, slash_dir, 14);
	}
	ds_list_destroy(_lista);
	with (obj_tiro_inimigo) {
		if (point_distance(x, y, _cx, _cy) < 30) instance_destroy();
	}
	audio_play_sound(snd_menuclick, 1, false);
}

if (mouse_check_button_pressed(mb_right) && cd_aviao <= 0 && global.papel > 0) {
	global.papel--;
	cd_aviao = 0.4 * _fps * global.mult_cadencia;
	var _a = instance_create_layer(obj_player.x, obj_player.y, "Instances", obj_aviao_papel);
	_a.direction = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);
	_a.speed = 7;
	_a.image_angle = _a.direction;
}
