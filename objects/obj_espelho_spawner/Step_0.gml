if (vidas <= 0) {
	audio_play_sound(snd_death, 1, false);
	global.pontos += 40;
	instance_destroy();
	exit;
}
if (flash > 0) flash--;
image_index = (vidas < 4) ? 1 : 0;
image_blend = (flash > 0) ? c_red : c_white;

timer--;
if (timer <= 0) {
	if (instance_number(obj_clone) < 4) {
		instance_create_layer(x, y + 30, "Instances", obj_clone);
	}
	timer = irandom_range(4, 6) * game_get_speed(gamespeed_fps);
}
