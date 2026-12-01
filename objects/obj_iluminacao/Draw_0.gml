if (escuridao_alpha <= 0) exit;

if (!surface_exists(sombra_surface)) {
	sombra_surface = surface_create(room_width, room_height);
}

surface_set_target(sombra_surface);
draw_clear_alpha(c_black, escuridao_alpha);

gpu_set_blendmode(bm_subtract);
draw_set_color(c_white);

// Núcleo forte de luz
draw_set_alpha(1);
if (instance_exists(obj_player)) {
	draw_circle(obj_player.x, obj_player.y, 24 + random(1.5), false);
}
luz_lanternas(32, 90);
luz_porta(70);
luz_circular(obj_tiro_luz, 32);
luz_circular(obj_tiro_inimigo, 14);
luz_cone_lanterna(170, 42);

// Penumbra suave ao redor
draw_set_alpha(0.45);
if (instance_exists(obj_player)) {
	draw_circle(obj_player.x, obj_player.y, 40 + random(1.5), false);
}
luz_lanternas(48, 140);
luz_porta(100);
luz_circular(obj_tiro_luz, 48);
luz_circular(obj_tiro_inimigo, 14);
luz_cone_lanterna(210, 56);

// Resetando estados de desenho
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);
surface_reset_target();

draw_surface(sombra_surface, 0, 0);