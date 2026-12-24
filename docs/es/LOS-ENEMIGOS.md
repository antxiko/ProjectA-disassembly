# Los enemigos

## Los murciélagos

![el murciélago](../imagenes/murcielago.png) ![el mordisco](../imagenes/mordisco.gif)

Vuelan en línea recta, a una de siete alturas, y cada una pide una cosa distinta. Un mordisco quita 100 de energía.

| Altura, en píxeles | Si no se hace nada | Cómo se le da |
|---|---|---|
| 0 | muerde, aunque se esté agachado | golpe al caído (abajo y disparo) |
| 8 | muerde, aunque se esté agachado | solo con la patada voladora |
| 16 | muerde, aunque se esté agachado | patada |
| 24 | muerde; agachado, no | puñetazo |
| 32 | muerde; agachado, no | solo con la patada voladora |
| 40 y 48 | pasa por encima | no se llega |

Valen 30 puntos por el nivel, más los del golpe.

## Los piratas

![los piratas](../imagenes/piratas.gif)

- **Avisan.** Antes de pegar se ponen en guardia un turno.
- **Se cubren** al ver venir el golpe, y más cuanto más alto el nivel. Cubiertos solo pierden 5, y agachados, nada.
- **Cuanta menos energía les queda, más huyen** (0xABAC).
- **Si Jackie está en rojo, se le acercan más** (0xAB78).
- Con menos de 25 de energía caen y se quedan en el suelo recuperándose. Ahí solo les da el golpe al caído, **y solo si están a la derecha**: el juego no reconoce al que ha caído a la izquierda (0xA079).
- El que se sale de la pantalla no cuenta: vendrá otro.

## Lo que cambia con la fase

| Fase | Piratas, con el jefe | Energía del pirata | Vale | Energía del jefe | Vale |
|---|---|---|---|---|---|
| 1 | 5 | 96 | 100 | 166 | 400 |
| 2 | 7 | 112 | 150 | 182 | 450 |
| 3 | 9 | 128 | 200 | 198 | 500 |
| 4 | 11 | 144 | 250 | 214 | 550 |
| 5 | 13 | 160 | 300 | **230: cae solo** | 600 |
| 6 | 15 | 176 | 350 | **246: cae solo** | 650 |
| 7 | 17 | 192 | 400 | **6: no se tiene en pie** | 700 |
| 8 | 19 | 208 | 450 | **22: no se tiene en pie** | 750 |
| 9 | 21 | 224 | 500 | **38: no se tiene en pie** | 800 |
| 10 | 23 | **240: caen solos** | 550 | 54 | 850 |

Desde la 11 se repiten las energías y los puntos de la 7 a la 10, pero el número de piratas sigue subiendo. Lo que va en negrita son fallos: están en [SECRETOS Y FALLOS](SECRETOS-Y-FALLOS.html).

Acabar la fase da 1.000 puntos en la primera, y 500 más por cada nivel. El juego también se acelera: el turno pasa de 0,14 segundos a 0,10.

Las seis primeras fases se han jugado enteras. De la 7 en adelante solo se han mirado escenas, poniendo la fase a mano.
