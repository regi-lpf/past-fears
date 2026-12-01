sombra_surface = -1;
escuridao_alpha = capitulo_dados(global.capitulo).escuridao;

luz_circular = function(_obj, _radius) {
	if (instance_exists(_obj)) {
		var _num = instance_number(_obj);
		for (var i = 0; i < _num; i++) {
			var _inst = instance_find(_obj, i);
			draw_circle(_inst.x, _inst.y, _radius + random(1.5), false);
		}
	}
}

luz_cone_lanterna = function(_alcance, _abertura_graus) {
	if (!instance_exists(obj_player)) return;
	var _l = obj_player.arma;
	if (!instance_exists(_l) || _l.object_index != obj_lanterna || !_l.segurada) return;
	
	_alcance *= global.mult_luz;
	var _x = _l.x;
	var _y = _l.y;
	var _dir = _l.image_angle;
	var _meia_abertura = _abertura_graus * 0.5;
	
	var _x1 = _x + lengthdir_x(_alcance, _dir - _meia_abertura);
	var _y1 = _y + lengthdir_y(_alcance, _dir - _meia_abertura);
	var _x2 = _x + lengthdir_x(_alcance, _dir + _meia_abertura);
	var _y2 = _y + lengthdir_y(_alcance, _dir + _meia_abertura);
	
	draw_triangle(_x, _y, _x1, _y1, _x2, _y2, false);
}

luz_lanternas = function(_r_mao, _r_chao) {
	with (obj_lanterna) { if (acesa) draw_circle(x, y, (segurada ? _r_mao : _r_chao) + random(1.5), false); }
}

luz_porta = function(_r) {
	with (obj_porta) { if (aberta) draw_circle(x, y + 30, _r, false); }
}