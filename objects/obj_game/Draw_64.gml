var _w = display_get_gui_width();
var _h = display_get_gui_height();

if (room == rm_gameover) {
	var _frases = ["O escuro venceu esta noite...", "A pressão foi grande demais...", "As vozes falaram mais alto..."];
	var _f = _frases[clamp(global.capitulo, 1, 3) - 1];
	draw_set_alpha(1);
	draw_set_font(ft_historia);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_ltgray);
	draw_text_transformed(_w * 0.5, _h * 0.34, _f, 0.45, 0.45, 0);
	draw_set_color(c_white);
	draw_text_transformed(_w * 0.5, _h * 0.44, "PONTOS: " + string(global.pontos) + "   |   RECORDE: " + string(global.recorde), 0.48, 0.48, 0);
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
