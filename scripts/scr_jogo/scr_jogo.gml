// Past Fears - estado global da partida, dados dos capitulos e utilitarios
#macro SALAS_POR_CAPITULO 3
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
	global.mult_cadencia = 1;
	global.mult_luz = 1;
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
				texto: "Toda noite, quando a luz do corredor se apaga,\nas sombras do quarto ganham vida.\nE dentro do armario, alguma coisa espera.\n\nWASD: andar   MOUSE: mirar e atirar luz   ESC: pausar",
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
				texto: "As luzes do quarto ja nao assustam mais.\nMas agora existe um monstro diferente na mesa da cozinha:\nas notas vermelhas e o som das brigas la fora.\n\nPasse pelas anotacoes e enfrente o desafio final: A Prova.",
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
				texto: "O espelho virou um inimigo.\nComentarios, olhares e pensamentos ruins\nseguem voce por todo lado.\n\nDesvie do que dizem e chegue a raiz do problema: ele mesmo.",
				escuridao: 0.55,
				cor_fundo: make_color_rgb(200, 160, 230),
				tipos: ["comentario", "pensamento"],
				inimigos_base: 4,
				boss: obj_boss_espelho
			};
	}
}

function upgrades_lista() {
	return [
		{ chave: "coracao", texto: "+1 CORACAO MAXIMO" },
		{ chave: "cadencia", texto: "LANTERNA DISPARA MAIS RAPIDO" },
		{ chave: "luz", texto: "LUZ MAIS FORTE (CONE MAIOR)" },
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
		case "velocidade": global.bonus_vel += 0.6; break;
	}
	if (instance_exists(obj_player)) {
		obj_player.spd = VEL_PLAYER_BASE + global.bonus_vel;
		if (instance_exists(obj_player.arma)) obj_player.arma.espera_tiro = ESPERA_TIRO_BASE * global.mult_cadencia;
	}
}

function dano_player(_x, _y, _forca) {
	if (!instance_exists(obj_player)) return;
	if (global.congelado) return;
	if (obj_player.invuln > 0) return;
	var _dir = point_direction(_x, _y, obj_player.x, obj_player.y);
	obj_player.invuln = 1.2 * game_get_speed(gamespeed_fps);
	obj_player.kb_x = lengthdir_x(_forca, _dir);
	obj_player.kb_y = lengthdir_y(_forca, _dir);
	global.life--;
	audio_play_sound(snd_hit, 1, false);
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

// Inicializacao (roda uma vez ao abrir o jogo)
global.recorde = 0;
global.pausado = false;
jogo_novo();
recorde_carregar();
