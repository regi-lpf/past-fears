image_angle = direction;
if (place_meeting(x, y, obj_wall)) {
	instance_destroy();
	exit;
}
if (instance_exists(obj_player) && place_meeting(x, y, obj_player)) {
	dano_player(x, y, 4);
	instance_destroy();
	exit;
}
if (x < 0 || y < 0 || x > room_width || y > room_height) {
	instance_destroy();
}
