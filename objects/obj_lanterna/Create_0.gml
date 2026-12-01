atirar = false;
delay_tiro = 0;
delay_pega = 0;
acesa = true;
segurada = false;
lancada = false;
ultimo_atingido = noone;

image_xscale = 1.5;
image_yscale = 1.5;

// Fallbacks caso não estejam definidos no Variable Definitions
if (!variable_instance_exists(id, "espera_tiro")) espera_tiro = 0.4;
if (!variable_instance_exists(id, "velocidade")) velocidade = 8;
if (!variable_instance_exists(id, "tiro")) tiro = obj_tiro_luz;

atirando = function()
{
	if (delay_tiro > 0) delay_tiro--;
	
	if (atirar && delay_tiro <= 0)
	{
		delay_tiro = ESPERA_TIRO_BASE * global.mult_cadencia * game_get_speed(gamespeed_fps);
		
		var _tiro = instance_create_layer(x, y, layer, tiro);
		audio_play_sound(snd_lanterna, 1, false);
		_tiro.speed = velocidade;
		_tiro.direction = point_direction(x, y, mouse_x, mouse_y);
		_tiro.image_angle = _tiro.direction;
	}
}

quica_parede = function()
{
	if (place_meeting(x + hspeed, y, obj_wall)) hspeed *= -1;
	if (place_meeting(x, y + vspeed, obj_wall)) vspeed *= -1;
}

encaixar_canto = function() {
	if (!instance_exists(obj_fase)) return;
	var _cantos = obj_fase.cantos;
	var _eu = id;
	for (var i = 0; i < array_length(_cantos); i++) {
		var _cx = _cantos[i][0];
		var _cy = _cantos[i][1];
		if (point_distance(x, y, _cx, _cy) < 80) {
			var _ocupado = false;
			with (obj_lanterna) { if (id != _eu && !segurada && point_distance(x, y, _cx, _cy) < 24) _ocupado = true; }
			if (!_ocupado) { x = _cx; y = _cy; }
			return;
		}
	}
}