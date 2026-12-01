draw_self();
if (!resolvido && progresso > 0) {
	draw_set_alpha(0.45);
	draw_set_color(c_yellow);
	draw_circle(x, y, raio * (progresso / necessario), false);
	draw_set_alpha(1);
	draw_set_color(c_white);
}
