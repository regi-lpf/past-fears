vida--;
image_index = refletida ? 1 : 0;
if (vida <= 0 || collision_point(x, y, obj_wall, false, true) != noone) {
	instance_destroy();
	exit;
}
if (!refletida) {
	if (instance_exists(obj_player) && point_distance(x, y, obj_player.x, obj_player.y + 4) < 22) {
		dano_player(x, y, 4, 1);
		instance_destroy();
		exit;
	}
} else {
	var _e = collision_circle(x, y, 22, obj_inimigo, false, true);
	if (_e != noone) {
		dano_inimigo(_e, 3 * global.mult_dano);
		instance_destroy();
		exit;
	}
}
