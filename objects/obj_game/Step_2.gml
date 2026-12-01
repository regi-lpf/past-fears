if (eh_sala_jogo(room) && global.life <= 0) {
	limpar_pausa();
	recorde_salvar();
	room_goto(rm_gameover);
}
