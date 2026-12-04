spd = VEL_PLAYER_BASE + global.bonus_vel;
hspd = 0; vspd = 0; len = 0;
kb_x = 0; kb_y = 0;
invuln = 0; stun = 0; pode_agir = true;
image_speed = 0.4;

hist_n = max(1, round(1.5 * game_get_speed(gamespeed_fps)));
hist_dx = array_create(hist_n, 0);
hist_dy = array_create(hist_n, 0);
hist_i = 0;
registrar_hist = function(_dx, _dy) {
	hist_dx[hist_i] = _dx;
	hist_dy[hist_i] = _dy;
	hist_i = (hist_i + 1) mod hist_n;
}

switch (global.capitulo) {
	case 1:
		if (global.sala == 1){
			arma = noone;
			break;
		}
		arma = instance_create_layer(x, y, layer, obj_lanterna);
		arma.segurada = true;
	break;
	case 2: arma = instance_create_layer(x, y, layer, obj_lapis); break;
	default: arma = instance_create_layer(x, y, layer, obj_escudo); break;
}

usa_arma = function() {
	if (!instance_exists(arma)) { arma = noone; return; }
	if (arma.object_index == obj_lanterna) {
		if (!arma.segurada) { arma = noone; return; }
		arma.atirar = pode_agir && mouse_check_button(mb_left);
	} else if (arma.object_index == obj_escudo) {
		if (arma.estado != "mao") return;
	}
	var _dir = point_direction(x, y, mouse_x, mouse_y);
	arma.x = x + lengthdir_x(16, _dir);
	arma.y = y + lengthdir_y(16, _dir);
	arma.image_angle = _dir;
}
