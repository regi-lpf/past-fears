spd = VEL_PLAYER_BASE + global.bonus_vel;
hspd = 0;
vspd = 0;
len = 0;
kb_x = 0;
kb_y = 0;
invuln = 0;
image_speed = 0.4;

arma = instance_create_layer(x, y, layer, obj_lanterna);
arma.espera_tiro = ESPERA_TIRO_BASE * global.mult_cadencia;

usa_arma = function()
{
	if (instance_exists(arma))
	{
		arma.atirar = mouse_check_button(mb_left);
		
		var _dir = point_direction(x, y, mouse_x, mouse_y);
		var _dist = sprite_height / 2;
		
		arma.x = x + lengthdir_x(_dist, _dir);
		arma.y = y + lengthdir_y(_dist, _dir);
		arma.image_angle = _dir;
	}
}
