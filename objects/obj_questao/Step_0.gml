image_index = resolvido ? 1 : 0;
if (resolvido || !instance_exists(obj_player)) exit;
if (point_distance(x, y, obj_player.x, obj_player.y + 8) < raio) {
	progresso++;
} else {
	progresso = max(0, progresso - 0.5);
}
if (progresso >= necessario) {
	resolvido = true;
	global.pontos += 30;
	audio_play_sound(snd_lanterna, 1, false);
}
