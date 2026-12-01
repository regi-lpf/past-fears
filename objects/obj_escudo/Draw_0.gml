draw_set_alpha(1);
draw_set_color(make_color_rgb(190, 200, 215));
draw_circle(x, y, 13, false);
draw_set_color(make_color_rgb(120, 220, 255));
draw_circle(x, y, 9, false);
draw_set_color(c_white);
draw_circle(x - 4, y - 4, 3, false);

if (parry_timer > 0) {
	draw_set_alpha(0.6);
	draw_set_color(c_aqua);
	draw_circle(x, y, 30, true);
	draw_circle(x, y, 31, true);
}

draw_set_alpha(1);
draw_set_color(c_white);
