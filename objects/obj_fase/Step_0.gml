var _fps = game_get_speed(gamespeed_fps);
var _ok = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
if (banner_timer > 0) banner_timer--;
if (clarear && instance_exists(obj_iluminacao)) obj_iluminacao.escuridao_alpha = max(0, obj_iluminacao.escuridao_alpha - 0.015);
if (saindo) {
	fade_alpha = min(1, fade_alpha + 1 / (0.35 * _fps));
	if (fade_alpha >= 1) proxima_sala();
	exit;
}
if (fade_alpha > 0) fade_alpha = max(0, fade_alpha - 1 / (0.35 * _fps));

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
			concluir_sala();
			break;
		}
		if (!eh_sala_boss && global.capitulo <= 2) {
			timer_spawn--;
			if (timer_spawn <= 0) {
				if (array_length(lista_inimigos) > 0 && instance_number(obj_enemy_ghost) < array_length(lista_inimigos)) spawn_inimigo(tipo_aleatorio());
				timer_spawn = 7 * _fps;
			}
		}
		if (global.capitulo == 3 && global.sala >= 2) {
			timer_pai--;
			if (timer_pai <= 0) {
				if (instance_number(obj_pai_bravo) < 1) {
					var _p = ponto_livre();
					instance_create_layer(_p[0], _p[1], "Instances", obj_pai_bravo);
				}
				timer_pai = (eh_sala_boss ? irandom_range(7, 9) : irandom_range(4, 6)) * _fps;
			}
		}
		if (objetivo_cumprido()) concluir_sala();
	break;
	
	case "limpo":
	break;
}
