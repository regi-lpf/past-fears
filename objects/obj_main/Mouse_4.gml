audio_play_sound(snd_menuclick, 1, false);
if (room == rm_options && room_exists(global.sala_retorno_opcoes)) {
	room_goto(global.sala_retorno_opcoes);
} else {
	limpar_pausa();
	room_goto(rm_menu);
}
