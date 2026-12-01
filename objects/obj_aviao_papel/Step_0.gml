vida--;
image_angle = direction;
if (vida <= 0 || collision_point(x, y, obj_wall, false, true) != noone) {
	instance_destroy();
	exit;
}
var _lista = ds_list_create();
var _n = collision_circle_list(x, y, 14, obj_inimigo, false, true, _lista, false);
for (var i = 0; i < _n; i++) {
	var _e = _lista[| i];
	if (!array_contains(atingidos, _e)) {
		array_push(atingidos, _e);
		dano_inimigo(_e, 2 * global.mult_dano, direction, 10);
	}
}
ds_list_destroy(_lista);
