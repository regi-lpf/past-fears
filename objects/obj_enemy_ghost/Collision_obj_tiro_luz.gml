audio_play_sound(snd_hit, 1, false);
instance_destroy(other); // Destrói apenas ESTE tiro
vidas--;

// Pequeno recuo ao tomar tiro de luz
var _dir_recuo = point_direction(other.x, other.y, x, y);
x += lengthdir_x(8, _dir_recuo);
y += lengthdir_y(8, _dir_recuo);

global.pontos += 10;
