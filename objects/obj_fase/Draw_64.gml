var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_font(ft_score);

if (eh_sala_boss) {
	draw_set_alpha(1);
	draw_set_valign(fa_middle);
	if (estado == "limpo") {
		draw_set_halign(fa_center);
		draw_set_color(c_yellow);
		draw_text_transformed(_w * 0.5, altura_hud * 0.5, "PORTA ABERTA - SIGA PARA CIMA", 0.4, 0.4, 0);
	} else {
		draw_set_halign(fa_left);
		draw_set_color(c_ltgray);
		var _info = "FASE " + string(global.capitulo) + " - " + dados.titulo_curto;
		if (global.capitulo == 2) _info += "\nPAPEIS: " + string(global.papel);
		draw_text_transformed(_w * 0.68, altura_hud * 0.5, _info, 0.3, 0.3, 0);
	}
} else {
	var _l1 = "FASE " + string(global.capitulo) + " - " + dados.titulo_curto + " | NIVEL " + string(global.sala) + "/" + string(SALAS_POR_CAPITULO + 1);
	var _l2 = objetivo_texto();
	var _bw = max(string_width(_l1) * 0.32, string_width(_l2) * 0.28) + 24;

	draw_set_alpha(0.45);
	draw_set_color(c_black);
	draw_roundrect(20, 86, 20 + _bw, 146, false);

	draw_set_alpha(1);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
	draw_text_transformed(32, 92, _l1, 0.32, 0.32, 0);
	draw_set_color(estado == "limpo" ? c_yellow : c_ltgray);
	draw_text_transformed(32, 118, _l2, 0.28, 0.28, 0);

	if (banner_timer > 0) {
		var _a = min(1, banner_timer / (0.5 * game_get_speed(gamespeed_fps)));
		draw_set_alpha(_a * 0.6);
		draw_set_color(c_black);
		draw_rectangle(0, _h * 0.28, _w, _h * 0.46, false);

		draw_set_alpha(_a);
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle);
		draw_set_color(c_white);
		draw_text_transformed(_w * 0.5, _h * 0.34, banner_titulo, 0.8, 0.8, 0);
		draw_set_color(c_yellow);
		draw_text_transformed(_w * 0.5, _h * 0.41, banner_sub, 0.45, 0.45, 0);
	}
}

if (fade_alpha > 0) {
	draw_set_alpha(fade_alpha);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _w, _h, false);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
