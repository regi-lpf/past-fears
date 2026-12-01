if (!audio_is_playing(snd_ambiente)) {
	audio_play_sound(snd_ambiente, 1, true);
}
if (eh_sala_jogo(room)) {
	room_persistent = false;
	global.sala_pausada = noone;
	if (sprite_exists(global.foto_pausa)) {
		sprite_delete(global.foto_pausa);
		global.foto_pausa = -1;
	}
}
