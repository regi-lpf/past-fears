// Movimento em passos de dois pixels, sem consumir o gerador aleatório do jogo.
var _t = floor(tempo_fundo * 10 / game_get_speed(gamespeed_fps));
var _alpha = draw_get_alpha();
var _cor = draw_get_color();
switch (global.capitulo) {
	case 1:
		// Poeira dourada, visível sobretudo na luz das lanternas.
		draw_set_color(make_color_rgb(255, 207, 136));
		for (var i = 0; i < 52; i++) {
			var _p = ((_t + i * 23) mod 60) / 60;
			var _x = 92 + 2 * ((i * 131) mod 548 + round(4 * sin(i + _p * 2 * pi)));
			var _y = 102 + 2 * ((i * 79) mod 250 - floor(14 * _p));
			draw_set_alpha(0.36 * sin(pi * _p));
			draw_rectangle(_x, _y, _x + 2, _y + 2, false);
		}
	break;
	case 2:
		// Pequenos traços de lápis que aparecem e se apagam entre as pautas.
		draw_set_color(make_color_rgb(77, 112, 186));
		for (var i = 0; i < 12; i++) {
			var _p = (_t + i * 37) mod 100;
			if (_p >= 44) continue;
			var _x = 180 + 2 * ((i * 179) mod 480);
			var _y = 100 + 40 * ((i * 5) mod 13);
			draw_set_alpha(0.32 * min(1, (44 - _p) / 12));
			for (var j = 0; j < min(9, _p); j++) {
				var _dy = abs((j mod 6) - 3) * 2;
				draw_rectangle(_x + j * 2, _y + _dy, _x + j * 2 + 2, _y + _dy + 2, false);
			}
		}
	break;
	case 3:
		// Cada reflexo atravessa apenas o interior de um ladrilho.
		draw_set_color(make_color_rgb(209, 176, 249));
		for (var i = 0; i < 18; i++) {
			var _p = (_t + i * 29) mod 75;
			if (_p >= 29) continue;
			var _x = 80 * (1 + (i * 5) mod 14);
			var _y = 80 * (1 + (i * 3) mod 7);
			draw_set_alpha(0.14 * sin(pi * _p / 29));
			for (var j = 0; j < 14; j++) {
				var _k = _p - j;
				if (_k < 0 || _k >= 14) continue;
				var _u = _x + 12 + 4 * j;
				var _v = _y + 12 + 4 * _k;
				draw_rectangle(_u, _v, _u + 4, _v + 6, false);
			}
		}
	break;
}
draw_set_color(_cor);
draw_set_alpha(_alpha);
