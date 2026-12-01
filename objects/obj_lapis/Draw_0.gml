var _bx = x + lengthdir_x(22, image_angle);
var _by = y + lengthdir_y(22, image_angle);
var _ex = x - lengthdir_x(4, image_angle);
var _ey = y - lengthdir_y(4, image_angle);
var _tx = x + lengthdir_x(27, image_angle);
var _ty = y + lengthdir_y(27, image_angle);

draw_set_alpha(1);
draw_set_color(make_color_rgb(240, 150, 160));
draw_line_width(_ex, _ey, x, y, 5);
draw_set_color(make_color_rgb(250, 200, 40));
draw_line_width(x, y, _bx, _by, 5);
draw_set_color(c_dkgray);
draw_line_width(_bx, _by, _tx, _ty, 3);

if (slash_timer > 0 && instance_exists(obj_player)) {
	var _px = obj_player.x;
	var _py = obj_player.y;
	draw_set_alpha(slash_timer / 8);
	draw_set_color(c_white);
	for (var _a = -50; _a <= 40; _a += 10) {
		var _d1 = slash_dir + _a;
		var _d2 = _d1 + 10;
		draw_triangle(
			_px + lengthdir_x(14, _d1), _py + lengthdir_y(14, _d1),
			_px + lengthdir_x(48, _d1), _py + lengthdir_y(48, _d1),
			_px + lengthdir_x(48, _d2), _py + lengthdir_y(48, _d2),
			false
		);
	}
}

draw_set_alpha(1);
draw_set_color(c_white);
