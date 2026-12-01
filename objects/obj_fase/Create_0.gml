dados = capitulo_dados(global.capitulo);
global.idade = dados.idade;
eh_sala_boss = (global.sala > SALAS_POR_CAPITULO);
estado = "historia";
timer = 0;
opcoes_upgrade = [];

var _lay = layer_get_id("Background");
if (_lay != -1) {
	layer_background_blend(layer_background_get_id(_lay), dados.cor_fundo);
}

ponto_livre = function() {
	repeat (50) {
		var _x = irandom_range(AREA_X1, AREA_X2);
		var _y = irandom_range(AREA_Y1, AREA_Y2);
		if (instance_exists(obj_player) && point_distance(_x, _y, obj_player.x, obj_player.y) <= 220) continue;
		if (collision_rectangle(_x - 24, _y - 24, _x + 24, _y + 24, obj_wall, false, true) != noone) continue;
		return [_x, _y];
	}
	return [room_width * 0.5, 160];
}

gerar_obstaculos = function() {
	if (eh_sala_boss) return;
	repeat (irandom_range(2, 5)) {
		var _ox = 160 + irandom(14) * 64;
		var _oy = 128 + irandom(6) * 64;
		if (instance_exists(obj_player) && point_distance(_ox + 30, _oy + 30, obj_player.x, obj_player.y) < 180) continue;
		var _w = instance_create_layer(_ox, _oy, "Instances", obj_wall);
		_w.image_xscale = 3;
		_w.image_yscale = 3;
	}
}

iniciar_combate = function() {
	estado = "combate";
	global.congelado = false;
	global.mostrar_historia = false;
	gerar_obstaculos();
	if (eh_sala_boss) {
		instance_create_layer(room_width * 0.5, 200, "Instances", dados.boss);
	} else {
		var _qtd = dados.inimigos_base + (global.sala - 1) * 2;
		var _ntipos = array_length(dados.tipos);
		repeat (_qtd) {
			var _p = ponto_livre();
			var _tipo = dados.tipos[irandom(_ntipos - 1)];
			var _e = instance_create_layer(_p[0], _p[1], "Instances", obj_enemy_ghost);
			with (_e) configurar(_tipo);
		}
	}
}

proxima_sala = function() {
	global.sala++;
	if (global.sala > SALAS_POR_CAPITULO + 1) {
		global.capitulo++;
		global.sala = 1;
		if (global.capitulo > 3) {
			global.capitulo = 3;
			global.final = true;
			recorde_salvar();
			estado = "historia";
			global.congelado = true;
			opcoes_upgrade = [];
			return;
		}
		global.life = global.vida_max;
		global.upgrade_pendente = true;
		global.mostrar_historia = true;
	}
	room_restart();
}

texto_final = function() {
	return "A crianca de 4, de 8 e de 12 anos ainda vive em voce.\nMas os medos do passado nao definem quem voce e.\n\nVoce se aceitou.\n\nPONTOS: " + string(global.pontos) + "    RECORDE: " + string(global.recorde);
}

posicionar_player = function() {
	if (!instance_exists(obj_player)) return;
	var _px, _py;
	if (eh_sala_boss) {
		_px = irandom_range(160, 1120);
		_py = irandom_range(460, 560);
	} else {
		_px = irandom_range(140, 1140);
		_py = irandom_range(140, 560);
	}
	obj_player.x = _px;
	obj_player.y = _py;
	obj_player.xprevious = _px;
	obj_player.yprevious = _py;
	if (instance_exists(obj_player.arma)) {
		obj_player.arma.x = _px;
		obj_player.arma.y = _py;
	}
	var _cam = view_camera[0];
	var _cw = camera_get_view_width(_cam);
	var _ch = camera_get_view_height(_cam);
	camera_set_view_pos(_cam, clamp(_px - _cw * 0.5, 0, room_width - _cw), clamp(_py - _ch * 0.5, 0, room_height - _ch));
}

posicionar_player();

if (global.mostrar_historia) {
	estado = "historia";
	global.congelado = true;
	if (global.upgrade_pendente) {
		opcoes_upgrade = upgrades_sortear();
	}
} else {
	iniciar_combate();
}
