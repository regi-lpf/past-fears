var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_font(ft_score);

if (estado == "historia") {
	draw_set_halign(fa_center);
	draw_set_alpha(0.92);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _w, _h, false);
	
	draw_set_alpha(1);
	var _tit = global.final ? "FIM - EU ME ACEITO" : dados.titulo;
	var _txt = global.final ? texto_final() : dados.texto;
	
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text_transformed(_w * 0.5, _h * 0.14, _tit, 0.7, 0.7, 0);
	
	draw_set_valign(fa_top);
	draw_set_color(c_ltgray);
	draw_text_ext_transformed(_w * 0.5, _h * 0.30, _txt, 80, 2400, 0.4, 0.4, 0);
	
	draw_set_valign(fa_middle);
	draw_set_color(c_yellow);
	if (array_length(opcoes_upgrade) > 0) {
		draw_text_transformed(_w * 0.5, _h * 0.68, "ESCOLHA UMA FORCA:", 0.45, 0.45, 0);
		draw_text_transformed(_w * 0.5, _h * 0.75, "[1] " + opcoes_upgrade[0].texto, 0.4, 0.4, 0);
		draw_text_transformed(_w * 0.5, _h * 0.81, "[2] " + opcoes_upgrade[1].texto, 0.4, 0.4, 0);
	} else {
		var _prompt = global.final ? "[ENTER] VOLTAR AO MENU" : "[ENTER] COMECAR";
		draw_text_transformed(_w * 0.5, _h * 0.86, _prompt, 0.4, 0.4, 0);
	}
} else {
	var _l1 = "FASE " + string(global.capitulo) + " - " + dados.titulo_curto + " | NIVEL " + string(global.sala) + "/" + string(SALAS_POR_CAPITULO + 1) + (eh_sala_boss ? " - CHEFE" : "");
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
