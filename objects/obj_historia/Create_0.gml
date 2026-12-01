dados = capitulo_dados(global.capitulo);
global.idade = dados.idade;

escolher_upgrade = function(_up) {
	audio_play_sound(snd_menuclick, 1, false);
	upgrade_aplicar(_up);
	global.upgrade_pendente = false;
	with (obj_card_upgrade) instance_destroy();
	instance_create_layer(508, 560, "Instances", obj_continue);
}

avancar = function() {
	audio_play_sound(snd_menuclick, 1, false);
	if (global.final) {
		global.final = false;
		room_goto(rm_menu);
	} else {
		room_goto(sala_do_capitulo(global.capitulo, global.sala));
	}
}

if (global.upgrade_pendente && !global.final) {
	opcoes = upgrades_sortear();
	var _c1 = instance_create_layer(683, 500, "Instances", obj_card_upgrade);
	_c1.indice = 1;
	_c1.dados_up = opcoes[0];
	var _c2 = instance_create_layer(683, 645, "Instances", obj_card_upgrade);
	_c2.indice = 2;
	_c2.dados_up = opcoes[1];
} else {
	opcoes = [];
	instance_create_layer(508, 560, "Instances", obj_continue);
}
