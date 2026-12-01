var _fps = game_get_speed(gamespeed_fps);
dados = capitulo_dados(global.capitulo);
global.idade = dados.idade;
eh_sala_boss = (global.sala > SALAS_POR_CAPITULO);
estado = "historia";
timer = 0;
opcoes_upgrade = [];
cantos = [[96, 96], [1184, 96], [96, 608], [1184, 608]];
qtd_inimigos = dados.inimigos_base + (global.sala - 1) * 2;
timer_spawn = 7 * _fps;
timer_pai = 3 * _fps;
clarear = false;
saindo = false;
fade_alpha = 1;
banner_timer = 0;
banner_titulo = "";
banner_sub = "";

var _lay = layer_get_id("Background");
if (_lay != -1) {
	layer_background_blend(layer_background_get_id(_lay), dados.cor_fundo);
}

porta = instance_create_layer(room_width * 0.5, 40, "Instances", obj_porta);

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

ponto_espacado = function(_pts, _sep) {
	repeat (40) {
		var _p = ponto_livre();
		var _ok = true;
		for (var i = 0; i < array_length(_pts); i++) {
			if (point_distance(_p[0], _p[1], _pts[i][0], _pts[i][1]) < _sep) { _ok = false; break; }
		}
		if (_ok) return _p;
	}
	return ponto_livre();
}

gerar_obstaculos = function() {
	if (eh_sala_boss) return;
	repeat (irandom_range(2, 5)) {
		var _ox = 160 + irandom(14) * 64;
		var _oy = 128 + irandom(6) * 64;
		if (instance_exists(obj_player) && point_distance(_ox + 30, _oy + 30, obj_player.x, obj_player.y) < 180) continue;
		if (point_distance(_ox + 30, _oy + 30, room_width * 0.5, 100) < 140) continue;
		var _perto_canto = false;
		for (var i = 0; i < array_length(cantos); i++) {
			if (point_distance(_ox + 30, _oy + 30, cantos[i][0], cantos[i][1]) < 120) {
				_perto_canto = true;
				break;
			}
		}
		if (_perto_canto) continue;
		var _w = instance_create_layer(_ox, _oy, "Instances", obj_wall);
		_w.image_xscale = 3;
		_w.image_yscale = 3;
	}
}

mostrar_banner = function(_t, _s) {
	banner_titulo = _t;
	banner_sub = _s;
	banner_timer = 2.2 * game_get_speed(gamespeed_fps);
}

tipo_aleatorio = function() {
	return dados.tipos[irandom(array_length(dados.tipos) - 1)];
}

spawn_inimigo = function(_tipo) {
	var _p = ponto_livre();
	var _e = instance_create_layer(_p[0], _p[1], "Instances", obj_enemy_ghost);
	with (_e) configurar(_tipo);
	return _e;
}

cantos_acesos = function() {
	var _n = 0;
	for (var i = 0; i < 4; i++) {
		var _cx = cantos[i][0];
		var _cy = cantos[i][1];
		var _ok = false;
		with (obj_lanterna) {
			if (acesa && !segurada && speed == 0 && point_distance(x, y, _cx, _cy) < 24) _ok = true;
		}
		if (_ok) _n++;
	}
	return _n;
}

questoes_resolvidas = function() {
	var _n = 0;
	with (obj_questao) { if (resolvido) _n++; }
	return _n;
}

iniciar_combate = function() {
	estado = "combate";
	global.congelado = false;
	global.mostrar_historia = false;
	gerar_obstaculos();
	var _sub = eh_sala_boss ? ("CHEFE: " + dados.boss_nome) : ("SALA " + string(global.sala) + " DE " + string(SALAS_POR_CAPITULO));
	mostrar_banner("FASE " + string(global.capitulo) + " - " + dados.titulo_curto, _sub);
	if (global.capitulo == 1) {
		for (var i = 0; i < 4; i++) {
			var _l = instance_create_layer(cantos[i][0], cantos[i][1], "Instances", obj_lanterna);
			_l.acesa = false;
		}
	}
	if (eh_sala_boss) {
		instance_create_layer(room_width * 0.5, 200, "Instances", dados.boss);
		return;
	}
	switch (global.capitulo) {
		case 1:
			repeat (qtd_inimigos) spawn_inimigo(tipo_aleatorio());
		break;
		case 2:
			var _pts = [];
			repeat (global.sala >= 3 ? 4 : 3) {
				var _p = ponto_espacado(_pts, 180);
				array_push(_pts, _p);
				instance_create_layer(_p[0], _p[1], "Instances", obj_questao);
			}
			repeat (qtd_inimigos) spawn_inimigo(tipo_aleatorio());
		break;
		default:
			var _pts3 = [];
			repeat (global.sala >= 2 ? 3 : 2) {
				var _p3 = ponto_espacado(_pts3, 220);
				array_push(_pts3, _p3);
				instance_create_layer(_p3[0], _p3[1], "Instances", obj_espelho_spawner);
			}
		break;
	}
}

objetivo_cumprido = function() {
	if (eh_sala_boss) return !instance_exists(dados.boss);
	switch (global.capitulo) {
		case 1: return cantos_acesos() >= 4;
		case 2: return instance_number(obj_questao) > 0 && questoes_resolvidas() >= instance_number(obj_questao);
		default: return instance_number(obj_espelho_spawner) <= 0;
	}
}

objetivo_texto = function() {
	var _papel = (global.capitulo == 2) ? ("   PAPEIS: " + string(global.papel)) : "";
	if (estado == "limpo") return "PORTA ABERTA - SIGA PARA CIMA" + _papel;
	if (eh_sala_boss) return "DERROTE: " + dados.boss_nome + _papel;
	switch (global.capitulo) {
		case 1: return "LANTERNAS: " + string(cantos_acesos()) + "/4";
		case 2: return "QUESTOES: " + string(questoes_resolvidas()) + "/" + string(instance_number(obj_questao)) + _papel;
		default: return "ESPELHOS RESTANTES: " + string(instance_number(obj_espelho_spawner));
	}
}

concluir_sala = function() {
	estado = "limpo";
	if (instance_exists(porta)) porta.aberta = true;
	with (obj_tiro_inimigo) instance_destroy();
	with (obj_fala_ruim) instance_destroy();
	with (obj_pai_bravo) instance_destroy();
	with (obj_clone) instance_destroy();
	if (global.capitulo == 1) {
		clarear = true;
		with (obj_enemy_ghost) instance_destroy();
	}
	if (!eh_sala_boss) {
		global.pontos += 50;
		global.life = min(global.life + 1, global.vida_max);
	}
	audio_play_sound(snd_lanterna, 1, false);
	mostrar_banner(eh_sala_boss ? "VOCE VENCEU ESTE MEDO!" : "SALA CONCLUIDA!", "A PORTA SE ABRIU");
}

iniciar_saida = function() {
	if (saindo) return;
	saindo = true;
	global.congelado = true;
}

proxima_sala = function() {
	global.sala++;
	if (global.sala > SALAS_POR_CAPITULO + 1) {
		global.capitulo++;
		global.sala = 1;
		if (global.capitulo == 3) global.papel = 0;
		if (global.capitulo > 3) {
			global.capitulo = 3;
			global.final = true;
			recorde_salvar();
			estado = "historia";
			global.congelado = true;
			opcoes_upgrade = [];
			saindo = false;
			fade_alpha = 0;
			if (instance_exists(porta)) porta.aberta = false;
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
