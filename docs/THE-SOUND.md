# The sound

Three tunes and seven effects: that is all there is. There is no music during play. The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The tunes | |
|---|---|
| At the start and with each life (0x94CE) | <audio controls src="audio/musica_empezar.mp3"></audio> |
| CONGRATULATION! (0x94E9) | <audio controls src="audio/musica_fase_acabada.mp3"></audio> |
| On losing a life (0x9522) | <audio controls src="audio/musica_vida_perdida.mp3"></audio> |

| The effects | |
|---|---|
| A blow thrown (0x9569) | <audio controls src="audio/fx_golpe_al_aire.mp3"></audio> |
| A blow that lands, or a bite (0x95B8) | <audio controls src="audio/fx_golpe_dado.mp3"></audio> |
| One bat fewer (0x9535) | <audio controls src="audio/fx_murcielago.mp3"></audio> |
| A pirate beaten (0x960B) | <audio controls src="audio/fx_pirata_vencido.mp3"></audio> |
| One life fewer (0x9653) | <audio controls src="audio/fx_vida_perdida.mp3"></audio> |
| Into the water (0x96B7) | <audio controls src="audio/fx_caida.mp3"></audio> |
| The oar (0x970C) | <audio controls src="audio/fx_remo.mp3"></audio> |

## The game stops to make a noise

Each sound is a loop that writes to the chip and does nothing else. While it lasts, **everything stands still**: for a beaten pirate, 1.8 seconds.

## Tunes written in letters

The notes come in pairs of letter and length (0xAF2F). From A to U they are three octaves without sharps; @ is a rest, and the length is a digit.
