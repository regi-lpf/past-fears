image_index = aberta ? 1 : 0;
if (aberta && !global.final && instance_exists(obj_player) && instance_exists(obj_fase) && !obj_fase.saindo) {
	if (abs(obj_player.x - x) < 40 && obj_player.y < 84) {
		obj_fase.iniciar_saida();
	}
}
