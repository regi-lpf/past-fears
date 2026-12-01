if (instance_exists(obj_player)) {
	x = obj_player.x + lengthdir_x(24, image_angle);
	y = obj_player.y + lengthdir_y(24, image_angle);
}
if (image_index >= image_number - 0.4) instance_destroy();
