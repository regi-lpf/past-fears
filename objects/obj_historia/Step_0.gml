if (instance_exists(obj_card_upgrade)) {
	if (keyboard_check_pressed(ord("1"))) escolher_upgrade(opcoes[0]);
	else if (keyboard_check_pressed(ord("2"))) escolher_upgrade(opcoes[1]);
} else if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
	avancar();
}
