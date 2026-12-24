# El juego

El jugador es Jackie Chan. Llega remando a una cueva llena de piratas y tiene que acabar con todos. El último de cada fase es el jefe, que se llama Roo.

![la entrada](../imagenes/entrada.gif) ![el jefe](../imagenes/jefe.gif)

*La llegada en barca y la pelea con el jefe de la fase 1.*

## Cada fase, en tres partes

1. **La barca.** Jackie rema hasta la orilla. No se controla.
2. **Los murciélagos.** Salen por la derecha durante los primeros 130 pasos. Si no se avanza, no se acaban.
3. **Los piratas**, hasta tres a la vez y por los dos lados. Son 5 en la fase 1, y dos más en cada una. El último es el jefe.

![los murciélagos](../imagenes/murcielagos.gif) ![los piratas](../imagenes/piratas.gif)

*La parte de los murciélagos entera y la pelea hasta que cae el primer pirata, en la fase 1.*

**No hay final**: las fases siguen siempre. A partir de la 11 se repite la dificultad de la 7 a la 10.

## Los controles

Tras la portada, el juego pregunta si se juega con mando (J) o con los cursores (C). No hay un botón para pegar: el golpe sale de **la combinación** de dirección y disparo.

| | Se pulsa | Quita al pirata | Cansa | Puntos |
|---|---|---|---|---|
| ![puñetazos](../imagenes/punetazos.gif) | arriba y derecha: puñetazos | 20 | 5 por turno | 10 |
| ![patada](../imagenes/patada.gif) | abajo y derecha: patada | 30 | 15 | 20 |
| ![patada atrás](../imagenes/patada_atras.gif) | abajo e izquierda: patada hacia atrás | 25 | 15 | 20 |
| ![codazo](../imagenes/codazo.gif) | arriba e izquierda: codazo hacia atrás | 27 | 10 | 10 |
| ![golpe al caído](../imagenes/golpe_al_caido.gif) | abajo y disparo: golpe al caído | 22 | 15 | 10 |
| ![patada voladora](../imagenes/patada_voladora.gif) | en el aire, abajo y derecha: patada voladora | 40 | 30 y 25 | 20 |
| ![saltar](../imagenes/salta.gif) | arriba: saltar | | 30 | |
| ![la guardia](../imagenes/guardia_alta.gif) | disparo: cubrirse | | 4 por turno | |
| ![agacharse](../imagenes/se_agacha.gif) | abajo: agacharse | | 3 por turno | |

Las dos patadas, el codazo, el salto y el golpe al caído **solo salen desde la postura de quieto**: si se viene andando, hay que soltar antes. Un turno es un paso del juego, entre 0,10 y 0,14 segundos.

![andar](../imagenes/anda.gif) ![hacia atrás](../imagenes/retrocede.gif)

*Andar hacia atrás: Jackie no se da la vuelta. Tampoco se mueve del sitio; lo que corre es la cueva.*

## La energía

Pegar cansa y recibir también. Quieto se recuperan 5 por turno, y andando, 4. La barra llega hasta 400.

**El rojo avisa de verdad.** Con más de 80, un golpe solo quita energía. Con menos, tumba.

![tumbado y rematado](../imagenes/tumbado_y_rematado.gif)

*Sin defenderse: la barra baja al rojo, Jackie cae, y el pirata lo remata en el suelo.*

En el suelo no se le controla hasta que recupera 80. Si un pirata llega a su lado antes, quita 80 de golpe y es una vida.

| Lo que recibe | De pie | Cubierto | Agachado |
|---|---|---|---|
| puñetazo | 35 | 5 | nada |
| patada | 50 | 10 | nada |
| murciélago | 100 | 100 | según la altura |
| remate en el suelo | 80 | | |

## Las vidas

Tres, y una más a los 10.000 puntos. Solo hay esa. Al perder una se sigue en el mismo sitio y con los piratas que quedaban.

![al agua](../imagenes/al_agua.gif) ![GAME OVER](../imagenes/game_over.gif)

*Retroceder más allá de la orilla cuesta la vida. Para el GAME OVER se ha dejado una sola vida a mano.*
