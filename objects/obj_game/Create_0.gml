pausado = false;
pausa_sprite = -1;

pausar = function() {
	if (pausado) return;
	pausa_sprite = sprite_create_from_surface(
		application_surface, 0, 0,
		surface_get_width(application_surface),
		surface_get_height(application_surface),
		false, false, 0, 0
	);
	instance_deactivate_all(true);
	pausado = true;
	global.pausado = true;
}

despausar = function() {
	if (!pausado) return;
	instance_activate_all();
	if (sprite_exists(pausa_sprite)) {
		sprite_delete(pausa_sprite);
	}
	pausa_sprite = -1;
	pausado = false;
	global.pausado = false;
}

pausa_botoes = function() {
	var _w = display_get_gui_width();
	var _h = display_get_gui_height();
	var _bw = 220; var _bh = 124; var _y = _h * 0.55;
	var _acoes = ["continuar", "reiniciar", "menu"];
	var _dicas = ["ESC", "R", "M"];
	var _res = [];
	for (var i = 0; i < 3; i++) {
		var _cx = _w * 0.5 + (i - 1) * 260;
		array_push(_res, { acao: _acoes[i], dica: _dicas[i], x1: _cx - _bw / 2, y1: _y, x2: _cx + _bw / 2, y2: _y + _bh });
	}
	return _res;
}

executar_pausa = function(_acao) {
	audio_play_sound(snd_menuclick, 1, false);
	switch (_acao) {
		case "continuar": despausar(); break;
		case "reiniciar": despausar(); jogo_novo(); room_restart(); break;
		case "menu": despausar(); room_goto(rm_menu); break;
	}
}
