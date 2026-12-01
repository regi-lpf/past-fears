var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_font(ft_score);
draw_set_halign(fa_center);

if (estado == "historia") {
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
	var _sala_lbl = eh_sala_boss ? "CHEFE" : ("SALA " + string(global.sala) + "/" + string(SALAS_POR_CAPITULO));
	draw_set_alpha(1);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_text_transformed(_w * 0.5, _h - 40, dados.titulo + "  -  " + _sala_lbl, 0.3, 0.3, 0);
	
	if (estado == "limpo") {
		var _msg = eh_sala_boss ? "VOCE VENCEU ESTE MEDO!" : "SALA LIMPA!";
		draw_set_color(c_yellow);
		draw_text_transformed(_w * 0.5, _h * 0.45, _msg, 0.7, 0.7, 0);
		draw_text_transformed(_w * 0.5, _h * 0.55, "[ENTER] SEGUIR EM FRENTE", 0.4, 0.4, 0);
	}
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
