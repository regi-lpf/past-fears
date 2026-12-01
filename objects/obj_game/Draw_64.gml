var _w = display_get_gui_width();
var _h = display_get_gui_height();

if (pausado) {
	if (sprite_exists(pausa_sprite)) {
		draw_sprite_stretched(pausa_sprite, 0, 0, 0, _w, _h);
	}
	draw_set_alpha(0.6);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _w, _h, false);
	
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_font(ft_score);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed(_w * 0.5, _h * 0.4, "PAUSADO", 1, 1, 0);
	draw_text_transformed(_w * 0.5, _h * 0.6, "ESC - CONTINUAR    M - MENU", 0.45, 0.45, 0);
} else if (room == rm_gameover) {
	var _frases = ["O escuro venceu esta noite...", "A pressao foi grande demais...", "As vozes falaram mais alto..."];
	var _f = _frases[clamp(global.capitulo, 1, 3) - 1];
	draw_set_alpha(1); draw_set_font(ft_score); draw_set_halign(fa_center); draw_set_valign(fa_middle);
	draw_set_color(c_red); draw_text_transformed(_w * 0.5, _h * 0.14, "GAME OVER", 1.3, 1.3, 0);
	draw_set_color(c_ltgray); draw_text_transformed(_w * 0.5, _h * 0.27, _f, 0.45, 0.45, 0);
	draw_set_color(c_white); draw_text_transformed(_w * 0.5, _h * 0.82, "PONTOS: " + string(global.pontos) + "   |   RECORDE: " + string(global.recorde), 0.5, 0.5, 0);
	draw_set_color(c_yellow); draw_text_transformed(_w * 0.5, _h * 0.90, "[R] TENTAR NOVAMENTE", 0.4, 0.4, 0);
} else if (room == rm_menu) {
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_font(ft_score);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed(_w * 0.5, _h - 40, "RECORDE: " + string(global.recorde), 0.4, 0.4, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
