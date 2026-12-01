choices = [];
number_of_choices = 0;

if (direction !=  270){
	if (place_meeting(x, y-2, obj_wall) == false){
		choices[number_of_choices] = 90;
		++number_of_choices;
	}
}

if (direction !=  90){
	if (place_meeting(x, y+2, obj_wall) == false){
		choices[number_of_choices] = 270;
		++number_of_choices;
	}
}

if (direction !=  0){
	if (place_meeting(x-2, y, obj_wall) == false){
		choices[number_of_choices] = 180;
		++number_of_choices;
	}
}

if (direction !=  180){
	if (place_meeting(x+2, y, obj_wall) == false){
		choices[number_of_choices] = 0;
		++number_of_choices;
	}
}

direction = choices[irandom(number_of_choices - 1)];

move_contact_solid(direction, eraser_spd);