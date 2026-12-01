heartFrame += 0.12;
for (var i = 0; i < global.vida_max; i++) {
	var _x = 30 + i * 54;
	var _y = 30;
	if (i < global.life) {
		draw_sprite_ext(spr_heart, heartFrame, _x, _y, 0.75, 0.75, 0, c_white, 1);
	} else {
		draw_sprite_ext(spr_heart, 0, _x, _y, 0.75, 0.75, 0, c_dkgray, 0.5);
	}
}
