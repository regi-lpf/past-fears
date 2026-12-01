function move_state(){
	get_input();
	xaxis = key_right - key_left;
	yaxis = key_down - key_up;
	var _dir = point_direction(0, 0, xaxis, yaxis);
	len = (xaxis == 0 && yaxis == 0) ? 0 : spd;
	hspd = lengthdir_x(len, _dir) + kb_x;
	vspd = lengthdir_y(len, _dir) + kb_y;
	kb_x *= 0.8; kb_y *= 0.8;
	if (abs(kb_x) < 0.1) kb_x = 0;
	if (abs(kb_y) < 0.1) kb_y = 0;
	#region Colisao (obj_wall1 e filho de obj_wall)
	if (hspd != 0 && place_meeting(x + hspd, y, obj_wall)) {
		if (!place_meeting(x, y, obj_wall)) {
			while (!place_meeting(x + sign(hspd), y, obj_wall)) x += sign(hspd);
		}
		hspd = 0;
	}
	x += hspd;
	if (vspd != 0 && place_meeting(x, y + vspd, obj_wall)) {
		if (!place_meeting(x, y, obj_wall)) {
			while (!place_meeting(x, y + sign(vspd), obj_wall)) y += sign(vspd);
		}
		vspd = 0;
	}
	y += vspd;
	#endregion
}
