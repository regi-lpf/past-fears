// Draw GUI Begin: a faixa fica atrás dos corações, pontos e barra do chefe.
if (!eh_sala_boss) exit;
draw_set_alpha(1);
draw_set_color(make_color_rgb(27, 18, 37));
draw_rectangle(0, 0, display_get_gui_width(), altura_hud, false);
draw_set_color(c_white);
