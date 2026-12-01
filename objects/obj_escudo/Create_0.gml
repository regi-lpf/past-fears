estado = "mao";
vel = 0;
dir = 0;
dist_max = 300;
percorrido = 0;
cd_lancar = 0;
cd_chamar = 0;
parry_timer = 0;
parry_cd = 0;
timer_parado = 0;
atingidos = [];

acertar = function() {
	var _lista = ds_list_create();
	var _n = collision_circle_list(x, y, 20, obj_inimigo, false, true, _lista, false);
	for (var i = 0; i < _n; i++) {
		var _e = _lista[| i];
		if (!array_contains(atingidos, _e)) {
			array_push(atingidos, _e);
			dano_inimigo(_e, 2 * global.mult_dano, dir, 8);
		}
	}
	ds_list_destroy(_lista);
	var _sx = x;
	var _sy = y;
	with (obj_fala_ruim) {
		if (!refletida && point_distance(x, y, _sx, _sy) < 24) instance_destroy();
	}
}
