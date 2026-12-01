draw_set_alpha(1);
draw_set_color(make_color_rgb(200, 200, 215));
draw_rectangle(bbox_left - 3, bbox_top - 3, bbox_right + 3, bbox_bottom + 3, false);
draw_set_color(flash > 0 ? c_white : make_color_rgb(40, 20, 60));
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);

draw_set_alpha(0.35);
draw_set_color(c_white);
draw_line_width(bbox_left + 6, bbox_bottom - 10, bbox_right - 6, bbox_top + 10, 3);

if (vidas < 4) {
	draw_set_alpha(1);
	draw_line(bbox_left + 4, bbox_top + 8, bbox_right - 4, bbox_bottom - 12);
}

draw_set_alpha(1);
draw_set_color(c_white);
