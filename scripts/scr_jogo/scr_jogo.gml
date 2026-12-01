// Past Fears - estado global da partida, dados dos capitulos e utilitarios
#macro SALAS_POR_CAPITULO 2
#macro AREA_X1 96
#macro AREA_Y1 96
#macro AREA_X2 1184
#macro AREA_Y2 600
#macro ESPERA_TIRO_BASE 0.7
#macro VEL_PLAYER_BASE 3.5

function jogo_novo() {
	randomize();
	global.capitulo = 1;
	global.sala = 1;
	global.vida_max = 3;
	global.life = 3;
	global.pontos = 0;
	global.papel = 0;
	global.mult_cadencia = 1;
	global.mult_luz = 1;
	global.mult_dano = 1;
	global.bonus_vel = 0;
	global.mostrar_historia = true;
	global.upgrade_pendente = false;
	global.final = false;
	global.congelado = false;
	global.idade = 4;
}

function capitulo_dados(_cap) {
	switch (_cap) {
		case 1:
			return {
				idade: 4,
				titulo: "4 ANOS - O MEDO DO ESCURO",
				titulo_curto: "4 ANOS",
				boss_nome: "MONSTRO DO ARMARIO",
				texto: "Toda noite, quando a luz do corredor se apaga,\nas sombras do quarto ganham vida.\n\nACENDA AS 4 LANTERNAS DOS CANTOS COM TIROS DE LUZ.\nMOUSE ESQ: atirar luz    Q / MOUSE DIR: arremessar lanterna\nCom as maos vazias, pegue qualquer lanterna acesa.",
				escuridao: 0.95,
				cor_fundo: c_white,
				tipos: ["fantasma"],
				inimigos_base: 3,
				boss: obj_boss_armario
			};
		case 2:
			return {
				idade: 8,
				titulo: "8 ANOS - O MEDO DA ESCOLA",
				titulo_curto: "8 ANOS",
				boss_nome: "A PROVA",
				texto: "As luzes do quarto ja nao assustam mais.\nAgora o monstro sao as notas vermelhas e as brigas la fora.\n\nFIQUE SOBRE AS QUESTOES PARA RESOLVE-LAS.\nMOUSE ESQ: riscar com o lapis    MOUSE DIR: aviao de papel\nSimbolos derrotados soltam folhas de papel.",
				escuridao: 0,
				cor_fundo: make_color_rgb(190, 205, 255),
				tipos: ["nota", "nota", "borracha"],
				inimigos_base: 4,
				boss: obj_boss_prova
			};
		default:
			return {
				idade: 12,
				titulo: "12 ANOS - O REFLEXO",
				titulo_curto: "12 ANOS",
				boss_nome: "VOCE MESMO",
				texto: "O espelho virou um inimigo, e as vozes de casa nao param.\nVoce mesmo parece estar contra voce.\n\nQUEBRE OS ESPELHOS ESCUROS.\nMOUSE ESQ: lancar/chamar escudo    MOUSE DIR: aparar xingamentos",
				escuridao: 0,
				cor_fundo: make_color_rgb(200, 160, 230),
				tipos: ["clone"],
				inimigos_base: 0,
				boss: obj_boss_espelho
			};
	}
}

function upgrades_lista() {
	return [
		{ chave: "coracao", texto: "+1 CORACAO MAXIMO" },
		{ chave: "cadencia", texto: "LANTERNA DISPARA MAIS RAPIDO" },
		{ chave: "dano", texto: "ATAQUES MAIS FORTES" },
		{ chave: "velocidade", texto: "CORRER MAIS RAPIDO" }
	];
}

function upgrades_sortear() {
	var _l = upgrades_lista();
	var _a = irandom(array_length(_l) - 1);
	var _b = irandom(array_length(_l) - 2);
	if (_b >= _a) _b++;
	return [_l[_a], _l[_b]];
}

function upgrade_aplicar(_up) {
	switch (_up.chave) {
		case "coracao": global.vida_max = min(global.vida_max + 1, 6); global.life = global.vida_max; break;
		case "cadencia": global.mult_cadencia *= 0.75; break;
		case "luz": global.mult_luz *= 1.25; break;
		case "dano": global.mult_dano *= 1.25; break;
		case "velocidade": global.bonus_vel += 0.6; break;
	}
	if (instance_exists(obj_player)) {
		obj_player.spd = VEL_PLAYER_BASE + global.bonus_vel;
	}
}

function dano_player(_x, _y, _forca, _dano = 1) {
	if (!instance_exists(obj_player)) return;
	if (global.congelado) return;
	var _dir = point_direction(_x, _y, obj_player.x, obj_player.y);
	if (point_distance(0, 0, obj_player.kb_x, obj_player.kb_y) < 2) {
		obj_player.kb_x = lengthdir_x(_forca, _dir);
		obj_player.kb_y = lengthdir_y(_forca, _dir);
	}
	if (obj_player.invuln > 0) return;
	obj_player.invuln = 1.2 * game_get_speed(gamespeed_fps);
	global.life = max(0, global.life - _dano);
	audio_play_sound(snd_hit, 1, false);
}

function dano_inimigo(_inst, _dano, _dir_kb = -1, _forca_kb = 0) {
	if (!instance_exists(_inst)) return;
	with (_inst) {
		if (object_index == obj_boss_armario && estado == "escondido") {
			estado = "revelado";
			timer_estado = 1.2 * game_get_speed(gamespeed_fps);
		}
		if (variable_instance_exists(id, "vidas")) vidas -= _dano;
		if (variable_instance_exists(id, "flash")) flash = 6;
		if (_dir_kb >= 0 && _forca_kb > 0 && (object_index == obj_enemy_ghost || object_index == obj_clone)) {
			var _nx = x + lengthdir_x(_forca_kb, _dir_kb);
			var _ny = y + lengthdir_y(_forca_kb, _dir_kb);
			if (!place_meeting(_nx, _ny, obj_wall)) { x = _nx; y = _ny; }
		}
	}
	global.pontos += 5;
	audio_play_sound(snd_hit, 1, false);
}

function inimigo_falar(_x, _y, _dir, _vel) {
	var _b = instance_create_layer(_x, _y, "Instances", obj_fala_ruim);
	_b.direction = _dir;
	_b.speed = _vel;
	return _b;
}

function grawlix() {
	var _l = ["&%@*$", "$&@", "!%$*", "&%*@!$", "&%@$!", "*$!", "!*$&%@"];
	return _l[irandom(array_length(_l) - 1)];
}

function inimigo_atirar(_x, _y, _dir, _vel) {
	var _b = instance_create_layer(_x, _y, "Instances", obj_tiro_inimigo);
	_b.direction = _dir;
	_b.speed = _vel;
	_b.image_angle = _dir;
	return _b;
}

function recorde_carregar() {
	ini_open("settings.ini");
	global.recorde = ini_read_real("jogo", "recorde", 0);
	ini_close();
}

function recorde_salvar() {
	ini_open("settings.ini");
	var _r = ini_read_real("jogo", "recorde", 0);
	if (global.pontos > _r) { ini_write_real("jogo", "recorde", global.pontos); _r = global.pontos; }
	global.recorde = _r;
	ini_close();
}

function desenha_barra_boss(_nome, _vidas, _max) {
	var _w = display_get_gui_width();
	var _bw = 400;
	var _x1 = (_w - _bw) * 0.5;
	var _y1 = 24;
	var _pct = clamp(_vidas / _max, 0, 1);
	draw_set_alpha(1);
	draw_set_color(c_dkgray); draw_rectangle(_x1, _y1, _x1 + _bw, _y1 + 14, false);
	draw_set_color(c_purple); draw_rectangle(_x1, _y1, _x1 + _bw * _pct, _y1 + 14, false);
	draw_set_color(c_white); draw_rectangle(_x1, _y1, _x1 + _bw, _y1 + 14, true);
	draw_set_font(ft_score); draw_set_halign(fa_center); draw_set_valign(fa_top);
	draw_text_transformed(_w * 0.5, _y1 + 20, _nome, 0.4, 0.4, 0);
	draw_set_halign(fa_left);
}

function sala_inimigos(_cap, _sala) {
	var _boss = (_sala > SALAS_POR_CAPITULO);
	switch (_cap) {
		case 1:
			if (_boss) return ["fantasma", "sombra"];
			return (_sala == 1) ? ["fantasma", "fantasma", "fantasma"] : ["fantasma", "fantasma", "sombra", "sombra"];
		case 2:
			if (_boss) return ["nota", "borracha"];
			return (_sala == 1) ? ["nota", "nota", "nota"] : ["nota", "nota", "borracha", "borracha"];
		default:
			return [];
	}
}

// Retangulos [x, y, largura, altura] em pixels (obj_wall usa Sprite30 20x20, origem 0,0)
// Zonas livres garantidas: porta (x 540-740, y < 220) e cantos (raio ~150)
function sala_layout(_cap, _sala) {
	var _boss = (_sala > SALAS_POR_CAPITULO);
	switch (_cap) {
		case 1:
			if (_boss) return [[300, 300, 40, 160], [940, 300, 40, 160]];
			if (_sala == 1) return [[360, 240, 60, 60], [860, 240, 60, 60], [360, 460, 60, 60], [860, 460, 60, 60]];
			return [[520, 320, 240, 100], [260, 400, 60, 140], [960, 400, 60, 140]];
		case 2:
			if (_boss) return [[340, 440, 100, 40], [840, 440, 100, 40]];
			if (_sala == 1) return [[300, 300, 120, 40], [580, 300, 120, 40], [860, 300, 120, 40], [300, 460, 120, 40], [580, 460, 120, 40], [860, 460, 120, 40]];
			return [[260, 260, 200, 40], [260, 260, 40, 180], [820, 460, 200, 40], [980, 320, 40, 180]];
		default:
			if (_boss) return [[240, 340, 60, 60], [980, 340, 60, 60]];
			if (_sala == 1) return [[420, 180, 40, 200], [820, 320, 40, 200]];
			return [[600, 300, 80, 120], [400, 500, 160, 40], [720, 500, 160, 40]];
	}
}

function texto_final() {
	return "A crianca de 4, de 8 e de 12 anos ainda vive em voce.\nMas os medos do passado nao definem quem voce e.\n\nVoce se aceitou.\n\nPONTOS: " + string(global.pontos) + "    RECORDE: " + string(global.recorde);
}

function limpar_pausa() {
	if (global.sala_pausada != noone && room_exists(global.sala_pausada)) {
		room_set_persistent(global.sala_pausada, false);
	}
	global.sala_pausada = noone;
	if (sprite_exists(global.foto_pausa)) {
		sprite_delete(global.foto_pausa);
	}
	global.foto_pausa = -1;
}

// Inicializacao (roda uma vez ao abrir o jogo)
global.recorde = 0;
global.pausado = false;
global.sala_pausada = noone;
global.foto_pausa = -1;
global.sala_retorno_opcoes = rm_menu;
jogo_novo();
recorde_carregar();
