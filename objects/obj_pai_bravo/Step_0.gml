var _fps = game_get_speed(gamespeed_fps);
switch (estado) {
	case "aparecendo":
		image_alpha = min(1, image_alpha + 1 / (0.5 * _fps));
		timer--;
		if (timer <= 0) {
			estado = "avisando";
			timer = 0.6 * _fps;
		}
	break;
	case "avisando":
		timer--;
		if (timer <= 0) {
			estado = "gritando";
			timer_tiro = 0;
		}
	break;
	case "gritando":
		timer_tiro--;
		if (timer_tiro <= 0) {
			if (instance_exists(obj_player)) {
				inimigo_falar(x, y - 20, point_direction(x, y - 20, obj_player.x, obj_player.y) + irandom_range(-10, 10), 3.2);
			}
			tiros--;
			timer_tiro = 0.35 * _fps;
			if (tiros <= 0) estado = "sumindo";
		}
	break;
	case "sumindo":
		image_alpha -= 1 / (0.5 * _fps);
		if (image_alpha <= 0) instance_destroy();
	break;
}
if (instance_exists(obj_player) && obj_player.x != x) image_xscale = 2.2 * sign(obj_player.x - x);
