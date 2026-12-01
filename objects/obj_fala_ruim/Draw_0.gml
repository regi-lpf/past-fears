draw_self();
draw_set_font(ft_score);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(refletida ? c_blue : c_red);
draw_text_transformed(x, y - 4, texto, 0.28, 0.28, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
