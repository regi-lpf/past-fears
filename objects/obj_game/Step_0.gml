if (room == rm_sala1) {
	if (!pausado) {
		if (keyboard_check_pressed(vk_escape)) pausar();
	} else {
		var _acao = "";
		if (keyboard_check_pressed(vk_escape)) _acao = "continuar";
		else if (keyboard_check_pressed(ord("R"))) _acao = "reiniciar";
		else if (keyboard_check_pressed(ord("M"))) _acao = "menu";
		else if (mouse_check_button_pressed(mb_left)) {
			var _mx = device_mouse_x_to_gui(0);
			var _my = device_mouse_y_to_gui(0);
			var _bs = pausa_botoes();
			for (var i = 0; i < array_length(_bs); i++) {
				if (point_in_rectangle(_mx, _my, _bs[i].x1, _bs[i].y1, _bs[i].x2, _bs[i].y2)) { _acao = _bs[i].acao; break; }
			}
		}
		if (_acao != "") executar_pausa(_acao);
	}
}
if (room == rm_gameover && keyboard_check_pressed(ord("R"))) {
	audio_play_sound(snd_menuclick, 1, false);
	jogo_novo();
	room_goto(rm_sala1);
}
