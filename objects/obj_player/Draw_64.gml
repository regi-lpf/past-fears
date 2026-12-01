draw_set_font(ft_score);
draw_set_color(c_white);
draw_set_halign(fa_right);
draw_set_valign(fa_top);
draw_text_transformed(display_get_gui_width() - 30, 30, string(global.pontos), 0.7, 0.7, 0);
draw_set_halign(fa_left);
