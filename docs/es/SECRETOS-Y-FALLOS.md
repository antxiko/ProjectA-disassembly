# Secretos y fallos

## El jefe que se muere solo

![el jefe de la fase 5](../imagenes/jefe_fase_5.gif)

*Fase 5: sale, cae y da sus 600 puntos.*

La energía de cada enemigo se guarda en un byte, que llega hasta 255. Para saber si ha bajado de cero, el juego mira si vale **230 o más** (0xA5E3). Pero los enemigos empiezan con más energía en cada fase, y el jefe de la 5 empieza justo con 230. **El juego lo da por muerto nada más salir.** En la fase 6, lo mismo.

## El jefe que no se tiene en pie

![el jefe de la fase 7](../imagenes/jefe_fase_7.gif)

En la 7 la energía ya no cabe en el byte, da la vuelta y se queda en 6. En la 8, en 22, y en la 9, en 38. Para estar de pie necesita 49, así que **se levanta, se cae, y así siempre**, en el borde de la pantalla. Hay que ir hasta él.

## Los piratas que caen muertos

![los piratas de la fase 10](../imagenes/piratas_fase_10.gif)

En la fase 10 les toca a los piratas, que empiezan con 240. Son 22, y **caen según salen**, a 550 puntos cada uno. El jefe, en cambio, sí pelea.

Lo de las fases 7 a 10 se repite cada cuatro, de la 11 en adelante; lo de la 5 y la 6, no. Para grabar estas tres escenas se ha puesto la fase a mano.

## Piratas al agua

![un pirata al agua](../imagenes/pirata_al_agua.gif)

Jackie y un pirata no pueden estar en el mismo sitio, así que si se anda hacia la orilla con uno a la izquierda, **lo va empujando** (0xAB1C). Cuando se acaba el suelo, se cae. Cuenta como vencido, pero no da puntos. Aquí se han quitado los murciélagos para llegar antes.

## El azar no es azar

La cuenta del azar empieza siempre en el mismo número (`azar`, 0xB480) y nada la cambia. Recién cargado el juego, si se hace lo mismo **sale exactamente la misma partida**.

## La patada voladora solo llega al bajar

A los piratas solo se les da en dos momentos del salto, cuando Jackie está ya a menos de 20 píxeles del suelo (0x9CC2). Antes, la patada pasa por encima.

## Cosas menores

- **A las dos rayas amarillas les faltan ocho píxeles** por la izquierda: la rutina que las escribe no prepara bien la primera columna (0xB049). Se ve en todas las pantallas de la partida.
- **Un color escrito en la ROM**: el de los sprites de Jackie va a una dirección de la memoria normal, no a la de vídeo (0xADC0). Ahí está la ROM del ordenador y no pasa nada, porque ya eran blancos. Esto está leído, no provocado.
- **KAIZOKU 00 y sin acabar**: al vencer al jefe el contador llega a cero, pero la fase sigue hasta que caen los piratas que queden en pantalla (0xAC2B).
- **LODER**: así se llama el cargador en su primera línea, sin la A de LOADER.
