if (room == rm_sala1) {
	if (keyboard_check_pressed(vk_escape)) {
		if (pausado) despausar();
		else pausar();
	} else if (pausado && keyboard_check_pressed(ord("M"))) {
		despausar();
		room_goto(rm_menu);
	}
}
if (room == rm_gameover && keyboard_check_pressed(ord("R"))) {
	audio_play_sound(snd_menuclick, 1, false);
	jogo_novo();
	room_goto(rm_sala1);
}
