if(keyboard_check(ord("A"))){
	direction = 180;
	image_angle = 0;
	image_xscale = -1;
	image_speed = 1;
}

if(keyboard_check(ord("D"))){
	direction = 0;
	image_angle = 0;
	image_xscale = 1;
	image_speed = 1;
}

if(keyboard_check(ord("W"))){
	direction = 90;
	image_angle = 90;
	image_speed = 1;
}

if(keyboard_check(ord("S"))){
	direction = 270;
	image_angle = 270;
	image_speed = 1;
}

move_contact_solid(direction, spd);

