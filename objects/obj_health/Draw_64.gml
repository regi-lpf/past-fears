heartFrame += 0.12;
for (var i = 0; i < global.vida_max; i++) {
	var _x = 30 + i * 54;
	var _y = 30;
	var _v = global.life - i;
	if (_v >= 1) {
		draw_sprite_ext(spr_heart, heartFrame, _x, _y, 0.75, 0.75, 0, c_white, 1);
	} else if (_v >= 0.5) {
		draw_sprite_ext(spr_heart2, heartFrame, _x, _y, 0.75, 0.75, 0, c_white, 1);
	} else {
		draw_sprite_ext(spr_heart, 0, _x, _y, 0.75, 0.75, 0, c_dkgray, 0.5);
	}
}
