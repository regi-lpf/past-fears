var _cor = (flash > 0) ? make_color_rgb(255, 180, 180) : c_white;

draw_set_alpha(1);
draw_set_color(_cor);
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
draw_set_color(c_black);
draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, true);

draw_set_color(make_color_rgb(120, 150, 220));
for (var _ly = bbox_top + 50; _ly < bbox_bottom - 10; _ly += 18) {
	draw_line(bbox_left + 10, _ly, bbox_right - 10, _ly);
}

draw_set_font(ft_score);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);
draw_text_transformed(x, bbox_top + 24, "PROVA", 0.5, 0.5, 0);
draw_set_color(c_red);
draw_text_transformed(x + 30, y + 20, "0", 1.6, 1.6, -12);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
