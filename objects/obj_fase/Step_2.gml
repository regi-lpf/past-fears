// End Step: os dois alvos já terminaram de se mover.
if (!eh_sala_boss || !instance_exists(obj_player)) exit;

var _cam = view_camera[0];
var _boss = instance_find(dados.boss, 0);
// A máscara do jogador cobre só os pés. Reservar também cabeça e arma.
var _esq = obj_player.x - 32;
var _dir = obj_player.x + 32;
var _topo = obj_player.y - 32;
var _base = obj_player.y + 32;
if (_boss != noone) {
	_esq = min(_esq, _boss.bbox_left - 12);
	_dir = max(_dir, _boss.bbox_right + 12);
	_topo = min(_topo, _boss.bbox_top - 12);
	_base = max(_base, _boss.bbox_bottom + 12);
}

var _hud = altura_hud / display_get_gui_height();
var _min_w = max(largura_base, _dir - _esq, (_base - _topo) * proporcao / (1 - _hud));
var _atual = camera_get_view_width(_cam);
// Afastar imediatamente se necessário, aproximar aos poucos.
var _w = min(room_width, max(_min_w, lerp(_atual, _min_w, 0.08)));
var _h = _w / proporcao;
var _reserva = _h * _hud;
var _x = (_esq + _dir - _w) * 0.5;
var _y = (_topo + _base - _h - _reserva) * 0.5;
if (!primeiro_quadro) {
	_x = lerp(camera_get_view_x(_cam), _x, 0.14);
	_y = lerp(camera_get_view_y(_cam), _y, 0.14);
}
primeiro_quadro = false;
_x = clamp(clamp(_x, _dir - _w, _esq), 0, room_width - _w);
_y = clamp(clamp(_y, _base - _h, _topo - _reserva), -_reserva, room_height - _h);
camera_set_view_size(_cam, _w, _h);
camera_set_view_pos(_cam, round(_x), round(_y));
