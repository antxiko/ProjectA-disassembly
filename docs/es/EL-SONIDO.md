# El sonido

Tres melodías y siete efectos: son todos los que hay. En la partida no hay música. Los MP3 salen de ejecutar el juego y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| Las melodías | |
|---|---|
| Al empezar y con cada vida (0x94CE) | <audio controls src="../audio/musica_empezar.mp3"></audio> |
| CONGRATULATION! (0x94E9) | <audio controls src="../audio/musica_fase_acabada.mp3"></audio> |
| Al perder una vida (0x9522) | <audio controls src="../audio/musica_vida_perdida.mp3"></audio> |

| Los efectos | |
|---|---|
| Un golpe lanzado (0x9569) | <audio controls src="../audio/fx_golpe_al_aire.mp3"></audio> |
| Un golpe que llega, o un mordisco (0x95B8) | <audio controls src="../audio/fx_golpe_dado.mp3"></audio> |
| Un murciélago menos (0x9535) | <audio controls src="../audio/fx_murcielago.mp3"></audio> |
| Un pirata vencido (0x960B) | <audio controls src="../audio/fx_pirata_vencido.mp3"></audio> |
| Una vida menos (0x9653) | <audio controls src="../audio/fx_vida_perdida.mp3"></audio> |
| Al agua (0x96B7) | <audio controls src="../audio/fx_caida.mp3"></audio> |
| El remo (0x970C) | <audio controls src="../audio/fx_remo.mp3"></audio> |

## El juego se para para sonar

Cada sonido es un bucle que escribe en el chip y no hace nada más. Mientras dura, **todo se queda quieto**: con un pirata vencido, 1,8 segundos.

## Melodías escritas con letras

Las notas van en parejas de letra y duración (0xAF2F). De la A a la U son tres octavas sin sostenidos; la @ es un silencio, y la duración es una cifra.
