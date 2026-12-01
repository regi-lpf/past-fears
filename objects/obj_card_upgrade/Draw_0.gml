draw_self();
draw_set_font(ft_score);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(hover ? c_yellow : c_white);
draw_text_transformed(x, y, "[" + string(indice) + "] " + dados_up.texto, 0.35, 0.35, 0);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
