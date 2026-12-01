if (desenha_simbolo) {
	draw_set_font(ft_score);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_black);
	draw_text_transformed(x + 2, y + 2, simbolo, 0.9, 0.9, 0);
	draw_set_color(flash > 0 ? c_white : cor_base);
	draw_text_transformed(x, y, simbolo, 0.9, 0.9, 0);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
} else {
	draw_self();
}
