if (delay_dano > 0) delay_dano--;

if (vidas <= 0) {
	global.pontos += 20;
	audio_play_sound(snd_death, 1, false);
	if (solta_papel) instance_create_layer(x, y, "Instances", obj_papel);
	instance_destroy();
	exit;
}

// Gatilho de agro baseado na distância até o player
if (instance_exists(obj_player)) {
	var _dist_player = point_distance(x, y, obj_player.x, obj_player.y);
	if (_dist_player < raio_visao) {
		estado = estado_atacando;
	} else if (estado == estado_atacando && _dist_player > raio_visao * 1.4) {
		estado = estado_parado;
	}
}

estado();
if (flash > 0) { flash--; image_blend = c_white; } else image_blend = cor_base;

if (atira && instance_exists(obj_player)) {
	timer_tiro--;
	if (timer_tiro <= 0) {
		if (point_distance(x, y, obj_player.x, obj_player.y) < 420) {
			inimigo_atirar(x, y, point_direction(x, y, obj_player.x, obj_player.y), 3);
		}
		timer_tiro = 2.5 * game_get_speed(gamespeed_fps);
	}
}

x = clamp(x, 80, 1200);
y = clamp(y, 80, 624);
