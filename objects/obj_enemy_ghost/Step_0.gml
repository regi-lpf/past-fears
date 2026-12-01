if (delay_dano > 0) delay_dano--;

if (vidas <= 0) {
	global.pontos += 20;
	audio_play_sound(snd_death, 1, false);
	if (solta_papel) instance_create_layer(x, y, "Instances", obj_papel);
	instance_destroy();
	exit;
}

if (instance_exists(obj_player)) {
	var _dist_player = point_distance(x, y, obj_player.x, obj_player.y);
	if (_dist_player < raio_visao) {
		estado = estado_atacando;
	} else if (estado == estado_atacando && _dist_player > raio_visao * 1.4) {
		estado = estado_parado;
	}
}

estado();

image_blend = (flash > 0) ? c_red : c_white;
if (flash > 0) flash--;

x = clamp(x, 80, 1200);
y = clamp(y, 80, 624);
