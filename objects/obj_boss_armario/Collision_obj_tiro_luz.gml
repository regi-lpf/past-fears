instance_destroy(other);

if (estado == "escondido") {
	// Um tiro de luz nas sombras revela o monstro imediatamente
	estado = "revelado";
	timer_estado = 1.2 * game_get_speed(gamespeed_fps);
	audio_play_sound(snd_hit, 1, false);
} else {
	// Quando revelado, investindo ou atordoado, toma dano real
	vidas--;
	global.pontos += 5;
	audio_play_sound(snd_hit, 1, false);
}
