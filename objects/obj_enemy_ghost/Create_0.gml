var _fps = game_get_speed(gamespeed_fps);

delay_dano = 0;
cooldown_dano = 1.5 * _fps;
spd = 1.2;
vidas = 2;
raio_visao = 160;

escala = 2;
cor_base = c_white;
tipo = "fantasma";
atira = false;
timer_tiro = irandom_range(60, 150);
image_xscale = escala;
image_yscale = escala;

destino_x = x;
destino_y = y;
timer_estado = 2 * _fps;

desenha_simbolo = false;
simbolo = "";
forca_kb = 6;
dano = 1;
solta_papel = false;
flash = 0;

configurar = function(_tipo) {
	tipo = _tipo;
	switch (_tipo) {
		case "nota":
			sprite_index = spr_enemy_eraser;
			desenha_simbolo = true;
			simbolo = choose("+", "-", "x", "/");
			cor_base = c_red;
			vidas = 3;
			spd = 1.9;
			escala = 2;
			raio_visao = 280;
			forca_kb = 14;
			dano = 1;
			solta_papel = true;
		break;
		case "borracha":
			sprite_index = spr_enemy_eraser;
			cor_base = make_color_rgb(255, 150, 190);
			vidas = 4;
			spd = 1.0;
			escala = 2.5;
			raio_visao = 200;
			dano = 2.5;
			forca_kb = 6;
		break;
		case "sombra":
			sprite_index = spr_enemy_ghost;
			cor_base = make_color_rgb(110, 80, 170);
			vidas = 3;
			spd = 1.8;
			escala = 2.2;
			raio_visao = 240;
			forca_kb = 8;
			dano = 1;
		break;
		case "comentario":
			sprite_index = spr_enemy_ghost;
			cor_base = c_fuchsia;
			vidas = 2;
			spd = 0.9;
			escala = 2;
			raio_visao = 320;
			atira = true;
		break;
		case "pensamento":
			sprite_index = spr_player_idle;
			cor_base = make_color_rgb(60, 20, 80);
			image_alpha = 0.85;
			vidas = 3;
			spd = 1.6;
			escala = 1.5;
			raio_visao = 280;
		break;
		default:
		break;
	}
	image_xscale = escala;
	image_yscale = escala;
	image_blend = cor_base;
}

estado_parado = function()
{
	image_blend = cor_base;
	timer_estado--;
	if (timer_estado <= 0) {
		destino_x = clamp(x + irandom_range(-120, 120), 32, room_width - 32);
		destino_y = clamp(y + irandom_range(-120, 120), 32, room_height - 32);
		timer_estado = 4 * game_get_speed(gamespeed_fps);
		estado = estado_passeando;
	}
}

estado_passeando = function()
{
	var _dist = point_distance(x, y, destino_x, destino_y);
	var _dir = point_direction(x, y, destino_x, destino_y);
	
	x += lengthdir_x(spd, _dir);
	y += lengthdir_y(spd, _dir);
	
	timer_estado--;
	if (_dist < 16 || timer_estado <= 0) {
		timer_estado = irandom_range(1, 3) * game_get_speed(gamespeed_fps);
		estado = estado_parado;
	}
}

estado_atacando = function()
{
	if (!instance_exists(obj_player)) {
		estado = estado_parado;
		return;
	}
	
	var _dir = point_direction(x, y, obj_player.x, obj_player.y);
	x += lengthdir_x(spd * 0.9, _dir);
	y += lengthdir_y(spd * 0.9, _dir);
	
	// Espelha o sprite conforme a direção do jogador
	if (obj_player.x != x) {
		image_xscale = sign(obj_player.x - x) * escala;
	}
}

estado = estado_parado;
