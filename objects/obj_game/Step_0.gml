if (eh_sala_jogo(room)) {
	if (keyboard_check_pressed(vk_escape) && (!instance_exists(obj_fase) || !obj_fase.saindo)) {
		if (sprite_exists(global.foto_pausa)) sprite_delete(global.foto_pausa);
		global.foto_pausa = sprite_create_from_surface(
			application_surface, 0, 0,
			surface_get_width(application_surface),
			surface_get_height(application_surface),
			false, false, 0, 0
		);
		global.sala_pausada = room;
		room_persistent = true;
		room_goto(rm_pause);
	}
} else if (room == rm_pause) {
	if (keyboard_check_pressed(vk_escape) && global.sala_pausada != noone) {
		audio_play_sound(snd_menuclick, 1, false);
		room_goto(global.sala_pausada);
	} else if (keyboard_check_pressed(ord("R"))) {
		audio_play_sound(snd_menuclick, 1, false);
		limpar_pausa();
		jogo_novo();
		room_goto(rm_historia);
	} else if (keyboard_check_pressed(ord("M"))) {
		audio_play_sound(snd_menuclick, 1, false);
		limpar_pausa();
		room_goto(rm_menu);
	}
} else if (room == rm_gameover && keyboard_check_pressed(ord("R"))) {
	audio_play_sound(snd_menuclick, 1, false);
	limpar_pausa();
	jogo_novo();
	room_goto(rm_historia);
}
