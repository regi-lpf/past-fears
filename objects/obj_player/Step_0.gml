if (invuln > 0) invuln--;
if (stun > 0) stun--;
pode_agir = (!global.congelado && stun <= 0);
image_alpha = (invuln > 0 && ((invuln div 4) mod 2) == 0) ? 0.35 : 1;
image_blend = (stun > 0) ? c_aqua : c_white;

if (!pode_agir) {
	hspd = 0; vspd = 0; kb_x = 0; kb_y = 0;
	usa_arma();
	registrar_hist(0, 0);
	sprite_index = spr_player_idle;
	exit;
}

var _x0 = x;
var _y0 = y;
move_state();
registrar_hist(x - _x0, y - _y0);
usa_arma();

// Fase 1: arremessar a lanterna
if (instance_exists(arma) && arma.object_index == obj_lanterna && (keyboard_check_pressed(ord("Q")) || mouse_check_button_pressed(mb_right))) {
	var _d = point_direction(x, y, mouse_x, mouse_y);
	with (arma) {
		segurada = false; lancada = true; atirar = false;
		direction = _d; speed = 9; image_angle = _d;
		ultimo_atingido = noone;
		delay_pega = 0.5 * game_get_speed(gamespeed_fps);
	}
	arma = noone;
}

// Fase 1: pegar qualquer lanterna acesa com as maos vazias
if (global.capitulo == 1 && !instance_exists(arma)) {
	var _pega = noone;
	with (obj_lanterna) {
		if (acesa && !segurada && speed == 0 && delay_pega <= 0 && point_distance(x, y, other.x, other.y) < 30) _pega = id;
	}
	if (_pega != noone) {
		arma = _pega;
		_pega.segurada = true;
		audio_play_sound(snd_menuclick, 1, false);
	}
}

// Sprites
if (hspd != 0) {
	sprite_index = spr_player_hwalk;
	image_xscale = sign(hspd);
} else if (vspd < 0) {
	sprite_index = spr_player_upwalk;
} else if (vspd > 0) {
	sprite_index = spr_player_downwalk;
} else {
	sprite_index = spr_player_idle;
}
