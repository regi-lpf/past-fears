var _w = display_get_gui_width();
var _h = display_get_gui_height();

if (pausado) {
	if (sprite_exists(pausa_sprite)) {
		draw_sprite_stretched(pausa_sprite, 0, 0, 0, _w, _h);
	}
	draw_set_alpha(0.55);
	draw_set_color(c_black);
	draw_rectangle(0, 0, _w, _h, false);
	
	draw_set_alpha(1);
	draw_sprite_ext(spr_pause_title, 0, _w * 0.5 - sprite_get_width(spr_pause_title) * 0.46 / 2, _h * 0.05, 0.46, 0.375, 0, c_white, 0.85);
	
	var _mx = device_mouse_x_to_gui(0);
	var _my = device_mouse_y_to_gui(0);
	var _bs = pausa_botoes();
	draw_set_font(ft_score); draw_set_halign(fa_center); draw_set_valign(fa_middle);
	for (var i = 0; i < array_length(_bs); i++) {
		var _b = _bs[i];
		var _hover = point_in_rectangle(_mx, _my, _b.x1, _b.y1, _b.x2, _b.y2);
		var _cor = _hover ? c_yellow : c_white;
		var _cx = (_b.x1 + _b.x2) / 2;
		switch (_b.acao) {
			case "continuar": draw_sprite_stretched_ext(spr_continue, 0, _b.x1, _b.y1, _b.x2 - _b.x1, _b.y2 - _b.y1, _cor, 1); break;
			case "menu": draw_sprite_stretched_ext(spr_main, 0, _b.x1, _b.y1, _b.x2 - _b.x1, _b.y2 - _b.y1, _cor, 1); break;
			default:
				draw_set_color(c_dkgray); draw_roundrect(_b.x1, _b.y1, _b.x2, _b.y2, false);
				draw_set_color(_cor); draw_roundrect(_b.x1, _b.y1, _b.x2, _b.y2, true);
				draw_text_transformed(_cx, (_b.y1 + _b.y2) / 2, "REINICIAR", 0.45, 0.45, 0);
			break;
		}
		draw_set_color(c_ltgray);
		draw_text_transformed(_cx, _b.y2 + 18, "[" + _b.dica + "]", 0.3, 0.3, 0);
	}
} else if (room == rm_gameover) {
	var _frases = ["O escuro venceu esta noite...", "A pressao foi grande demais...", "As vozes falaram mais alto..."];
	var _f = _frases[clamp(global.capitulo, 1, 3) - 1];
	draw_set_alpha(1); draw_set_font(ft_score); draw_set_halign(fa_center); draw_set_valign(fa_middle);
	draw_set_color(c_red); draw_text_transformed(_w * 0.5, _h * 0.14, "GAME OVER", 1.3, 1.3, 0);
	draw_set_color(c_ltgray); draw_text_transformed(_w * 0.5, _h * 0.27, _f, 0.45, 0.45, 0);
	draw_set_color(c_white); draw_text_transformed(_w * 0.5, _h * 0.82, "PONTOS: " + string(global.pontos) + "   |   RECORDE: " + string(global.recorde), 0.5, 0.5, 0);
	draw_set_color(c_yellow); draw_text_transformed(_w * 0.5, _h * 0.90, "[R] TENTAR NOVAMENTE", 0.4, 0.4, 0);
} else if (room == rm_menu) {
	draw_set_alpha(1);
	draw_set_color(c_white);
	draw_set_font(ft_score);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_text_transformed(_w * 0.5, _h - 40, "RECORDE: " + string(global.recorde), 0.4, 0.4, 0);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
