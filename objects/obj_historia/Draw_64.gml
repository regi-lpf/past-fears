var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_font(ft_historia);
draw_set_halign(fa_center);

var _tit = global.final ? "FIM - EU ME ACEITO" : dados.titulo;
var _txt = global.final ? texto_final() : dados.texto;

draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text_transformed(_w * 0.5, _h * 0.13, _tit, 0.7, 0.7, 0);

draw_set_valign(fa_top);
draw_set_color(c_ltgray);
draw_text_ext_transformed(_w * 0.5, _h * 0.26, _txt, 80, 2600, 0.4, 0.4, 0);

if (instance_exists(obj_card_upgrade)) {
	draw_set_valign(fa_middle);
	draw_set_color(c_yellow);
	draw_text_transformed(_w * 0.5, _h * 0.54, "ESCOLHA UMA FORCA:", 0.42, 0.42, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
