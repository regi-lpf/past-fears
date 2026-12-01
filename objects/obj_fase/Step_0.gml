var _ok = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

switch (estado) {
	case "historia":
		global.congelado = true;
		if (array_length(opcoes_upgrade) > 0) {
			if (keyboard_check_pressed(ord("1"))) {
				upgrade_aplicar(opcoes_upgrade[0]);
				opcoes_upgrade = [];
				global.upgrade_pendente = false;
			} else if (keyboard_check_pressed(ord("2"))) {
				upgrade_aplicar(opcoes_upgrade[1]);
				opcoes_upgrade = [];
				global.upgrade_pendente = false;
			}
		} else if (_ok) {
			if (global.final) {
				global.final = false;
				global.congelado = false;
				room_goto(rm_menu);
			} else {
				iniciar_combate();
			}
		}
	break;
	
	case "combate":
		if (debug_mode && keyboard_check_pressed(ord("K"))) {
			with (obj_inimigo) instance_destroy();
		}
		if (instance_number(obj_inimigo) <= 0) {
			estado = "limpo";
			timer = 0;
			with (obj_tiro_inimigo) instance_destroy();
			if (!eh_sala_boss) {
				global.pontos += 50;
				global.life = min(global.life + 1, global.vida_max);
			}
		}
	break;
	
	case "limpo":
		timer++;
		if (timer > 20 && _ok) {
			proxima_sala();
		}
	break;
}
