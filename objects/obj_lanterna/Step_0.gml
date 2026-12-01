image_blend = acesa ? c_white : c_dkgray;
if (delay_pega > 0) delay_pega--;
if (segurada) { atirando(); exit; }
atirar = false;

if (!acesa) {
	var _t = instance_place(x, y, obj_tiro_luz);
	if (_t != noone) {
		instance_destroy(_t);
		acesa = true;
		global.pontos += 15;
		audio_play_sound(snd_lanterna, 1, false);
	}
}

if (speed > 0) {
	quica_parede();
	if (lancada) {
		var _e = instance_place(x, y, obj_inimigo);
		if (_e != noone && _e != ultimo_atingido) {
			dano_inimigo(_e, 3, direction, 10);
			ultimo_atingido = _e;
			speed *= 0.6;
		}
	}
	speed *= 0.93;
	image_angle += speed * 3;
	if (speed <= 0.3) {
		speed = 0;
		lancada = false;
		image_angle = 0;
		encaixar_canto();
	}
}
