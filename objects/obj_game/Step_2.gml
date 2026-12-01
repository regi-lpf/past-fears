if (room == rm_sala1 && global.life <= 0) {
	recorde_salvar();
	room_goto(rm_gameover);
}
