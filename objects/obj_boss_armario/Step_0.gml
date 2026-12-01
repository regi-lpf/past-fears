var _fps = game_get_speed(gamespeed_fps);
if (cooldown_dano_player > 0) cooldown_dano_player--;

// Verifica derrota
if (vidas <= 0) {
	audio_play_sound(snd_death, 1, false);
	if (instance_exists(obj_iluminacao)) {
		obj_iluminacao.escuridao_alpha = 0;
	}
	global.pontos += 250;
	instance_destroy();
	exit;
}

// Checa se o cone da lanterna do player está iluminando o chefe
var _iluminado_pela_lanterna = false;
if (instance_exists(obj_player)) {
	var _l = obj_player.arma;
	if (instance_exists(_l) && _l.object_index == obj_lanterna && _l.segurada) {
		var _dist = point_distance(_l.x, _l.y, x, y);
		var _ang_para_boss = point_direction(_l.x, _l.y, x, y);
		var _diff_ang = abs(angle_difference(_l.image_angle, _ang_para_boss));
		
		if (_dist < 180 * global.mult_luz && _diff_ang < 24) {
			_iluminado_pela_lanterna = true;
		}
	}
}

// Máquina de Estados
switch (estado) {
	case "escondido":
		image_index = 0;
		image_alpha = _iluminado_pela_lanterna ? 0.75 : lerp(image_alpha, 0.35, 0.1);
		image_blend = c_white;
		
		// Anda erraticamente pela sala
		if (point_distance(x, y, destino_x, destino_y) < 24) {
			destino_x = clamp(irandom_range(64, room_width - 64), 64, room_width - 64);
			destino_y = clamp(irandom_range(64, room_height - 64), 64, room_height - 64);
		}
		var _dir = point_direction(x, y, destino_x, destino_y);
		x += lengthdir_x(spd_base, _dir);
		y += lengthdir_y(spd_base, _dir);
		
		// Se ficar sob a luz da lanterna por 0.6s, é revelado
		if (_iluminado_pela_lanterna) {
			tempo_exposicao_lanterna++;
			if (tempo_exposicao_lanterna >= 0.6 * _fps) {
				estado = "revelado";
				timer_estado = 1.0 * _fps;
				tempo_exposicao_lanterna = 0;
				audio_play_sound(snd_hit, 1, false);
			}
		} else {
			tempo_exposicao_lanterna = max(0, tempo_exposicao_lanterna - 1);
		}
	break;
	
	case "revelado":
		// Fica totalmente visível e vulnerável antes de dar o bote
		image_index = 1;
		image_alpha = 1;
		image_blend = c_white;
		timer_estado--;
		
		if (timer_estado <= 0) {
			estado = "investida";
			timer_estado = 0.9 * _fps;
			if (instance_exists(obj_player)) {
				dir_investida = point_direction(x, y, obj_player.x, obj_player.y);
			}
		}
	break;
	
	case "investida":
		image_index = 1;
		image_alpha = 1;
		image_blend = c_white;
		
		var _nx = x + lengthdir_x(spd_investida, dir_investida);
		var _ny = y + lengthdir_y(spd_investida, dir_investida);
		
		// Bate na parede e fica atordoado (janela extra de ataque para o player)
		if (place_meeting(_nx, _ny, obj_wall)) {
			estado = "atordoado";
			timer_estado = 1.5 * _fps;
		} else {
			x = _nx;
			y = _ny;
			timer_estado--;
			if (timer_estado <= 0) {
				estado = "escondido";
			}
		}
	break;
	
	case "atordoado":
		image_index = 2;
		image_alpha = 1;
		image_blend = c_white;
		timer_estado--;
		if (timer_estado <= 0) {
			estado = "escondido";
		}
	break;
}