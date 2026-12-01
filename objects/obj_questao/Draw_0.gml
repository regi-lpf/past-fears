draw_set_font(ft_score);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (resolvido) {
	draw_set_alpha(0.55);
	draw_set_color(c_lime);
	draw_circle(x, y, raio, false);
	draw_set_alpha(1);
	draw_set_color(c_green);
	draw_circle(x, y, raio, true);
	draw_set_color(c_black);
	draw_text_transformed(x, y, "OK", 0.4, 0.4, 0);
} else {
	draw_set_alpha(0.25);
	draw_set_color(c_yellow);
	draw_circle(x, y, raio, false);
	if (progresso > 0) {
		draw_set_alpha(0.6);
		draw_circle(x, y, raio * (progresso / necessario), false);
	}
	draw_set_alpha(1);
	draw_set_color(c_orange);
	draw_circle(x, y, raio, true);
	draw_set_color(c_black);
	draw_text_transformed(x, y, "?", 0.5, 0.5, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
draw_set_color(c_white);
