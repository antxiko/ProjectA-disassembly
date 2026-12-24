# El cargador

Diez líneas de BASIC, tal como salen de la cinta. Escriben los créditos y cargan el juego.

<style>pre{white-space:pre-wrap;overflow-wrap:anywhere;color:var(--oro);margin:1.6rem 0 .3rem}pre code{white-space:pre-wrap}</style>

    10 REM PROJECT A LODER

El título del cargador: LODER, sin la A de LOADER.

    100 SCREEN 0,2,0:WIDTH 40:COLOR 15,0,0:KEY OFF

Pantalla de texto de 40 columnas, blanco sobre negro y sin las teclas de función.

    110 LOCATE 11,5:PRINT"*** PROJECT A ***"

El rótulo.

    120 LOCATE 8, 8:PRINT"Computer design T.Otsuka"

La firma: "Computer design T.Otsuka".

    130 LOCATE 5,10:PRINT"Copyright (C)1984 by PONY INC."

El copyright de PONY INC., 1984.

    140 LOCATE15,12:PRINT"キカク  TOHO-TOWA"

Planificación (キカク), TOHO-TOWA.

    150 LOCATE15,14:PRINT"セイサク PONY INC."

Producción (セイサク), PONY INC.

    160 LOCATE12,16:PRINT"マシンコ゛ヲ ロート゛チュウテ゛ス"

"Cargando el código máquina" (マシンゴヲ ロードチュウデス).

    200 CLEAR 0,&H83FF:BLOAD "CAS:PA"

Deja libre la memoria de 0x8400 en adelante y carga el segundo fichero de la cinta, el juego.

    210 SCREEN 2,2,0:DEFUSR=&H9000:A=USR(0)

Pantalla gráfica con sprites de 16 x 16 y sin ruido de teclas; arranca el juego en 0x9000.
