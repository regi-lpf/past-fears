audio_play_sound(snd_menuclick, 1, false);
if (room == rm_pause && global.sala_pausada != noone) {
	room_goto(global.sala_pausada);
} else if (room == rm_historia && instance_exists(obj_historia)) {
	obj_historia.avancar();
} else {
	room_goto(sala_do_capitulo(global.capitulo, global.sala));
}
