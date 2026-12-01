var _nx = x + lengthdir_x(10, image_angle);
var _ny = y + lengthdir_y(10, image_angle);
var _lx = x + lengthdir_x(8, image_angle + 150);
var _ly = y + lengthdir_y(8, image_angle + 150);
var _rx = x + lengthdir_x(8, image_angle - 150);
var _ry = y + lengthdir_y(8, image_angle - 150);

draw_set_alpha(1);
draw_set_color(c_white);
draw_triangle(_nx, _ny, _lx, _ly, _rx, _ry, false);
draw_set_color(c_gray);
draw_triangle(_nx, _ny, _lx, _ly, _rx, _ry, true);
draw_set_color(c_white);
