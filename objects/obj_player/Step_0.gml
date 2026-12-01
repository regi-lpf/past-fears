if (invuln > 0) invuln--;
image_alpha = (invuln > 0 && ((invuln div 4) mod 2) == 0) ? 0.35 : 1;
if (global.congelado) {
	hspd = 0; vspd = 0; kb_x = 0; kb_y = 0;
	usa_arma();
	if (instance_exists(arma)) arma.atirar = false;
	sprite_index = spr_player_idle;
	exit;
}
move_state();
usa_arma();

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
