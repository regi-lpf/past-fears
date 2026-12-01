var _x1 = x - 32;
var _y1 = y - 36;
var _x2 = x + 32;
var _y2 = y + 24;

if (aberta) {
	draw_set_alpha(0.35 + 0.25 * sin(pulso));
	draw_set_color(c_yellow);
	draw_rectangle(_x1 - 8, _y1 - 4, _x2 + 8, _y2 + 8, false);
	draw_set_alpha(1);
	draw_set_color(make_color_rgb(255, 240, 180));
	draw_rectangle(_x1, _y1, _x2, _y2, false);
} else {
	draw_set_alpha(1);
	draw_set_color(make_color_rgb(70, 45, 30));
	draw_rectangle(_x1, _y1, _x2, _y2, false);
}

draw_set_color(c_black);
draw_rectangle(_x1, _y1, _x2, _y2, true);

draw_set_color(aberta ? make_color_rgb(120, 80, 40) : c_dkgray);
draw_circle(_x2 - 12, y - 4, 4, false);

draw_set_color(c_white);
draw_set_alpha(1);
