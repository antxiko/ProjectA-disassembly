; Project A (Pony Inc., 1984) para MSX, en cinta: el cargador, programa en BASIC PA, 10 lineas
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0.
; El mismo programa, solo en texto: src/cargador.bas. El juego: src/projecta.asm
; Generado por tools/programa.py

	org 08001h

; El titulo del cargador: LODER, sin la A de LOADER
l10:	defw l10_fin,10		;8001   10
	defb 08fh,020h,050h,052h,04fh,04ah,045h,043h,054h,020h,041h,020h,04ch,04fh,044h,045h,052h	;8005   REM PROJECT A LODER
	defb 000h
l10_fin:

; Pantalla de texto de 40 columnas, blanco sobre negro y sin las teclas de funcion
l100:	defw l100_fin,100		;8017   100
	defb 0c5h,020h,011h,02ch,013h,02ch,011h,03ah	;801b   SCREEN 0,2,0:
	defb 0a0h,020h,00fh,028h,03ah	;8023   WIDTH 40:
	defb 0bdh,020h,00fh,00fh,02ch,011h,02ch,011h,03ah	;8028   COLOR 15,0,0:
	defb 0cch,020h,0ebh	;8031   KEY OFF
	defb 000h
l100_fin:

; El rotulo
l110:	defw l110_fin,110		;8035   110
	defb 0d8h,020h,00fh,00bh,02ch,016h,03ah	;8039   LOCATE 11,5:
	defb 091h,022h,02ah,02ah,02ah,020h,050h,052h,04fh,04ah,045h,043h,054h,020h,041h,020h,02ah,02ah,02ah,022h	;8040   PRINT"*** PROJECT A ***"
	defb 000h
l110_fin:

; La firma: "Computer design T.Otsuka"
l120:	defw l120_fin,120		;8055   120
	defb 0d8h,020h,019h,02ch,020h,019h,03ah	;8059   LOCATE 8, 8:
	defb 091h,022h,043h,06fh,06dh,070h,075h,074h,065h,072h,020h,064h,065h,073h,069h,067h,06eh,020h,054h,02eh,04fh,074h,073h,075h	;8060   PRINT"Computer design T.Otsuka"
	defb 06bh,061h,022h	;8078
	defb 000h
l120_fin:

; El copyright de PONY INC., 1984
l130:	defw l130_fin,130		;807c   130
	defb 0d8h,020h,016h,02ch,00fh,00ah,03ah	;8080   LOCATE 5,10:
	defb 091h,022h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,028h,043h,029h,031h,039h,038h,034h,020h,062h,079h,020h,050h	;8087   PRINT"Copyright (C)1984 by PONY INC."
	defb 04fh,04eh,059h,020h,049h,04eh,043h,02eh,022h	;809f
	defb 000h
l130_fin:

; Planificacion (キカク), TOHO-TOWA
l140:	defw l140_fin,140		;80a9   140
	defb 0d8h,00fh,00fh,02ch,00fh,00ch,03ah	;80ad   LOCATE15,12:
	defb 091h,022h,0b7h,0b6h,0b8h,020h,020h,054h,04fh,048h,04fh,02dh,054h,04fh,057h,041h,022h	;80b4   PRINT"キカク  TOHO-TOWA"
	defb 000h
l140_fin:

; Produccion (セイサク), PONY INC.
l150:	defw l150_fin,150		;80c6   150
	defb 0d8h,00fh,00fh,02ch,00fh,00eh,03ah	;80ca   LOCATE15,14:
	defb 091h,022h,0beh,0b2h,0bbh,0b8h,020h,050h,04fh,04eh,059h,020h,049h,04eh,043h,02eh,022h	;80d1   PRINT"セイサク PONY INC."
	defb 000h
l150_fin:

; "Cargando el codigo maquina" (マシンゴヲ ロードチュウデス)
l160:	defw l160_fin,160		;80e3   160
	defb 0d8h,00fh,00ch,02ch,00fh,010h,03ah	;80e7   LOCATE12,16:
	defb 091h,022h,0cfh,0bch,0ddh,0bah,0deh,0a6h,020h,0dbh,0b0h,0c4h,0deh,0c1h,0adh,0b3h,0c3h,0deh,0bdh,022h	;80ee   PRINT"マシンゴヲ ロードチュウデス"
	defb 000h
l160_fin:

; Deja libre la memoria de 0x8400 en adelante y carga el segundo fichero de la cinta, el juego
l200:	defw l200_fin,200		;8103   200
	defb 092h,020h,011h,02ch,00ch,0ffh,083h,03ah	;8107   CLEAR 0,&H83FF:
	defb 0cfh,020h,022h,043h,041h,053h,03ah,050h,041h,022h	;810f   BLOAD "CAS:PA"
	defb 000h
l200_fin:

; Pantalla grafica con sprites de 16 x 16 y sin ruido de teclas; arranca el juego en 0x9000
l210:	defw l210_fin,210		;811a   210
	defb 0c5h,020h,013h,02ch,013h,02ch,011h,03ah	;811e   SCREEN 2,2,0:
	defb 097h,0ddh,0efh,00ch,000h,090h,03ah	;8126   DEFUSR=&H9000:
	defb 041h,0efh,0ddh,028h,011h,029h	;812d   A=USR(0)
	defb 000h
l210_fin:

; No hay mas lineas
	defw 00000h		;8134
