pausado = false;
pausa_sprite = -1;

pausar = function() {
	if (pausado) return;
	pausa_sprite = sprite_create_from_surface(
		application_surface, 0, 0,
		surface_get_width(application_surface),
		surface_get_height(application_surface),
		false, false, 0, 0
	);
	instance_deactivate_all(true);
	pausado = true;
	global.pausado = true;
}

despausar = function() {
	if (!pausado) return;
	instance_activate_all();
	if (sprite_exists(pausa_sprite)) {
		sprite_delete(pausa_sprite);
	}
	pausa_sprite = -1;
	pausado = false;
	global.pausado = false;
}
