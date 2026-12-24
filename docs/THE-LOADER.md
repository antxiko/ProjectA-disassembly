# The loader

Ten lines of BASIC, just as they come off the tape. They write the credits and load the game.

<style>pre{white-space:pre-wrap;overflow-wrap:anywhere;color:var(--oro);margin:1.6rem 0 .3rem}pre code{white-space:pre-wrap}</style>

    10 REM PROJECT A LODER

The loader's title: LODER, without the A in LOADER.

    100 SCREEN 0,2,0:WIDTH 40:COLOR 15,0,0:KEY OFF

40-column text screen, white on black, without the function keys.

    110 LOCATE 11,5:PRINT"*** PROJECT A ***"

The title.

    120 LOCATE 8, 8:PRINT"Computer design T.Otsuka"

The credit: "Computer design T.Otsuka".

    130 LOCATE 5,10:PRINT"Copyright (C)1984 by PONY INC."

The PONY INC. copyright, 1984.

    140 LOCATE15,12:PRINT"キカク  TOHO-TOWA"

Planning (キカク), TOHO-TOWA.

    150 LOCATE15,14:PRINT"セイサク PONY INC."

Production (セイサク), PONY INC.

    160 LOCATE12,16:PRINT"マシンコ゛ヲ ロート゛チュウテ゛ス"

"Loading the machine code" (マシンゴヲ ロードチュウデス).

    200 CLEAR 0,&H83FF:BLOAD "CAS:PA"

Frees the memory from 0x8400 up and loads the second file on the tape, the game.

    210 SCREEN 2,2,0:DEFUSR=&H9000:A=USR(0)

Graphics screen with 16 x 16 sprites and no key click; starts the game at 0x9000.
