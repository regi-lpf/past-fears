bob += 6;
if (!instance_exists(obj_player)) exit;
var _d = point_distance(x, y, obj_player.x, obj_player.y);
if (_d < 90) {
	var _dir = point_direction(x, y, obj_player.x, obj_player.y);
	x += lengthdir_x(3, _dir);
	y += lengthdir_y(3, _dir);
}
if (_d < 20) {
	global.papel++;
	audio_play_sound(snd_menuclick, 1, false);
	instance_destroy();
}
