# Por dentro

## Rehacer la cinta

La cinta no se distribuye. Con la tuya en la raíz como `projecta.cas` (28.806 bytes, sha1 `90620182dad5b1805221d80ad4e6c2727cf20fe9`):

    make comprueba    # el sha256 del volcado
    make              # trazado, listados, la cinta montada byte a byte y comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las escenas jugadas
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make golpes       # lo que hace cada golpe, columna a columna
    make web          # las páginas, con Jekyll

## Las cifras

| | |
|---|---|
| bytes del juego | 28.416 |
| de ellos, código | 7.535 |
| y datos, con nombre | 20.881 |
| bytes sin identificar | 0 |
| instrucciones | 3.644 |
| instrucciones comentadas | 1.864 (51,2 %) |
| rutinas y etiquetas | 323 |
| líneas de BASIC, todas explicadas | 10 |

Seis pantallas fijas y 144 de partida, dibujadas con los datos de la cinta, son iguales punto por punto que las del juego ejecutado. Otras 58 de partida no se han comparado, porque los enemigos se tapan unos a otros. Los tiempos salen de contar ciclos en nuestro emulador: no están medidos en un MSX.

## Jackie son nueve sprites, y los piratas, ninguno

![Jackie](../imagenes/jackie.png)

El MSX tiene 32 sprites, pero solo pinta cuatro en la misma línea. Jackie gasta nueve, tres por fila, y un pirata necesitaría otros tres. Será por eso, aunque es suposición nuestra, por lo que **los piratas, los murciélagos y la barca son dibujo de fondo** (`pinta_figura`, 0xB300), que se borra y se vuelve a pintar en cada paso.

El fondo va por casillas de 8 píxeles, y moverse de 8 en 8 se vería a saltos. El juego los mueve de 4 en 4: cuando toca media casilla, la instrucción RLD del Z80 parte cada byte en dos mitades mientras lo pinta (0xB390). El suelo corre igual, y las letras también se escriben así.

## Un juego sin reloj

No usa la interrupción ni espera a la pantalla. **El ritmo lo marca un bucle que no hace nada** (0x9383), y para acelerar en cada nivel le quita 400 vueltas (0xA179). Según las cuentas, en un MSX europeo iría igual que en uno japonés, y en uno acelerado, más deprisa. Está calculado, no probado.

## La cueva es una sola línea

Siete filas de 290 números: 0, nada; 1, una raya que sube; 2, una que baja (0xB4DE). Con eso se dibuja todo el techo (`pinta_rayas`, 0xB40A).

## La memoria

| Zona | Qué hay |
|---|---|
| 0x8001-0x8135 | el cargador en BASIC |
| 0x8400-0x8FFF | la pregunta del mando, el retrato y el rótulo |
| 0x9011-0x908B | las variables |
| 0x908C-0x9B3F | los letreros, el marcador, los sonidos y las pantallas del principio |
| 0x9B40-0xAC83 | la partida: Jackie, los murciélagos y los piratas |
| 0xACE0-0xB4D9 | pintar, tocar, las letras y el azar |
| 0xB4DE-0xBCE4 | el plano de la cueva |
| 0xBD00-0xF2E7 | las 69 figuras |
