; ==========================================================================
; Project A (Pony Inc., 1984)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08400


; ======================================================================
; CODIGO 0x8400..0x8424  (36 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREGUNTA CON QUE SE JUEGA =====
; ----------------------------------------------------------------------
pregunta_mando:		; Se llega al pulsar ESPACIO en la portada; la pantalla se limpia
	call 00072h		;8400   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld de,08424h		;8403   ; La pregunta
	ld a,0f0h		;8406   ; En blanco
	call escribe_letrero		;8408
lee_j_o_c:		; Espera una J o una C, en mayuscula o en minuscula
	call 0009fh		;840b   ; BIOS CHGET - One character input (waiting) | Se para hasta que haya una tecla
	cp 043h		;840e   ; C
	jp z,elige_cursores		;8410
	cp 063h		;8413   ; c
	jp z,elige_cursores		;8415
	cp 04ah		;8418   ; J
	jp z,elige_palanca		;841a
	cp 06ah		;841d   ; j
	jp z,elige_palanca		;841f
	jr lee_j_o_c		;8422   ; Cualquier otra tecla no vale

; ----------------------------------------------------------------------
; DATOS letrero_mando: "JOYSTICK OR CURSOR (J/C)?" en la columna 7 (medias
;   casillas), fila 11
;   0x8424..0x8440  (28 bytes)
DATA_letrero_mando:
	defb 007h,00bh	; 8424
	defb 04ah,04fh,059h,053h,054h,049h,043h,04bh,020h,04fh,052h,020h,043h,055h,052h,053h	; 8426  JOYSTICK OR CURS
	defb 04fh,052h,020h,028h,04ah,02fh,043h,029h,03fh,0fdh	; 8436  OR (J/C)?.

; ======================================================================
; CODIGO 0x8440..0x844e  (14 bytes)
; ======================================================================


elige_cursores:
	pop bc			;8440   ; Se quita la cuenta que guardo el bucle de la portada (0x99CC): el ret vuelve a quien llamo a la portada
	ld a,000h		;8441   ; 0: GTSTCK y GTTRIG leeran los cursores y el espacio
	ld (09011h),a		;8443   ; El mando: 0 los cursores, 1 la palanca
	ret			;8446
elige_palanca:
	pop bc			;8447   ; Lo mismo
	ld a,001h		;8448   ; 1: la palanca del puerto 1
	ld (09011h),a		;844a   ; El mando: 0 los cursores, 1 la palanca
	ret			;844d

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0x844e..0x8500  (178 bytes)
DATA_844E:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 844e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 845e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 846e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 847e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 848e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 849e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 84ee  ................
	defb 000h,000h	; 84fe

; ----------------------------------------------------------------------
; DATOS retrato: El dibujo de la portada: 12 filas de 16 casillas (128 x 96),
;   8 bytes por casilla. 0x997F lo sube
;   0x8500..0x8b00  (1536 bytes)
DATA_retrato:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8500  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8508  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8510  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8518  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8520  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; 8528  ........
	defb 000h,000h,000h,000h,007h,03fh,0ffh,0ffh	; 8530  .....?..
	defb 000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh	; 8538  ...?....
	defb 000h,000h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8540  ........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8548  ........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8550  ........
	defb 000h,000h,0e0h,0ffh,0ffh,0ffh,0ffh,0ffh	; 8558  ........
	defb 000h,000h,000h,080h,0f0h,0feh,0ffh,0ffh	; 8560  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h	; 8568  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8570  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8578  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8580  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8588  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8590  ........
	defb 000h,000h,000h,000h,000h,000h,001h,01fh	; 8598  ........
	defb 000h,000h,000h,000h,000h,03fh,0ffh,0ffh	; 85a0  .....?..
	defb 001h,000h,000h,007h,07fh,0ffh,0ffh,0feh	; 85a8  ........
	defb 0ffh,083h,07dh,0feh,0feh,0fbh,0c6h,001h	; 85b0  ..}.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,007h,0ffh	; 85b8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,0bfh	; 85c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 85c8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h	; 85d0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 85d8  ........
	defb 0ffh,0ffh,0ffh,0fch,0f8h,0f0h,090h,010h	; 85e0  ........
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; 85e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 85f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 85f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8600  ........
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; 8608  ........
	defb 000h,001h,007h,00fh,03fh,07fh,0ffh,0ffh	; 8610  ....?...
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8618  ........
	defb 0ffh,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8620  ........
	defb 0f0h,01fh,0ffh,0ffh,0ffh,0ffh,0fch,087h	; 8628  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0e1h,01fh,0ffh	; 8630  ........
	defb 0ffh,0ffh,0feh,0e1h,01fh,0ffh,0ffh,0fch	; 8638  ........
	defb 080h,080h,030h,0f8h,0fch,0fch,0f0h,000h	; 8640  ..0.....
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; 8648  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0e1h	; 8650  ........
	defb 000h,000h,000h,000h,000h,000h,001h,0ffh	; 8658  ........
	defb 030h,020h,020h,020h,060h,040h,0c0h,040h	; 8660  0   `@.@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8668  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8670  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8678  ........
	defb 000h,000h,000h,003h,00eh,019h,037h,07fh	; 8680  ......7.
	defb 003h,007h,06fh,0dfh,03fh,0ffh,0ffh,0ffh	; 8688  ..o.?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8690  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8698  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 86a0  ........
	defb 0ffh,0ffh,0ffh,0feh,0e3h,0ffh,0ffh,0ffh	; 86a8  ........
	defb 0ffh,0ffh,0e1h,03fh,0ffh,0ffh,0ffh,0fch	; 86b0  ...?....
	defb 0f7h,01fh,0ffh,0feh,0f8h,0c0h,033h,07fh	; 86b8  ......3.
	defb 09fh,0dfh,0bfh,001h,000h,0f0h,0ffh,0ffh	; 86c0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0fch,0ffh,0dfh	; 86c8  ........
	defb 0feh,0ffh,0ffh,0e0h,000h,000h,0ffh,0ffh	; 86d0  ........
	defb 000h,080h,0e0h,078h,03ch,03eh,0feh,0feh	; 86d8  ...x<>..
	defb 040h,040h,040h,060h,020h,038h,00ch,004h	; 86e0  @@@` 8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 86e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 86f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 86f8  ........
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8700  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8708  ........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0bfh,0bfh,0dfh	; 8710  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8718  ........
	defb 0ffh,0ffh,0ffh,0fch,0f3h,0f7h,0c7h,017h	; 8720  ........
	defb 0ffh,0ffh,038h,0c0h,0e0h,0e0h,0e0h,0c0h	; 8728  ..8.....
	defb 0e0h,084h,004h,004h,004h,008h,008h,008h	; 8730  ........
	defb 07fh,07eh,07ch,07fh,07fh,07fh,03fh,03fh	; 8738  .~|...??
	defb 08fh,0afh,095h,0fdh,0fdh,0fbh,0fbh,0f7h	; 8740  ........
	defb 0dfh,0deh,0eeh,0efh,0dfh,0dfh,0dfh,0bfh	; 8748  ........
	defb 087h,0a5h,048h,0ffh,0ffh,0ffh,0ffh,0ffh	; 8750  ..H.....
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 8758  ........
	defb 006h,002h,006h,004h,004h,004h,004h,00ch	; 8760  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8768  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8770  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8778  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,03fh,00fh	; 8780  ......?.
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0f8h,0f8h,0f3h	; 8788  ........
	defb 0dfh,0efh,0c7h,041h,040h,040h,0c0h,0c0h	; 8790  ...A@@..
	defb 0ffh,0ffh,0ffh,0ffh,03fh,003h,000h,000h	; 8798  ....?...
	defb 0fbh,0ffh,0ffh,0ffh,0ffh,0f8h,000h,000h	; 87a0  ........
	defb 0c0h,0e0h,0e0h,0e0h,0c0h,000h,000h,000h	; 87a8  ........
	defb 008h,008h,008h,008h,008h,008h,008h,00ch	; 87b0  ........
	defb 03fh,03fh,03fh,07fh,0efh,070h,03fh,03dh	; 87b8  ???..p?=
	defb 0f7h,0f7h,0efh,0aeh,076h,0f8h,0ffh,0dfh	; 87c0  ....v...
	defb 0bfh,0ffh,0ffh,0ffh,0feh,0f1h,00fh,0ffh	; 87c8  ........
	defb 0ffh,0ffh,03fh,05fh,0efh,0f7h,0fbh,0fdh	; 87d0  ..?_....
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0ffh,0feh	; 87d8  ........
	defb 008h,008h,008h,008h,008h,068h,0c8h,008h	; 87e0  .....h..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 87e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 87f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 87f8  ........
	defb 001h,000h,080h,0e0h,0f8h,03fh,00fh,000h	; 8800  .....?..
	defb 0feh,001h,001h,007h,07eh,0feh,0cch,018h	; 8808  ....~...
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; 8810  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8818  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8820  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8828  ........
	defb 004h,004h,006h,002h,003h,001h,001h,000h	; 8830  ........
	defb 03bh,03bh,03ah,01ah,01ah,01bh,08dh,08dh	; 8838  ;;:.....
	defb 0bfh,0bfh,0f0h,0c0h,0c0h,06ch,07fh,0bfh	; 8840  .....l..
	defb 0ffh,0ffh,0ffh,000h,0feh,07ch,000h,0ffh	; 8848  .....|..
	defb 0ffh,0ffh,0ffh,01fh,01fh,077h,0fbh,0feh	; 8850  .....w..
	defb 0feh,0feh,0feh,0fch,0fch,0fch,078h,0f8h	; 8858  ......x.
	defb 008h,008h,008h,018h,010h,010h,030h,020h	; 8860  ......0 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8868  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8870  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8878  ........
	defb 000h,0c0h,0ffh,0feh,0f8h,000h,080h,080h	; 8880  ........
	defb 070h,0c0h,080h,000h,000h,000h,000h,000h	; 8888  p.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8890  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8898  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 88a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 88a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 88b0  ........
	defb 087h,0c3h,043h,041h,040h,060h,020h,020h	; 88b8  ..CA@`  
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0dfh	; 88c0  ........
	defb 07fh,081h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 88c8  ........
	defb 0feh,0feh,0fdh,0fdh,0fbh,0fbh,0feh,0fdh	; 88d0  ........
	defb 0f4h,0f4h,0ech,0dch,0beh,07eh,0ffh,0feh	; 88d8  .....~..
	defb 020h,020h,060h,040h,040h,040h,0c0h,000h	; 88e0    `@@@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 88e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 88f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 88f8  ........
	defb 080h,0bfh,0bfh,0bfh,09fh,01fh,05ch,05fh	; 8900  ......\_
	defb 000h,000h,0e0h,0f8h,0feh,0ffh,07fh,03fh	; 8908  .......?
	defb 000h,000h,000h,000h,000h,080h,0e0h,0f0h	; 8910  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8918  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8920  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8928  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8930  ........
	defb 030h,018h,00eh,003h,000h,000h,000h,003h	; 8938  0.......
	defb 0e7h,0fbh,0fch,0ffh,07fh,07fh,07fh,0ffh	; 8940  ........
	defb 0ffh,0ffh,07fh,080h,0ffh,0ffh,0ffh,0ffh	; 8948  ........
	defb 0fbh,0e7h,09fh,07fh,0ffh,0ffh,0ffh,0ffh	; 8950  ........
	defb 0ffh,0feh,0feh,0ffh,0feh,0fch,0f8h,0f0h	; 8958  ........
	defb 080h,040h,03ch,003h,000h,000h,000h,000h	; 8960  .@<.....
	defb 000h,000h,000h,080h,060h,01ch,003h,000h	; 8968  ....`...
	defb 000h,000h,000h,000h,000h,000h,000h,0c0h	; 8970  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8978  ........
	defb 04fh,06fh,06fh,06fh,06fh,0efh,0e7h,0f7h	; 8980  Ooooo...
	defb 09fh,0cfh,0e7h,0f7h,0f3h,0fbh,0fbh,0fbh	; 8988  ........
	defb 0f8h,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh	; 8990  ........
	defb 000h,000h,080h,0beh,09fh,05fh,05fh,04fh	; 8998  .....__O
	defb 000h,000h,000h,000h,0fch,0ffh,0feh,0fdh	; 89a0  ........
	defb 000h,000h,000h,000h,000h,080h,041h,0e7h	; 89a8  ......A.
	defb 000h,000h,000h,007h,01ch,078h,0bch,03eh	; 89b0  .....x.>
	defb 00ch,030h,0c0h,001h,001h,003h,002h,002h	; 89b8  .0......
	defb 0feh,0feh,0feh,0ffh,0ffh,0fch,0ffh,07fh	; 89c0  ........
	defb 0ffh,0ffh,0ffh,07fh,0e7h,0dfh,03fh,0bfh	; 89c8  ......?.
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0fch,0f8h,0f0h	; 89d0  ........
	defb 0e0h,0c0h,080h,000h,000h,000h,000h,000h	; 89d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; 89e0  ........
	defb 000h,000h,000h,001h,007h,01fh,07fh,0fch	; 89e8  ........
	defb 030h,00ch,07fh,0fch,0f9h,0e3h,00fh,07ch	; 89f0  0......|
	defb 000h,000h,000h,0c0h,0f8h,08eh,03fh,07fh	; 89f8  ......?.
	defb 0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a00  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a08  ........
	defb 0feh,0fch,0fdh,0fdh,0fdh,0fdh,0fch,0feh	; 8a10  ........
	defb 0efh,0efh,0efh,0e7h,0f7h,0f7h,0f7h,0f7h	; 8a18  ........
	defb 0f9h,0fbh,0fbh,0f3h,0f6h,0f6h,0e6h,0eeh	; 8a20  ........
	defb 0bfh,02fh,06fh,077h,079h,0fdh,0fdh,0feh	; 8a28  ./owy...
	defb 09eh,0dfh,0cfh,0efh,0e7h,0f7h,0f3h,0f9h	; 8a30  ........
	defb 003h,006h,007h,087h,087h,0c7h,0c4h,0e4h	; 8a38  ........
	defb 07fh,000h,0ffh,0ffh,0ffh,0ffh,000h,000h	; 8a40  ........
	defb 07fh,07fh,000h,0ffh,0ffh,0feh,004h,008h	; 8a48  ........
	defb 0e0h,0e0h,040h,080h,000h,000h,000h,001h	; 8a50  ..@.....
	defb 000h,000h,000h,001h,007h,01fh,07fh,0feh	; 8a58  ........
	defb 007h,01fh,07fh,0fch,0f1h,0c7h,01fh,07ch	; 8a60  .......|
	defb 0f1h,0c7h,01fh,07ch,0f1h,0c7h,01fh,07fh	; 8a68  ...|....
	defb 0f1h,0c7h,01fh,07fh,0ffh,0ffh,0ffh,0ffh	; 8a70  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a88  ........
	defb 0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a98  ........
	defb 0ech,0edh,0cdh,0ddh,0dfh,0dfh,0ffh,0ffh	; 8aa0  ........
	defb 0feh,0f7h,0f7h,0e7h,0efh,0eeh,0ech,0fdh	; 8aa8  ........
	defb 0fdh,07ch,0beh,0deh,0dfh,0ffh,0efh,0efh	; 8ab0  .|......
	defb 0f2h,0f3h,0fbh,079h,07dh,03ch,09eh,0cfh	; 8ab8  ...y}<..
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ac0  ........
	defb 008h,0f0h,0e0h,0e0h,0c3h,0cfh,0bfh,0ffh	; 8ac8  ........
	defb 007h,01fh,07fh,0feh,0f8h,0f1h,0e3h,0ffh	; 8ad0  ........
	defb 0f8h,0e3h,08fh,03fh,0fch,0f1h,0e7h,0cfh	; 8ad8  ...?....
	defb 0f9h,0c3h,09fh,03fh,07fh,0ffh,0ffh,0ffh	; 8ae0  ...?....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ae8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8af0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8af8  ........

; ----------------------------------------------------------------------
; DATOS hueco: Un 0xFF que sobra del retrato y ceros. No se sube
;   0x8b00..0x8b80  (128 bytes)
DATA_8B00:
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b60  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8b70  ................

; ----------------------------------------------------------------------
; DATOS rotulo: PROJECT A en letras grandes: 6 filas de 23 casillas (184 x
;   48). 0x9951 lo sube
;   0x8b80..0x8fd0  (1104 bytes)
DATA_rotulo:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8b80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8b88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8b90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8b98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8ba0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8ba8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8be0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8be8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8bf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8c00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8c08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8c10  ........
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; 8c18  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c20  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8c28  ........
	defb 080h,080h,080h,080h,080h,080h,080h,080h	; 8c30  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8c38  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8c40  ........
	defb 000h,001h,003h,007h,007h,007h,0f7h,0fbh	; 8c48  ........
	defb 000h,0e0h,0f0h,0f8h,038h,038h,0ffh,0f7h	; 8c50  ....88..
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8c58  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8c60  ........
	defb 000h,000h,000h,000h,000h,000h,0fch,0fch	; 8c68  ........
	defb 000h,000h,000h,000h,000h,000h,070h,07eh	; 8c70  ......p~
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8c78  ........
	defb 000h,000h,000h,001h,001h,001h,0e1h,0f9h	; 8c80  ........
	defb 000h,000h,00fh,0efh,0efh,0efh,0e7h,0f7h	; 8c88  ........
	defb 000h,000h,000h,000h,000h,080h,080h,080h	; 8c90  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; 8c98  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8ca0  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8ca8  ........
	defb 000h,000h,000h,000h,000h,000h,0feh,0feh	; 8cb0  ........
	defb 000h,000h,000h,000h,000h,000h,0feh,0feh	; 8cb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8cc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8cc8  ........
	defb 007h,007h,00fh,00fh,00fh,00fh,01fh,01fh	; 8cd0  ........
	defb 0f7h,0f7h,0f7h,0f7h,0e3h,0e3h,0e3h,0e3h	; 8cd8  ........
	defb 0f8h,0f8h,0fch,0fch,0fch,0fch,0feh,0feh	; 8ce0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8ce8  ........
	defb 0ffh,07fh,07fh,03fh,03fh,000h,000h,000h	; 8cf0  ...??...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 8cf8  ........
	defb 0fdh,0feh,0ffh,0ffh,0ffh,00fh,00fh,00fh	; 8d00  ........
	defb 0e7h,007h,0c7h,0c7h,0c7h,0c7h,0c7h,0c7h	; 8d08  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,0f0h,0f0h	; 8d10  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h	; 8d18  ........
	defb 0fch,0fch,0fdh,0fdh,0fch,0fch,0fch,0fch	; 8d20  ........
	defb 0ffh,0ffh,0ffh,0ffh,03fh,03eh,046h,078h	; 8d28  ....?>Fx
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; 8d30  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 8d38  ........
	defb 0f7h,0f7h,0f0h,000h,0ffh,0ffh,0ffh,07fh	; 8d40  ........
	defb 080h,080h,000h,000h,0ffh,0ffh,0ffh,0ffh	; 8d48  ........
	defb 001h,001h,001h,001h,0f1h,0f1h,0f1h,0f1h	; 8d50  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch,0fch	; 8d58  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 8d60  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 8d68  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0ffh,0ffh	; 8d70  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 8d78  ........
	defb 000h,000h,000h,000h,000h,000h,0f8h,0f8h	; 8d80  ........
	defb 01fh,01fh,01fh,03fh,03fh,03fh,03fh,03fh	; 8d88  ...?????
	defb 0e3h,0c1h,0c1h,0c1h,0c1h,0c1h,080h,080h	; 8d90  ........
	defb 0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8d98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8da0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8da8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8db0  ........
	defb 00fh,00fh,00fh,00fh,01fh,01fh,03fh,0ffh	; 8db8  ......?.
	defb 0c7h,0c7h,0c7h,0c7h,0c7h,0c7h,087h,087h	; 8dc0  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0ffh	; 8dc8  ........
	defb 001h,001h,001h,001h,001h,001h,001h,0ffh	; 8dd0  ........
	defb 0fch,0fch,0fdh,0fdh,0fch,0fch,0fch,0fch	; 8dd8  ........
	defb 0ffh,0ffh,0ffh,0ffh,07fh,01eh,002h,000h	; 8de0  ........
	defb 000h,080h,080h,000h,001h,001h,003h,00fh	; 8de8  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0fch,0fch	; 8df0  ........
	defb 07fh,03fh,03fh,001h,001h,001h,001h,001h	; 8df8  .??.....
	defb 0ffh,0ffh,0ffh,0fch,0fch,0fch,0fch,0fch	; 8e00  ........
	defb 0f7h,0f7h,0f7h,003h,003h,001h,001h,000h	; 8e08  ........
	defb 0fch,0fch,0fch,0f8h,0f8h,0f0h,0c0h,000h	; 8e10  ........
	defb 000h,000h,000h,000h,001h,001h,003h,00fh	; 8e18  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0fch	; 8e20  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh	; 8e28  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 8e30  ........
	defb 0f8h,0fch,0fch,0feh,0feh,000h,000h,000h	; 8e38  ........
	defb 07fh,07fh,07fh,07fh,07fh,0ffh,0ffh,0ffh	; 8e40  ........
	defb 080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e48  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e50  ........
	defb 080h,080h,080h,080h,080h,0c0h,0c0h,0c0h	; 8e58  ........
	defb 07fh,07fh,07fh,03fh,03fh,01fh,01fh,000h	; 8e60  ...??...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 8e68  ........
	defb 0ffh,0ffh,0ffh,0ffh,0feh,0f8h,080h,000h	; 8e70  ........
	defb 087h,087h,007h,007h,007h,007h,007h,000h	; 8e78  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h	; 8e80  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,000h	; 8e88  ........
	defb 0fdh,0fdh,0fdh,0fch,0fch,0fch,0fch,000h	; 8e90  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,000h	; 8e98  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h	; 8ea0  ........
	defb 0fch,0f8h,0f8h,0f0h,0e0h,080h,000h,000h	; 8ea8  ........
	defb 0ffh,0ffh,0ffh,07fh,07fh,03fh,03fh,000h	; 8eb0  .....??.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 8eb8  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,000h	; 8ec0  ........
	defb 07fh,07fh,07fh,03fh,03fh,01fh,01fh,000h	; 8ec8  ...??...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h	; 8ed0  ........
	defb 0fch,0fch,0f8h,0f8h,0f0h,0c0h,000h,000h	; 8ed8  ........
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,000h	; 8ee0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8ee8  ........
	defb 000h,000h,001h,001h,001h,001h,003h,03fh	; 8ef0  .......?
	defb 0ffh,0ffh,0feh,0feh,0feh,0feh,0ffh,0ffh	; 8ef8  ........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,0e3h	; 8f00  ........
	defb 0ffh,0ffh,03fh,03fh,03fh,03fh,07fh,0ffh	; 8f08  ..????..
	defb 0c0h,0c0h,0e0h,0e0h,0e0h,0e0h,0f0h,0ffh	; 8f10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8fa0  ........
	defb 03fh,03fh,03fh,03fh,03fh,03fh,03fh,000h	; 8fa8  ???????.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 8fb0  ........
	defb 0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,0e3h,000h	; 8fb8  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 8fc0  ........
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h	; 8fc8  ........

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0x8fd0..0x9000  (48 bytes)
DATA_8FD0:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fd0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fe0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ff0  ................

; ======================================================================
; CODIGO 0x9000..0x9011  (17 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PROJECT A =====
;
; La memoria: esta pregunta y el dibujo de la portada, de 0x8400 a 0x8FFF; las variables, de 0x9011 a 0x908B; el codigo,
; hasta 0xB4D9 con textos y letras por medio; el plano de la cueva, desde 0xB4DE; las figuras, de 0xBD00 a 0xF2E7.
; Se arranca en 0x9000 y no se usa ninguna interrupcion propia: todo el ritmo sale de bucles que no hacen nada.
; En los comentarios, un turno es una vuelta del bucle de 0x9B40. Las posiciones van en medias casillas (4 pixeles) para la
; columna y en casillas (8) para la fila. Jackie esta siempre en la columna 0x12: lo que se mueve es la cueva.
; ----------------------------------------------------------------------
arranque:
	ld hl,00000h		;9000   ; Fondo y borde
	ld (0f3eah),hl		;9003   ; BAKCLR y BDRCLR: los dos en negro
	ld a,002h		;9006   ; SCREEN 2
	ld (0fcafh),a		;9008   ; SCRMOD, el modo en que cree estar la BIOS
	call 00072h		;900b   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	jp empieza		;900e

; ----------------------------------------------------------------------
; DATOS mando: 0 los cursores y el espacio, 1 la palanca
;   0x9011..0x9012  (1 bytes)
DATA_mando:
	defb 000h	; 9011

; ----------------------------------------------------------------------
; DATOS destreza: El nivel entre 3 (y 2 mas si es el jefe): cuanto mas alta,
;   mas paran y mas pegan
;   0x9012..0x9014  (2 bytes)
DATA_destreza:
	defb 000h,000h	; 9012

; ----------------------------------------------------------------------
; DATOS enemigo_columna: Tres enemigos, una palabra cada uno: la media casilla
;   de su borde izquierdo
;   0x9014..0x901a  (6 bytes)
DATA_enemigo_columna:
	defw 00000h,00000h,00000h	; 9014

; ----------------------------------------------------------------------
; DATOS enemigo_rumbo: 1 va a la derecha, 0xFF a la izquierda, 0 no hay nadie
;   0x901a..0x9020  (6 bytes)
DATA_enemigo_rumbo:
	defw 00000h,00000h,00000h	; 901a

; ----------------------------------------------------------------------
; DATOS enemigo_paso: De 0 a 3
;   0x9020..0x9026  (6 bytes)
DATA_enemigo_paso:
	defw 00000h,00000h,00000h	; 9020

; ----------------------------------------------------------------------
; DATOS enemigo_altura: Solo los murcielagos: 0, 0xF8, 0xF0... hacia arriba
;   0x9026..0x902c  (6 bytes)
DATA_enemigo_altura:
	defw 00000h,00000h,00000h	; 9026

; ----------------------------------------------------------------------
; DATOS enemigo_figura: El numero de su figura en 0xBD00
;   0x902c..0x9032  (6 bytes)
DATA_enemigo_figura:
	defw 00000h,00000h,00000h	; 902c

; ----------------------------------------------------------------------
; DATOS enemigo_energia: De 0xE6 para arriba cuenta como negativa: cae
;   0x9032..0x9038  (6 bytes)
DATA_enemigo_energia:
	defw 00000h,00000h,00000h	; 9032

; ----------------------------------------------------------------------
; DATOS enemigo_energia_maxima
;   0x9038..0x903e  (6 bytes)
DATA_enemigo_energia_maxima:
	defw 00000h,00000h,00000h	; 9038

; ----------------------------------------------------------------------
; DATOS enemigo_accion: 0 anda o se levanta; 1 y 2, prepara un golpe alto o
;   bajo; 0x0A y 0x0B, prepara una patada alta o baja
;   0x903e..0x9044  (6 bytes)
DATA_enemigo_accion:
	defw 00000h,00000h,00000h	; 903e

; ----------------------------------------------------------------------
; DATOS record: 1000, que en pantalla son 10000 puntos
;   0x9044..0x9046  (2 bytes)
DATA_record:
	defw 003e8h	; 9044

; ----------------------------------------------------------------------
; DATOS cuentas: 0x9046 y 0x9048, que enemigo toca y su doble; 0x904A su
;   columna; 0x9050 y 0x9052, varios. 0x904C, 0x904E, 0x9054 y 0x9056 no se
;   usan
;   0x9046..0x9058  (18 bytes)
DATA_cuentas:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 9046

; ----------------------------------------------------------------------
; DATOS partida: Puntos, vidas, fase, nivel, vida extra, umbral de 80,
;   murcielagos, por donde va y piratas que quedan
;   0x9058..0x906a  (18 bytes)
DATA_partida:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 9058

; ----------------------------------------------------------------------
; DATOS jackie: Energia, paso, salto, figura, golpes, si esta en el suelo, y
;   lo que comparten Jackie y los enemigos
;   0x906a..0x908c  (34 bytes)
DATA_jackie:
	defw 00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h,00000h	; 906a

; ----------------------------------------------------------------------
; DATOS raya_de_arriba: Fila 1: 32 rayas (el caracter 0x5E)
;   0x908c..0x90af  (35 bytes)
DATA_raya_de_arriba:
	defb 000h,001h	; 908c
	defb 05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh,05eh	; 908e  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
	defb 0fdh	; 90ae

; ----------------------------------------------------------------------
; DATOS raya_de_abajo: Fila 19: 32 rayas (el caracter 0x5D)
;   0x90af..0x90d2  (35 bytes)
DATA_raya_de_abajo:
	defb 000h,013h	; 90af
	defb 05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh,05dh	; 90b1  ]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]]
	defb 0fdh	; 90d1

; ----------------------------------------------------------------------
; DATOS letreros_del_marcador: ENERGY, SCORE, HI-SCORE, KAIZOKU (piratas),
;   STAGE, JACKIE CHAN y PONYCA. Columna, fila, texto y 0xFD
;   0x90d2..0x9117  (69 bytes)
DATA_letreros_del_marcador:
	defb 002h,000h,045h,04eh,045h,052h,047h,059h,0fdh	; 90d2  ..ENERGY.
	defb 004h,014h,053h,043h,04fh,052h,045h,0fdh	; 90db  ..SCORE.
	defb 020h,014h,048h,049h,02dh,053h,043h,04fh,052h,045h,0fdh	; 90e3   .HI-SCORE.
	defb 005h,016h,04bh,041h,049h,05ah,04fh,04bh,055h,0fdh	; 90ee  ..KAIZOKU.
	defb 024h,016h,053h,054h,041h,047h,045h,0fdh	; 90f8  $.STAGE.
	defb 005h,017h,04ah,041h,043h,04bh,049h,045h,020h,043h,048h,041h,04eh,0fdh	; 9100  ..JACKIE CHAN.
	defb 02ah,017h,050h,04fh,04eh,059h,043h,041h,0fdh	; 910e  *.PONYCA.

; ----------------------------------------------------------------------
; DATOS letreros_de_fin: GAME OVER, CONGRATULATION! y BONUS
;   0x9117..0x913d  (38 bytes)
DATA_letreros_de_fin:
	defb 017h,00ah,047h,041h,04dh,045h,020h,04fh,056h,045h,052h,0fdh	; 9117  ..GAME OVER.
	defb 011h,00ah,043h,04fh,04eh,047h,052h,041h,054h,055h,04ch,041h,054h,049h,04fh,04eh,021h,0fdh	; 9123  ..CONGRATULATION!.
	defb 014h,00ch,042h,04fh,04eh,055h,053h,0fdh	; 9135  ..BONUS.

; ======================================================================
; CODIGO 0x913d..0x94ce  (913 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DE LA PORTADA A LA FASE =====
; ----------------------------------------------------------------------
empieza:		; Desde el arranque, y cuando nadie contesta al GAME OVER
	call portada		;913d
partida_nueva:		; Tambien desde el GAME OVER, si se pulsa el disparo
	ld hl,00000h		;9140   ; Cero puntos
	ld (09058h),hl		;9143   ; Los puntos, entre 10
	ld a,003h		;9146   ; Tres vidas
	ld (0905ah),a		;9148   ; Las vidas
	ld hl,00000h		;914b   ; La fase y el nivel empiezan en 0 y se suman al entrar
	ld (0905ch),hl		;914e   ; La fase
	ld (0905eh),hl		;9151   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld (09060h),hl		;9154   ; Aun no hay vida extra
	ld hl,00050h		;9157   ; 80
	ld (09062h),hl		;915a   ; 80, la energia por debajo de la cual un golpe tumba
fase_nueva:		; Tambien al acabar cada fase
	ld hl,(0905ch)		;915d   ; La fase
	inc hl			;9160   ; Fase siguiente
	ld (0905ch),hl		;9161   ; La fase
	ld hl,(0905eh)		;9164   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	inc hl			;9167
	ld (0905eh),hl		;9168   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld hl,00001h		;916b   ; Primero, los murcielagos
	ld (09064h),hl		;916e   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	ld hl,0ffd6h		;9171   ; -42: Jackie viene en la barca, 42 pasos antes del suelo
	ld (09066h),hl		;9174   ; Por donde va Jackie en la cueva, en pasos
	ld hl,(0905eh)		;9177   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld a,l			;917a
	cp 00bh		;917b   ; Del nivel 10 no se pasa
	jr c,L_9185		;917d
	ld hl,00007h		;917f   ; y se vuelve al 7: 7, 8, 9, 10, 7...
	ld (0905eh),hl		;9182   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
L_9185:
	ld hl,(0905ch)		;9185   ; La fase
	add hl,hl			;9188   ; Dos por la fase
	inc hl			;9189   ; y tres mas: 5 piratas en la fase 1, 7 en la 2...
	inc hl			;918a
	inc hl			;918b
	ld (09068h),hl		;918c   ; Los piratas que quedan (KAIZOKU)
	call pantalla_de_partida		;918f   ; Pantalla, letreros y energia entera
	ld hl,00000h		;9192   ; No queda nadie de la fase anterior
	ld (0901ah),hl		;9195   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	ld (0901ch),hl		;9198   ; El rumbo del segundo enemigo
	ld (0901eh),hl		;919b   ; El rumbo del tercero
rema:		; La entrada en barca, un paso por vuelta
	ld bc,0020eh		;919e   ; Columna 2, fila 14
	ld hl,00042h		;91a1   ; La popa de la barca
	ld a,0f0h		;91a4   ; En blanco
	call pinta_figura		;91a6
	ld de,(09066h)		;91a9   ; Lo que falta para llegar al suelo
	ld hl,00000h		;91ad   ; cambiado de signo, positivo
	or a			;91b0
	sbc hl,de		;91b1
	ld de,00003h		;91b3   ; Cada tres pasos
	call divide		;91b6
	push hl			;91b9
	ld de,00002h		;91ba
	call divide		;91bd   ; y par o impar (HL se queda con el resto)
	ld bc,00043h		;91c0   ; las dos figuras de Jackie remando, 0x43 y 0x44
	add hl,bc			;91c3
	ld bc,00c0eh		;91c4   ; Columna 12: el resto de la barca
	ld a,0f0h		;91c7
	call pinta_figura		;91c9
	pop hl			;91cc   ; El resto de dividir entre tres
	ld a,l			;91cd
	cp 000h		;91ce
	jr nz,L_91D7		;91d0   ; Dos de cada tres pasos solo esperan
	call suena_remo		;91d2   ; y uno suena el remo, que tarda lo mismo
	jr L_91DA		;91d5
L_91D7:
	call espera_media		;91d7
L_91DA:
	call cueva_a_la_izquierda		;91da   ; La cueva se mueve un paso
	ld hl,(09066h)		;91dd   ; Por donde va Jackie en la cueva, en pasos
	ld a,h			;91e0   ; Hasta que llega al 0
	or l			;91e1
	jr nz,rema		;91e2
	ld bc,0020eh		;91e4   ; Borra la barca con la figura vacia
	ld a,000h		;91e7   ; Transparente
	ld hl,00000h		;91e9
	call pinta_figura		;91ec
	ld bc,00c0eh		;91ef
	ld a,000h		;91f2
	ld hl,00000h		;91f4
	call pinta_figura		;91f7
	nop			;91fa   ; Once nop donde hubo codigo
	nop			;91fb
	nop			;91fc
	nop			;91fd
	nop			;91fe
	nop			;91ff
	nop			;9200
	nop			;9201
	nop			;9202
	nop			;9203
	nop			;9204

; ----------------------------------------------------------------------
; ===== UNA VIDA NUEVA =====
; ----------------------------------------------------------------------
vida_nueva:
	ld a,001h		;9205   ; Primer paso, y de pie
	ld (09072h),a		;9207   ; El paso de Jackie, 1 a 4
	ld (0907ah),a		;920a   ; La figura de Jackie
	ld hl,00000h		;920d   ; Todo lo demas a 0: salto, patadas, serie de golpes y caida
	ld (09074h),hl		;9210   ; La velocidad del salto
	ld (09076h),hl		;9213   ; La altura del salto, en negativo
	ld (09078h),hl		;9216   ; 1 o 2, hay una patada a medias
	ld (0907ch),hl		;9219   ; Que punetazo de la serie toca, 1 a 4
	ld (09070h),hl		;921c   ; Se pone a 0 y nadie la lee
	ld (0907eh),hl		;921f   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	ld (09084h),hl		;9222   ; 1 si el enemigo que toca es el jefe
	ld bc,0120dh		;9225   ; Columna 0x12, fila 13
	ld a,0f0h		;9228   ; Mientras suena la melodia Jackie va de fondo, no de sprites; 0x9B0D lo borra
	ld hl,(0907ah)		;922a   ; La figura de Jackie
	call pinta_figura		;922d
	ld hl,0001eh		;9230   ; 30 turnos antes del primer enemigo
	ld (09080h),hl		;9233   ; Turnos que faltan para el proximo enemigo
	ld hl,0ffffh		;9236   ; Todavia no hay jefe
	ld (09082h),hl		;9239   ; Cual de los tres es el jefe; 0xFFFF, ninguno todavia
	call color_del_suelo		;923c   ; El suelo, otra vez en su color
	ld hl,00000h		;923f   ; Las seis palabras de columnas y rumbos a 0: no hay enemigos
	ld (09014h),hl		;9242   ; La tabla de columnas de los tres enemigos
	ld (09016h),hl		;9245   ; La columna del segundo enemigo
	ld (09018h),hl		;9248   ; La columna del tercero
	ld (0901ah),hl		;924b   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	ld (0901ch),hl		;924e   ; El rumbo del segundo enemigo
	ld (0901eh),hl		;9251   ; El rumbo del tercero
	call melodia_de_empezar		;9254   ; La melodia de empezar
	call 00069h		;9257   ; BIOS CLRSPR - Initialises all sprites
	nop			;925a
	jp al_turno		;925b
color_del_suelo:
	ld hl,03200h		;925e   ; Los colores de la fila 18
	ld bc,00100h		;9261
	ld a,070h		;9264   ; Azul claro
	call 00056h		;9266   ; BIOS FILVRM - Fills VRAM with value
	ret			;9269

; ----------------------------------------------------------------------
; ===== LA PANTALLA DE LA PARTIDA Y EL MARCADOR =====
; ----------------------------------------------------------------------
pantalla_de_partida:
	call 00072h		;926a   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld hl,02200h		;926d   ; Colores de las filas 2 a 8
	ld bc,00700h		;9270
	ld a,0c0h		;9273   ; Verde: las rayas de la cueva
	call 00056h		;9275   ; BIOS FILVRM - Fills VRAM with value
	call color_del_suelo		;9278
	ld hl,08300h		;927b   ; El dibujo del suelo que va corriendo
	ld b,000h		;927e   ; 256 bytes: una fila
L_9280:
	ld (hl),000h		;9280   ; Vacio: es agua hasta que llegue la orilla
	inc hl			;9282   ; Byte a byte
	djnz L_9280		;9283   ; 256 veces
	ld a,0a0h		;9285   ; Amarillo
	ld de,0908ch		;9287
	call escribe_letrero		;928a
	ld a,0a0h		;928d
	ld de,090afh		;928f   ; Y la de abajo
	call escribe_letrero		;9292
	ld hl,00000h		;9295   ; La energia sube de 0
	ld (0906ah),hl		;9298   ; La energia de Jackie, de 0 a 400
	ld hl,00190h		;929b   ; a 400, pintando la barra
	call cambia_energia		;929e
	call pinta_letreros		;92a1   ; Los letreros
	call pinta_puntos		;92a4   ; y las cifras
	ret			;92a7
pinta_letreros:
	ld a,050h		;92a8   ; ENERGY, en azul
	ld de,090d2h		;92aa
	call escribe_letrero		;92ad
	ld a,080h		;92b0   ; SCORE, en rojo
	ld de,090dbh		;92b2
	call escribe_letrero		;92b5
	ld a,0d0h		;92b8   ; HI-SCORE, en magenta
	ld de,090e3h		;92ba
	call escribe_letrero		;92bd
	ld a,040h		;92c0   ; KAIZOKU, en azul oscuro
	ld de,090eeh		;92c2
	call escribe_letrero		;92c5
	ld a,070h		;92c8   ; STAGE, en azul claro
	ld de,090f8h		;92ca
	call escribe_letrero		;92cd
	ld a,0c0h		;92d0   ; JACKIE CHAN, en verde
	ld de,09100h		;92d2
	call escribe_letrero		;92d5
	ld a,060h		;92d8   ; PONYCA, en rojo oscuro
	ld de,0910eh		;92da
	call escribe_letrero		;92dd
pinta_piratas_fase_vidas:		; Las tres cifras de abajo
	ld hl,(09068h)		;92e0   ; Los piratas que quedan (KAIZOKU)
	ld bc,01516h		;92e3   ; Columna 0x15, fila 22
	ld a,040h		;92e6   ; Azul oscuro
	call pinta_dos_cifras		;92e8   ; Dos cifras
	ld hl,(0905ch)		;92eb   ; La fase
	ld bc,03016h		;92ee   ; Columna 0x30, fila 22
	ld a,070h		;92f1
	call pinta_dos_cifras		;92f3
	ld hl,(0905ah)		;92f6   ; Las vidas
	ld bc,01d17h		;92f9   ; Columna 0x1D, fila 23, junto a JACKIE CHAN
	ld a,020h		;92fc
	call pinta_una_cifra		;92fe   ; Una cifra
	ret			;9301

; ----------------------------------------------------------------------
; ===== LA ENERGIA DE JACKIE =====
; ----------------------------------------------------------------------
cambia_energia:		; Suma HL (con signo) a la energia, la deja entre 0 y 400 y pinta la barra
	ld (0906ch),hl		;9302   ; La figura del enemigo antes de este turno
	ld bc,(0906ch)		;9305   ; La figura del enemigo antes de este turno
	ld hl,(0906ah)		;9309   ; La energia de Jackie, de 0 a 400
	ld (0906eh),hl		;930c   ; La energia de antes. Nadie la lee
	add hl,bc			;930f
	ld (0906ah),hl		;9310   ; La energia de Jackie, de 0 a 400
	ld bc,00190h		;9313   ; El tope
	or a			;9316
	sbc hl,bc		;9317
	jr c,L_9330		;9319   ; Entre 0 y 399 vale
	ld bc,003e8h		;931b   ; Si no, se quitan otros 1000 para saber por donde se salio
	sbc hl,bc		;931e
	jr nc,L_932A		;9320   ; Un numero negativo es enorme sin signo: energia 0
	ld hl,00190h		;9322   ; Se paso de 400
	ld (0906ah),hl		;9325   ; La energia de Jackie, de 0 a 400
	jr L_9330		;9328
L_932A:
	ld hl,00000h		;932a
	ld (0906ah),hl		;932d   ; La energia de Jackie, de 0 a 400
L_9330:
	ld hl,(0906ah)		;9330   ; La barra: un pixel por cada 2 de energia
	ld de,00002h		;9333
	call divide		;9336
	ld h,b			;9339   ; El cociente a HL
	ld l,c			;933a
	ld de,00008h		;933b   ; En casillas enteras de 8 pixeles
	call divide		;933e
	ld a,c			;9341   ; Cuantas llenas
	ld bc,00e00h		;9342   ; Desde la columna 0x0E, fila 0
	cp 000h		;9345   ; Ninguna
	jr z,L_9363		;9347
	push hl			;9349   ; El resto: los pixeles sueltos
L_934A:
	push af			;934a
	ld a,b			;934b
	cp 018h		;934c   ; Las cinco primeras casillas, de 80 de energia, van en rojo oscuro
	jr nc,L_9354		;934e
	ld a,060h		;9350   ; Rojo oscuro
	jr L_9356		;9352
L_9354:
	ld a,020h		;9354   ; Verde
L_9356:
	ld hl,00067h		;9356   ; Caracter 0x67: la casilla llena
	call escribe_letra		;9359   ; Letra L de color A en B, C; B avanza 2
	pop af			;935c   ; Una menos
	dec a			;935d   ; Una casilla llena menos
	cp 000h		;935e
	jr nz,L_934A		;9360   ; Hasta pintarlas todas
	pop hl			;9362
L_9363:
	ld de,0005fh		;9363   ; Caracteres 0x5F a 0x66: de 0 a 7 pixeles
	add hl,de			;9366
	ld a,b			;9367   ; El mismo corte de color
	cp 018h		;9368
	jr nc,L_9370		;936a
	ld a,060h		;936c
	jr L_9372		;936e
L_9370:
	ld a,020h		;9370
L_9372:
	call escribe_letra		;9372
L_9375:
	ld a,b			;9375   ; El resto de la barra
	cp 040h		;9376   ; hasta el borde derecho
	ret nc			;9378
	ld a,010h		;9379   ; Negro
	ld hl,00020h		;937b   ; se borra con espacios
	call escribe_letra		;937e
	jr L_9375		;9381   ; Otra casilla en blanco

; ----------------------------------------------------------------------
; ===== ESPERAS =====
; ----------------------------------------------------------------------
espera_larga:		; 30000 vueltas
	ld hl,07530h		;9383   ; 30000
	jr espera_hl		;9386   ; El mismo bucle
espera_media:		; 10000 vueltas
	ld hl,02710h		;9388   ; 10000
	jr espera_hl		;938b   ; El mismo bucle
espera_corta:		; 1000 vueltas
	ld hl,003e8h		;938d   ; 1000
	jr espera_hl		;9390   ; El mismo bucle
espera_minima:		; 100 vueltas
	ld hl,00064h		;9392   ; 100
espera_hl:		; Da HL vueltas sin hacer nada: unos 26 ciclos cada una
	dec hl			;9395
	ld a,h			;9396   ; Hasta que HL llegue a 0
	or l			;9397
	ret z			;9398
	jr espera_hl		;9399

; ----------------------------------------------------------------------
; ===== LOS PUNTOS Y LAS CIFRAS =====
; ----------------------------------------------------------------------
pinta_puntos:		; Y da la vida extra la primera vez que se llega a 10000
	ld a,(09060h)		;939b   ; 1 si ya se dio la vida extra
	cp 000h		;939e   ; Solo hay una
	jr nz,L_93B8		;93a0   ; Ya se dio
	ld hl,(09058h)		;93a2   ; Los puntos, entre 10
	ld de,003e8h		;93a5   ; 1000, que se lee como 10000
	sbc hl,de		;93a8
	jr c,L_93B8		;93aa   ; Aun no llega
	ld a,001h		;93ac
	ld (09060h),a		;93ae   ; 1 si ya se dio la vida extra
	ld a,(0905ah)		;93b1   ; Las vidas
	inc a			;93b4   ; Una vida mas
	jp vida_extra		;93b5   ; Un salto puesto encima del ld que guardaba las vidas: 0x9B18 lo hace y ademas repinta la cifra
L_93B8:
	ld hl,(09044h)		;93b8   ; El record
	ld bc,03214h		;93bb   ; Columna 0x32, fila 20
	ld a,0a0h		;93be   ; Amarillo
	call pinta_cinco_cifras		;93c0   ; Con su cero
	ld hl,(09058h)		;93c3   ; Los puntos, entre 10
	ld bc,01014h		;93c6   ; Columna 0x10, fila 20
	ld a,0a0h		;93c9
	call pinta_cinco_cifras		;93cb
	ret			;93ce
pinta_cinco_cifras:		; HL en decimal en B, C con el color A, y un 0 fijo detras: lo que se ve son decenas
	push hl			;93cf
	push bc			;93d0
	push af			;93d1
	ld a,00ah		;93d2   ; Cinco cifras mas alla, el 0
	add a,b			;93d4
	ld b,a			;93d5
	pop af			;93d6
	ld hl,00030h		;93d7   ; El caracter 0
	call escribe_letra		;93da
	pop bc			;93dd
	pop hl			;93de
	ld de,02710h		;93df   ; Las decenas de millar
	call pinta_cifra		;93e2
	ld de,003e8h		;93e5   ; Los millares
	call pinta_cifra		;93e8
pinta_tres_cifras:
	ld de,00064h		;93eb   ; Las centenas
	call pinta_cifra		;93ee
pinta_dos_cifras:
	ld de,0000ah		;93f1   ; Las decenas
	call pinta_cifra		;93f4
pinta_una_cifra:
	ld de,00001h		;93f7   ; Las unidades
	call pinta_cifra		;93fa
	ret			;93fd
pinta_cifra:		; La cifra de HL que toca segun DE (1, 10, 100...)
	push hl			;93fe
	push bc			;93ff
	call divide		;9400   ; HL entre DE
	ld h,b			;9403   ; el cociente
	ld l,c			;9404
	ld de,0000ah		;9405   ; y de el, el resto de dividir entre 10
	call divide		;9408
	ld bc,00030h		;940b   ; Mas el caracter 0
	add hl,bc			;940e
	pop bc			;940f   ; La posicion
	call escribe_letra		;9410   ; que ya vuelve con la columna siguiente
	pop hl			;9413
	ret			;9414

; ----------------------------------------------------------------------
; ===== MOVER LA CUEVA =====
; ----------------------------------------------------------------------
cueva_a_la_derecha:		; Jackie anda a la izquierda: todo se corre 4 pixeles a la derecha
	ld hl,083f7h		;9415   ; El ultimo byte del dibujo del suelo
L_9418:
	ld a,(hl)			;9418   ; El byte de la casilla
	ld de,00008h		;9419
	add hl,de			;941c   ; y el de la casilla de su derecha
	rrd		;941d   ; RRD: pasa media casilla de una a otra
	ld de,00009h		;941f   ; Vuelve una fila atras: 8 y 1 mas
	or a			;9422
	sbc hl,de		;9423
	ld a,l			;9425   ; Hasta dar la vuelta
	cp 0f8h		;9426   ; Por debajo de 0x8300
	jr nz,L_9418		;9428   ; Hasta la primera casilla
	ld hl,(09066h)		;942a   ; Entra media casilla por la izquierda
	ld de,00014h		;942d   ; Jackie esta 20 medias casillas mas alla del borde
	or a			;9430
	sbc hl,de		;9431
	ld de,08000h		;9433   ; Se mira el signo
	sbc hl,de		;9436
	jr c,entra_suelo_izquierda		;9438   ; Si el borde esta en tierra, sale suelo
	ld hl,08300h		;943a   ; Si no, agua
	ld b,008h		;943d   ; Las 8 filas de la casilla
L_943F:
	ld (hl),000h		;943f
	inc hl			;9441
	djnz L_943F		;9442
	jr L_945E		;9444
entra_suelo_izquierda:
	ld hl,00002h		;9446   ; 0 o 1 al azar
	call azar		;9449
	ld a,l			;944c
	ld c,00fh		;944d   ; La media casilla, llena
	cp 000h		;944f
	jr z,L_9455		;9451
	ld c,00eh		;9453   ; o sin el pixel de la derecha: la junta de las piedras
L_9455:
	ld hl,08300h		;9455   ; La casilla de la izquierda
	ld b,008h		;9458
L_945A:
	ld (hl),c			;945a
	inc hl			;945b
	djnz L_945A		;945c
L_945E:
	ld de,0ffffh		;945e   ; Un paso menos
	jr mueve_y_pinta		;9461
cueva_a_la_izquierda:		; Jackie anda a la derecha: todo se corre 4 pixeles a la izquierda
	ld hl,08300h		;9463   ; El primer byte
L_9466:
	ld a,(hl)			;9466   ; El byte de la casilla
	ld de,00008h		;9467   ; y el de la casilla de su derecha
	add hl,de			;946a
	rld		;946b   ; RLD: pasa media casilla de la derecha a la izquierda
	ld de,00008h		;946d
	or a			;9470   ; Y vuelve
	sbc hl,de		;9471
	ld (hl),a			;9473   ; y se guarda en la derecha
	inc hl			;9474
	ld a,l			;9475   ; Hasta la ultima casilla
	cp 0f8h		;9476   ; 0x83F8 es la ultima
	jr nz,L_9466		;9478   ; Aun no
	ld hl,00002h		;947a   ; 0 o 1 al azar
	call azar		;947d
	ld a,l			;9480
	ld c,0f0h		;9481   ; Llena
	cp 000h		;9483
	jr z,L_9489		;9485
	ld c,0e0h		;9487   ; o con la junta
L_9489:
	ld hl,083f8h		;9489   ; Entra por la derecha
	ld b,008h		;948c
L_948E:
	ld (hl),c			;948e   ; La media casilla que entra
	inc hl			;948f
	djnz L_948E		;9490   ; Las 8 filas
	ld de,00001h		;9492   ; Un paso mas
mueve_y_pinta:		; DE: 1 o -1
	ld a,e			;9495
	ld (09086h),a		;9496   ; Para que los enemigos se corran lo mismo
	ld hl,(09066h)		;9499   ; Por donde va Jackie en la cueva, en pasos
	add hl,de			;949c   ; Por donde va
	ld (09066h),hl		;949d   ; Por donde va Jackie en la cueva, en pasos
	ld de,00064h		;94a0   ; -100 a 209
	add hl,de			;94a3
	ld de,00136h		;94a4
	or a			;94a7   ; Pasados los 210 pasos ya no hay mas plano: la cueva se queda quieta
	sbc hl,de		;94a8
	jr nc,sin_plano		;94aa
	ld de,(09066h)		;94ac   ; El paso
	call pinta_cueva		;94b0   ; Pinta las rayas de la cueva
	jr L_94BE		;94b3
sin_plano:		; Tarda mas o menos lo mismo sin pintar
	call espera_corta		;94b5
	call espera_corta		;94b8
	call espera_corta		;94bb
L_94BE:
	ld hl,08300h		;94be   ; El dibujo del suelo
	ld de,01200h		;94c1   ; a la fila 18
	ld bc,00100h		;94c4
	call 0005ch		;94c7   ; BIOS LDIRVM - Block transfers to VRAM from memory | Arriba y abajo se ve moverse porque son 256 bytes de golpe
	ret			;94ca
al_turno:
	jp turno		;94cb

; ----------------------------------------------------------------------
; DATOS melodia_empezar: Parejas de nota y duracion, en letras; 0xFD acaba
;   0x94ce..0x94e9  (27 bytes)

; ----------------------------------------------------------------------
; ===== LAS TRES MELODIAS =====
; ----------------------------------------------------------------------
DATA_melodia_empezar:
	defb 048h,031h,049h,031h,04ah,031h,040h,031h,04ch,031h,04dh,031h,04ch,031h,04ch,031h,04dh,031h,04dh,031h,04eh,031h,04eh,031h,04fh,033h	; 94ce  H1I1J1@1L1M1L1L1M1M1N1N1O3
	defb 0fdh	; 94e8

; ----------------------------------------------------------------------
; DATOS melodia_fase_acabada
;   0x94e9..0x9522  (57 bytes)
DATA_melodia_fase_acabada:
	defb 048h,032h,049h,032h,048h,032h,04ah,032h,04bh,032h,04ch,032h,048h,034h,04dh,032h,04fh,032h,04eh,032h,04fh,032h,04ch,032h	; 94e9  H2I2H2J2K2L2H4M2O2N2O2L2
	defb 04bh,032h,04ah,034h,048h,032h,049h,032h,048h,032h,04ah,032h,04bh,032h,04ch,032h,048h,034h,04dh,032h,04fh,032h,04eh,032h	; 9501  K2J4H2I2H2J2K2L2H4M2O2N2
	defb 04fh,032h,04ch,032h,04bh,032h,048h,034h	; 9519  O2L2K2H4
	defb 0fdh	; 9521

; ----------------------------------------------------------------------
; DATOS melodia_vida_perdida
;   0x9522..0x9535  (19 bytes)
DATA_melodia_vida_perdida:
	defb 04fh,031h,04eh,033h,04dh,033h,04ch,033h,040h,031h,04bh,031h,04ah,033h,049h,033h,048h,033h	; 9522  O1N3M3L3@1K1J3I3H3
	defb 0fdh	; 9534

; ======================================================================
; CODIGO 0x9535..0x974b  (534 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS EFECTOS DE SONIDO =====
; ----------------------------------------------------------------------
suena_murcielago:		; Al pegarle a un murcielago: tres barridos cortos y agudos
	call 00090h		;9535   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;9538   ; Registro 7
	ld e,0beh		;953a   ; Solo el tono del canal A
	call 00093h		;953c   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;953f   ; Registro 8
	ld e,00fh		;9541   ; Volumen al maximo
	call 00093h		;9543   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,003h		;9546   ; Tres veces
L_9548:
	push af			;9548
	ld a,001h		;9549   ; De 0x29 a 0x8B
L_954B:
	push af			;954b
	add a,028h		;954c   ; El periodo del tono, cada vez mas largo: baja
	ld e,a			;954e
	ld a,000h		;954f   ; Registro 0: el tono fino. El 1 se queda a 0
	call 00093h		;9551   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_minima		;9554   ; Dos esperas de 100 vueltas
	call espera_minima		;9557
	pop af			;955a
	inc a			;955b   ; Una nota mas grave
	cp 064h		;955c   ; Hasta 100
	jr nz,L_954B		;955e
	pop af			;9560
	dec a			;9561   ; Otro barrido
	cp 000h		;9562
	jr nz,L_9548		;9564
	jp 00090h		;9566   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla
suena_golpe_al_aire:		; Cada punetazo, patada o salto con patada
	call 00090h		;9569   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;956c   ; Registro 7
	ld e,0beh		;956e   ; Solo el tono del canal A
	call 00093h		;9570   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;9573   ; Registro 8
	ld e,00fh		;9575   ; Volumen al maximo
	call 00093h		;9577   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,005h		;957a   ; De 5 a 19
L_957C:
	push af			;957c
	push af			;957d
	ld h,000h		;957e   ; Su cuadrado
	ld l,a			;9580
	ld b,000h		;9581
	ld c,a			;9583
	call multiplica		;9584   ; HL por BC
	ld a,001h		;9587   ; Registro 1: el tono, parte alta
	ld e,h			;9589
	call 00093h		;958a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;958d   ; Registro 0: la parte baja
	ld e,l			;958f
	call 00093h		;9590   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_minima		;9593   ; 200 vueltas
	call espera_minima		;9596
	pop af			;9599   ; Y entre medias
	add a,064h		;959a   ; otro tono, 100 mas ese numero
	ld e,a			;959c
	ld a,000h		;959d
	call 00093h		;959f   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;95a2   ; con la parte alta a 0
	ld e,000h		;95a4
	call 00093h		;95a6   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_minima		;95a9   ; 200 vueltas mas
	call espera_minima		;95ac
	pop af			;95af
	inc a			;95b0   ; El siguiente
	cp 014h		;95b1   ; Hasta 20
	jr nz,L_957C		;95b3
	jp 00090h		;95b5   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla
suena_golpe_dado:		; Un golpe que llega, dado o recibido
	call 00090h		;95b8   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;95bb   ; Registro 7
	ld e,0beh		;95bd   ; Solo el tono del canal A
	call 00093h		;95bf   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;95c2   ; Registro 8
	ld e,00fh		;95c4   ; Volumen al maximo
	call 00093h		;95c6   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;95c9   ; De 1 a 29
L_95CB:
	push af			;95cb
	push af			;95cc
	ld h,000h		;95cd   ; Su cuadrado
	ld l,a			;95cf
	ld b,000h		;95d0
	ld c,a			;95d2
	call multiplica		;95d3   ; HL por BC
	ld a,001h		;95d6   ; Registro 1
	ld e,h			;95d8
	call 00093h		;95d9   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;95dc   ; Registro 0
	ld e,l			;95de
	call 00093h		;95df   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_minima		;95e2   ; 200 vueltas
	call espera_minima		;95e5
	pop af			;95e8   ; Y entre medias
	ld h,000h		;95e9
	ld l,a			;95eb
	ld bc,0012ch		;95ec   ; otro tono, 300 mas ese numero
	add hl,bc			;95ef
	ld a,001h		;95f0   ; Registro 1
	ld e,h			;95f2
	call 00093h		;95f3   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;95f6   ; Registro 0
	ld e,l			;95f8
	call 00093h		;95f9   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_minima		;95fc   ; 200 vueltas mas
	call espera_minima		;95ff
	pop af			;9602
	inc a			;9603   ; El siguiente
	cp 01eh		;9604   ; Hasta 30
	jr nz,L_95CB		;9606
	jp 00090h		;9608   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla
suena_pirata_vencido:
	call 00090h		;960b   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;960e   ; Registro 7
	ld e,0beh		;9610   ; Solo el tono del canal A
	call 00093h		;9612   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;9615   ; Registro 8
	ld e,00fh		;9617   ; Volumen al maximo
	call 00093h		;9619   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,003h		;961c   ; Tres veces
L_961E:
	push af			;961e
	ld a,001h		;961f   ; De 1 a 29
L_9621:
	push af			;9621
	push af			;9622
	ld a,000h		;9623   ; Un tono fijo, 0x1C8
	ld e,0c8h		;9625
	call 00093h		;9627   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;962a   ; Registro 1
	ld e,001h		;962c
	call 00093h		;962e   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;9631   ; 1000 vueltas
	pop af			;9634   ; Y despues se pretende
	ld b,a			;9635   ; otro: 100 menos el triple del numero, cada vez mas agudo
	add a,a			;9636
	add a,b			;9637
	ld b,a			;9638
	ld a,064h		;9639
	sub b			;963b
	ld e,a			;963c
	ld a,000h		;963d   ; Solo la parte baja: la alta sigue en 1
	call 00093h		;963f   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;9642   ; 1000 vueltas
	pop af			;9645
	inc a			;9646   ; El siguiente
	cp 01eh		;9647   ; Hasta 30
	jr nz,L_9621		;9649
	pop af			;964b
	dec a			;964c   ; Otra vez
	or a			;964d
	jr nz,L_961E		;964e
	jp 00090h		;9650   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla
suena_vida_perdida:
	call 00090h		;9653   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;9656   ; Registro 7
	ld e,0beh		;9658   ; Solo el tono del canal A
	call 00093h		;965a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;965d   ; Registro 8
	ld e,00fh		;965f   ; Volumen al maximo
	call 00093h		;9661   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;9664   ; De 1 a 3
L_9666:
	push af			;9666
	ld h,000h		;9667
	ld l,a			;9669
	add hl,hl			;966a   ; Por 64
	add hl,hl			;966b
	add hl,hl			;966c
	add hl,hl			;966d
	add hl,hl			;966e
	add hl,hl			;966f
	ld bc,003e8h		;9670   ; y 1000 mas: cada ronda, mas grave
	add hl,bc			;9673
	ld a,001h		;9674   ; De 1 a 19
L_9676:
	push hl			;9676
	push af			;9677
	ld b,000h		;9678
	ld c,a			;967a
	add hl,bc			;967b   ; Un poco mas grave cada vez
	ld a,001h		;967c   ; Registro 1
	ld e,h			;967e
	call 00093h		;967f   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;9682   ; Registro 0
	ld e,l			;9684
	call 00093h		;9685   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;9688   ; 2000 vueltas
	call espera_corta		;968b
	ld a,001h		;968e   ; Registro 1 a 0
	ld e,000h		;9690
	call 00093h		;9692   ; BIOS WRTPSG - Writes data to PSG-register
	pop af			;9695
	push af			;9696
	ld b,a			;9697   ; y un tono agudo entre medias
	add a,a			;9698   ; 200 menos el triple del numero
	add a,b			;9699
	ld b,a			;969a
	ld a,0c8h		;969b
	sub b			;969d
	ld e,a			;969e
	ld a,000h		;969f   ; Registro 0
	call 00093h		;96a1   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;96a4   ; 1000 vueltas
	pop af			;96a7
	pop hl			;96a8
	inc a			;96a9   ; El siguiente
	cp 014h		;96aa   ; Hasta 20
	jr nz,L_9676		;96ac
	pop af			;96ae
	inc a			;96af   ; La siguiente ronda
	cp 004h		;96b0   ; Hasta la tercera
	jr nz,L_9666		;96b2
	jp 00090h		;96b4   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla
suena_caida:		; Alguien se cae al agua
	call 00090h		;96b7   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;96ba   ; Registro 7
	ld e,0beh		;96bc   ; Solo el tono del canal A
	call 00093h		;96be   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;96c1   ; Registro 8
	ld e,00fh		;96c3   ; Volumen al maximo
	call 00093h		;96c5   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;96c8   ; De 0 a 50
L_96CA:
	push af			;96ca
	ld h,000h		;96cb
	ld l,a			;96cd
	ld bc,001f4h		;96ce   ; El periodo, de 500 a 550: el grito baja un poco
	add hl,bc			;96d1
	ld a,001h		;96d2   ; Registro 1
	ld e,h			;96d4
	call 00093h		;96d5   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;96d8   ; Registro 0
	ld e,l			;96da
	call 00093h		;96db   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;96de   ; 1000 vueltas
	pop af			;96e1
	inc a			;96e2   ; El siguiente
	cp 033h		;96e3   ; Hasta 51
	jr nz,L_96CA		;96e5
	ld a,005h		;96e7   ; De 5 a 44
L_96E9:
	push af			;96e9
	ld h,000h		;96ea
	ld l,a			;96ec
	ld b,000h		;96ed
	ld c,a			;96ef
	call multiplica		;96f0   ; Su cuadrado
	inc hl			;96f3   ; mas uno: se hunde
	ld a,001h		;96f4   ; Registro 1
	ld e,h			;96f6
	call 00093h		;96f7   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;96fa   ; Registro 0
	ld e,l			;96fc
	call 00093h		;96fd   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;9700   ; 1000 vueltas
	pop af			;9703
	inc a			;9704   ; El siguiente
	cp 02dh		;9705   ; Hasta 45
	jr nz,L_96E9		;9707
	jp 00090h		;9709   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla
suena_remo:
	call 00090h		;970c   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | El PSG, en silencio
	ld a,007h		;970f   ; Registro 7
	ld e,0beh		;9711   ; Solo el tono del canal A
	call 00093h		;9713   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;9716   ; Registro 8
	ld e,00fh		;9718   ; Volumen al maximo
	call 00093h		;971a   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,001h		;971d   ; De 1 a 5
L_971F:
	push af			;971f
	ld h,000h		;9720
	ld l,a			;9722
	add hl,hl			;9723   ; Por ocho
	add hl,hl			;9724
	add hl,hl			;9725
	ld bc,007d0h		;9726   ; y 2000 mas: muy grave
	add hl,bc			;9729
	ld a,001h		;972a   ; Registro 1
	ld e,h			;972c
	call 00093h		;972d   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,000h		;9730   ; Registro 0
	ld e,l			;9732
	call 00093h		;9733   ; BIOS WRTPSG - Writes data to PSG-register
	call espera_corta		;9736   ; 4000 vueltas: el remo marca el paso de la entrada
	call espera_corta		;9739
	call espera_corta		;973c
	call espera_corta		;973f
	pop af			;9742
	inc a			;9743   ; El siguiente
	cp 006h		;9744   ; Hasta 6
	jr nz,L_971F		;9746
	jp 00090h		;9748   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | Y se calla

; ----------------------------------------------------------------------
; DATOS textos_portada: COPYRIGHT (C)1984 BY PONY INC. / JACKIE CHAN / IN /
;   PROJECT A. Columna, fila, texto y 0xFD
;   0x974b..0x978b  (64 bytes)

; ----------------------------------------------------------------------
; ===== LA PORTADA, LAS INSTRUCCIONES Y LOS CONTROLES =====
; ----------------------------------------------------------------------
DATA_textos_portada:
	defb 002h,016h,043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,028h,043h,029h,031h,039h,038h,034h,020h,042h,059h,020h,050h,04fh,04eh,059h,020h,049h,04eh,043h,02eh,0fdh	; 974b  ..COPYRIGHT (C)1984 BY PONY INC..
	defb 024h,00bh,04ah,041h,043h,04bh,049h,045h,020h,043h,048h,041h,04eh,0fdh	; 976c  $.JACKIE CHAN.
	defb 02dh,00dh,049h,04eh,0fdh	; 977a
	defb 026h,00fh,050h,052h,04fh,04ah,045h,043h,054h,020h,041h,0fdh	; 977f  &.PROJECT A.

; ----------------------------------------------------------------------
; DATOS textos_instrucciones: En japones con letras latinas: quien eres, los
;   piratas, los murcielagos, el jefe ROO; y PRESS SPACE KEY
;   0x978b..0x9892  (263 bytes)
DATA_textos_instrucciones:
	defb 002h,009h,020h,041h,04eh,041h,054h,041h,020h,057h,041h,020h,04ah,041h,043h,04bh,049h,045h,020h,043h,048h,041h,04eh,020h,044h,045h,053h,055h,02eh,0fdh	; 978b  .. ANATA WA JACKIE CHAN DESU..
	defb 002h,00bh,020h,041h,04eh,041h,054h,041h,020h,04eh,04fh,020h,053h,049h,04dh,045h,049h,020h,057h,041h,020h,044h,04fh,055h,04bh,055h,054h,055h,020h,04eh,04fh,020h,020h,020h	; 97a9  .. ANATA NO SIMEI WA DOUKUTU NO   
	defb 04eh,041h,04bh,041h,020h,04eh,049h,020h,049h,052h,055h,020h,04bh,041h,049h,05ah,04fh,04bh,055h,020h,057h,04fh,020h,05ah,045h,04eh,04dh,045h,054h,055h,020h,020h	; 97cb  NAKA NI IRU KAIZOKU WO ZENMETU  
	defb 053h,041h,053h,045h,052h,055h,020h,04bh,04fh,054h,04fh,020h,044h,045h,053h,055h,02eh,0fdh	; 97eb  SASERU KOTO DESU..
	defb 002h,00fh,020h,044h,04fh,055h,04bh,055h,054h,055h,020h,04eh,049h,057h,041h,020h,04bh,059h,055h,04bh,045h,054h,055h,020h,04bh,04fh,04dh,04fh,052h,049h,020h,020h,020h,020h	; 97fd  .. DOUKUTU NIWA KYUKETU KOMORI    
	defb 04dh,04fh,020h,049h,052h,055h,020h,04eh,04fh,044h,045h,020h,04bh,049h,04fh,054h,055h,04bh,045h,054h,045h,020h,04bh,055h,044h,041h,053h,041h,049h,02eh,0fdh	; 981f  MO IRU NODE KIOTUKETE KUDASAI..
	defb 002h,012h,020h,053h,04fh,053h,049h,054h,045h,020h,044h,04fh,055h,04bh,055h,054h,055h,020h,04eh,04fh,020h,04fh,04bh,055h,020h,04eh,049h,020h,049h,052h,055h,020h,020h,020h	; 983e  .. SOSITE DOUKUTU NO OKU NI IRU   
	defb 04fh,059h,041h,044h,041h,04dh,041h,020h,04eh,04fh,020h,052h,04fh,04fh,020h,057h,04fh,020h,054h,041h,04fh,053h,055h,020h,04eh,04fh,044h,045h,053h,055h,02eh,0fdh	; 9860  OYADAMA NO ROO WO TAOSU NODESU..
	defb 012h,017h,050h,052h,045h,053h,053h,020h,053h,050h,041h,043h,045h,020h,04bh,045h,059h,0fdh	; 9880  ..PRESS SPACE KEY.

; ----------------------------------------------------------------------
; DATOS textos_controles: KEY FUNCTION: los golpes alrededor de su tecla y lo
;   que valen
;   0x9892..0x9918  (134 bytes)
DATA_textos_controles:
	defb 008h,000h,03ch,020h,04bh,045h,059h,020h,046h,055h,04eh,043h,054h,049h,04fh,04eh,020h,03eh,0fdh	; 9892  ..< KEY FUNCTION >.
	defb 006h,002h,04ch,02bh,055h,020h,020h,020h,020h,055h,050h,020h,020h,020h,020h,020h,055h,02bh,052h,0fdh	; 98a5  ..L+U    UP     U+R.
	defb 006h,009h,04ch,045h,046h,054h,020h,020h,020h,053h,050h,041h,043h,045h,020h,020h,052h,049h,047h,048h,054h,0fdh	; 98b9  ..LEFT   SPACE  RIGHT.
	defb 006h,010h,04ch,02bh,044h,020h,020h,020h,044h,04fh,057h,04eh,020h,020h,020h,020h,044h,02bh,052h,020h,020h,020h,053h,050h,041h,043h,045h,02bh,044h,0fdh	; 98cf  ..L+D   DOWN    D+R   SPACE+D.
	defb 02ch,004h,050h,055h,04eh,043h,048h,020h,048h,049h,054h,0fdh	; 98ed  ,.PUNCH HIT.
	defb 02eh,005h,031h,030h,020h,050h,054h,053h,02eh,0fdh	; 98f9  ..10 PTS..
	defb 02ch,007h,04bh,049h,043h,04bh,020h,048h,049h,054h,0fdh	; 9903  ,.KICK HIT.
	defb 02eh,008h,032h,030h,020h,050h,054h,053h,02eh,0fdh	; 990e  ..20 PTS..

; ----------------------------------------------------------------------
; DATOS textos_firma: ARRANGED BY / T.OTSUKA / y キカク TOHO-TOWA; キカク son los
;   caracteres 0x23 a 0x25, redibujados
;   0x9918..0x9941  (41 bytes)
DATA_textos_firma:
	defb 02ah,00bh,041h,052h,052h,041h,04eh,047h,045h,044h,020h,042h,059h,0fdh	; 9918  *.ARRANGED BY.
	defb 02eh,00dh,054h,02eh,04fh,054h,053h,055h,04bh,041h,0fdh	; 9926  ..T.OTSUKA.
	defb 016h,017h,023h,024h,025h,020h,054h,04fh,048h,04fh,02dh,054h,04fh,057h,041h,0fdh	; 9931  ..#$% TOHO-TOWA.

; ----------------------------------------------------------------------
; DATOS hueco: Dos ceros
;   0x9941..0x9943  (2 bytes)
DATA_9941:
	defb 000h,000h	; 9941

; ======================================================================
; CODIGO 0x9943..0x9b14  (465 bytes)
; ======================================================================


portada:		; Vuelve cuando se pulsa ESPACIO y se elige mando
	call 00072h		;9943   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels)
	ld hl,02000h		;9946   ; Los colores de las filas 0 a 6
	ld bc,00700h		;9949
	ld a,060h		;994c   ; Rojo oscuro
	call 00056h		;994e   ; BIOS FILVRM - Fills VRAM with value
	ld a,006h		;9951   ; Seis filas
	ld hl,08b80h		;9953   ; El rotulo grande
	ld de,00020h		;9956   ; desde la fila 0, casilla 4
L_9959:
	push af			;9959
	ld bc,000b8h		;995a   ; 23 casillas
	push hl			;995d
	push de			;995e
	call 0005ch		;995f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;9962
	pop hl			;9963
	ld bc,000b8h		;9964
	add hl,bc			;9967   ; La fila siguiente del dibujo
	ld bc,00100h		;9968   ; y de la pantalla
	ex de,hl			;996b
	add hl,bc			;996c
	ex de,hl			;996d
	pop af			;996e
	dec a			;996f
	cp 000h		;9970
	jr nz,L_9959		;9972
	ld hl,02800h		;9974   ; Los colores de las filas 8 a 21
	ld bc,00e00h		;9977
	ld a,0f0h		;997a   ; En blanco
	call 00056h		;997c   ; BIOS FILVRM - Fills VRAM with value
	ld a,00ch		;997f   ; Doce filas
	ld hl,08500h		;9981   ; El retrato
	ld de,00810h		;9984   ; desde la fila 8, casilla 2
L_9987:
	push af			;9987
	ld bc,00080h		;9988   ; 16 casillas
	push hl			;998b
	push de			;998c
	call 0005ch		;998d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;9990
	pop hl			;9991
	ld bc,00080h		;9992   ; La fila siguiente del dibujo
	add hl,bc			;9995
	ld bc,00100h		;9996   ; y de la pantalla
	ex de,hl			;9999
	add hl,bc			;999a
	ex de,hl			;999b
	pop af			;999c
	dec a			;999d
	cp 000h		;999e
	jr nz,L_9987		;99a0
	ld de,0974bh		;99a2   ; COPYRIGHT
	ld a,070h		;99a5   ; Azul claro
	call escribe_letrero		;99a7
	ld de,0976ch		;99aa   ; JACKIE CHAN
	ld a,090h		;99ad   ; Rojo claro
	call escribe_letrero		;99af
	ld de,0977ah		;99b2   ; IN
	ld a,050h		;99b5   ; Azul
	call escribe_letrero		;99b7
	ld de,0977fh		;99ba   ; PROJECT A
	ld a,0b0h		;99bd   ; Amarillo claro
	call escribe_letrero		;99bf
	ld de,09931h		;99c2   ; El キカク TOHO-TOWA de abajo
	ld a,050h		;99c5   ; Azul
	call escribe_letrero		;99c7
	ld b,096h		;99ca   ; 150 esperas antes de cambiar de pantalla
espera_en_la_portada:
	push bc			;99cc
	ld a,000h		;99cd   ; Solo la barra espaciadora: el boton de la palanca no vale
	call 000d8h		;99cf   ; BIOS GTTRIG - Returns current trigger status
	cp 0ffh		;99d2   ; Pulsada
	jp z,pregunta_mando		;99d4
	call espera_media		;99d7   ; 10000 vueltas
	pop bc			;99da
	djnz espera_en_la_portada		;99db
	ld hl,00800h		;99dd   ; Se borra todo menos el rotulo
	ld bc,01000h		;99e0
	ld a,000h		;99e3
	call 00056h		;99e5   ; BIOS FILVRM - Fills VRAM with value
	ld de,0978bh		;99e8   ; ERES JACKIE CHAN
	ld a,070h		;99eb   ; Azul claro
	call escribe_letrero		;99ed
	ld de,097a9h		;99f0   ; TU MISION ES ACABAR CON LOS PIRATAS DE LA CUEVA
	ld a,070h		;99f3   ; Azul claro
	call escribe_letrero		;99f5
	ld de,097fdh		;99f8   ; CUIDADO CON LOS VAMPIROS
	ld a,070h		;99fb   ; Azul claro
	call escribe_letrero		;99fd
	ld de,0983eh		;9a00   ; Y VENCE A SU JEFE, ROO
	ld a,070h		;9a03   ; Azul claro
	call escribe_letrero		;9a05
	ld de,09880h		;9a08   ; PRESS SPACE KEY
	ld a,0f0h		;9a0b   ; En blanco
	call escribe_letrero		;9a0d
	ld b,096h		;9a10   ; Otras 150 esperas
espera_en_las_instrucciones:
	push bc			;9a12
	ld a,000h		;9a13   ; La barra espaciadora
	call 000d8h		;9a15   ; BIOS GTTRIG - Returns current trigger status
	cp 0ffh		;9a18   ; Pulsada
	jp z,pregunta_mando		;9a1a
	call espera_media		;9a1d   ; 10000 vueltas
	pop bc			;9a20
	djnz espera_en_las_instrucciones		;9a21
	call 00072h		;9a23   ; BIOS INIGRP - Switches to SCREEN 2 (high resolution screen with 256*192 pixels) | La tercera pantalla, desde cero
	ld de,09892h		;9a26   ; KEY FUNCTION
	ld a,070h		;9a29   ; Azul claro
	call escribe_letrero		;9a2b
	ld de,098a5h		;9a2e   ; Las teclas de arriba
	ld a,0a0h		;9a31   ; Amarillo
	call escribe_letrero		;9a33
	ld de,098b9h		;9a36   ; Las de en medio
	ld a,0a0h		;9a39
	call escribe_letrero		;9a3b
	ld de,098cfh		;9a3e   ; Las de abajo
	ld a,0a0h		;9a41
	call escribe_letrero		;9a43
	ld de,098edh		;9a46   ; PUNCH HIT
	ld a,040h		;9a49   ; Azul oscuro
	call escribe_letrero		;9a4b
	ld de,098f9h		;9a4e   ; 10 PTS.
	ld a,0a0h		;9a51
	call escribe_letrero		;9a53
	ld de,09903h		;9a56   ; KICK HIT
	ld a,080h		;9a59   ; Rojo
	call escribe_letrero		;9a5b
	ld de,0990eh		;9a5e   ; 20 PTS.
	ld a,0a0h		;9a61
	call escribe_letrero		;9a63
	ld de,09918h		;9a66   ; ARRANGED BY
	ld a,020h		;9a69   ; Verde
	call escribe_letrero		;9a6b
	ld de,09926h		;9a6e   ; T.OTSUKA
	ld a,020h		;9a71
	call escribe_letrero		;9a73
	ld de,09880h		;9a76   ; PRESS SPACE KEY
	ld a,0f0h		;9a79
	call escribe_letrero		;9a7b
	ld bc,00403h		;9a7e   ; Izquierda y arriba
	ld hl,00007h		;9a81   ; el codazo hacia atras
	ld a,0f0h		;9a84
	call pinta_figura		;9a86
	ld bc,01203h		;9a89   ; Arriba
	ld hl,00005h		;9a8c   ; el salto
	ld a,0f0h		;9a8f
	call pinta_figura		;9a91
	ld bc,02003h		;9a94   ; Derecha y arriba
	ld hl,0000fh		;9a97   ; el punetazo
	ld a,0f0h		;9a9a
	call pinta_figura		;9a9c
	ld bc,0040ah		;9a9f   ; Izquierda
	ld hl,00001h		;9aa2   ; andar
	ld a,0f0h		;9aa5
	call pinta_figura		;9aa7
	ld bc,0120ah		;9aaa   ; El espacio
	ld hl,00008h		;9aad   ; la guardia alta
	ld a,0f0h		;9ab0
	call pinta_figura		;9ab2
	ld bc,0200ah		;9ab5   ; Derecha
	ld hl,00001h		;9ab8   ; andar
	ld a,0f0h		;9abb
	call pinta_figura		;9abd
	ld bc,00411h		;9ac0   ; Izquierda y abajo
	ld hl,0000dh		;9ac3   ; la patada hacia atras
	ld a,0f0h		;9ac6
	call pinta_figura		;9ac8
	ld bc,01211h		;9acb   ; Abajo
	ld hl,00009h		;9ace   ; agacharse: la guardia baja
	ld a,0f0h		;9ad1
	call pinta_figura		;9ad3
	ld bc,02011h		;9ad6   ; Derecha y abajo
	ld hl,0000bh		;9ad9   ; la patada
	ld a,0f0h		;9adc
	call pinta_figura		;9ade
	ld bc,02e11h		;9ae1   ; Espacio y abajo
	ld hl,0000eh		;9ae4   ; el golpe al caido
	ld a,0f0h		;9ae7
	call pinta_figura		;9ae9
	ld b,0c8h		;9aec   ; 200 esperas
espera_en_los_controles:
	push bc			;9aee
	ld a,000h		;9aef   ; La barra espaciadora
	call 000d8h		;9af1   ; BIOS GTTRIG - Returns current trigger status
	cp 0ffh		;9af4   ; Pulsada
	jp z,pregunta_mando		;9af6
	call espera_media		;9af9   ; 10000 vueltas
	pop bc			;9afc
	djnz espera_en_los_controles		;9afd
	jp portada		;9aff   ; Y otra vez la portada: no hay demostracion
melodia_de_empezar:
	ld de,094ceh		;9b02
	call toca_melodia		;9b05
	ld bc,0120dh		;9b08   ; Columna 0x12, fila 13
	ld a,0f0h		;9b0b
	ld hl,00000h		;9b0d   ; La figura vacia: borra lo que hubiera donde va Jackie
	call pinta_figura		;9b10
	ret			;9b13

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0x9b14..0x9b18  (4 bytes)
DATA_9B14:
	defb 000h,000h,000h,000h	; 9b14

; ======================================================================
; CODIGO 0x9b18..0x9b21  (9 bytes)
; ======================================================================


vida_extra:		; Anadida en un hueco: con el ld solo, la cifra de vidas no cambiaba hasta mas tarde
	ld (0905ah),a		;9b18   ; Las vidas
	call pinta_piratas_fase_vidas		;9b1b   ; Repinta la cifra
	jp L_93B8		;9b1e   ; Y sigue pintando los puntos

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0x9b21..0x9b40  (31 bytes)
DATA_9B21:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b21  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b31  ...............

; ======================================================================
; CODIGO 0x9b40..0x9fd7  (1175 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL TURNO: JACKIE =====
; ----------------------------------------------------------------------
turno:		; El bucle de la partida: primero Jackie, luego la espera, luego los enemigos
	ld a,000h		;9b40   ; La cueva, quieta mientras no se diga otra cosa
	ld (09086h),a		;9b42   ; Lo que se ha movido la cueva en este turno: 1, 0xFF o 0
	ld hl,(0906ah)		;9b45   ; Con la energia a 0
	ld a,h			;9b48
	or l			;9b49
	jr nz,mira_si_esta_tumbado		;9b4a
	ld a,(09076h)		;9b4c   ; y los pies en el suelo
	cp 000h		;9b4f
	jp z,sin_energia		;9b51   ; pierde la vida
mira_si_esta_tumbado:
	ld a,(0907eh)		;9b54   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	cp 000h		;9b57
	jr z,lee_el_mando		;9b59   ; En pie
	ld a,(09076h)		;9b5b   ; La altura del salto, en negativo
	cp 000h		;9b5e
	jr nz,lee_el_mando		;9b60   ; En el aire, primero cae
	ld a,000h		;9b62   ; Se acabo la patada
	ld (09078h),a		;9b64   ; 1 o 2, hay una patada a medias
	ld c,013h		;9b67   ; Tumbado
	ld a,(0906ah)		;9b69   ; La energia de Jackie, de 0 a 400
	cp 03ch		;9b6c   ; Con menos de 60 de energia
	jr c,L_9B78		;9b6e
	ld c,012h		;9b70   ; Se incorpora
	cp 046h		;9b72   ; Con menos de 70
	jr c,L_9B78		;9b74
	ld c,00eh		;9b76   ; De rodillas
L_9B78:
	cp 046h		;9b78
	jr nc,L_9B85		;9b7a   ; Esa figura es la misma en las dos caidas
	ld a,(0907eh)		;9b7c   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	cp 002h		;9b7f
	jr nz,L_9B85		;9b81   ; Si cayo boca abajo
	inc c			;9b83   ; las dos figuras de al lado, 0x14 y 0x15
	inc c			;9b84
L_9B85:
	ld a,c			;9b85
	ld (0907ah),a		;9b86   ; La figura de Jackie
	ld hl,00005h		;9b89   ; Recupera 5 por turno
	call cambia_energia		;9b8c
	ld a,(0906ah)		;9b8f   ; La energia de Jackie, de 0 a 400
	cp 050h		;9b92   ; y con 80
	jp c,pinta_y_sigue		;9b94
	ld a,000h		;9b97   ; ya se levanta
	ld (0907eh),a		;9b99   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	jp pinta_y_sigue		;9b9c
lee_el_mando:
	ld a,(09011h)		;9b9f   ; El mando: 0 los cursores, 1 la palanca
	call 000d5h		;9ba2   ; BIOS GTSTCK - Returns the joystick status | De 0 a 8, como STICK
	ld (09088h),a		;9ba5   ; La direccion que se aprieta, de 0 a 8 como en STICK
	ld a,(09076h)		;9ba8   ; La altura del salto, en negativo
	cp 000h		;9bab
	jp nz,en_el_aire		;9bad   ; En el aire no se obedece nada mas que la patada
	ld a,(09078h)		;9bb0   ; 1 o 2, hay una patada a medias
	cp 000h		;9bb3
	jp nz,acaba_la_patada		;9bb5   ; Hay una patada a medias: la segunda mitad
	ld a,000h		;9bb8
	ld (09078h),a		;9bba   ; 1 o 2, hay una patada a medias
	ld a,(09011h)		;9bbd   ; El mando: 0 los cursores, 1 la palanca
	call 000d8h		;9bc0   ; BIOS GTTRIG - Returns current trigger status | El disparo
	ld b,a			;9bc3
	ld a,(09088h)		;9bc4   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 000h		;9bc7   ; Sin direccion
	jr nz,L_9BD8		;9bc9
	ld a,b			;9bcb
	cp 0ffh		;9bcc   ; Solo el disparo: guardia alta
	jp z,guardia_alta		;9bce
	ld a,000h		;9bd1   ; Se corta la serie de punetazos
	ld (0907ch),a		;9bd3   ; Que punetazo de la serie toca, 1 a 4
	jr quieto		;9bd6
L_9BD8:
	cp 005h		;9bd8   ; Abajo
	jr nz,L_9BE5		;9bda
	ld a,b			;9bdc
	cp 0ffh		;9bdd   ; Abajo y disparo: el golpe al caido
	jp z,golpe_al_caido		;9bdf
	jp mira_abajo		;9be2   ; Abajo solo: agacharse
L_9BE5:
	ld a,b			;9be5
	cp 0ffh		;9be6   ; El disparo con cualquier otra direccion: guardia alta
	jp z,guardia_alta		;9be8
	ld a,(09088h)		;9beb   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 007h		;9bee   ; Izquierda
	jr nz,L_9BF7		;9bf0
	call cueva_a_la_derecha		;9bf2   ; La cueva va a la derecha
	jr anda		;9bf5
L_9BF7:
	ld a,(09088h)		;9bf7   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 003h		;9bfa   ; Derecha
	jr nz,mira_arriba		;9bfc
	call cueva_a_la_izquierda		;9bfe   ; La cueva va a la izquierda
anda:
	ld a,(09072h)		;9c01   ; El paso de Jackie, 1 a 4
	inc a			;9c04
	cp 005h		;9c05   ; Cuatro pasos
	jr nz,L_9C0B		;9c07
	ld a,001h		;9c09
L_9C0B:
	ld (09072h),a		;9c0b   ; El paso de Jackie, 1 a 4
	ld (0907ah),a		;9c0e   ; Las figuras 1 a 4 son el paso
	ld hl,00004h		;9c11   ; Andar tambien descansa: 4
	call cambia_energia		;9c14
	jp pinta_y_sigue		;9c17
quieto:
	ld hl,00005h		;9c1a   ; Quieto recupera 5
	call cambia_energia		;9c1d
	jp en_guardia		;9c20
mira_arriba:
	ld a,(09088h)		;9c23   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 001h		;9c26   ; Arriba
	jp nz,mira_izquierda_y_abajo		;9c28
	ld a,(0907ah)		;9c2b   ; La figura de Jackie
	cp 010h		;9c2e   ; Solo desde la guardia, que es estar quieto
	jp nz,en_guardia		;9c30
	ld hl,0fff4h		;9c33   ; -12: sube 12 pixeles, luego 8, luego 4
	ld (09074h),hl		;9c36   ; La velocidad del salto
	ld hl,00000h		;9c39
	ld (09076h),hl		;9c3c   ; La altura del salto, en negativo
	ld (09078h),hl		;9c3f   ; 1 o 2, hay una patada a medias
	ld hl,0ffe2h		;9c42   ; Cuesta 30
	call cambia_energia		;9c45
en_el_aire:
	ld a,000h		;9c48   ; Borra a Jackie: es de sprites y se va a mover
	ld (0907ah),a		;9c4a   ; La figura de Jackie
	call pinta_jackie		;9c4d
	ld hl,(09076h)		;9c50   ; La altura del salto, en negativo
	ld de,(09074h)		;9c53   ; La velocidad del salto
	add hl,de			;9c57   ; Sube o baja
	ld (09076h),hl		;9c58   ; La altura del salto, en negativo
	ld hl,00004h		;9c5b   ; La gravedad: 4 menos cada turno
	add hl,de			;9c5e
	ld (09074h),hl		;9c5f   ; La velocidad del salto
	ld a,005h		;9c62   ; Encogido en el aire
	ld (0907ah),a		;9c64   ; La figura de Jackie
	ld a,(09088h)		;9c67   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 004h		;9c6a   ; Derecha y abajo en el aire
	jr nz,L_9C88		;9c6c
	ld a,(09078h)		;9c6e   ; 1 o 2, hay una patada a medias
	cp 000h		;9c71   ; una sola vez por salto
	jr nz,L_9C88		;9c73
	ld a,001h		;9c75
	ld (09078h),a		;9c77   ; 1 o 2, hay una patada a medias
	ld hl,0ffe7h		;9c7a   ; Cuesta 25
	call cambia_energia		;9c7d
	ld a,006h		;9c80   ; La patada voladora
	ld (0907ah),a		;9c82   ; La figura de Jackie
	call suena_golpe_al_aire		;9c85
L_9C88:
	call pinta_jackie		;9c88
	ld hl,(09076h)		;9c8b   ; La altura del salto, en negativo
	ld a,h			;9c8e   ; Ha llegado al suelo
	or l			;9c8f
	jr nz,L_9C97		;9c90
	ld a,000h		;9c92
	ld (09078h),a		;9c94   ; 1 o 2, hay una patada a medias
L_9C97:
	ld a,(0907ah)		;9c97   ; La figura de Jackie
	cp 005h		;9c9a   ; Sin patada no hay nada que mirar
	jp z,acaba_jackie		;9c9c
	ld a,(09064h)		;9c9f   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;9ca2   ; Contra los murcielagos es aparte
	jr nz,voladora_contra_murcielago		;9ca4
	ld a,000h		;9ca6   ; Los tres piratas, uno por uno
voladora_contra_pirata:
	ld (09046h),a		;9ca8   ; Que enemigo toca: 0, 1 o 2
	add a,a			;9cab
	ld (09048h),a		;9cac   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9caf   ; El doble, para entrar en las tablas
	ld hl,0902ch		;9cb3   ; La tabla de figuras de los enemigos
	add hl,de			;9cb6
	ld a,(hl)			;9cb7   ; Su figura
	ld (0906ch),a		;9cb8   ; La figura del enemigo antes de este turno
	ld a,(09076h)		;9cbb   ; La altura del salto, en negativo
	cp 000h		;9cbe   ; En el suelo
	jr z,L_9CC6		;9cc0
	cp 0edh		;9cc2   ; o a 19 pixeles como mucho
	jr c,voladora_siguiente		;9cc4
L_9CC6:
	ld hl,09014h		;9cc6   ; La tabla de columnas de los tres enemigos
	add hl,de			;9cc9
	ld a,(hl)			;9cca   ; Su columna
	cp 015h		;9ccb   ; De la 0x15 a la 0x17: justo a su derecha
	jr c,voladora_siguiente		;9ccd
	cp 018h		;9ccf
	jr nc,voladora_siguiente		;9cd1
	ld a,(0906ch)		;9cd3   ; La figura del enemigo antes de este turno
	cp 01bh		;9cd6   ; El que se agacha se libra
	jr z,voladora_siguiente		;9cd8
	cp 021h		;9cda   ; El que esta en el suelo, tambien
	jr nc,voladora_siguiente		;9cdc
	cp 01ah		;9cde   ; Con la guardia alta
	ld b,005h		;9ce0   ; solo pierde 5
	jr z,L_9CE6		;9ce2
	ld b,028h		;9ce4   ; 40 si le da de lleno
L_9CE6:
	ld hl,09032h		;9ce6   ; La tabla de energias
	add hl,de			;9ce9
	ld a,(hl)			;9cea   ; Su energia
	sub b			;9ceb   ; Se le quita
	ld (hl),a			;9cec
	ld hl,(09058h)		;9ced   ; 20 puntos
	inc hl			;9cf0
	inc hl			;9cf1
	ld (09058h),hl		;9cf2   ; Los puntos, entre 10
	call pinta_puntos		;9cf5
	call suena_golpe_dado		;9cf8
	jp acaba_jackie		;9cfb
voladora_siguiente:
	ld a,(09046h)		;9cfe   ; Que enemigo toca: 0, 1 o 2
	inc a			;9d01
	cp 003h		;9d02   ; Los tres
	jr nz,voladora_contra_pirata		;9d04
	jp acaba_jackie		;9d06
voladora_contra_murcielago:
	ld a,000h		;9d09
L_9D0B:
	ld (09046h),a		;9d0b   ; Que enemigo toca: 0, 1 o 2
	add a,a			;9d0e
	ld (09048h),a		;9d0f   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9d12   ; El doble, para entrar en las tablas
	ld hl,09014h		;9d16   ; La tabla de columnas de los tres enemigos
	add hl,de			;9d19
	ld a,(hl)			;9d1a   ; Su columna
	cp 017h		;9d1b   ; De la columna 0x17
	jr c,voladora_siguiente_murcielago		;9d1d
	cp 01ah		;9d1f   ; a la 0x19
	jr nc,voladora_siguiente_murcielago		;9d21
	ld hl,09026h		;9d23   ; La tabla de alturas de los murcielagos
	add hl,de			;9d26
	ld a,(hl)			;9d27   ; Su altura
	cp 000h		;9d28   ; A ras de suelo no se le da
	jr z,voladora_siguiente_murcielago		;9d2a
	ld b,a			;9d2c
	ld a,(09076h)		;9d2d   ; La altura del salto, en negativo
	sub 007h		;9d30   ; El murcielago, entre 7 y 12 pixeles mas alto que el salto
	cp b			;9d32
	jr c,voladora_siguiente_murcielago		;9d33
	sub 006h		;9d35   ; y no mas
	cp b			;9d37
	jr nc,voladora_siguiente_murcielago		;9d38
	ld hl,(09058h)		;9d3a   ; 20 puntos, y los del murcielago
	inc hl			;9d3d
	inc hl			;9d3e
	ld (09058h),hl		;9d3f   ; Los puntos, entre 10
	call mata_murcielago		;9d42
voladora_siguiente_murcielago:
	ld a,(09046h)		;9d45   ; Que enemigo toca: 0, 1 o 2
	inc a			;9d48
	cp 003h		;9d49   ; Los tres
	jr nz,L_9D0B		;9d4b
	jp acaba_jackie		;9d4d
mira_izquierda_y_abajo:
	ld a,(09088h)		;9d50   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 006h		;9d53   ; Izquierda y abajo
	jr nz,mira_derecha_y_abajo		;9d55
	ld a,(0907ah)		;9d57   ; La figura de Jackie
	cp 010h		;9d5a
	jp nz,en_guardia		;9d5c   ; Solo desde la guardia
	ld a,001h		;9d5f   ; 1: patada hacia atras a medias
	ld (09078h),a		;9d61   ; 1 o 2, hay una patada a medias
	ld a,00ch		;9d64   ; Levanta la pierna
empieza_patada:
	ld (0907ah),a		;9d66   ; La figura de Jackie
	ld hl,0fff1h		;9d69   ; Cuesta 15
	call cambia_energia		;9d6c
	jp pinta_y_sigue		;9d6f
mira_derecha_y_abajo:
	ld a,(09088h)		;9d72   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 004h		;9d75   ; Derecha y abajo
	jp nz,mira_abajo		;9d77
	ld a,(0907ah)		;9d7a   ; La figura de Jackie
	cp 010h		;9d7d
	jp nz,en_guardia		;9d7f   ; Solo desde la guardia
	ld a,002h		;9d82   ; 2: patada a la derecha a medias
	ld (09078h),a		;9d84   ; 1 o 2, hay una patada a medias
	ld a,00ah		;9d87   ; Levanta la pierna
	jr empieza_patada		;9d89
acaba_la_patada:
	ld a,(09078h)		;9d8b   ; 1 o 2, hay una patada a medias
	cp 002h		;9d8e   ; De que lado
	ld a,000h		;9d90   ; Ya no esta a medias
	ld (09078h),a		;9d92   ; 1 o 2, hay una patada a medias
	jr z,patada_derecha		;9d95
	ld a,00dh		;9d97   ; La patada hacia atras
	ld (0907ah),a		;9d99   ; La figura de Jackie
	call pinta_jackie		;9d9c
	call suena_golpe_al_aire		;9d9f
	ld a,(09064h)		;9da2   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;9da5   ; Contra los murcielagos no vale: no hay ninguno detras
	jp nz,acaba_jackie		;9da7
	ld a,000h		;9daa   ; Los tres piratas
	ld (09046h),a		;9dac   ; Que enemigo toca: 0, 1 o 2
patada_atras_contra_pirata:
	add a,a			;9daf
	ld (09048h),a		;9db0   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9db3   ; El doble, para entrar en las tablas
	ld hl,09014h		;9db7   ; La tabla de columnas de los tres enemigos
	add hl,de			;9dba
	ld a,(hl)			;9dbb   ; Su columna
	cp 00dh		;9dbc   ; De la columna 0x0D
	jr c,patada_atras_siguiente		;9dbe
	cp 00fh		;9dc0   ; a la 0x0E: justo a su izquierda
	jr nc,patada_atras_siguiente		;9dc2
	ld hl,0902ch		;9dc4   ; La tabla de figuras de los enemigos
	add hl,de			;9dc7
	ld a,(hl)			;9dc8   ; Su figura
	ld (0906ch),a		;9dc9   ; La figura del enemigo antes de este turno
	cp 029h		;9dcc   ; Agachado
	jr z,patada_atras_siguiente		;9dce
	cp 02fh		;9dd0   ; o en el suelo, se libra
	jr nc,patada_atras_siguiente		;9dd2
	ld hl,(09058h)		;9dd4   ; 20 puntos
	inc hl			;9dd7
	inc hl			;9dd8
	ld (09058h),hl		;9dd9   ; Los puntos, entre 10
	call pinta_puntos		;9ddc
	call suena_golpe_dado		;9ddf
	ld a,(0906ch)		;9de2   ; La figura del enemigo antes de este turno
	cp 028h		;9de5   ; Con la guardia alta
	ld b,005h		;9de7   ; 5
	jr z,L_9DED		;9de9
	ld b,019h		;9deb   ; 25 si le da de lleno
L_9DED:
	ld de,(09048h)		;9ded   ; El doble, para entrar en las tablas
	ld hl,09032h		;9df1   ; La tabla de energias
	add hl,de			;9df4
	ld a,(hl)			;9df5   ; Su energia
	sub b			;9df6   ; Se le quita
	ld (hl),a			;9df7
	jp acaba_jackie		;9df8
patada_atras_siguiente:
	ld a,(09046h)		;9dfb   ; Que enemigo toca: 0, 1 o 2
	inc a			;9dfe
	ld (09046h),a		;9dff   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;9e02   ; Los tres
	jr nz,patada_atras_contra_pirata		;9e04
	jp acaba_jackie		;9e06
patada_derecha:
	ld a,00bh		;9e09   ; La pierna estirada
	ld (0907ah),a		;9e0b   ; La figura de Jackie
	call pinta_jackie		;9e0e
	call suena_golpe_al_aire		;9e11
	ld a,(09064h)		;9e14   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;9e17   ; Contra los murcielagos
	jp nz,patada_contra_murcielago		;9e19
	ld a,000h		;9e1c   ; Los tres piratas
	ld (09046h),a		;9e1e   ; Que enemigo toca: 0, 1 o 2
patada_contra_pirata:
	add a,a			;9e21
	ld (09048h),a		;9e22   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9e25   ; El doble, para entrar en las tablas
	ld hl,09014h		;9e29   ; La tabla de columnas de los tres enemigos
	add hl,de			;9e2c
	ld a,(hl)			;9e2d   ; Su columna
	cp 016h		;9e2e   ; Las columnas 0x16
	jr c,patada_siguiente		;9e30
	cp 018h		;9e32   ; y 0x17
	jr nc,patada_siguiente		;9e34
	ld hl,0902ch		;9e36   ; La tabla de figuras de los enemigos
	add hl,de			;9e39
	ld a,(hl)			;9e3a   ; Su figura
	ld (0906ch),a		;9e3b   ; La figura del enemigo antes de este turno
	cp 01bh		;9e3e   ; Agachado
	jr z,patada_siguiente		;9e40
	cp 021h		;9e42   ; o en el suelo, se libra
	jr nc,patada_siguiente		;9e44
	ld hl,(09058h)		;9e46   ; 20 puntos
	inc hl			;9e49
	inc hl			;9e4a
	ld (09058h),hl		;9e4b   ; Los puntos, entre 10
	call pinta_puntos		;9e4e
	call suena_golpe_dado		;9e51
	ld a,(0906ch)		;9e54   ; La figura del enemigo antes de este turno
	cp 01ah		;9e57   ; Con la guardia alta
	ld b,005h		;9e59   ; 5
	jr z,L_9E5F		;9e5b
	ld b,01eh		;9e5d   ; 30 si le da de lleno
L_9E5F:
	ld de,(09048h)		;9e5f   ; El doble, para entrar en las tablas
	ld hl,09032h		;9e63   ; La tabla de energias
	add hl,de			;9e66
	ld a,(hl)			;9e67   ; Su energia
	sub b			;9e68   ; Se le quita
	ld (hl),a			;9e69
	jp acaba_jackie		;9e6a
patada_siguiente:
	ld a,(09046h)		;9e6d   ; Que enemigo toca: 0, 1 o 2
	inc a			;9e70
	ld (09046h),a		;9e71   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;9e74   ; Los tres
	jr nz,patada_contra_pirata		;9e76
	jp acaba_jackie		;9e78
patada_contra_murcielago:
	ld a,000h		;9e7b
	ld (09046h),a		;9e7d   ; Que enemigo toca: 0, 1 o 2
patada_mira_murcielago:
	add a,a			;9e80
	ld (09048h),a		;9e81   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9e84   ; El doble, para entrar en las tablas
	ld hl,09014h		;9e88   ; La tabla de columnas de los tres enemigos
	add hl,de			;9e8b
	ld a,(hl)			;9e8c   ; Su columna
	cp 017h		;9e8d   ; De la columna 0x17
	jr c,patada_siguiente_murcielago		;9e8f
	cp 01ah		;9e91   ; a la 0x19
	jr nc,patada_siguiente_murcielago		;9e93
	ld hl,09026h		;9e95   ; La tabla de alturas de los murcielagos
	add hl,de			;9e98
	ld a,(hl)			;9e99   ; Su altura
	cp 0f0h		;9e9a   ; Solo a 16 pixeles de altura
	jr nz,patada_siguiente_murcielago		;9e9c
	ld hl,(09058h)		;9e9e   ; 20 puntos, y los del murcielago
	inc hl			;9ea1
	inc hl			;9ea2
	ld (09058h),hl		;9ea3   ; Los puntos, entre 10
	call mata_murcielago		;9ea6
patada_siguiente_murcielago:
	ld a,(09046h)		;9ea9   ; Que enemigo toca: 0, 1 o 2
	inc a			;9eac
	ld (09046h),a		;9ead   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;9eb0   ; Los tres
	jr nz,patada_mira_murcielago		;9eb2
	jp acaba_jackie		;9eb4
mira_abajo:
	ld a,(09088h)		;9eb7   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 005h		;9eba   ; Abajo
	jr nz,mira_izquierda_y_arriba		;9ebc
	ld a,009h		;9ebe   ; Agachado
	ld hl,0fffdh		;9ec0   ; Cuesta 3 por turno
pone_guardia:
	ld (0907ah),a		;9ec3   ; La figura de Jackie
	call cambia_energia		;9ec6
	jp pinta_y_sigue		;9ec9
guardia_alta:
	ld a,008h		;9ecc   ; La pierna y los brazos por delante
	ld hl,0fffch		;9ece   ; Cuesta 4 por turno
	jr pone_guardia		;9ed1
mira_izquierda_y_arriba:
	ld a,(09088h)		;9ed3   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 008h		;9ed6   ; Izquierda y arriba
	jr nz,mira_derecha_y_arriba		;9ed8
	ld a,(0907ah)		;9eda   ; La figura de Jackie
	cp 010h		;9edd
	jp nz,en_guardia		;9edf   ; Solo desde la guardia
	ld hl,0fff6h		;9ee2   ; Cuesta 10
	call cambia_energia		;9ee5
	ld a,007h		;9ee8   ; El codazo hacia atras
	ld (0907ah),a		;9eea   ; La figura de Jackie
	call pinta_jackie		;9eed
	call suena_golpe_al_aire		;9ef0
	ld a,(09064h)		;9ef3   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;9ef6   ; Contra los murcielagos no vale
	jp nz,acaba_jackie		;9ef8
	ld a,000h		;9efb   ; Los tres piratas
codazo_contra_pirata:
	ld (09046h),a		;9efd   ; Que enemigo toca: 0, 1 o 2
	add a,a			;9f00
	ld (09048h),a		;9f01   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9f04   ; El doble, para entrar en las tablas
	ld hl,09014h		;9f08   ; La tabla de columnas de los tres enemigos
	add hl,de			;9f0b
	ld a,(hl)			;9f0c   ; Su columna
	cp 00eh		;9f0d   ; Solo en la columna 0x0E
	jr nz,codazo_siguiente		;9f0f
	ld hl,0902ch		;9f11   ; La tabla de figuras de los enemigos
	add hl,de			;9f14
	ld a,(hl)			;9f15   ; Su figura
	ld (0906ch),a		;9f16   ; La figura del enemigo antes de este turno
	cp 029h		;9f19   ; Agachado
	jr z,codazo_siguiente		;9f1b
	cp 02fh		;9f1d   ; o en el suelo, se libra
	jr nc,codazo_siguiente		;9f1f
	ld hl,(09058h)		;9f21   ; 10 puntos
	inc hl			;9f24
	ld (09058h),hl		;9f25   ; Los puntos, entre 10
	call pinta_puntos		;9f28
	call suena_golpe_dado		;9f2b
	ld a,(0906ch)		;9f2e   ; La figura del enemigo antes de este turno
	cp 028h		;9f31   ; Con la guardia alta
	ld b,005h		;9f33   ; 5
	jr z,L_9F39		;9f35
	ld b,01bh		;9f37   ; 27 si le da de lleno
L_9F39:
	ld de,(09048h)		;9f39   ; El doble, para entrar en las tablas
	ld hl,09032h		;9f3d   ; La tabla de energias
	add hl,de			;9f40
	ld a,(hl)			;9f41   ; Su energia
	sub b			;9f42   ; Se le quita
	ld (hl),a			;9f43
	jp acaba_jackie		;9f44
codazo_siguiente:
	ld a,(09046h)		;9f47   ; Que enemigo toca: 0, 1 o 2
	inc a			;9f4a
	cp 003h		;9f4b   ; Los tres
	jp nz,codazo_contra_pirata		;9f4d
	jp acaba_jackie		;9f50
mira_derecha_y_arriba:
	ld a,(09088h)		;9f53   ; La direccion que se aprieta, de 0 a 8 como en STICK
	cp 002h		;9f56   ; Derecha y arriba
	jp nz,ninguna_direccion		;9f58
	ld a,(0907ah)		;9f5b   ; La figura de Jackie
	cp 009h		;9f5e   ; Agachado no se puede: primero se levanta
	jp z,en_guardia		;9f60
	ld hl,0fffbh		;9f63   ; Cuesta 5
	call cambia_energia		;9f66
	ld a,(0907ch)		;9f69   ; Que punetazo de la serie toca, 1 a 4
	inc a			;9f6c
	cp 005h		;9f6d   ; Cuatro tiempos
	jr nz,L_9F73		;9f6f
	ld a,001h		;9f71
L_9F73:
	ld (0907ch),a		;9f73   ; Que punetazo de la serie toca, 1 a 4
	cp 004h		;9f76   ; El cuarto es como el segundo
	jr nz,L_9F7C		;9f78
	ld a,002h		;9f7a
L_9F7C:
	add a,00eh		;9f7c   ; Las figuras: 0x0F, 0x10, 0x11, 0x10
	ld (0907ah),a		;9f7e   ; La figura de Jackie
	call pinta_jackie		;9f81
	ld a,(0907ch)		;9f84   ; Que punetazo de la serie toca, 1 a 4
	cp 002h		;9f87   ; En los tiempos pares recoge el brazo
	jp z,acaba_jackie		;9f89
	cp 004h		;9f8c   ; y no pega
	jp z,acaba_jackie		;9f8e
	call suena_golpe_al_aire		;9f91
	ld a,(09064h)		;9f94   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;9f97   ; A son 0 si no hay murcielagos
	jp z,punetazo_contra_pirata		;9f99
	ld a,000h		;9f9c   ; Los tres murcielagos
	ld (09046h),a		;9f9e   ; Que enemigo toca: 0, 1 o 2
punetazo_contra_murcielago:
	add a,a			;9fa1
	ld (09048h),a		;9fa2   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9fa5   ; El doble, para entrar en las tablas
	ld hl,09014h		;9fa9   ; La tabla de columnas de los tres enemigos
	add hl,de			;9fac
	ld a,(hl)			;9fad   ; Su columna
	cp 016h		;9fae   ; De la columna 0x16
	jr c,punetazo_siguiente_murcielago		;9fb0
	cp 01ah		;9fb2   ; a la 0x19
	jr nc,punetazo_siguiente_murcielago		;9fb4
	ld hl,09026h		;9fb6   ; La tabla de alturas de los murcielagos
	add hl,de			;9fb9
	ld a,(hl)			;9fba   ; Su altura
	cp 0e8h		;9fbb   ; Solo a 24 pixeles de altura
	jr nz,punetazo_siguiente_murcielago		;9fbd
	ld hl,(09058h)		;9fbf   ; 10 puntos, y los del murcielago
	inc hl			;9fc2
	ld (09058h),hl		;9fc3   ; Los puntos, entre 10
	call mata_murcielago		;9fc6
punetazo_siguiente_murcielago:
	ld a,(09046h)		;9fc9   ; Que enemigo toca: 0, 1 o 2
	inc a			;9fcc
	ld (09046h),a		;9fcd   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;9fd0   ; Los tres
	jr nz,punetazo_contra_murcielago		;9fd2
	jp acaba_jackie		;9fd4

; ----------------------------------------------------------------------
; DATOS salto_de_mas: Un ld a,0 al que no se llega: 0x9F99 salta detras de el,
;   ya con un 0 en A
;   0x9fd7..0x9fd9  (2 bytes)
DATA_salto_de_mas:
	defb 03eh,000h	; 9fd7

; ======================================================================
; CODIGO 0x9fd9..0xa0f7  (286 bytes)
; ======================================================================


punetazo_contra_pirata:
	ld (09046h),a		;9fd9   ; Que enemigo toca: 0, 1 o 2
	add a,a			;9fdc
	ld (09048h),a		;9fdd   ; El doble, para entrar en las tablas
	ld de,(09048h)		;9fe0   ; El doble, para entrar en las tablas
	ld hl,09014h		;9fe4   ; La tabla de columnas de los tres enemigos
	add hl,de			;9fe7
	ld a,(hl)			;9fe8   ; Su columna
	cp 015h		;9fe9   ; De la columna 0x15
	jr c,punetazo_siguiente		;9feb
	cp 018h		;9fed   ; a la 0x17
	jr nc,punetazo_siguiente		;9fef
	ld hl,0902ch		;9ff1   ; La tabla de figuras de los enemigos
	add hl,de			;9ff4
	ld a,(hl)			;9ff5   ; Su figura
	ld (0906ch),a		;9ff6   ; La figura del enemigo antes de este turno
	cp 01bh		;9ff9   ; Agachado
	jr z,punetazo_siguiente		;9ffb
	cp 021h		;9ffd   ; o en el suelo, se libra
	jr nc,punetazo_siguiente		;9fff
	ld hl,(09058h)		;a001   ; 10 puntos
	inc hl			;a004
	ld (09058h),hl		;a005   ; Los puntos, entre 10
	call pinta_puntos		;a008
	call suena_golpe_dado		;a00b
	ld a,(0906ch)		;a00e   ; La figura del enemigo antes de este turno
	cp 01ah		;a011   ; Con la guardia alta
	ld b,005h		;a013   ; 5
	jr z,L_A019		;a015
	ld b,014h		;a017   ; 20 si le da de lleno
L_A019:
	ld de,(09048h)		;a019   ; El doble, para entrar en las tablas
	ld hl,09032h		;a01d   ; La tabla de energias
	add hl,de			;a020
	ld a,(hl)			;a021   ; Su energia
	sub b			;a022   ; Se le quita
	ld (hl),a			;a023
	jp acaba_jackie		;a024
punetazo_siguiente:
	ld a,(09046h)		;a027   ; Que enemigo toca: 0, 1 o 2
	inc a			;a02a
	cp 003h		;a02b   ; Los tres
	jr nz,punetazo_contra_pirata		;a02d
	jp acaba_jackie		;a02f
ninguna_direccion:		; Aqui solo se llegaria con un STICK de mas de 8
	ld a,000h		;a032
	ld (0907ch),a		;a034   ; Que punetazo de la serie toca, 1 a 4
	jp acaba_jackie		;a037
golpe_al_caido:
	ld a,(0907ah)		;a03a   ; La figura de Jackie
	cp 010h		;a03d   ; Solo desde la guardia
	jp nz,en_guardia		;a03f
	ld hl,0fff1h		;a042   ; Cuesta 15
	call cambia_energia		;a045
	ld a,00eh		;a048   ; De rodillas, golpeando el suelo
	ld (0907ah),a		;a04a   ; La figura de Jackie
	call pinta_jackie		;a04d
	call suena_golpe_al_aire		;a050
	ld a,(09064h)		;a053   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;a056   ; Contra los murcielagos
	jr nz,al_caido_contra_murcielago		;a058
	ld a,000h		;a05a   ; Los tres piratas
al_caido_contra_pirata:
	ld (09046h),a		;a05c   ; Que enemigo toca: 0, 1 o 2
	add a,a			;a05f
	ld (09048h),a		;a060   ; El doble, para entrar en las tablas
	ld de,(09048h)		;a063   ; El doble, para entrar en las tablas
	ld hl,09014h		;a067   ; La tabla de columnas de los tres enemigos
	add hl,de			;a06a
	ld a,(hl)			;a06b   ; Su columna
	cp 012h		;a06c   ; De la columna 0x12
	jr c,al_caido_siguiente		;a06e
	cp 018h		;a070   ; a la 0x17
	jr nc,al_caido_siguiente		;a072
	ld hl,0902ch		;a074   ; La tabla de figuras de los enemigos
	add hl,de			;a077
	ld a,(hl)			;a078   ; Su figura
	cp 023h		;a079   ; Solo si esta tumbado del todo y a la derecha: el tumbado a la izquierda es la figura 0x31 y no cuenta
	jr nz,al_caido_siguiente		;a07b
	ld hl,(09058h)		;a07d   ; 10 puntos
	inc hl			;a080
	ld (09058h),hl		;a081   ; Los puntos, entre 10
	ld hl,09032h		;a084   ; La tabla de energias
	add hl,de			;a087
	ld a,(hl)			;a088   ; Su energia
	sub 016h		;a089   ; Le quita 22
	ld (hl),a			;a08b
	call suena_golpe_dado		;a08c
	call pinta_puntos		;a08f
	jp acaba_jackie		;a092
al_caido_siguiente:
	ld a,(09046h)		;a095   ; Que enemigo toca: 0, 1 o 2
	inc a			;a098
	cp 003h		;a099   ; Los tres
	jr nz,al_caido_contra_pirata		;a09b
	jp acaba_jackie		;a09d
al_caido_contra_murcielago:
	ld a,000h		;a0a0
	ld (09046h),a		;a0a2   ; Que enemigo toca: 0, 1 o 2
al_caido_mira_murcielago:
	add a,a			;a0a5
	ld (09048h),a		;a0a6   ; El doble, para entrar en las tablas
	ld de,(09048h)		;a0a9   ; El doble, para entrar en las tablas
	ld hl,09014h		;a0ad   ; La tabla de columnas de los tres enemigos
	add hl,de			;a0b0
	ld a,(hl)			;a0b1   ; Su columna
	cp 012h		;a0b2   ; De la columna 0x12
	jr c,al_caido_siguiente_murcielago		;a0b4
	cp 018h		;a0b6   ; a la 0x17
	jr nc,al_caido_siguiente_murcielago		;a0b8
	ld hl,09026h		;a0ba   ; La tabla de alturas de los murcielagos
	add hl,de			;a0bd
	ld a,(hl)			;a0be   ; Su altura
	cp 000h		;a0bf   ; Solo a ras de suelo
	jr nz,al_caido_siguiente_murcielago		;a0c1
	ld hl,(09058h)		;a0c3   ; 10 puntos, y los del murcielago
	inc hl			;a0c6
	ld (09058h),hl		;a0c7   ; Los puntos, entre 10
	call mata_murcielago		;a0ca
al_caido_siguiente_murcielago:
	ld a,(09046h)		;a0cd   ; Que enemigo toca: 0, 1 o 2
	inc a			;a0d0
	ld (09046h),a		;a0d1   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;a0d4   ; Los tres
	jr nz,al_caido_mira_murcielago		;a0d6
	jp acaba_jackie		;a0d8
en_guardia:
	ld a,010h		;a0db   ; La guardia: quieto, y de ella salen casi todos los golpes
	ld (0907ah),a		;a0dd   ; La figura de Jackie
pinta_y_sigue:
	call pinta_jackie		;a0e0
	jp acaba_jackie		;a0e3
pinta_jackie:
	ld hl,(09076h)		;a0e6   ; La altura del salto, en negativo
	ld de,00068h		;a0e9   ; La fila de arriba, en pixeles
	add hl,de			;a0ec
	ld b,012h		;a0ed   ; Siempre en la misma columna
	ld c,l			;a0ef
	ld hl,(0907ah)		;a0f0   ; La figura de Jackie
	call pinta_nueve_sprites		;a0f3
	ret			;a0f6

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xa0f7..0xa0fe  (7 bytes)
DATA_A0F7:
	defb 000h,000h,000h,000h,000h,000h,000h	; a0f7

; ======================================================================
; CODIGO 0xa0fe..0xa443  (837 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS MURCIELAGOS =====
; ----------------------------------------------------------------------
mata_murcielago:		; DE: el doble de su numero
	ld hl,(0905eh)		;a0fe   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld bc,0001eh		;a101   ; 30 por el nivel
	call multiplica		;a104
	ld b,h			;a107
	ld c,l			;a108
	ld de,0012ch		;a109   ; y 300 como mucho
	or a			;a10c
	sbc hl,de		;a10d
	jr c,L_A114		;a10f
	ld bc,0012ch		;a111   ; 300
L_A114:
	ld h,b			;a114
	ld l,c			;a115
	push hl			;a116
	ld de,0000ah		;a117   ; Los puntos se guardan entre 10
	call divide		;a11a
	ld hl,(09058h)		;a11d   ; Los puntos, entre 10
	add hl,bc			;a120
	ld (09058h),hl		;a121   ; Los puntos, entre 10
	ld de,(09048h)		;a124   ; El doble, para entrar en las tablas
	ld hl,09014h		;a128   ; La tabla de columnas de los tres enemigos
	add hl,de			;a12b
	ld b,(hl)			;a12c   ; Donde estaba
	inc b			;a12d   ; una casilla a la derecha
	inc b			;a12e
	push bc			;a12f
	ld hl,09026h		;a130   ; Su altura
	add hl,de			;a133
	ld b,(hl)			;a134
	ld a,000h		;a135   ; en positivo
	sub b			;a137
	ld h,000h		;a138
	ld l,a			;a13a
	ld de,00008h		;a13b   ; en filas
	call divide		;a13e
	ld a,010h		;a141   ; Desde la fila 16 hacia arriba
	sub c			;a143
	pop bc			;a144
	ld c,a			;a145
	ld a,0a0h		;a146   ; Amarillo
	pop hl			;a148
	call pinta_tres_cifras		;a149   ; Pinta los puntos ahi
	call suena_murcielago		;a14c   ; Suena
	call borra_murcielago		;a14f   ; y se borra
	call pinta_jackie		;a152   ; Jackie otra vez
	ld de,(09048h)		;a155   ; El doble, para entrar en las tablas
	ld hl,0901ah		;a159   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;a15c
	ld (hl),000h		;a15d   ; Ya no esta
	ld hl,09014h		;a15f   ; La tabla de columnas de los tres enemigos
	add hl,de			;a162
	ld (hl),000h		;a163
	call pinta_puntos		;a165   ; El marcador
	ret			;a168
acaba_jackie:		; Lo que falta del turno: la espera y los enemigos
	ld a,(09086h)		;a169   ; Lo que se ha movido la cueva en este turno: 1, 0xFF o 0
	cp 000h		;a16c   ; Si la cueva se movio, eso ya llevo su tiempo
	jr nz,espera_segun_el_nivel		;a16e
	nop			;a170   ; Tres nop: habia otra espera de 1000 vueltas, y esta version la quito
	nop			;a171
	nop			;a172
	call espera_corta		;a173   ; Si no, 2000 vueltas para que dure lo mismo
	call espera_corta		;a176
espera_segun_el_nivel:
	ld a,(0905eh)		;a179   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	add a,a			;a17c   ; Cuatro por el nivel
	add a,a			;a17d
	ld b,a			;a17e
	ld a,02eh		;a17f   ; 46 menos eso, por 100 vueltas: del nivel 1 al 10 baja de 42 a 6
	sub b			;a181
espera_del_turno:
	push af			;a182
	call espera_minima		;a183
	pop af			;a186
	dec a			;a187
	cp 000h		;a188   ; Hasta 0
	jr nz,espera_del_turno		;a18a
	ld hl,(09066h)		;a18c   ; Por donde va
	ld bc,00003h		;a18f   ; Tres pasos por detras de la orilla
	add hl,bc			;a192
	ld a,h			;a193
	or l			;a194
	cp 000h		;a195
	jp z,al_agua		;a197   ; se cae al agua
	ld a,(09064h)		;a19a   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 000h		;a19d
	jp z,toca_piratas		;a19f   ; Los piratas
	ld hl,(09066h)		;a1a2   ; Por donde va Jackie en la cueva, en pasos
	ld de,00082h		;a1a5   ; A los 130 pasos
	or a			;a1a8
	sbc hl,de		;a1a9
	jr nz,turno_de_murcielagos		;a1ab   ; justos
	ld a,0ffh		;a1ad   ; ya no salen mas murcielagos
	ld (09064h),a		;a1af   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
turno_de_murcielagos:
	ld hl,00000h		;a1b2
	ld (09046h),hl		;a1b5   ; Que enemigo toca: 0, 1 o 2
un_murcielago:
	ld hl,(09046h)		;a1b8   ; Que enemigo toca: 0, 1 o 2
	add hl,hl			;a1bb   ; Dos por el numero
	ld (09048h),hl		;a1bc   ; El doble, para entrar en las tablas
	ld bc,0901ah		;a1bf   ; La tabla de rumbos
	add hl,bc			;a1c2
	ld a,(hl)			;a1c3   ; Su rumbo
	cp 000h		;a1c4
	jp nz,vuela		;a1c6   ; Este vive
	call espera_corta		;a1c9   ; Si no lo hay, una espera para que el turno dure igual
	ld a,(09080h)		;a1cc   ; Turnos que faltan para el proximo enemigo
	sub 001h		;a1cf   ; Falta para el siguiente
	jr c,sale_murcielago		;a1d1
	ld (09080h),a		;a1d3   ; Turnos que faltan para el proximo enemigo
	jp murcielago_siguiente		;a1d6
sale_murcielago:
	ld hl,(0905eh)		;a1d9   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld de,00002h		;a1dc   ; Medio nivel
	call divide		;a1df
	ld hl,0000ah		;a1e2   ; De 10 para abajo
	or a			;a1e5
	sbc hl,bc		;a1e6
	call azar		;a1e8   ; Uno de cada tantos turnos, al azar
	ld a,l			;a1eb
	cp 000h		;a1ec
	jp nz,murcielago_siguiente		;a1ee   ; No toca
	ld a,(09064h)		;a1f1   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 0ffh		;a1f4   ; Ya no salen mas
	jp z,murcielago_siguiente		;a1f6
	ld hl,00007h		;a1f9   ; De 0 a 6
	call azar		;a1fc   ; al azar
	add hl,hl			;a1ff   ; por 8 pixeles
	add hl,hl			;a200
	add hl,hl			;a201
	ld a,000h		;a202   ; hacia arriba
	sub l			;a204
	ld bc,(09048h)		;a205   ; El doble, para entrar en las tablas
	ld hl,09026h		;a209   ; Su altura, de 0 a 48
	add hl,bc			;a20c
	ld (hl),a			;a20d
	ld hl,09014h		;a20e   ; La tabla de columnas de los tres enemigos
	add hl,bc			;a211
	ld (hl),034h		;a212   ; Entra por la derecha
	ld hl,0901ah		;a214   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,bc			;a217
	ld (hl),0ffh		;a218   ; Vive
	ld hl,0902ch		;a21a   ; La tabla de figuras de los enemigos
	add hl,bc			;a21d
	ld (hl),040h		;a21e   ; Con las alas abiertas
	ld a,(0905eh)		;a220   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld b,a			;a223
	ld a,00fh		;a224   ; El siguiente, 15 menos el nivel turnos despues
	sub b			;a226
	ld (09080h),a		;a227   ; Turnos que faltan para el proximo enemigo
	jr murcielago_sigue		;a22a
vuela:
	call borra_murcielago		;a22c   ; Se borra
	ld bc,(09048h)		;a22f   ; El doble, para entrar en las tablas
	ld a,(09086h)		;a233   ; Lo que se ha movido la cueva en este turno: 1, 0xFF o 0
	ld d,a			;a236
	ld hl,09014h		;a237   ; La tabla de columnas de los tres enemigos
	add hl,bc			;a23a
	ld a,(hl)			;a23b   ; Su columna
	sub 002h		;a23c   ; Dos medias casillas a la izquierda
	sub d			;a23e   ; y lo que se haya movido la cueva
	ld (hl),a			;a23f
	cp 002h		;a240   ; Se sale por la izquierda
	jr c,murcielago_se_va		;a242
	cp 03ch		;a244   ; o por la derecha
	jr c,murcielago_sigue		;a246
murcielago_se_va:
	ld hl,0901ah		;a248   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,bc			;a24b
	ld (hl),000h		;a24c
	ld hl,09014h		;a24e   ; La tabla de columnas de los tres enemigos
	add hl,bc			;a251
	ld (hl),000h		;a252
	jp murcielago_siguiente		;a254
murcielago_sigue:
	call pinta_murcielago		;a257   ; Se pinta con la figura de antes
	ld bc,(09048h)		;a25a   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a25e   ; La tabla de figuras de los enemigos
	add hl,bc			;a261
	ld a,(hl)			;a262   ; Su figura
	ld b,041h		;a263   ; Alterna las dos figuras, 0x40 y 0x41
	cp 040h		;a265
	jr z,L_A26B		;a267
	ld b,040h		;a269
L_A26B:
	ld a,b			;a26b
	ld (hl),a			;a26c
	ld bc,(09048h)		;a26d   ; El doble, para entrar en las tablas
	ld hl,09014h		;a271   ; La tabla de columnas de los tres enemigos
	add hl,bc			;a274
	ld a,(hl)			;a275   ; Su columna
	cp 013h		;a276   ; Solo muerde en las columnas 0x13
	jr z,mira_si_muerde		;a278
	cp 014h		;a27a   ; 0x14
	jr z,mira_si_muerde		;a27c
	cp 015h		;a27e   ; y 0x15
	jp nz,murcielago_siguiente		;a280
mira_si_muerde:
	ld a,(09076h)		;a283   ; La altura del salto, en negativo
	cp 000h		;a286
	jr nz,muerde_en_el_aire		;a288   ; Jackie en el aire es aparte
	ld a,000h		;a28a
	ld (09050h),a		;a28c   ; Cuentas
	ld a,(0907ah)		;a28f   ; Segun la figura de Jackie
	cp 009h		;a292   ; Agachado
	jr z,L_A2A1		;a294
	ld a,(0907ah)		;a296   ; La figura de Jackie
	cp 00ch		;a299   ; o con las patadas de atras y el golpe al caido, que son bajas
	jr c,mira_si_esta_en_el_suelo		;a29b
	cp 00fh		;a29d
	jr nc,mira_si_esta_en_el_suelo		;a29f
L_A2A1:
	ld a,010h		;a2a1   ; 16 pixeles menos
	ld (09050h),a		;a2a3   ; Cuentas
mira_si_esta_en_el_suelo:
	ld a,(0907ah)		;a2a6   ; La figura de Jackie
	cp 012h		;a2a9   ; Tumbado
	jr c,muerde_en_tierra		;a2ab
	ld a,018h		;a2ad   ; 24 pixeles menos
	ld (09050h),a		;a2af   ; Cuentas
muerde_en_tierra:
	ld a,(09050h)		;a2b2   ; Cuentas
	ld b,020h		;a2b5   ; De pie le alcanza a 32 pixeles de altura; agachado, a 16; tumbado, a 8
	sub b			;a2b7
	ld b,a			;a2b8
	ld de,(09048h)		;a2b9   ; El doble, para entrar en las tablas
	ld hl,09026h		;a2bd   ; La tabla de alturas de los murcielagos
	add hl,de			;a2c0
	ld a,(hl)			;a2c1   ; Su altura
	cp 000h		;a2c2   ; A ras de suelo muerde siempre
	jr z,muerde		;a2c4
	cp b			;a2c6   ; Mas alto, pasa por encima
	jr nc,muerde		;a2c7
	jr murcielago_siguiente		;a2c9
muerde_en_el_aire:
	ld hl,09026h		;a2cb   ; La tabla de alturas de los murcielagos
	add hl,bc			;a2ce
	ld d,(hl)			;a2cf   ; Su altura
	ld a,(09076h)		;a2d0   ; La altura del salto, en negativo
	cp d			;a2d3   ; Pasa por debajo de sus pies
	jr c,murcielago_siguiente		;a2d4   ; Falla
	ld d,a			;a2d6
	ld a,(hl)			;a2d7
	add a,019h		;a2d8   ; 25 pixeles de Jackie
	cp d			;a2da   ; Pasa por encima de su cabeza
	jr c,murcielago_siguiente		;a2db   ; Falla
muerde:
	call suena_golpe_dado		;a2dd
	ld hl,0ff9ch		;a2e0   ; Quita 100, la cuarta parte de la energia
	call cambia_energia		;a2e3
	call borra_murcielago		;a2e6
	ld bc,(09048h)		;a2e9   ; El doble, para entrar en las tablas
	ld hl,09026h		;a2ed   ; La tabla de alturas de los murcielagos
	add hl,bc			;a2f0
	ld (hl),0d0h		;a2f1   ; Y sigue por lo alto, a 48 pixeles
	ld hl,09014h		;a2f3   ; La tabla de columnas de los tres enemigos
	add hl,bc			;a2f6
	ld a,(hl)			;a2f7   ; Su columna
	sub 002h		;a2f8   ; una casilla mas alla
	ld (hl),a			;a2fa
	call pinta_murcielago		;a2fb
	jr murcielago_siguiente		;a2fe
murcielago_siguiente:
	ld a,(09046h)		;a300   ; Que enemigo toca: 0, 1 o 2
	inc a			;a303
	ld (09046h),a		;a304   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;a307   ; Los tres
	jp nz,un_murcielago		;a309
	ld a,(09064h)		;a30c   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	cp 0ffh		;a30f   ; Mientras no se acaben
	jp nz,turno		;a311
	ld a,(0901ah)		;a314   ; hay que esperar a que se vayan los tres
	cp 000h		;a317
	jp nz,turno		;a319
	ld a,(0901ch)		;a31c   ; El rumbo del segundo enemigo
	cp 000h		;a31f
	jp nz,turno		;a321
	ld a,(0901eh)		;a324   ; El rumbo del tercero
	cp 000h		;a327
	jp nz,turno		;a329
	ld a,000h		;a32c   ; Ahora, los piratas
	ld (09064h),a		;a32e   ; Los murcielagos: 1 salen, 0xFF ya no salen mas, 0 toca piratas
	jp turno		;a331
donde_esta_el_murcielago:		; Sale con la columna en B, la fila en C y el color en A
	ld de,(09048h)		;a334   ; El doble, para entrar en las tablas
	ld hl,09026h		;a338   ; La tabla de alturas de los murcielagos
	add hl,de			;a33b
	ld b,(hl)			;a33c
	ld a,068h		;a33d   ; La misma referencia que Jackie, 0x68
	add a,b			;a33f
	ld h,000h		;a340
	ld l,a			;a342
	ld de,00008h		;a343   ; en filas
	call divide		;a346
	ld de,(09048h)		;a349   ; El doble, para entrar en las tablas
	ld hl,09014h		;a34d   ; La tabla de columnas de los tres enemigos
	add hl,de			;a350
	ld b,(hl)			;a351
	ld a,0d0h		;a352   ; Magenta
	ret			;a354
borra_murcielago:
	call donde_esta_el_murcielago		;a355
	ld hl,00000h		;a358   ; La figura 0 esta vacia
	jp pinta_figura_baja		;a35b
pinta_murcielago:
	call donde_esta_el_murcielago		;a35e
	ld de,(09048h)		;a361   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a365   ; La tabla de figuras de los enemigos
	add hl,de			;a368
	ld l,(hl)			;a369
	ld h,000h		;a36a
	jp pinta_figura_baja		;a36c

; ----------------------------------------------------------------------
; ===== PERDER UNA VIDA Y EL GAME OVER =====
; ----------------------------------------------------------------------
toca_piratas:
	jp piratas		;a36f
sin_energia:
	ld a,(0907eh)		;a372   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	cp 002h		;a375   ; Si cayo boca abajo
	ld a,013h		;a377   ; Tumbado boca arriba
	jr nz,L_A37D		;a379
	ld a,015h		;a37b   ; o boca abajo
L_A37D:
	ld (0907ah),a		;a37d   ; La figura de Jackie
	call pinta_jackie		;a380
	jp muere		;a383
al_agua:
	ld a,000h		;a386   ; Jackie desaparece
	ld (0907ah),a		;a388   ; La figura de Jackie
	call pinta_jackie		;a38b
	ld b,00ch		;a38e   ; Columna 0x0C, fila 14
	ld c,00eh		;a390
	ld a,0f0h		;a392
	ld hl,00013h		;a394   ; La figura 0x13 en blanco, tres medias casillas a la izquierda
	call pinta_figura		;a397
	call suena_caida		;a39a   ; El chapuzon
	call suena_vida_perdida		;a39d   ; y la vida que se va
	ld hl,00000h		;a3a0   ; Se borra
	ld b,00ch		;a3a3
	ld c,00eh		;a3a5
	ld a,000h		;a3a7   ; Transparente
	call pinta_figura		;a3a9
	call cueva_a_la_izquierda		;a3ac   ; Tres pasos a la derecha: vuelve a la orilla
	call cueva_a_la_izquierda		;a3af
	call cueva_a_la_izquierda		;a3b2
	jr quita_una_vida		;a3b5
muere:
	call suena_vida_perdida		;a3b7
	ld a,000h		;a3ba   ; Se borra
	ld (0907ah),a		;a3bc   ; La figura de Jackie
	call pinta_jackie		;a3bf
	nop			;a3c2   ; Cuatro nop donde hubo codigo
	nop			;a3c3
	nop			;a3c4
	nop			;a3c5
quita_una_vida:
	call espera_media		;a3c6
	ld de,09522h		;a3c9   ; La melodia de perder
	call toca_melodia		;a3cc
	ld a,(0905ah)		;a3cf   ; Las vidas
	dec a			;a3d2
	ld (0905ah),a		;a3d3   ; Las vidas
	call pinta_puntos		;a3d6
	call pinta_piratas_fase_vidas		;a3d9
	call espera_larga		;a3dc
	ld hl,00900h		;a3df   ; Borra las filas 9 a 17: ahi estan los enemigos
	ld bc,00900h		;a3e2
	ld a,000h		;a3e5
	call 00056h		;a3e7   ; BIOS FILVRM - Fills VRAM with value
	ld a,(0905ah)		;a3ea   ; Las vidas
	cp 000h		;a3ed   ; Era la ultima
	jp z,fin_de_la_partida		;a3ef
	ld hl,00190h		;a3f2   ; Energia entera
	call cambia_energia		;a3f5
	jp vida_nueva		;a3f8   ; Sigue por donde iba: ni la cueva ni los piratas que quedan vuelven atras
fin_de_la_partida:
	ld hl,(09058h)		;a3fb   ; Los puntos, entre 10
	ld de,(09044h)		;a3fe   ; El record
	or a			;a402
	sbc hl,de		;a403   ; Record
	jr c,game_over		;a405
	ld hl,(09058h)		;a407   ; Los puntos, entre 10
	ld (09044h),hl		;a40a   ; El record
game_over:
	call pinta_puntos		;a40d
	call espera_larga		;a410
	ld a,080h		;a413   ; En rojo
	ld de,09117h		;a415   ; GAME OVER
	call escribe_letrero		;a418
	ld a,0ffh		;a41b   ; 255 esperas de 2000 vueltas
espera_a_que_siga:
	push af			;a41d
	call espera_corta		;a41e
	call espera_corta		;a421
	ld a,000h		;a424   ; La barra espaciadora
	call 000d8h		;a426   ; BIOS GTTRIG - Returns current trigger status
	cp 0ffh		;a429
	jr z,otra_partida		;a42b
	ld a,001h		;a42d   ; o el boton de la palanca
	call 000d8h		;a42f   ; BIOS GTTRIG - Returns current trigger status
	cp 0ffh		;a432
	jr z,otra_partida		;a434
	pop af			;a436
	dec a			;a437
	cp 000h		;a438   ; Se acabo el tiempo
	jr nz,espera_a_que_siga		;a43a
	jp empieza		;a43c   ; Vuelve a la portada
otra_partida:
	pop af			;a43f
	jp partida_nueva		;a440   ; Sin pasar por la portada, con el mismo mando

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xa443..0xa470  (45 bytes)
DATA_A443:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a443  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a453  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a463  .............

; ======================================================================
; CODIGO 0xa470..0xa47a  (10 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS PIRATAS =====
; ----------------------------------------------------------------------
jefe_no_pasa:		; El jefe no puede cruzarse: siempre a la derecha
	push hl			;a470
	call borra_pirata		;a471   ; Lo borra
	pop hl			;a474
	ld (hl),016h		;a475   ; y lo deja en la columna 0x16
	jp pinta_y_siguiente		;a477

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xa47a..0xa480  (6 bytes)
DATA_A47A:
	defb 000h,000h,000h,000h,000h,000h	; a47a

; ======================================================================
; CODIGO 0xa480..0xa483  (3 bytes)
; ======================================================================


piratas:
	jp turno_de_piratas		;a480

; ----------------------------------------------------------------------
; DATOS codigo_suelto: call 0xA489 y jp 0xA4DB: pintar a Jackie antes de mover
;   a los piratas. Nadie salta aqui: 0xA480 se lo salta
;   0xa483..0xa489  (6 bytes)
DATA_A483:
	defb 0cdh,089h,0a4h,0c3h,0dbh,0a4h	; a483

; ======================================================================
; CODIGO 0xa489..0xa499  (16 bytes)
; ======================================================================


repinta_jackie:		; Lo mismo que 0xA0E6
	ld hl,(09076h)		;a489   ; La altura del salto, en negativo
	ld de,00068h		;a48c
	add hl,de			;a48f   ; La altura del salto
	ld c,l			;a490
	ld b,012h		;a491   ; Siempre en la misma columna
	ld hl,(0907ah)		;a493   ; La figura de Jackie
	jp pinta_nueve_sprites		;a496

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xa499..0xa4a1  (8 bytes)
DATA_A499:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a499  ........

; ======================================================================
; CODIGO 0xa4a1..0xa723  (642 bytes)
; ======================================================================


donde_esta_el_pirata:		; Sale con la columna en B y la fila en C
	ld de,(09048h)		;a4a1   ; El doble, para entrar en las tablas
	ld hl,09014h		;a4a5   ; La tabla de columnas de los tres enemigos
	add hl,de			;a4a8
	ld b,(hl)			;a4a9
	ld c,00dh		;a4aa   ; Fila 13
	ret			;a4ac
borra_pirata:
	call donde_esta_el_pirata		;a4ad
	ld a,0d0h		;a4b0   ; Magenta
	ld hl,00000h		;a4b2   ; La figura 0 esta vacia
	jp pinta_figura		;a4b5
pinta_pirata:
	call donde_esta_el_pirata		;a4b8
	ld de,(09048h)		;a4bb   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a4bf   ; La tabla de figuras de los enemigos
	add hl,de			;a4c2
	ld d,000h		;a4c3   ; Los piratas, tal cual
	ld e,0d0h		;a4c5   ; y en magenta
	ld a,(09084h)		;a4c7   ; 1 si el enemigo que toca es el jefe
	cp 000h		;a4ca
	jr z,L_A4D2		;a4cc   ; No es el jefe
	ld d,01ch		;a4ce   ; El jefe tiene sus figuras 0x1C mas alla
	ld e,050h		;a4d0   ; y va en azul
L_A4D2:
	ld a,(hl)			;a4d2
	add a,d			;a4d3
	ld h,000h		;a4d4   ; La figura
	ld l,a			;a4d6
	ld a,e			;a4d7
	jp pinta_figura		;a4d8
turno_de_piratas:
	ld a,000h		;a4db   ; Los tres, uno por uno
	ld (09046h),a		;a4dd   ; Que enemigo toca: 0, 1 o 2
un_pirata:
	add a,a			;a4e0
	ld (09048h),a		;a4e1   ; El doble, para entrar en las tablas
	ld a,(09046h)		;a4e4   ; Que enemigo toca: 0, 1 o 2
	ld b,a			;a4e7
	ld a,(09082h)		;a4e8   ; Cual de los tres es el jefe; 0xFFFF, ninguno todavia
	cp b			;a4eb
	ld a,000h		;a4ec   ; Si es el jefe
	jr nz,mira_si_hay_pirata		;a4ee
	ld a,001h		;a4f0   ; se apunta
mira_si_hay_pirata:
	ld (09084h),a		;a4f2   ; 1 si el enemigo que toca es el jefe
	ld bc,(09048h)		;a4f5   ; El doble, para entrar en las tablas
	ld hl,0901ah		;a4f9   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,bc			;a4fc
	ld a,(hl)			;a4fd   ; Su rumbo
	cp 000h		;a4fe
	jp nz,mira_su_energia		;a500   ; Este esta
	call espera_corta		;a503   ; Si no, una espera para que el turno dure igual
	ld a,(09080h)		;a506   ; Turnos que faltan para el proximo enemigo
	cp 000h		;a509
	jr z,mira_si_sale_el_jefe		;a50b   ; Ya toca
	dec a			;a50d
	ld (09080h),a		;a50e   ; Turnos que faltan para el proximo enemigo
	jp pirata_siguiente		;a511
mira_si_sale_el_jefe:
	ld a,(09068h)		;a514   ; Los piratas que quedan (KAIZOKU)
	cp 001h		;a517   ; El ultimo pirata de la fase es el jefe
	jr nz,mira_si_sale_pirata		;a519
	ld a,(09082h)		;a51b   ; Cual de los tres es el jefe; 0xFFFF, ninguno todavia
	sub 080h		;a51e   ; Si 0x9082 aun es 0xFF no hay jefe
	jr c,mira_si_sale_pirata		;a520   ; Ya ha salido
	ld a,(09046h)		;a522   ; Sera este
	ld (09082h),a		;a525   ; Cual de los tres es el jefe; 0xFFFF, ninguno todavia
	ld a,001h		;a528
	ld (09084h),a		;a52a   ; 1 si el enemigo que toca es el jefe
	jr sale_pirata		;a52d
mira_si_sale_pirata:
	ld a,(0905eh)		;a52f   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld b,a			;a532
	ld a,032h		;a533   ; 50 menos el nivel
	sub b			;a535
	ld h,000h		;a536
	ld l,a			;a538
	call azar		;a539
	ld a,l			;a53c
	cp 000h		;a53d   ; Uno de cada tantos turnos
	jp nz,pirata_siguiente		;a53f   ; No toca
	ld a,(09068h)		;a542   ; Los piratas que quedan (KAIZOKU)
	cp 000h		;a545
	jp z,pirata_siguiente		;a547   ; No queda ninguno
sale_pirata:
	ld hl,00002h		;a54a   ; 0 o 1 al azar
	call azar		;a54d
	ld a,l			;a550
	add a,a			;a551   ; por dos
	dec a			;a552   ; menos uno: 1 por la izquierda, 0xFF por la derecha
	ld de,(09048h)		;a553   ; El doble, para entrar en las tablas
	ld hl,0901ah		;a557   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;a55a
	ld (hl),a			;a55b
	ld hl,(09066h)		;a55c   ; Por donde va Jackie en la cueva, en pasos
	ld de,00064h		;a55f
	add hl,de			;a562
	ld de,00078h		;a563   ; A menos de 20 pasos de la orilla
	or a			;a566
	sbc hl,de		;a567
	jr c,por_la_derecha		;a569   ; a la izquierda hay agua: por la derecha
	ld a,(09082h)		;a56b   ; Cual de los tres es el jefe; 0xFFFF, ninguno todavia
	ld b,a			;a56e
	ld a,(09046h)		;a56f   ; Que enemigo toca: 0, 1 o 2
	cp b			;a572
	jr nz,pone_pirata		;a573   ; El jefe, tambien por la derecha
por_la_derecha:
	ld de,(09048h)		;a575   ; El doble, para entrar en las tablas
	ld hl,0901ah		;a579   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;a57c
	ld (hl),0ffh		;a57d
pone_pirata:
	ld hl,0901ah		;a57f   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	ld de,(09048h)		;a582   ; El doble, para entrar en las tablas
	add hl,de			;a586
	ld a,(hl)			;a587   ; Su rumbo
	cp 0ffh		;a588
	ld a,002h		;a58a   ; Columna 2
	jr nz,L_A590		;a58c
	ld a,034h		;a58e   ; o 0x34
L_A590:
	ld hl,09014h		;a590   ; La tabla de columnas de los tres enemigos
	add hl,de			;a593
	ld (hl),a			;a594
	ld hl,09020h		;a595   ; La tabla del paso de cada enemigo, 0 a 3
	add hl,de			;a598
	ld (hl),000h		;a599   ; El primer paso
	ld hl,09026h		;a59b   ; La tabla de alturas de los murcielagos
	add hl,de			;a59e
	ld (hl),000h		;a59f   ; Esto es de los murcielagos
	ld hl,0903eh		;a5a1   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a5a4
	ld (hl),000h		;a5a5   ; Anda
	ld a,00ah		;a5a7   ; El siguiente, 10 turnos despues como poco
	ld (09080h),a		;a5a9   ; Turnos que faltan para el proximo enemigo
	ld hl,0902ch		;a5ac   ; La tabla de figuras de los enemigos
	add hl,de			;a5af
	ld (hl),000h		;a5b0   ; Sin figura todavia
	ld a,(0905eh)		;a5b2   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	add a,a			;a5b5   ; 16 por el nivel
	add a,a			;a5b6
	add a,a			;a5b7
	add a,a			;a5b8
	add a,050h		;a5b9   ; y 80 mas
	push af			;a5bb
	ld a,(09082h)		;a5bc   ; Cual de los tres es el jefe; 0xFFFF, ninguno todavia
	ld b,a			;a5bf
	ld a,(09046h)		;a5c0   ; Que enemigo toca: 0, 1 o 2
	cp b			;a5c3
	ld b,000h		;a5c4   ; No es el jefe
	jr nz,L_A5CA		;a5c6   ; El jefe
	ld b,046h		;a5c8   ; 70 mas, en un byte: en el nivel 7 da la vuelta y se queda en 6, y con menos de 49 no se tiene en pie (0xA684)
L_A5CA:
	pop af			;a5ca
	add a,b			;a5cb
	ld de,(09048h)		;a5cc   ; El doble, para entrar en las tablas
	ld hl,09032h		;a5d0   ; La tabla de energias
	add hl,de			;a5d3
	ld (hl),a			;a5d4   ; Su energia
	ld hl,09038h		;a5d5   ; La tabla de energias con que empezaron
	add hl,de			;a5d8
	ld (hl),a			;a5d9   ; y su tope
mira_su_energia:
	ld de,(09048h)		;a5da   ; El doble, para entrar en las tablas
	ld hl,09032h		;a5de   ; La tabla de energias
	add hl,de			;a5e1
	ld a,(hl)			;a5e2   ; Su energia
	cp 0e6h		;a5e3   ; De 230 para arriba es que ha bajado de 0. Fallo: en el nivel 10 empiezan con 240, y el jefe con 230 en el 5 y 246 en el 6: caen nada mas salir
	jp c,mira_si_esta_aturdido		;a5e5   ; Sigue vivo
	ld de,(09048h)		;a5e8   ; El doble, para entrar en las tablas
	ld hl,09014h		;a5ec   ; La tabla de columnas de los tres enemigos
	add hl,de			;a5ef
	ld a,(hl)			;a5f0   ; Su columna
	ld hl,0902ch		;a5f1   ; La tabla de figuras de los enemigos
	add hl,de			;a5f4
	cp 012h		;a5f5   ; De que lado esta
	ld (hl),023h		;a5f7   ; Tumbado, a la derecha
	jr nc,cuenta_lo_que_vale		;a5f9
	ld (hl),031h		;a5fb   ; o a la izquierda
cuenta_lo_que_vale:
	ld hl,(0905eh)		;a5fd   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld bc,00032h		;a600   ; 50 por el nivel
	call multiplica		;a603
	ld de,00032h		;a606   ; y 50 mas: 100 en el nivel 1
	add hl,de			;a609
	ld a,(09084h)		;a60a   ; 1 si el enemigo que toca es el jefe
	cp 000h		;a60d
	jr z,L_A615		;a60f   ; No es el jefe
	ld de,0012ch		;a611   ; El jefe, 300 mas
	add hl,de			;a614
L_A615:
	ld (09050h),hl		;a615   ; Cuentas
	ld de,0000ah		;a618   ; Los puntos se guardan entre 10
	call divide		;a61b
	ld hl,(09058h)		;a61e   ; Los puntos, entre 10
	add hl,bc			;a621
	ld (09058h),hl		;a622   ; Los puntos, entre 10
	call pinta_pirata		;a625
	ld de,(09048h)		;a628   ; El doble, para entrar en las tablas
	ld hl,09014h		;a62c   ; La tabla de columnas de los tres enemigos
	add hl,de			;a62f
	ld a,(hl)			;a630
	add a,004h		;a631   ; Dos casillas a la derecha
	ld b,a			;a633
	ld c,010h		;a634   ; Fila 16
	ld a,0b0h		;a636   ; Amarillo claro
	ld hl,(09050h)		;a638   ; Cuentas
	call pinta_tres_cifras		;a63b   ; Lo que ha valido, encima de el
	call suena_pirata_vencido		;a63e
	call repinta_jackie		;a641   ; Jackie otra vez
quita_pirata:		; Tambien el que se cae al agua, que no da puntos
	call borra_pirata		;a644
	ld de,(09048h)		;a647   ; El doble, para entrar en las tablas
	ld hl,09014h		;a64b   ; La tabla de columnas de los tres enemigos
	add hl,de			;a64e
	ld (hl),000h		;a64f
	ld hl,0901ah		;a651   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;a654
	ld (hl),000h		;a655
	call pinta_puntos		;a657
	ld a,(09068h)		;a65a   ; Los piratas que quedan (KAIZOKU)
	cp 001h		;a65d   ; El ultimo es el jefe
	jr nz,descuenta_pirata		;a65f
	ld a,(09084h)		;a661   ; 1 si el enemigo que toca es el jefe
	cp 000h		;a664
	jp z,pirata_siguiente		;a666   ; y hasta que caiga el no se descuenta
descuenta_pirata:
	ld a,(09068h)		;a669   ; Los piratas que quedan (KAIZOKU)
	cp 000h		;a66c
	jp z,pirata_siguiente		;a66e   ; Ya estaba a 0
	dec a			;a671
	ld (09068h),a		;a672   ; Los piratas que quedan (KAIZOKU)
	call pinta_piratas_fase_vidas		;a675   ; KAIZOKU
	jp pirata_siguiente		;a678
mira_si_esta_aturdido:
	ld a,(09084h)		;a67b   ; 1 si el enemigo que toca es el jefe
	add a,a			;a67e   ; El jefe: 8
	add a,a			;a67f
	add a,a			;a680
	ld b,a			;a681
	add a,a			;a682   ; por tres
	add a,b			;a683
	add a,019h		;a684   ; 25 los piratas y 49 el jefe
	ld (09050h),a		;a686   ; Cuentas
	ld de,(09048h)		;a689   ; El doble, para entrar en las tablas
	ld hl,09032h		;a68d   ; La tabla de energias
	add hl,de			;a690
	ld b,a			;a691
	ld a,(hl)			;a692   ; Su energia
	cp b			;a693
	jp nc,decide_que_hace		;a694   ; Tiene mas: sigue de pie
	ld hl,0903eh		;a697   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a69a
	ld (hl),000h		;a69b   ; Deja lo que estuviera haciendo
	dec b			;a69d   ; A dos del umbral
	dec b			;a69e
	cp b			;a69f
	jr c,L_A6A6		;a6a0
	ld c,021h		;a6a2   ; de rodillas
	jr pone_aturdido		;a6a4
L_A6A6:
	dec b			;a6a6   ; a cuatro
	dec b			;a6a7
	cp b			;a6a8
	ld c,023h		;a6a9   ; si no, tumbado
	jr c,pone_aturdido		;a6ab
	ld c,022h		;a6ad   ; o sentado
pone_aturdido:
	ld hl,09014h		;a6af   ; La tabla de columnas de los tres enemigos
	add hl,de			;a6b2
	ld a,(hl)			;a6b3   ; Su columna
	cp 012h		;a6b4   ; De que lado esta
	ld a,000h		;a6b6
	jr nc,L_A6BC		;a6b8
	ld a,00eh		;a6ba   ; Las figuras de la izquierda, 0x0E mas alla
L_A6BC:
	add a,c			;a6bc
	ld de,(09048h)		;a6bd   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a6c1   ; La tabla de figuras de los enemigos
	add hl,de			;a6c4
	ld (hl),a			;a6c5
	ld a,(09084h)		;a6c6   ; 1 si el enemigo que toca es el jefe
	add a,a			;a6c9
	add a,002h		;a6ca   ; Recupera 2 por turno; el jefe, 4
	ld b,a			;a6cc
	ld hl,09032h		;a6cd   ; La tabla de energias
	add hl,de			;a6d0
	ld a,(hl)			;a6d1   ; Su energia
	add a,b			;a6d2
	ld (hl),a			;a6d3
	ld hl,09014h		;a6d4   ; La tabla de columnas de los tres enemigos
	add hl,de			;a6d7
	ld a,(hl)			;a6d8   ; Su columna
	cp 012h		;a6d9
	ld a,001h		;a6db   ; Mirara hacia la derecha
	jr nc,L_A6E1		;a6dd
	ld a,0ffh		;a6df   ; o hacia la izquierda: se levanta y se aleja
L_A6E1:
	ld hl,0901ah		;a6e1   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;a6e4
	ld (hl),a			;a6e5
	call borra_pirata		;a6e6
	ld de,(09048h)		;a6e9   ; El doble, para entrar en las tablas
	ld hl,09014h		;a6ed   ; La tabla de columnas de los tres enemigos
	add hl,de			;a6f0
	ld a,(09086h)		;a6f1   ; Lo que se ha movido la cueva en este turno: 1, 0xFF o 0
	ld b,a			;a6f4
	ld a,(hl)			;a6f5   ; Se corre con la cueva
	sub b			;a6f6
	ld (hl),a			;a6f7
	cp 002h		;a6f8   ; Se sale por la izquierda
	jr nc,L_A707		;a6fa
	ld (hl),000h		;a6fc
	ld hl,09026h		;a6fe   ; La tabla de alturas de los murcielagos
	add hl,de			;a701
	ld (hl),000h		;a702   ; (de los murcielagos)
	jp pirata_siguiente		;a704
L_A707:
	call pinta_pirata		;a707
	ld a,(09084h)		;a70a   ; 1 si el enemigo que toca es el jefe
	cp 000h		;a70d
	jp z,pinta_y_siguiente		;a70f
	ld de,(09048h)		;a712   ; El doble, para entrar en las tablas
	ld hl,09014h		;a716   ; La tabla de columnas de los tres enemigos
	add hl,de			;a719
	ld a,(hl)			;a71a   ; Su columna
	cp 016h		;a71b   ; El jefe demasiado cerca
	jp nc,pinta_y_siguiente		;a71d
	jp jefe_no_pasa		;a720   ; se aparta

; ----------------------------------------------------------------------
; DATOS codigo_suelto: Un nop y un jp 0xAC14 a los que no se llega
;   0xa723..0xa727  (4 bytes)
DATA_A723:
	defb 000h	; a723
	defb 0c3h,014h,0ach	; a724

; ======================================================================
; CODIGO 0xa727..0xac84  (1373 bytes)
; ======================================================================


decide_que_hace:
	ld a,(0905eh)		;a727   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld h,000h		;a72a
	ld l,a			;a72c
	ld de,00003h		;a72d   ; El nivel entre 3
	call divide		;a730
	ld a,(09084h)		;a733   ; 1 si el enemigo que toca es el jefe
	add a,a			;a736   ; y 2 mas si es el jefe
	add a,c			;a737
	ld (09012h),a		;a738   ; La destreza de los piratas: el nivel entre 3, y 2 mas si es el jefe
	ld de,(09048h)		;a73b   ; El doble, para entrar en las tablas
	ld hl,09014h		;a73f   ; La tabla de columnas de los tres enemigos
	add hl,de			;a742
	ld a,(hl)			;a743   ; Su columna
	ld (0904ah),a		;a744   ; La columna del enemigo
	ld hl,0902ch		;a747   ; La tabla de figuras de los enemigos
	add hl,de			;a74a
	ld a,(hl)			;a74b   ; Su figura
	ld (0906ch),a		;a74c   ; La figura del enemigo antes de este turno
	ld hl,0901ah		;a74f   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;a752
	ld a,(hl)			;a753   ; Su rumbo
	ld (0908ah),a		;a754   ; El rumbo del enemigo
	ld hl,0903eh		;a757   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a75a
	ld a,(hl)			;a75b   ; Lo que esta haciendo
	cp 001h		;a75c   ; Ya estaba haciendo algo
	jp nc,mira_que_hacia		;a75e
	ld a,(0907ah)		;a761   ; La figura de Jackie
	cp 013h		;a764   ; Jackie esta tumbado boca arriba
	jr z,rematar_a_jackie		;a766
	cp 015h		;a768   ; o boca abajo
	jr nz,mira_si_para_por_la_izquierda		;a76a
rematar_a_jackie:
	ld a,(0904ah)		;a76c   ; La columna del enemigo
	cp 016h		;a76f   ; Justo a su derecha
	jr z,remata		;a771
	cp 00eh		;a773   ; o a su izquierda
	jp nz,anda_pirata		;a775   ; No lo tiene al lado: anda
	ld a,02fh		;a778   ; De rodillas, golpeando hacia la derecha
	jp golpe_de_remate		;a77a
remata:
	ld a,021h		;a77d   ; De rodillas, golpeando hacia la izquierda
golpe_de_remate:
	ld hl,0902ch		;a77f   ; La tabla de figuras de los enemigos
	add hl,de			;a782
	ld (hl),a			;a783
	call pinta_pirata		;a784
	call suena_golpe_al_aire		;a787
	call suena_golpe_dado		;a78a
	ld hl,0ffb0h		;a78d   ; Quita 80. Tumbado tiene menos de 60: lo mata
	call cambia_energia		;a790
	ld a,002h		;a793   ; Los demas ya no se mueven en este turno
	ld (09046h),a		;a795   ; Que enemigo toca: 0, 1 o 2
	jp pirata_siguiente		;a798
mira_si_para_por_la_izquierda:
	ld a,(09078h)		;a79b   ; 1 o 2, hay una patada a medias
	cp 001h		;a79e   ; Jackie prepara una patada hacia atras
	jr nz,mira_si_para_por_la_derecha		;a7a0
	ld a,(0904ah)		;a7a2   ; La columna del enemigo
	cp 00eh		;a7a5   ; A su izquierda
	jr z,para_por_la_izquierda		;a7a7   ; Una columna mas cerca
	cp 00dh		;a7a9
	jr nz,mira_si_para_por_la_derecha		;a7ab
	ld a,(0908ah)		;a7ad   ; El rumbo del enemigo
	cp 001h		;a7b0   ; o llegando
	jr nz,mira_si_para_por_la_derecha		;a7b2
para_por_la_izquierda:
	ld a,(09012h)		;a7b4   ; La destreza de los piratas: el nivel entre 3, y 2 mas si es el jefe
	ld b,a			;a7b7
	ld a,007h		;a7b8   ; 7 menos la destreza
	sub b			;a7ba
	ld h,000h		;a7bb
	ld l,a			;a7bd
	call azar		;a7be   ; Uno de cada tantos
	ld a,l			;a7c1
	cp 000h		;a7c2
	jr nz,mira_si_para_por_la_derecha		;a7c4
	ld hl,00002h		;a7c6   ; 0 o 1
	call azar		;a7c9
	ld a,l			;a7cc
	add a,028h		;a7cd   ; La guardia alta (0x28) o la baja (0x29)
	ld de,(09048h)		;a7cf   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a7d3   ; La tabla de figuras de los enemigos
	add hl,de			;a7d6
	ld (hl),a			;a7d7
	jp pinta_y_siguiente		;a7d8
mira_si_para_por_la_derecha:
	ld a,(09078h)		;a7db   ; 1 o 2, hay una patada a medias
	cp 002h		;a7de   ; Jackie prepara la patada
	jr z,L_A7E9		;a7e0
	ld a,(0907ch)		;a7e2   ; Que punetazo de la serie toca, 1 a 4
	cp 000h		;a7e5   ; o lleva una serie de punetazos
	jr z,mira_que_hacia		;a7e7
L_A7E9:
	ld a,(0904ah)		;a7e9   ; La columna del enemigo
	cp 016h		;a7ec   ; A su derecha
	jr z,para_por_la_derecha		;a7ee
	cp 017h		;a7f0
	jr nz,mira_que_hacia		;a7f2
	ld a,(0908ah)		;a7f4   ; El rumbo del enemigo
	cp 0ffh		;a7f7   ; o llegando
	jr nz,mira_que_hacia		;a7f9
para_por_la_derecha:
	ld a,(09012h)		;a7fb   ; La destreza de los piratas: el nivel entre 3, y 2 mas si es el jefe
	ld b,a			;a7fe
	ld a,007h		;a7ff   ; 7 menos la destreza
	sub b			;a801
	ld h,000h		;a802
	ld l,a			;a804
	call azar		;a805   ; Uno de cada tantos
	ld a,l			;a808
	cp 000h		;a809
	jr nz,mira_que_hacia		;a80b
	ld hl,00002h		;a80d   ; 0 o 1
	call azar		;a810
	ld a,l			;a813
	add a,01ah		;a814   ; La guardia alta (0x1A) o la baja (0x1B)
	ld de,(09048h)		;a816   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a81a   ; La tabla de figuras de los enemigos
	add hl,de			;a81d
	ld (hl),a			;a81e
	jp pinta_y_siguiente		;a81f
mira_que_hacia:
	ld de,(09048h)		;a822   ; El doble, para entrar en las tablas
	ld hl,0903eh		;a826   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a829
	ld a,(hl)			;a82a   ; Lo que esta haciendo
	cp 00ah		;a82b   ; Patada a medias
	jp nc,suelta_la_patada		;a82d
	cp 000h		;a830   ; Nada
	jr z,mira_si_ataca		;a832
	cp 001h		;a834   ; Golpe por la derecha
	jr z,ataca_por_la_derecha		;a836
	jr ataca_por_la_izquierda		;a838
mira_si_ataca:
	ld a,(0907ah)		;a83a   ; La figura de Jackie
	cp 012h		;a83d   ; A Jackie en el suelo no se le ataca asi
	jp nc,anda_pirata		;a83f
	ld a,(09012h)		;a842   ; La destreza de los piratas: el nivel entre 3, y 2 mas si es el jefe
	ld b,a			;a845
	ld a,008h		;a846   ; 8 menos la destreza
	sub b			;a848
	ld h,000h		;a849
	ld l,a			;a84b
	call azar		;a84c   ; Uno de cada tantos
	ld a,l			;a84f
	cp 000h		;a850
	jp nz,anda_pirata		;a852   ; No le toca atacar: anda
	ld a,(0904ah)		;a855   ; La columna del enemigo
	cp 015h		;a858   ; De la columna 0x15
	jr c,mira_por_la_izquierda		;a85a
	cp 018h		;a85c   ; a la 0x17
	jr nc,mira_por_la_izquierda		;a85e
ataca_por_la_derecha:
	ld de,(09048h)		;a860   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a864   ; La tabla de figuras de los enemigos
	add hl,de			;a867
	ld (hl),01fh		;a868   ; En guardia, 0x1F: es el aviso
	ld hl,0903eh		;a86a   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a86d
	ld (hl),001h		;a86e   ; Golpe preparado
	ld a,(0906ch)		;a870   ; La figura del enemigo antes de este turno
	cp 01fh		;a873   ; El primer turno solo se pone en guardia
	jp nz,anda_pirata		;a875   ; Se queda en guardia
	ld hl,00003h		;a878   ; Uno de cada tres
	call azar		;a87b
	ld a,l			;a87e
	cp 000h		;a87f
	jr nz,punetazo_por_la_derecha		;a881   ; Dos de cada tres, punetazo
	ld de,(09048h)		;a883   ; una patada
	ld hl,0902ch		;a887   ; La tabla de figuras de los enemigos
	add hl,de			;a88a
	ld (hl),01ch		;a88b   ; Levanta la pierna
	ld hl,0903eh		;a88d   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a890
	ld (hl),00ah		;a891   ; y en el turno que viene pega
	call suena_golpe_al_aire		;a893
	jp pinta_y_siguiente		;a896
punetazo_por_la_derecha:
	ld a,000h		;a899
	ld (09052h),a		;a89b   ; 0, golpe alto; 1, golpe bajo
	jp suelta_un_punetazo		;a89e
mira_por_la_izquierda:
	ld a,(0904ah)		;a8a1   ; La columna del enemigo
	cp 00dh		;a8a4
	jp c,anda_pirata		;a8a6   ; De la columna 0x0D
	cp 010h		;a8a9
	jp nc,anda_pirata		;a8ab   ; a la 0x0F
ataca_por_la_izquierda:
	ld de,(09048h)		;a8ae   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a8b2   ; La tabla de figuras de los enemigos
	add hl,de			;a8b5
	ld (hl),02dh		;a8b6   ; En guardia, 0x2D: es el aviso
	ld hl,0903eh		;a8b8   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a8bb
	ld (hl),002h		;a8bc   ; Golpe preparado
	ld a,(0906ch)		;a8be   ; La figura del enemigo antes de este turno
	cp 02dh		;a8c1   ; El primer turno solo se pone en guardia
	jp nz,anda_pirata		;a8c3   ; Se queda en guardia
	ld hl,00003h		;a8c6   ; Uno de cada tres
	call azar		;a8c9
	ld a,l			;a8cc
	cp 000h		;a8cd
	jr nz,punetazo_por_la_izquierda		;a8cf   ; Dos de cada tres, punetazo
	ld de,(09048h)		;a8d1   ; una patada
	ld hl,0902ch		;a8d5   ; La tabla de figuras de los enemigos
	add hl,de			;a8d8
	ld (hl),02ah		;a8d9   ; Levanta la pierna
	ld hl,0903eh		;a8db   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a8de
	ld (hl),00bh		;a8df   ; y en el turno que viene pega
	call suena_golpe_al_aire		;a8e1
	jp pinta_y_siguiente		;a8e4
punetazo_por_la_izquierda:
	ld a,001h		;a8e7
	ld (09052h),a		;a8e9   ; 0, golpe alto; 1, golpe bajo
	jp suelta_un_punetazo		;a8ec
suelta_la_patada:
	ld de,(09048h)		;a8ef   ; El doble, para entrar en las tablas
	ld hl,0903eh		;a8f3   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a8f6
	ld a,(hl)			;a8f7   ; Lo que esta haciendo
	sub 00ah		;a8f8   ; 0 por la derecha, 1 por la izquierda
	ld (09052h),a		;a8fa   ; 0, golpe alto; 1, golpe bajo
	ld (hl),000h		;a8fd   ; Y despues, a andar
	ld h,000h		;a8ff
	ld l,a			;a901
	ld bc,0000eh		;a902   ; 14 figuras de una mano a otra
	call multiplica		;a905
	ld a,l			;a908
	add a,01dh		;a909   ; 0x1D o 0x2B: la pierna estirada
	ld hl,0902ch		;a90b   ; La tabla de figuras de los enemigos
	ld de,(09048h)		;a90e   ; El doble, para entrar en las tablas
	add hl,de			;a912
	ld (hl),a			;a913
	call pinta_pirata		;a914
	ld a,(09052h)		;a917   ; 0, golpe alto; 1, golpe bajo
	add a,a			;a91a   ; Por ocho
	add a,a			;a91b
	add a,a			;a91c
	ld (09052h),a		;a91d   ; 0, golpe alto; 1, golpe bajo
	ld b,a			;a920
	ld a,015h		;a921   ; De la 0x15 a la 0x17, o de la 0x0D a la 0x0F
	sub b			;a923
	ld b,a			;a924
	ld a,(0904ah)		;a925   ; La columna del enemigo
	cp b			;a928
	jr z,patada_mira_altura		;a929   ; Llega
	inc b			;a92b
	cp b			;a92c
	jr z,patada_mira_altura		;a92d
	inc b			;a92f
	cp b			;a930
	jp nz,pirata_siguiente		;a931   ; No llega
patada_mira_altura:
	ld a,(09076h)		;a934   ; La altura del salto, en negativo
	cp 000h		;a937
	jr z,patada_mira_figura		;a939   ; En el suelo
	cp 0f1h		;a93b   ; o a menos de 16 pixeles
	jp c,pirata_siguiente		;a93d
patada_mira_figura:
	ld a,(0907ah)		;a940   ; La figura de Jackie
	cp 009h		;a943   ; Agachado se libra
	jp z,pirata_siguiente		;a945
	cp 012h		;a948   ; Tumbado, tambien
	jp nc,pirata_siguiente		;a94a
	cp 00ch		;a94d   ; Y con las patadas hacia atras
	jp z,pirata_siguiente		;a94f
	cp 00dh		;a952
	jp z,pirata_siguiente		;a954
	cp 00eh		;a957   ; o el golpe al caido, que son bajas
	jp z,pirata_siguiente		;a959
	cp 008h		;a95c   ; Con la guardia alta
	ld hl,0fff6h		;a95e   ; pierde 10
	jr z,patada_da		;a961
	ld hl,0ffceh		;a963   ; y si no, 50
patada_da:
	call cambia_energia		;a966
	call suena_golpe_dado		;a969
	ld hl,(0906ah)		;a96c   ; La energia de Jackie, de 0 a 400
	ld bc,(09062h)		;a96f   ; 80, la energia por debajo de la cual un golpe tumba
	or a			;a973   ; Con 80 o mas aguanta de pie
	sbc hl,bc		;a974
	jp nc,pirata_siguiente		;a976   ; Aguanta
	ld a,001h		;a979   ; Si no, al suelo
	ld (0907eh),a		;a97b   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	ld a,(0904ah)		;a97e   ; La columna del enemigo
	cp 012h		;a981   ; Si le pegan por la izquierda
	jp nc,pirata_siguiente		;a983
	ld a,002h		;a986   ; cae boca abajo
	ld (0907eh),a		;a988   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	jp pirata_siguiente		;a98b
suelta_un_punetazo:
	ld de,(09048h)		;a98e   ; El doble, para entrar en las tablas
	ld hl,0903eh		;a992   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;a995
	ld a,(09052h)		;a996   ; 0, golpe alto; 1, golpe bajo
	ld b,a			;a999
	inc a			;a99a
	ld (hl),a			;a99b   ; 1 o 2: sigue preparado para repetir
	ld h,000h		;a99c
	ld l,b			;a99e
	ld bc,0000eh		;a99f   ; 14 figuras de una mano a otra
	call multiplica		;a9a2
	ld a,l			;a9a5
	add a,01eh		;a9a6   ; 0x1E o 0x2C
	push af			;a9a8
	ld hl,00002h		;a9a9
	call azar		;a9ac   ; 0 o 1
	pop bc			;a9af
	ld a,l			;a9b0
	add a,a			;a9b1   ; y la otra mano, dos figuras mas alla
	add a,b			;a9b2
	ld de,(09048h)		;a9b3   ; El doble, para entrar en las tablas
	ld hl,0902ch		;a9b7   ; La tabla de figuras de los enemigos
	add hl,de			;a9ba
	ld (hl),a			;a9bb
	call pinta_pirata		;a9bc
	call suena_golpe_al_aire		;a9bf
	ld a,(09052h)		;a9c2   ; 0, golpe alto; 1, golpe bajo
	add a,a			;a9c5   ; Por ocho
	add a,a			;a9c6
	add a,a			;a9c7
	ld (09052h),a		;a9c8   ; 0, golpe alto; 1, golpe bajo
	ld b,a			;a9cb
	ld a,015h		;a9cc   ; De la 0x15 a la 0x17, o de la 0x0D a la 0x0F
	sub b			;a9ce
	ld b,a			;a9cf
	ld a,(0904ah)		;a9d0   ; La columna del enemigo
	cp b			;a9d3
	jr z,punetazo_mira_altura		;a9d4   ; Llega
	inc b			;a9d6
	cp b			;a9d7
	jr z,punetazo_mira_altura		;a9d8
	inc b			;a9da
	cp b			;a9db
	jp nz,falla		;a9dc
punetazo_mira_altura:
	ld a,(09076h)		;a9df   ; La altura del salto, en negativo
	cp 000h		;a9e2
	jp z,punetazo_mira_figura		;a9e4   ; En el suelo
	cp 0f1h		;a9e7   ; o a menos de 16 pixeles
	jp c,falla		;a9e9
punetazo_mira_figura:
	ld a,(0907ah)		;a9ec   ; La figura de Jackie
	cp 009h		;a9ef   ; Agachado se libra
	jp z,falla		;a9f1
	cp 012h		;a9f4   ; Tumbado, tambien
	jp nc,falla		;a9f6
	cp 00ch		;a9f9   ; Y con las patadas hacia atras
	jp z,falla		;a9fb
	cp 00dh		;a9fe
	jp z,falla		;aa00
	cp 00eh		;aa03   ; o el golpe al caido
	jp nz,punetazo_da		;aa05
falla:
	ld hl,00003h		;aa08   ; Uno de cada tres
	call azar		;aa0b
	ld a,l			;aa0e
	cp 000h		;aa0f
	jp z,pirata_siguiente		;aa11   ; lo vuelve a intentar
	jp deja_de_atacar		;aa14   ; Lo deja
punetazo_da:
	cp 008h		;aa17   ; Con la guardia alta
	ld hl,0fffbh		;aa19   ; pierde 5
	jr z,L_AA21		;aa1c
	ld hl,0ffddh		;aa1e   ; y si no, 35
L_AA21:
	call cambia_energia		;aa21
	call suena_golpe_dado		;aa24
	ld hl,(0906ah)		;aa27   ; La energia de Jackie, de 0 a 400
	ld bc,(09062h)		;aa2a   ; 80, la energia por debajo de la cual un golpe tumba
	or a			;aa2e
	sbc hl,bc		;aa2f   ; Con 80 o mas aguanta de pie
	jp nc,si_repite		;aa31   ; Aguanta
	ld a,001h		;aa34   ; Si no, al suelo
	ld (0907eh),a		;aa36   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
	ld a,(0904ah)		;aa39   ; La columna del enemigo
	cp 012h		;aa3c   ; Si le pegan por la izquierda
	jp nc,si_repite		;aa3e
	ld a,002h		;aa41   ; cae boca abajo
	ld (0907eh),a		;aa43   ; 0 en pie; 1 tumbado boca arriba; 2 boca abajo
si_repite:
	ld hl,00003h		;aa46
	call azar		;aa49
	ld a,l			;aa4c
	cp 000h		;aa4d   ; Dos de cada tres repite
	jp nz,pirata_siguiente		;aa4f   ; Repite
deja_de_atacar:
	ld de,(09048h)		;aa52   ; El doble, para entrar en las tablas
	ld hl,0903eh		;aa56   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;aa59
	ld (hl),000h		;aa5a   ; Lo que hacia, a 0
	nop			;aa5c   ; Un nop detras: aqui hubo otra instruccion
	jp pirata_siguiente		;aa5d
anda_pirata:
	ld de,(09048h)		;aa60   ; El doble, para entrar en las tablas
	ld hl,09014h		;aa64   ; La tabla de columnas de los tres enemigos
	add hl,de			;aa67
	ld a,(hl)			;aa68   ; Su columna
	cp 012h		;aa69   ; A la derecha de Jackie no hay agua
	jr nc,da_un_paso		;aa6b
	add a,003h		;aa6d   ; Tres medias casillas mas alla de su borde
	add a,a			;aa6f
	add a,a			;aa70
	ld h,012h		;aa71   ; La fila 18, la del suelo
	ld l,a			;aa73
	call 0004ah		;aa74   ; BIOS RDVRM - Reads the content of VRAM
	cp 000h		;aa77   ; Hay suelo
	jp nz,mira_si_se_cae		;aa79
	ld de,(09048h)		;aa7c   ; El doble, para entrar en las tablas
	ld hl,0901ah		;aa80   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;aa83
	ld (hl),001h		;aa84   ; Es agua: se da la vuelta hacia la derecha
mira_si_se_cae:
	ld c,000h		;aa86
mira_debajo:
	nop			;aa88
	ld de,(09048h)		;aa89   ; El doble, para entrar en las tablas
	ld hl,09014h		;aa8d   ; La tabla de columnas de los tres enemigos
	add hl,de			;aa90
	ld a,(hl)			;aa91   ; Su columna
	add a,c			;aa92
	add a,a			;aa93   ; De media casilla a pixeles: el byte del dibujo
	add a,a			;aa94
	ld h,012h		;aa95   ; La fila 18
	ld l,a			;aa97
	call 0004ah		;aa98   ; BIOS RDVRM - Reads the content of VRAM
	cp 000h		;aa9b   ; Hay suelo debajo
	jr nz,da_un_paso		;aa9d   ; Se queda en tierra
	inc c			;aa9f   ; La siguiente media casilla
	ld a,c			;aaa0   ; Seis medias casillas de agua
	cp 006h		;aaa1   ; Las seis de la figura
	jr nz,mira_debajo		;aaa3   ; Sigue mirando
	call borra_pirata		;aaa5
	ld de,(09048h)		;aaa8   ; El doble, para entrar en las tablas
	ld hl,09014h		;aaac   ; La tabla de columnas de los tres enemigos
	add hl,de			;aaaf
	ld a,(hl)			;aab0   ; Su columna
	sub 006h		;aab1   ; Tres casillas a la izquierda
	ld (hl),a			;aab3
	ld b,a			;aab4
	ld c,00eh		;aab5   ; Fila 14
	push bc			;aab7
	ld hl,00031h		;aab8   ; Tumbado
	ld a,0d0h		;aabb   ; Magenta
	call pinta_figura		;aabd
	call suena_caida		;aac0   ; El chapuzon
	call suena_pirata_vencido		;aac3   ; y el de pirata vencido
	pop bc			;aac6
	ld a,070h		;aac7   ; Azul claro
	ld hl,00000h		;aac9   ; Se borra
	call pinta_figura		;aacc
	jp quita_pirata		;aacf   ; Un pirata menos, pero sin puntos
da_un_paso:
	call borra_pirata		;aad2
	ld de,(09048h)		;aad5   ; El doble, para entrar en las tablas
	ld hl,0903eh		;aad9   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;aadc
	ld a,(hl)			;aadd   ; Lo que esta haciendo
	cp 000h		;aade
	ld a,(09086h)		;aae0   ; Preparando un golpe no anda
	ld b,000h		;aae3   ; Solo se corre con la cueva
	ld c,a			;aae5
	jr nz,L_AAEE		;aae6
	ld hl,0901ah		;aae8   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;aaeb
	ld a,(hl)			;aaec   ; Su rumbo
	ld b,a			;aaed   ; Una media casilla hacia donde vaya
L_AAEE:
	ld hl,09014h		;aaee   ; La tabla de columnas de los tres enemigos
	add hl,de			;aaf1
	ld a,(hl)			;aaf2   ; Su columna
	add a,b			;aaf3
	sub c			;aaf4   ; menos lo que se haya movido la cueva
	ld (hl),a			;aaf5
	ld hl,09014h		;aaf6   ; La tabla de columnas de los tres enemigos
	add hl,de			;aaf9
	ld a,(hl)			;aafa   ; Su columna
	cp 012h		;aafb   ; De la columna 0x12
	jr c,no_pisar_por_la_izquierda		;aafd
	cp 017h		;aaff   ; a la 0x16: encima de Jackie
	jr nc,no_pisar_por_la_izquierda		;ab01
	ld hl,09014h		;ab03   ; La tabla de columnas de los tres enemigos
	add hl,de			;ab06
	ld (hl),016h		;ab07   ; Se queda en la 0x16
	ld hl,0901ah		;ab09   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;ab0c
	ld (hl),001h		;ab0d   ; y se aparta
no_pisar_por_la_izquierda:
	ld hl,09014h		;ab0f   ; La tabla de columnas de los tres enemigos
	add hl,de			;ab12
	ld a,(hl)			;ab13   ; Su columna
	cp 00eh		;ab14   ; De la 0x0E
	jr c,mira_si_se_sale		;ab16
	cp 012h		;ab18   ; a la 0x11
	jr nc,mira_si_se_sale		;ab1a
	ld (hl),00eh		;ab1c   ; Se queda en la 0x0E
	ld hl,0901ah		;ab1e   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;ab21
	ld (hl),0ffh		;ab22   ; y se aparta
mira_si_se_sale:
	ld de,(09048h)		;ab24   ; El doble, para entrar en las tablas
	ld hl,09014h		;ab28   ; La tabla de columnas de los tres enemigos
	add hl,de			;ab2b
	ld a,(hl)			;ab2c   ; Su columna
	cp 002h		;ab2d   ; Por la izquierda
	jr c,se_sale		;ab2f
	cp 035h		;ab31   ; Por la derecha
	jr c,elige_rumbo		;ab33
se_sale:
	ld hl,0901ah		;ab35   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;ab38
	ld (hl),000h		;ab39   ; Se va, y no cuenta: vendra otro
	ld a,(09084h)		;ab3b   ; 1 si el enemigo que toca es el jefe
	cp 001h		;ab3e   ; Pero el jefe
	jr c,elige_rumbo		;ab40
	ld (hl),0ffh		;ab42   ; da la vuelta
	ld hl,09014h		;ab44   ; La tabla de columnas de los tres enemigos
	add hl,de			;ab47
	ld (hl),035h		;ab48   ; y vuelve a entrar por la derecha
elige_rumbo:
	ld hl,0901ah		;ab4a   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;ab4d
	ld a,(hl)			;ab4e   ; Su rumbo
	cp 000h		;ab4f
	jp z,pirata_siguiente		;ab51   ; Se ha ido
	ld hl,0903eh		;ab54   ; La tabla de lo que esta haciendo cada uno
	add hl,de			;ab57
	ld a,(hl)			;ab58   ; Lo que esta haciendo
	cp 000h		;ab59
	jp nz,pinta_y_siguiente		;ab5b   ; Esta preparando un golpe
	ld a,(0905eh)		;ab5e   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld h,000h		;ab61
	ld l,a			;ab63
	ld de,00002h		;ab64   ; Medio nivel
	call divide		;ab67
	ld a,c			;ab6a
	add a,005h		;ab6b   ; y 5
	ld l,a			;ab6d
	ld h,000h		;ab6e
	call azar		;ab70   ; Uno de cada tantos
	ld a,l			;ab73
	cp 000h		;ab74
	jr z,hacia_jackie		;ab76   ; se piensa el rumbo
	ld hl,(0906ah)		;ab78   ; La energia de Jackie, de 0 a 400
	ld bc,(09062h)		;ab7b   ; 80, la energia por debajo de la cual un golpe tumba
	or a			;ab7f
	sbc hl,bc		;ab80   ; Con Jackie por debajo de 80
	jr nc,descansa		;ab82
	ld hl,00005h		;ab84   ; lo piensa
	call azar		;ab87   ; uno de cada cinco mas
	ld a,l			;ab8a
	cp 000h		;ab8b
	jr nz,descansa		;ab8d
hacia_jackie:
	ld de,(09048h)		;ab8f   ; El doble, para entrar en las tablas
	ld hl,09014h		;ab93   ; La tabla de columnas de los tres enemigos
	add hl,de			;ab96
	ld b,(hl)			;ab97   ; Su columna
	ld a,012h		;ab98   ; El 0x12 de Jackie menos su columna
	sub b			;ab9a
	cp 000h		;ab9b
	jr z,L_ABA7		;ab9d   ; Justo encima
	cp 050h		;ab9f   ; Positivo: Jackie esta a su derecha
	ld a,001h		;aba1
	jr c,L_ABA7		;aba3
	ld a,0ffh		;aba5
L_ABA7:
	ld hl,0901ah		;aba7   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;abaa
	ld (hl),a			;abab
	ld hl,09032h		;abac   ; La tabla de energias
	add hl,de			;abaf   ; Su energia
	ld l,(hl)			;abb0   ; Su energia
	ld h,000h		;abb1
	ld de,0000ah		;abb3   ; entre 10
	call divide		;abb6
	ld h,b			;abb9
	ld l,c			;abba
	call azar		;abbb   ; Al azar por debajo de eso
	ld a,l			;abbe
	cp 002h		;abbf   ; Cuanto menos le queda, mas facil
	jr nc,descansa		;abc1
	ld de,(09048h)		;abc3   ; El doble, para entrar en las tablas
	ld hl,0901ah		;abc7   ; La tabla de rumbos: 1 a la derecha, 0xFF a la izquierda, 0 no hay nadie
	add hl,de			;abca
	ld b,(hl)			;abcb   ; Su rumbo
	ld a,000h		;abcc
	sub b			;abce   ; es que se de la vuelta y huya
	ld (hl),a			;abcf
descansa:
	ld de,(09048h)		;abd0   ; El doble, para entrar en las tablas
	ld hl,09032h		;abd4   ; La tabla de energias
	add hl,de			;abd7
	ld b,(hl)			;abd8   ; Su energia
	ld a,(09084h)		;abd9   ; 1 si el enemigo que toca es el jefe
	inc a			;abdc   ; El jefe recupera 2 por turno y los demas 1
	add a,b			;abdd
	ld (hl),a			;abde
	ld hl,09038h		;abdf   ; La tabla de energias con que empezaron
	add hl,de			;abe2
	ld b,(hl)			;abe3   ; Su tope
	cp b			;abe4   ; Sin pasar de con lo que empezo
	jr c,da_el_paso		;abe5
	ld hl,09032h		;abe7   ; La tabla de energias
	add hl,de			;abea
	ld (hl),b			;abeb
da_el_paso:
	ld de,(09048h)		;abec   ; El doble, para entrar en las tablas
	ld hl,09020h		;abf0   ; La tabla del paso de cada enemigo, 0 a 3
	add hl,de			;abf3
	ld a,(hl)			;abf4   ; Su paso
	inc a			;abf5
	ld (hl),a			;abf6
	cp 004h		;abf7   ; Cuatro pasos
	jr nz,figura_del_paso		;abf9
	ld a,000h		;abfb   ; El primero
	ld (hl),000h		;abfd   ; otra vez
figura_del_paso:
	push af			;abff
	ld hl,09014h		;ac00   ; La tabla de columnas de los tres enemigos
	add hl,de			;ac03
	ld a,(hl)			;ac04   ; Su columna
	cp 012h		;ac05   ; De que lado esta
	ld b,016h		;ac07   ; A la derecha de Jackie mira a la izquierda: 0x16 a 0x19
	jr nc,L_AC0D		;ac09
	ld b,024h		;ac0b   ; y al reves, 0x24 a 0x27: siempre anda mirando a Jackie
L_AC0D:
	pop af			;ac0d
	add a,b			;ac0e
	ld hl,0902ch		;ac0f   ; La tabla de figuras de los enemigos
	add hl,de			;ac12
	ld (hl),a			;ac13
pinta_y_siguiente:
	call pinta_pirata		;ac14
pirata_siguiente:
	ld a,(09046h)		;ac17   ; Que enemigo toca: 0, 1 o 2
	inc a			;ac1a
	ld (09046h),a		;ac1b   ; Que enemigo toca: 0, 1 o 2
	cp 003h		;ac1e   ; Los tres
	jp nz,un_pirata		;ac20

; ----------------------------------------------------------------------
; ===== LA FASE ACABADA =====
; ----------------------------------------------------------------------
	ld a,(09068h)		;ac23   ; Los piratas que quedan (KAIZOKU)
	cp 000h		;ac26
	jp nz,turno		;ac28   ; Quedan piratas por salir
	ld a,(0901ah)		;ac2b   ; y no debe quedar ninguno en pantalla
	cp 000h		;ac2e
	jp nz,turno		;ac30
	ld a,(0901ch)		;ac33   ; El rumbo del segundo enemigo
	cp 000h		;ac36
	jp nz,turno		;ac38
	ld a,(0901eh)		;ac3b   ; El rumbo del tercero
	cp 000h		;ac3e
	jp nz,turno		;ac40
fase_acabada:
	ld de,09123h		;ac43   ; CONGRATULATION!
	ld a,070h		;ac46   ; Azul claro
	call escribe_letrero		;ac48
	ld de,09135h		;ac4b   ; BONUS
	ld a,020h		;ac4e   ; Verde
	call escribe_letrero		;ac50
	ld hl,(0905eh)		;ac53   ; El nivel: la fase hasta la 10 y luego 7, 8, 9, 10...
	ld bc,00032h		;ac56   ; 50 por el nivel
	call multiplica		;ac59
	ld bc,00032h		;ac5c   ; y 50 mas. Con el cero de pantalla, 1000 puntos en la fase 1
	add hl,bc			;ac5f
	push hl			;ac60
	ld b,020h		;ac61   ; Columna 0x20, fila 12
	ld c,00ch		;ac63
	ld a,0a0h		;ac65
	call pinta_cinco_cifras		;ac67
	call espera_media		;ac6a
	pop bc			;ac6d
	ld hl,(09058h)		;ac6e   ; Los puntos, entre 10
	add hl,bc			;ac71
	ld (09058h),hl		;ac72   ; Los puntos, entre 10
	ld de,094e9h		;ac75   ; La melodia de la fase acabada
	call toca_melodia		;ac78
	call pinta_puntos		;ac7b
	call espera_media		;ac7e
	jp fase_nueva		;ac81   ; No hay final: la siguiente

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xac84..0xace0  (92 bytes)
DATA_AC84:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ac94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aca4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acb4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acc4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; acd4  ............

; ======================================================================
; CODIGO 0xace0..0xadef  (271 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR A JACKIE: NUEVE SPRITES =====
; ----------------------------------------------------------------------
pinta_nueve_sprites:		; HL: la figura; B: la columna en medias casillas; C: la fila en pixeles
	push de			;ace0
	push af			;ace1
	push bc			;ace2
	ld b,002h		;ace3   ; SCREEN 2
	ld c,000h		;ace5
	call 00047h		;ace7   ; BIOS WRTVDP - Writes data in the VDP-register | en el registro 0
	ld b,0e2h		;acea   ; Sprites de 16 x 16
	ld c,001h		;acec
	call 00047h		;acee   ; BIOS WRTVDP - Writes data in the VDP-register
	add hl,hl			;acf1   ; HL por 8
	add hl,hl			;acf2
	add hl,hl			;acf3
	ld b,h			;acf4
	ld c,l			;acf5
	add hl,hl			;acf6   ; por 64
	add hl,hl			;acf7
	add hl,hl			;acf8
	ld d,h			;acf9
	ld e,l			;acfa
	add hl,hl			;acfb   ; por 128
	add hl,bc			;acfc   ; y sumados, por 200: lo que ocupa una figura
	add hl,de			;acfd
	ld bc,0bd00h		;acfe   ; La figura 0
	add hl,bc			;ad01
	ld de,03800h		;ad02   ; La fila 0 de casillas: la mitad de arriba de los sprites 0 a 2
	call sube_una_fila		;ad05   ; La fila entera
	ld de,03808h		;ad08   ; La 1: la de abajo
	call sube_una_fila		;ad0b   ; La fila entera
	ld de,03860h		;ad0e   ; La 2: los sprites 3 a 5
	call sube_una_fila		;ad11   ; La fila entera
	ld de,03868h		;ad14   ; La 3
	call sube_una_fila		;ad17   ; La fila entera
	ld de,038c0h		;ad1a   ; La 4: los sprites 6 a 8, que se quedan a medias
	call sube_una_fila		;ad1d   ; La fila entera
	pop bc			;ad20
	ld a,b			;ad21
	add a,a			;ad22   ; Por 4: a pixeles
	add a,a			;ad23
	push af			;ad24
	push af			;ad25
	push af			;ad26
	ld hl,01b01h		;ad27   ; La X de los sprites 0, 3 y 6
	call 0004dh		;ad2a   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad2d
	ld hl,01b0dh		;ad2e
	call 0004dh		;ad31   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad34
	ld hl,01b19h		;ad35
	call 0004dh		;ad38   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad3b
	add a,010h		;ad3c   ; 16 pixeles a la derecha
	push af			;ad3e
	push af			;ad3f
	push af			;ad40
	ld hl,01b05h		;ad41   ; Los sprites 1, 4 y 7
	call 0004dh		;ad44   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad47
	ld hl,01b11h		;ad48
	call 0004dh		;ad4b   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad4e
	ld hl,01b1dh		;ad4f
	call 0004dh		;ad52   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad55
	add a,010h		;ad56   ; 16 mas
	push af			;ad58
	push af			;ad59
	push af			;ad5a
	ld hl,01b09h		;ad5b   ; Los sprites 2, 5 y 8
	call 0004dh		;ad5e   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad61
	ld hl,01b15h		;ad62
	call 0004dh		;ad65   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad68
	ld hl,01b21h		;ad69
	call 0004dh		;ad6c   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad6f
	ld a,c			;ad70
	dec a			;ad71   ; La Y del VDP va una linea por encima
	push af			;ad72
	push af			;ad73
	push af			;ad74
	ld hl,01b00h		;ad75   ; La Y de los sprites 0, 1 y 2
	call 0004dh		;ad78   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad7b
	ld hl,01b04h		;ad7c
	call 0004dh		;ad7f   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad82
	ld hl,01b08h		;ad83
	call 0004dh		;ad86   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad89
	add a,010h		;ad8a   ; 16 pixeles mas abajo
	push af			;ad8c
	push af			;ad8d
	push af			;ad8e
	ld hl,01b0ch		;ad8f   ; Los sprites 3, 4 y 5
	call 0004dh		;ad92   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad95
	ld hl,01b10h		;ad96
	call 0004dh		;ad99   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ad9c
	ld hl,01b14h		;ad9d
	call 0004dh		;ada0   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;ada3
	add a,010h		;ada4   ; 16 mas
	push af			;ada6
	push af			;ada7
	push af			;ada8
	ld hl,01b18h		;ada9   ; Los sprites 6, 7 y 8
	call 0004dh		;adac   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;adaf
	ld hl,01b1ch		;adb0
	call 0004dh		;adb3   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;adb6
	ld hl,01b20h		;adb7
	call 0004dh		;adba   ; BIOS WRTVRM - Writes data in VRAM
	pop af			;adbd
	ld a,000h		;adbe   ; El dibujo de cada sprite
	ld hl,01b02h		;adc0   ; Un fallo: escribe en la RAM, 0x1B02, y no en la VRAM. Ahi esta la ROM: no hace nada
dibujo_y_color:
	ld (hl),a			;adc3
	inc hl			;adc4
	ld (hl),00fh		;adc5   ; Blanco
	inc hl			;adc7
	inc hl			;adc8
	inc hl			;adc9
	add a,004h		;adca   ; Cuatro casillas por sprite
	cp 024h		;adcc   ; Los nueve
	jr nz,dibujo_y_color		;adce
	pop af			;add0
	pop de			;add1
	ret			;add2
sube_una_fila:		; Cinco casillas de la figura a los dibujos de sprite, saltando de 16 en 16
	ld a,005h		;add3   ; Cinco casillas
L_ADD5:
	push af			;add5   ; Una casilla
	ld bc,00008h		;add6   ; 8 bytes
	push hl			;add9
	push de			;adda
	call 0005ch		;addb   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop de			;adde
	pop hl			;addf
	ld bc,00008h		;ade0
	add hl,bc			;ade3
	ex de,hl			;ade4   ; La casilla de al lado esta 16 bytes mas alla
	add hl,bc			;ade5
	add hl,bc			;ade6
	ex de,hl			;ade7
	pop af			;ade8
	dec a			;ade9   ; Hasta las cinco
	cp 000h		;adea
	jr nz,L_ADD5		;adec
	ret			;adee

; ----------------------------------------------------------------------
; DATOS hueco: Todo 0xFF
;   0xadef..0xae00  (17 bytes)
DATA_ADEF:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adef  ................
	defb 0ffh	; adff

; ======================================================================
; CODIGO 0xae00..0xaed5  (213 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR MURCIELAGOS Y RESTOS: 5 X 3 CASILLAS =====
; ----------------------------------------------------------------------
pinta_figura_baja:		; Como 0xB300 pero sin las dos filas de arriba de la figura: 5 x 3 casillas
	push de			;ae00
	push af			;ae01
	push bc			;ae02
	add hl,hl			;ae03   ; HL por 8
	add hl,hl			;ae04
	add hl,hl			;ae05
	ld b,h			;ae06
	ld c,l			;ae07
	add hl,hl			;ae08   ; por 64
	add hl,hl			;ae09
	add hl,hl			;ae0a
	ld d,h			;ae0b
	ld e,l			;ae0c
	add hl,hl			;ae0d   ; por 128
	add hl,bc			;ae0e   ; y sumados, por 200
	add hl,de			;ae0f
	ld bc,0bd50h		;ae10   ; La figura 0, saltadas sus dos primeras filas
	add hl,bc			;ae13
	pop bc			;ae14
	push hl			;ae15
	ld h,000h		;ae16
	ld l,c			;ae18
	inc l			;ae19
	inc l			;ae1a
	add hl,hl			;ae1b   ; La fila por 256
	add hl,hl			;ae1c
	add hl,hl			;ae1d
	add hl,hl			;ae1e
	add hl,hl			;ae1f
	add hl,hl			;ae20
	add hl,hl			;ae21
	add hl,hl			;ae22
	ld a,b			;ae23   ; La columna
par_o_impar:
	cp 000h		;ae24
	jr z,en_casilla_entera		;ae26   ; Par: cae en casilla entera
	cp 001h		;ae28
	jr z,a_media_casilla		;ae2a   ; Impar: a media casilla
	dec a			;ae2c
	dec a			;ae2d
	jr par_o_impar		;ae2e
mitad_por_ocho:		; BC = la columna entre 2, por 8. Lo busca probando desde arriba
	cp 000h		;ae30
	ret z			;ae32
	dec a			;ae33
	ld c,a			;ae34   ; Se guarda el que se prueba
	add a,a			;ae35   ; El doble del que se prueba
	cp b			;ae36   ; Con el doble basta: B es par
	jr z,por_ocho		;ae37   ; Es este
	ld a,c			;ae39   ; No era: uno menos
	jr mitad_por_ocho		;ae3a
por_ocho:
	push hl			;ae3c
	ld h,000h		;ae3d
	ld l,c			;ae3f   ; El numero de casilla
	add hl,hl			;ae40   ; Por 2
	add hl,hl			;ae41   ; por 4
	add hl,hl			;ae42   ; por 8: los bytes de una casilla
	ld b,h			;ae43   ; y a BC
	ld c,l			;ae44
	pop hl			;ae45
	ret			;ae46
en_casilla_entera:
	ld a,b			;ae47
	call mitad_por_ocho		;ae48
	add hl,bc			;ae4b   ; La direccion en la pantalla
	pop de			;ae4c
	push hl			;ae4d
	ex de,hl			;ae4e
	ld a,003h		;ae4f   ; Tres filas
sube_filas_bajas:
	ld bc,00028h		;ae51   ; Cinco casillas
	ex af,af'			;ae54
	push de			;ae55
	push hl			;ae56
	call 0005ch		;ae57   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;ae5a
	pop de			;ae5b
	ld bc,00100h		;ae5c   ; La fila siguiente de la pantalla
	ex de,hl			;ae5f
	add hl,bc			;ae60
	ex de,hl			;ae61
	ld bc,00028h		;ae62   ; y de la figura
	add hl,bc			;ae65
	ex af,af'			;ae66
	dec a			;ae67
	jr nz,sube_filas_bajas		;ae68
	pop hl			;ae6a
	pop af			;ae6b
	ld bc,02000h		;ae6c   ; Los colores estan 0x2000 mas alla
	add hl,bc			;ae6f
	ex af,af'			;ae70
	ld a,003h		;ae71   ; Tres filas
colorea_filas_bajas:
	ex af,af'			;ae73
	ld bc,00028h		;ae74
	call 00056h		;ae77   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00100h		;ae7a
	add hl,bc			;ae7d
	ex af,af'			;ae7e
	dec a			;ae7f
	jr nz,colorea_filas_bajas		;ae80
	ex af,af'			;ae82
	jr fin_figura_baja		;ae83
a_media_casilla:
	dec b			;ae85   ; La casilla de su izquierda
	ld a,b			;ae86
	call mitad_por_ocho		;ae87
	add hl,bc			;ae8a
	pop de			;ae8b
	push hl			;ae8c
	ld a,003h		;ae8d   ; Tres filas
fila_a_media_casilla:
	push af			;ae8f
	ld a,028h		;ae90   ; Los 40 bytes de cinco casillas
byte_a_media_casilla:
	ex af,af'			;ae92
	call 0004ah		;ae93   ; BIOS RDVRM - Reads the content of VRAM | Lo que hay en la pantalla
	and 0f0h		;ae96   ; Se respeta su mitad izquierda
	ex de,hl			;ae98
	ld b,(hl)			;ae99
	rld		;ae9a   ; RLD: la mitad izquierda del dibujo se queda junto a ella
	ld c,(hl)			;ae9c
	ld (hl),b			;ae9d   ; y la figura se deja como estaba
	ex de,hl			;ae9e
	call 0004dh		;ae9f   ; BIOS WRTVRM - Writes data in VRAM
	ld a,c			;aea2   ; La otra mitad
	ld bc,00008h		;aea3   ; a la casilla de al lado
	add hl,bc			;aea6
	call 0004dh		;aea7   ; BIOS WRTVRM - Writes data in VRAM
	dec bc			;aeaa   ; Vuelve a la primera, un byte mas abajo
	sbc hl,bc		;aeab
	inc de			;aead
	ex af,af'			;aeae
	dec a			;aeaf
	jr nz,byte_a_media_casilla		;aeb0
	ld bc,000d8h		;aeb2   ; La fila siguiente
	add hl,bc			;aeb5
	pop af			;aeb6
	dec a			;aeb7
	jr nz,fila_a_media_casilla		;aeb8
	pop hl			;aeba
	pop af			;aebb
	ld bc,02000h		;aebc   ; Los colores
	add hl,bc			;aebf
	ex af,af'			;aec0
	ld a,003h		;aec1   ; Tres filas
colorea_media_casilla:
	ex af,af'			;aec3
	ld bc,00030h		;aec4   ; Seis casillas
	call 00056h		;aec7   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00100h		;aeca
	add hl,bc			;aecd
	ex af,af'			;aece
	dec a			;aecf
	jr nz,colorea_media_casilla		;aed0
	ex af,af'			;aed2
fin_figura_baja:
	pop de			;aed3
	ret			;aed4

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xaed5..0xaf00  (43 bytes)
DATA_AED5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aed5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aee5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef5  ...........

; ======================================================================
; CODIGO 0xaf00..0xaf03  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA MUSICA =====
; ----------------------------------------------------------------------
toca_melodia:		; DE: parejas de nota y duracion
	jp prepara_melodia		;af00

; ----------------------------------------------------------------------
; DATOS tonos: El periodo de cada nota: la @ es silencio y de la A a la U,
;   tres octavas sin sostenidos, de do a si
;   0xaf03..0xaf2f  (44 bytes)
DATA_tonos:
	defw 00000h	; af03
	defw 00357h,002fah,002a7h,00281h,0023bh,001fch,001c5h	; af05
	defw 001ach,0017dh,00153h,00140h,0011dh,000feh,000e2h	; af13
	defw 000d6h,000beh,000a9h,000a0h,0008fh,0007fh,00071h	; af21

; ----------------------------------------------------------------------
; DATOS duraciones: Vueltas de espera, de la cifra 0 a la 6: 5000, 10000,
;   15000, 20000, 30000, 40000 y 60000
;   0xaf2f..0xaf3d  (14 bytes)
DATA_duraciones:
	defw 01388h,02710h,03a98h,04e20h,07530h,09c40h,0ea60h	; af2f

; ======================================================================
; CODIGO 0xaf3d..0xaf8e  (81 bytes)
; ======================================================================


prepara_melodia:
	push de			;af3d
	call 00090h		;af3e   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | En silencio
	pop de			;af41
una_nota:
	ld a,(de)			;af42   ; La nota
	cp 0fdh		;af43   ; 0xFD: se acabo
	jr nz,pone_nota		;af45
	call 00090h		;af47   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | En silencio
	ret			;af4a
pone_nota:
	push de			;af4b
	sub 040h		;af4c   ; La letra, desde la @
	add a,a			;af4e   ; Dos bytes por nota
	ld b,000h		;af4f
	ld c,a			;af51
	ld hl,0af03h		;af52
	add hl,bc			;af55
	ld e,(hl)			;af56   ; La parte baja
	ld a,000h		;af57   ; Registro 0
	call 00093h		;af59   ; BIOS WRTPSG - Writes data to PSG-register
	inc hl			;af5c
	ld e,(hl)			;af5d   ; La alta
	ld a,001h		;af5e   ; Registro 1
	call 00093h		;af60   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,0beh		;af63   ; Solo el tono del canal A
	ld a,007h		;af65   ; Registro 7
	call 00093h		;af67   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,00fh		;af6a   ; Volumen al maximo
	ld a,008h		;af6c   ; Registro 8
	call 00093h		;af6e   ; BIOS WRTPSG - Writes data to PSG-register
	pop de			;af71
	inc de			;af72
	ld a,(de)			;af73   ; La duracion
	sub 030h		;af74   ; La cifra
	add a,a			;af76   ; Dos bytes por duracion
	ld b,000h		;af77
	ld c,a			;af79
	ld hl,0af2fh		;af7a
	add hl,bc			;af7d
	ld a,(hl)			;af7e   ; En HL
	inc hl			;af7f
	ld h,(hl)			;af80
	ld l,a			;af81
espera_la_nota:		; Con la nota sonando
	ld a,h			;af82   ; Hasta que HL llegue a 0
	or l			;af83
	cp 000h		;af84   ; (or ya lo dice: sobra)
	jr z,nota_siguiente		;af86
	dec hl			;af88   ; Una vuelta menos
	jr espera_la_nota		;af89
nota_siguiente:
	inc de			;af8b
	jr una_nota		;af8c   ; Otra nota

; ----------------------------------------------------------------------
; DATOS hueco: Todo 0xFF
;   0xaf8e..0xafc0  (50 bytes)
DATA_AF8E:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af8e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af9e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afae  ................
	defb 0ffh,0ffh	; afbe

; ======================================================================
; CODIGO 0xafc0..0xafe6  (38 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DIVIDIR Y MULTIPLICAR =====
; ----------------------------------------------------------------------
divide:		; HL entre DE: el cociente en BC y el resto en HL
	push af			;afc0
	ld bc,00000h		;afc1
	ld a,d			;afc4
	or e			;afc5
	jp z,fin_de_dividir		;afc6   ; Entre 0 no se divide
	nop			;afc9   ; Tres nop
	nop			;afca
	nop			;afcb
	ld a,e			;afcc
	dec a			;afcd
	or d			;afce
	cp 000h		;afcf   ; Entre 1
	jr nz,resta_otra_vez		;afd1
	ld b,h			;afd3   ; el cociente es el mismo HL
	ld c,l			;afd4
	ld hl,00000h		;afd5
	jr fin_de_dividir		;afd8
resta_otra_vez:
	or a			;afda   ; A base de restas
	sbc hl,de		;afdb
	inc bc			;afdd
	jr z,fin_de_dividir		;afde
	jr nc,resta_otra_vez		;afe0
	add hl,de			;afe2   ; Se paso: la ultima no cuenta
	dec bc			;afe3
fin_de_dividir:
	pop af			;afe4
	ret			;afe5

; ----------------------------------------------------------------------
; DATOS hueco: Todo 0xFF
;   0xafe6..0xaff0  (10 bytes)
DATA_AFE6:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe6  ..........

; ======================================================================
; CODIGO 0xaff0..0xaffb  (11 bytes)
; ======================================================================


multiplica:		; HL por BC, a base de sumas
	ld d,h			;aff0   ; El numero que se suma
	ld e,l			;aff1
suma_otra_vez:
	dec bc			;aff2   ; Una suma menos de las que dice BC: la primera ya esta
	ld a,b			;aff3
	or c			;aff4
	cp 000h		;aff5   ; Se acabaron
	ret z			;aff7
	add hl,de			;aff8   ; Otra vez
	jr suma_otra_vez		;aff9

; ----------------------------------------------------------------------
; DATOS hueco: Todo 0xFF
;   0xaffb..0xb000  (5 bytes)
DATA_AFFB:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; affb

; ======================================================================
; CODIGO 0xb000..0xb01c  (28 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS LETRAS =====
; ----------------------------------------------------------------------
escribe_letrero:		; DE: columna, fila, letras y 0xFD; A: el color
	push hl			;b000
	push bc			;b001
	ex de,hl			;b002
	ld b,(hl)			;b003   ; La columna
	inc hl			;b004
	ld c,(hl)			;b005   ; La fila
	inc hl			;b006
	ex de,hl			;b007
una_letra:
	push af			;b008   ; Se guarda el color
	ld a,(de)			;b009   ; La letra
	cp 0fdh		;b00a   ; El final
	jr z,fin_del_letrero		;b00c
	ld h,000h		;b00e
	ld l,a			;b010   ; Su numero
	pop af			;b011
	call escribe_letra		;b012   ; La escribe y avanza una casilla
	inc de			;b015   ; La siguiente
	jr una_letra		;b016
fin_del_letrero:
	pop af			;b018
	pop bc			;b019
	pop hl			;b01a
	ret			;b01b

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xb01c..0xb020  (4 bytes)
DATA_B01C:
	defb 000h,000h,000h,000h	; b01c

; ======================================================================
; CODIGO 0xb020..0xb0b8  (152 bytes)
; ======================================================================


escribe_letra:		; La letra L en la columna B (medias casillas) y la fila C, del color A. B avanza dos
	push de			;b020
	push bc			;b021
	push af			;b022
	or a			;b023
	ld de,00020h		;b024   ; La primera es el espacio
	sbc hl,de		;b027
	add hl,hl			;b029   ; Por 8
	add hl,hl			;b02a
	add hl,hl			;b02b
	ld de,0b0c0h		;b02c   ; Las letras
	add hl,de			;b02f
	push hl			;b030
	ld h,000h		;b031
	ld l,c			;b033
	add hl,hl			;b034   ; La fila por 256
	add hl,hl			;b035
	add hl,hl			;b036
	add hl,hl			;b037
	add hl,hl			;b038
	add hl,hl			;b039
	add hl,hl			;b03a
	add hl,hl			;b03b
	ld a,b			;b03c
letra_par_o_impar:
	cp 000h		;b03d
	jr z,letra_entera		;b03f   ; Par: cae en casilla entera
	cp 001h		;b041
	jr z,letra_a_media_casilla		;b043   ; Impar: a media casilla
	dec a			;b045
	dec a			;b046
	jr letra_par_o_impar		;b047
mitad_por_ocho_letra:		; BC = la columna entre 2, por 8
	cp 000h		;b049
	ret z			;b04b
	dec a			;b04c
	ld c,a			;b04d   ; Se guarda el que se prueba
	add a,a			;b04e   ; El doble del que se prueba. Fallo: con la columna 0 sale en 0xB04B sin poner BC, y la letra se corre C lineas
	cp b			;b04f   ; Con el doble basta: B es par
	jr z,por_ocho_letra		;b050   ; Es este
	ld a,c			;b052   ; No era: uno menos
	jr mitad_por_ocho_letra		;b053
por_ocho_letra:
	push hl			;b055
	ld h,000h		;b056
	ld l,c			;b058   ; El numero de casilla
	add hl,hl			;b059   ; Por 2
	add hl,hl			;b05a   ; por 4
	add hl,hl			;b05b   ; por 8: los bytes de una casilla
	ld b,h			;b05c   ; y a BC
	ld c,l			;b05d
	pop hl			;b05e
	ret			;b05f
letra_entera:
	ld a,b			;b060
	call mitad_por_ocho_letra		;b061
	add hl,bc			;b064
	pop de			;b065
	push hl			;b066
	ex de,hl			;b067
	ld bc,00008h		;b068
	call 0005ch		;b06b   ; BIOS LDIRVM - Block transfers to VRAM from memory | Los 8 bytes, tal cual
	pop hl			;b06e
	pop af			;b06f
	ld bc,02000h		;b070   ; Los colores estan 0x2000 mas alla
	add hl,bc			;b073
	ld bc,00008h		;b074
	call 00056h		;b077   ; BIOS FILVRM - Fills VRAM with value
	jr letra_siguiente		;b07a
letra_a_media_casilla:
	dec b			;b07c
	ld a,b			;b07d
	call mitad_por_ocho_letra		;b07e
	add hl,bc			;b081
	pop de			;b082
	push hl			;b083
	ld a,008h		;b084   ; 8 bytes
byte_de_la_letra:
	ex af,af'			;b086
	call 0004ah		;b087   ; BIOS RDVRM - Reads the content of VRAM | Lo que hay en la pantalla
	and 0f0h		;b08a   ; Se respeta su mitad izquierda
	ex de,hl			;b08c
	ld b,(hl)			;b08d
	rld		;b08e   ; RLD: la mitad izquierda de la letra se queda junto a ella
	ld c,(hl)			;b090
	ld (hl),b			;b091   ; y la letra se deja como estaba
	ex de,hl			;b092
	call 0004dh		;b093   ; BIOS WRTVRM - Writes data in VRAM
	ld a,c			;b096   ; La otra mitad
	ld bc,00008h		;b097   ; a la casilla de al lado
	add hl,bc			;b09a
	call 0004dh		;b09b   ; BIOS WRTVRM - Writes data in VRAM
	dec bc			;b09e   ; Vuelve a la primera, un byte mas abajo
	or a			;b09f
	sbc hl,bc		;b0a0
	inc de			;b0a2
	ex af,af'			;b0a3
	dec a			;b0a4
	jr nz,byte_de_la_letra		;b0a5
	pop hl			;b0a7
	pop af			;b0a8
	ld bc,02000h		;b0a9   ; Los colores
	add hl,bc			;b0ac
	ld bc,00010h		;b0ad   ; de las dos casillas
	call 00056h		;b0b0   ; BIOS FILVRM - Fills VRAM with value
letra_siguiente:
	pop bc			;b0b3
	inc b			;b0b4   ; Una casilla a la derecha
	inc b			;b0b5
	pop de			;b0b6
	ret			;b0b7

; ----------------------------------------------------------------------
; DATOS resto: Una copia de la letra 0x23 que quedo delante. Nadie la lee
;   0xb0b8..0xb0c0  (8 bytes)
DATA_resto:
	defb 000h,010h,0feh,010h,0feh,010h,010h,010h	; b0b8  ........

; ----------------------------------------------------------------------
; DATOS letras: 72 de 8 x 8, del espacio al 0x67. La 0x23, 0x24 y 0x25 son キ,
;   カ y ク; la 0x5C, un hombrecito que ningun texto usa; de la 0x60 a la 0x67,
;   los trozos de la barra
;   0xb0c0..0xb300  (576 bytes)
DATA_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b0c0  ........
	defb 000h,018h,018h,018h,018h,018h,000h,018h	; b0c8  ........
	defb 000h,028h,028h,000h,000h,000h,000h,000h	; b0d0  .((.....
	defb 000h,010h,0feh,010h,0feh,010h,010h,010h	; b0d8  ........
	defb 000h,010h,0feh,012h,012h,022h,042h,082h	; b0e0  ....."B.
	defb 000h,03eh,042h,082h,002h,004h,008h,010h	; b0e8  .>B.....
	defb 000h,038h,044h,028h,010h,02ah,044h,03ah	; b0f0  .8D(.*D:
	defb 000h,010h,010h,020h,000h,000h,000h,000h	; b0f8  ... ....
	defb 000h,00ch,018h,030h,030h,030h,018h,00ch	; b100  ...000..
	defb 000h,060h,030h,018h,018h,018h,030h,060h	; b108  .`0...0`
	defb 000h,010h,054h,038h,07ch,038h,054h,010h	; b110  ..T8|8T.
	defb 000h,010h,010h,010h,07ch,010h,010h,010h	; b118  ....|...
	defb 000h,000h,000h,000h,000h,010h,010h,020h	; b120  ....... 
	defb 000h,000h,000h,000h,07ch,000h,000h,000h	; b128  ....|...
	defb 000h,000h,000h,000h,000h,000h,018h,018h	; b130  ........
	defb 000h,000h,004h,008h,010h,020h,040h,000h	; b138  ..... @.
	defb 000h,03ch,066h,06eh,076h,066h,066h,03ch	; b140  .<fnvff<
	defb 000h,018h,038h,018h,018h,018h,018h,03ch	; b148  ..8....<
	defb 000h,03ch,066h,006h,00ch,018h,032h,07eh	; b150  .<f...2~
	defb 000h,03ch,066h,006h,01ch,006h,066h,03ch	; b158  .<f...f<
	defb 000h,06ch,06ch,06ch,06ch,07eh,00ch,00ch	; b160  .llll~..
	defb 000h,07eh,060h,07ch,006h,006h,066h,03ch	; b168  .~`|..f<
	defb 000h,03ch,066h,060h,07ch,066h,066h,03ch	; b170  .<f`|ff<
	defb 000h,07eh,046h,00ch,018h,018h,018h,018h	; b178  .~F.....
	defb 000h,03ch,066h,066h,03ch,066h,066h,03ch	; b180  .<ff<ff<
	defb 000h,03ch,066h,066h,03eh,006h,066h,03ch	; b188  .<ff>.f<
	defb 000h,000h,010h,000h,000h,000h,010h,000h	; b190  ........
	defb 000h,000h,010h,000h,000h,010h,010h,020h	; b198  ....... 
	defb 000h,00ch,018h,030h,060h,030h,018h,00ch	; b1a0  ...0`0..
	defb 000h,000h,000h,07ch,000h,07ch,000h,000h	; b1a8  ...|.|..
	defb 000h,060h,030h,018h,00ch,018h,030h,060h	; b1b0  .`0...0`
	defb 000h,03ch,066h,006h,00ch,018h,000h,018h	; b1b8  .<f.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b1c0  ........
	defb 000h,07ch,0c6h,0c6h,0c6h,0feh,0c6h,0c6h	; b1c8  .|......
	defb 000h,0fch,066h,066h,07ch,066h,066h,0fch	; b1d0  ..ff|ff.
	defb 000h,07ch,0c6h,0c6h,0c0h,0c6h,0c6h,07ch	; b1d8  .|.....|
	defb 000h,0fch,066h,066h,066h,066h,066h,0fch	; b1e0  ..fffff.
	defb 000h,0feh,062h,060h,07ch,060h,062h,0feh	; b1e8  ..b`|`b.
	defb 000h,0feh,062h,060h,07ch,060h,060h,0f0h	; b1f0  ..b`|``.
	defb 000h,07ch,0c6h,0c6h,0c0h,0ceh,0c6h,07eh	; b1f8  .|.....~
	defb 000h,0c6h,0c6h,0c6h,0feh,0c6h,0c6h,0c6h	; b200  ........
	defb 000h,03ch,018h,018h,018h,018h,018h,03ch	; b208  .<.....<
	defb 000h,01eh,00ch,00ch,00ch,00ch,0cch,078h	; b210  .......x
	defb 000h,0c6h,0cch,0d8h,0f0h,0f8h,0cch,0c6h	; b218  ........
	defb 000h,0f0h,060h,060h,060h,060h,062h,0feh	; b220  ..````b.
	defb 000h,0c6h,0eeh,0feh,0d6h,0c6h,0c6h,0c6h	; b228  ........
	defb 000h,0c6h,0e6h,0d6h,0ceh,0c6h,0c6h,0c6h	; b230  ........
	defb 000h,07ch,0c6h,0c6h,0c6h,0c6h,0c6h,07ch	; b238  .|.....|
	defb 000h,0fch,066h,066h,07ch,060h,060h,0f0h	; b240  ..ff|``.
	defb 000h,07ch,0c6h,0c6h,0c6h,0deh,0e6h,07fh	; b248  .|......
	defb 000h,0fch,066h,066h,07ch,06ch,066h,0f6h	; b250  ..ff|lf.
	defb 000h,07ch,0c6h,0c0h,07ch,006h,0c6h,07ch	; b258  .|..|..|
	defb 000h,07eh,018h,018h,018h,018h,018h,018h	; b260  .~......
	defb 000h,0c6h,0c6h,0c6h,0c6h,0c6h,0c6h,07ch	; b268  .......|
	defb 000h,0c6h,0c6h,0c6h,0c6h,06ch,038h,010h	; b270  .....l8.
	defb 000h,0c6h,0c6h,0c6h,0d6h,0feh,0eeh,044h	; b278  .......D
	defb 000h,0c6h,06ch,038h,010h,038h,06ch,0c6h	; b280  ..l8.8l.
	defb 000h,0c3h,066h,03ch,018h,018h,018h,03ch	; b288  ..f<...<
	defb 000h,0feh,08ch,018h,030h,060h,0c2h,0feh	; b290  ....0`..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b298  ........
	defb 000h,030h,030h,07eh,0b0h,030h,048h,088h	; b2a0  .00~.0H.
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h	; b2a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh	; b2b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b2b8  ........
	defb 000h,080h,080h,080h,080h,080h,080h,080h	; b2c0  ........
	defb 000h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h	; b2c8  ........
	defb 000h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h,0e0h	; b2d0  ........
	defb 000h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h,0f0h	; b2d8  ........
	defb 000h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h,0f8h	; b2e0  ........
	defb 000h,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; b2e8  ........
	defb 000h,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; b2f0  ........
	defb 000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2f8  ........

; ======================================================================
; CODIGO 0xb300..0xb3d3  (211 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR FIGURAS: 5 X 5 CASILLAS =====
; ----------------------------------------------------------------------
pinta_figura:		; HL: la figura; B: la columna en medias casillas; C: la fila; A: el color
	push de			;b300
	push af			;b301
	push bc			;b302
	add hl,hl			;b303   ; HL por 8
	add hl,hl			;b304
	add hl,hl			;b305
	ld b,h			;b306
	ld c,l			;b307
	add hl,hl			;b308   ; por 64
	add hl,hl			;b309
	add hl,hl			;b30a
	ld d,h			;b30b
	ld e,l			;b30c
	add hl,hl			;b30d   ; por 128
	add hl,bc			;b30e   ; y sumados, por 200: lo que ocupa una figura
	add hl,de			;b30f
	ld bc,0bd00h		;b310   ; La figura 0
	add hl,bc			;b313
	pop bc			;b314
	push hl			;b315
	ld h,000h		;b316
	ld l,c			;b318
	add hl,hl			;b319   ; La fila por 256
	add hl,hl			;b31a
	add hl,hl			;b31b
	add hl,hl			;b31c
	add hl,hl			;b31d
	add hl,hl			;b31e
	add hl,hl			;b31f
	add hl,hl			;b320
	ld a,b			;b321   ; La columna
figura_par_o_impar:
	cp 000h		;b322
	jr z,figura_entera		;b324   ; Par: cae en casilla entera
	cp 001h		;b326
	jr z,figura_a_media_casilla		;b328   ; Impar: a media casilla
	dec a			;b32a
	dec a			;b32b
	jr figura_par_o_impar		;b32c
mitad_por_ocho_figura:		; BC = la columna entre 2, por 8
	cp 000h		;b32e
	ret z			;b330
	dec a			;b331
	ld c,a			;b332   ; Se guarda el que se prueba
	add a,a			;b333   ; El doble del que se prueba
	cp b			;b334   ; Con el doble basta: B es par
	jr z,por_ocho_figura		;b335   ; Es este
	ld a,c			;b337   ; No era: uno menos
	jr mitad_por_ocho_figura		;b338
por_ocho_figura:
	push hl			;b33a
	ld h,000h		;b33b
	ld l,c			;b33d   ; El numero de casilla
	add hl,hl			;b33e   ; Por 2
	add hl,hl			;b33f   ; por 4
	add hl,hl			;b340   ; por 8: los bytes de una casilla
	ld b,h			;b341   ; y a BC
	ld c,l			;b342
	pop hl			;b343
	ret			;b344
figura_entera:
	ld a,b			;b345
	call mitad_por_ocho_figura		;b346
	add hl,bc			;b349   ; La direccion en la pantalla
	pop de			;b34a
	push hl			;b34b
	ex de,hl			;b34c
	ld a,005h		;b34d   ; Cinco filas
sube_filas:
	ld bc,00028h		;b34f   ; Cinco casillas
	ex af,af'			;b352
	push de			;b353
	push hl			;b354
	call 0005ch		;b355   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;b358
	pop de			;b359
	ld bc,00100h		;b35a   ; La fila siguiente de la pantalla
	ex de,hl			;b35d
	add hl,bc			;b35e
	ex de,hl			;b35f
	ld bc,00028h		;b360   ; y de la figura
	add hl,bc			;b363
	ex af,af'			;b364
	dec a			;b365
	jr nz,sube_filas		;b366
	pop hl			;b368
	pop af			;b369
	ld bc,02000h		;b36a   ; Los colores estan 0x2000 mas alla
	add hl,bc			;b36d
	ex af,af'			;b36e
	ld a,005h		;b36f   ; Cinco filas
colorea_filas:
	ex af,af'			;b371
	ld bc,00028h		;b372
	call 00056h		;b375   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00100h		;b378
	add hl,bc			;b37b
	ex af,af'			;b37c
	dec a			;b37d
	jr nz,colorea_filas		;b37e
	ex af,af'			;b380
	jr fin_figura		;b381
figura_a_media_casilla:
	dec b			;b383   ; La casilla de su izquierda
	ld a,b			;b384
	call mitad_por_ocho_figura		;b385
	add hl,bc			;b388
	pop de			;b389
	push hl			;b38a
	ld a,005h		;b38b   ; Cinco filas
fila_de_la_figura:
	push af			;b38d
	ld a,028h		;b38e   ; Los 40 bytes de cinco casillas
byte_de_la_figura:
	ex af,af'			;b390
	call 0004ah		;b391   ; BIOS RDVRM - Reads the content of VRAM | Lo que hay en la pantalla
	and 0f0h		;b394   ; Se respeta su mitad izquierda
	ex de,hl			;b396
	ld b,(hl)			;b397
	rld		;b398   ; RLD: la mitad izquierda del dibujo se queda junto a ella
	ld c,(hl)			;b39a
	ld (hl),b			;b39b   ; y la figura se deja como estaba
	ex de,hl			;b39c
	call 0004dh		;b39d   ; BIOS WRTVRM - Writes data in VRAM
	ld a,c			;b3a0   ; La otra mitad
	ld bc,00008h		;b3a1   ; a la casilla de al lado
	add hl,bc			;b3a4
	call 0004dh		;b3a5   ; BIOS WRTVRM - Writes data in VRAM
	dec bc			;b3a8   ; Vuelve a la primera, un byte mas abajo
	sbc hl,bc		;b3a9
	inc de			;b3ab
	ex af,af'			;b3ac
	dec a			;b3ad
	jr nz,byte_de_la_figura		;b3ae
	ld bc,000d8h		;b3b0   ; La fila siguiente
	add hl,bc			;b3b3
	pop af			;b3b4
	dec a			;b3b5
	jr nz,fila_de_la_figura		;b3b6
	pop hl			;b3b8
	pop af			;b3b9
	ld bc,02000h		;b3ba   ; Los colores
	add hl,bc			;b3bd
	ex af,af'			;b3be
	ld a,005h		;b3bf   ; Cinco filas
colorea_figura_media:
	ex af,af'			;b3c1
	ld bc,00030h		;b3c2   ; Seis casillas
	call 00056h		;b3c5   ; BIOS FILVRM - Fills VRAM with value
	ld bc,00100h		;b3c8
	add hl,bc			;b3cb
	ex af,af'			;b3cc
	dec a			;b3cd
	jr nz,colorea_figura_media		;b3ce
	ex af,af'			;b3d0
fin_figura:
	pop de			;b3d1
	ret			;b3d2

; ----------------------------------------------------------------------
; DATOS hueco: Todo 0xFF
;   0xb3d3..0xb3e0  (13 bytes)
DATA_B3D3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3d3  .............

; ======================================================================
; CODIGO 0xb3e0..0xb3e2  (2 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS RAYAS DE LA CUEVA =====
; ----------------------------------------------------------------------
pinta_cueva:		; DE: por donde va
	jr $+42		;b3e0

; ----------------------------------------------------------------------
; DATOS rayas: Media casilla cada una: bajando por la izquierda, por la
;   derecha, y subiendo por la izquierda y por la derecha
;   0xb3e2..0xb402  (32 bytes)
DATA_rayas:
	defb 080h,080h,040h,040h,020h,020h,010h,010h	; b3e2  ..@@  ..
	defb 008h,008h,004h,004h,002h,002h,001h,001h	; b3ea  ........
	defb 010h,010h,020h,020h,040h,040h,080h,080h	; b3f2  ..  @@..
	defb 001h,001h,002h,002h,004h,004h,008h,008h	; b3fa  ........

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xb402..0xb40a  (8 bytes)
DATA_B402:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; b402  ........

; ======================================================================
; CODIGO 0xb40a..0xb475  (107 bytes)
; ======================================================================


pinta_rayas:		; Las filas 2 a 8 de la pantalla, enteras en cada paso
	push af			;b40a
	push bc			;b40b
	push hl			;b40c
	ex de,hl			;b40d
	ld de,0b508h		;b40e   ; El plano: una media casilla por byte
	add hl,de			;b411
	ex de,hl			;b412
	ld hl,00200h		;b413   ; La fila 2
una_casilla:
	ld a,(de)			;b416   ; La mitad izquierda
	ld bc,00008h		;b417   ; 8 bytes
	or a			;b41a
	jr nz,raya_izquierda		;b41b
	call 00056h		;b41d   ; BIOS FILVRM - Fills VRAM with value | Nada: la casilla se borra
	jr mitad_derecha		;b420
raya_izquierda:
	push hl			;b422
	push de			;b423
	ex de,hl			;b424
	cp 001h		;b425   ; 1 sube, 2 baja
	jr z,raya_izquierda_sube		;b427
	ld hl,0b3e2h		;b429   ; Baja
	jr sube_raya_izquierda		;b42c
raya_izquierda_sube:
	ld hl,0b3f2h		;b42e
sube_raya_izquierda:
	call 0005ch		;b431   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ex de,hl			;b434
	pop de			;b435
	pop hl			;b436
mitad_derecha:
	inc de			;b437
	ld a,(de)			;b438   ; Que raya lleva
	or a			;b439
	jr nz,raya_derecha		;b43a   ; Nada: se queda como esta
	ld bc,00008h		;b43c   ; La casilla siguiente
	add hl,bc			;b43f
	jr casilla_siguiente		;b440
raya_derecha:
	ld b,008h		;b442   ; 8 bytes
	push de			;b444
	cp 001h		;b445
	jr z,raya_derecha_sube		;b447
	ld de,0b3eah		;b449   ; Baja
	jr mezcla_raya_derecha		;b44c
raya_derecha_sube:
	ld de,0b3fah		;b44e
mezcla_raya_derecha:
	call 0004ah		;b451   ; BIOS RDVRM - Reads the content of VRAM | Lo que ya hay
	ld c,a			;b454
	ld a,(de)			;b455
	or c			;b456   ; mas la raya
	call 0004dh		;b457   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;b45a
	inc de			;b45b
	djnz mezcla_raya_derecha		;b45c
	pop de			;b45e
casilla_siguiente:
	inc de			;b45f   ; El byte de plano siguiente
	ld a,h			;b460
	cp 009h		;b461   ; Hasta la fila 9
	jr z,fin_de_las_rayas		;b463
	ld a,l			;b465
	or a			;b466   ; La fila no ha acabado
	jr nz,una_casilla		;b467
	ex de,hl			;b469
	ld bc,000e2h		;b46a   ; 290 medias casillas por fila: 64 en pantalla y otras 226
	add hl,bc			;b46d
	ex de,hl			;b46e
	jr una_casilla		;b46f
fin_de_las_rayas:
	pop hl			;b471
	pop bc			;b472
	pop af			;b473
	ret			;b474

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xb475..0xb480  (11 bytes)
DATA_B475:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b475  ...........

; ======================================================================
; CODIGO 0xb480..0xb483  (3 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL AZAR =====
; ----------------------------------------------------------------------
azar:		; HL: cuantos. Devuelve en HL uno, de 0 a HL menos 1
	jp azar_siguiente		;b480

; ----------------------------------------------------------------------
; DATOS semilla: La cinta trae 0x6431 y nada la cambia al empezar
;   0xb483..0xb485  (2 bytes)
DATA_semilla:
	defw 06431h	; b483

; ======================================================================
; CODIGO 0xb485..0xb4da  (85 bytes)
; ======================================================================


azar_siguiente:
	push hl			;b485
	ld hl,(0b483h)		;b486
	ld de,03d09h		;b489   ; 15625
	call multiplica_rapido		;b48c   ; La semilla por 15625
	dec hl			;b48f   ; menos uno
	ld (0b483h),hl		;b490
	ld l,h			;b493   ; Su byte alto, de 0 a 255
	ld h,000h		;b494
	pop de			;b496
	ld a,d			;b497
	or e			;b498   ; Con 0
	jr nz,azar_escala		;b499
	ld (0b483h),de		;b49b   ; la semilla vuelve a empezar. Nadie lo pide
azar_escala:
	call multiplica_rapido		;b49f   ; por cuantos
	ld l,h			;b4a2   ; y entre 256
	ld h,000h		;b4a3
	ret			;b4a5
multiplica_rapido:		; HL por DE en HL, bit a bit
	ld b,h			;b4a6
	ld c,l			;b4a7
	ld hl,00000h		;b4a8
	ld a,d			;b4ab
	or a			;b4ac   ; Sin parte alta, solo la baja
	call nz,ocho_bits		;b4ad
	ld a,e			;b4b0   ; La parte baja
ocho_bits:		; Los ocho bits de A, uno detras de otro
	add hl,hl			;b4b1
	rla			;b4b2   ; Un bit
	jr nc,L_B4B6		;b4b3
	add hl,bc			;b4b5
L_B4B6:
	add hl,hl			;b4b6
	rla			;b4b7   ; Otro
	jr nc,L_B4BB		;b4b8
	add hl,bc			;b4ba
L_B4BB:
	add hl,hl			;b4bb
	rla			;b4bc   ; Otro
	jr nc,L_B4C0		;b4bd
	add hl,bc			;b4bf
L_B4C0:
	add hl,hl			;b4c0
	rla			;b4c1   ; Otro
	jr nc,L_B4C5		;b4c2
	add hl,bc			;b4c4
L_B4C5:
	add hl,hl			;b4c5
	rla			;b4c6   ; Otro
	jr nc,L_B4CA		;b4c7
	add hl,bc			;b4c9
L_B4CA:
	add hl,hl			;b4ca
	rla			;b4cb   ; Otro
	jr nc,L_B4CF		;b4cc
	add hl,bc			;b4ce
L_B4CF:
	add hl,hl			;b4cf
	rla			;b4d0   ; Otro
	jr nc,L_B4D4		;b4d1
	add hl,bc			;b4d3
L_B4D4:
	add hl,hl			;b4d4
	rla			;b4d5   ; El ultimo
	jr nc,L_B4D9		;b4d6
	add hl,bc			;b4d8
L_B4D9:
	ret			;b4d9

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xb4da..0xb4de  (4 bytes)
DATA_B4DA:
	defb 000h,000h,000h,000h	; b4da

; ----------------------------------------------------------------------
; DATOS plano_de_la_cueva: Siete filas de 290 medias casillas, desde 42 pasos
;   antes de la orilla: 0 nada, 1 una raya que sube, 2 una que baja. En 0x94A7
;   se deja de pintar antes de que se acabe
;   0xb4de..0xbce5  (2055 bytes)

; ----------------------------------------------------------------------
; ===== EL PLANO DE LA CUEVA =====
; ----------------------------------------------------------------------
DATA_plano_de_la_cueva:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b4fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b50e  ................
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b51e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b52e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b53e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b54e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b55e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h	; b56e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b57e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b58e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b59e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5be  ................
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b5fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b60e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b61e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b62e  ................
	defb 000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b63e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b64e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b65e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,001h,002h,001h	; b66e  ................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b67e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; b68e  ................
	defb 002h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h	; b69e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6be  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6de  ................
	defb 000h,001h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b70e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b71e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b72e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b73e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b74e  ................
	defb 000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b75e  ................
	defb 000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h	; b76e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b77e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h	; b78e  ................
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h	; b79e  ................
	defb 001h,002h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,001h,000h	; b7ae  ................
	defb 000h,000h,000h,002h,001h,000h,000h,002h,000h,000h,000h,000h,000h,000h,001h,000h	; b7be  ................
	defb 000h,002h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7de  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b7fe  ................
	defb 000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b80e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b81e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b82e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b83e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b84e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b85e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b86e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h	; b87e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,002h,000h,000h,000h,000h,000h	; b88e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h,000h,000h,000h	; b89e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; b8ae  ................
	defb 000h,000h,000h,000h,002h,001h,002h,000h,000h,000h,000h,000h,002h,000h,002h,000h	; b8be  ................
	defb 000h,000h,002h,000h,000h,000h,002h,000h,000h,001h,002h,001h,002h,001h,000h,000h	; b8ce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h	; b8de  ................
	defb 002h,001h,002h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,001h,002h,001h	; b8ee  ................
	defb 002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8fe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h	; b90e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h	; b91e  ................
	defb 002h,001h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b92e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b93e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b94e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b95e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b96e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b97e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b98e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h	; b99e  ................
	defb 001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,002h,000h,000h	; b9ae  ................
	defb 000h,000h,000h,000h,000h,000h,001h,002h,001h,000h,000h,002h,000h,000h,000h,000h	; b9be  ................
	defb 000h,000h,000h,000h,001h,002h,001h,002h,000h,000h,000h,000h,001h,002h,001h,002h	; b9ce  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,001h,000h	; b9de  ................
	defb 001h,000h,000h,000h,001h,000h,000h,000h,000h,002h,001h,000h,000h,000h,000h,000h	; b9ee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h	; b9fe  ................
	defb 000h,000h,000h,000h,001h,000h,000h,002h,001h,002h,000h,000h,000h,000h,001h,000h	; ba0e  ................
	defb 000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba1e  ................
	defb 001h,002h,001h,002h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,002h	; ba2e  ................
	defb 000h,000h,000h,000h,000h,000h,001h,002h,000h,000h,000h,000h,001h,002h,000h,000h	; ba3e  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba4e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba5e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba6e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba7e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba9e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h,000h,001h	; babe  ................
	defb 002h,001h,000h,000h,002h,001h,002h,001h,002h,000h,000h,001h,000h,000h,000h,000h	; bace  ................
	defb 002h,001h,002h,001h,002h,000h,000h,001h,000h,000h,000h,000h,000h,001h,000h,001h	; bade  ................
	defb 002h,001h,002h,000h,000h,001h,000h,000h,000h,000h,002h,001h,002h,001h,000h,000h	; baee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,001h	; bafe  ................
	defb 000h,000h,002h,001h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb0e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; bb1e  ................
	defb 000h,001h,002h,001h,002h,001h,000h,000h,000h,000h,000h,000h,002h,000h,000h,001h	; bb2e  ................
	defb 000h,000h,000h,000h,000h,001h,000h,001h,002h,000h,000h,000h,000h,001h,002h,000h	; bb3e  ................
	defb 000h,000h,002h,000h,000h,000h,002h,001h,002h,000h,000h,000h,000h,000h,002h,000h	; bb4e  ................
	defb 000h,001h,000h,001h,002h,001h,002h,001h,000h,000h,002h,000h,000h,001h,000h,000h	; bb5e  ................
	defb 002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb6e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb7e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bb9e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbbe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bbce  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,001h,002h,001h,002h	; bbde  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,001h,000h,000h,000h	; bbee  ................
	defb 000h,000h,000h,000h,000h,000h,000h,002h,001h,000h,000h,000h,000h,000h,000h,002h	; bbfe  ................
	defb 001h,000h,000h,000h,000h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc0e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; bc1e  ................
	defb 001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc2e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; bc3e  ................
	defb 001h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h	; bc4e  ................
	defb 001h,000h,000h,000h,000h,000h,000h,002h,001h,000h,000h,002h,001h,002h,001h,000h	; bc5e  ................
	defb 000h,002h,001h,002h,001h,000h,000h,000h,000h,000h,000h,002h,001h,002h,001h,002h	; bc6e  ................
	defb 001h,000h,000h,002h,001h,000h,000h,000h,000h,000h,000h,000h,000h,002h,001h,000h	; bc7e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc8e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bc9e  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcae  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcbe  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcce  ................
	defb 000h,000h,000h,000h,000h,000h,000h	; bcde

; ----------------------------------------------------------------------
; DATOS hueco: Ceros
;   0xbce5..0xbd00  (27 bytes)
DATA_BCE5:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bce5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bcf5  ...........

; ----------------------------------------------------------------------
; DATOS figuras: 69 de 40 x 40: 5 filas de 5 casillas. 0 vacia; 0x01 a 0x15
;   Jackie; 0x16 a 0x23 piratas mirando a la izquierda; 0x24 a 0x31 a la
;   derecha; 0x32 a 0x3F el jefe; 0x40 y 0x41 el murcielago; 0x42 a 0x44 la
;   barca
;   0xbd00..0xf2e8  (13800 bytes)

; ----------------------------------------------------------------------
; ===== LAS FIGURAS =====
; ----------------------------------------------------------------------
DATA_figuras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bd98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bda0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bda8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdd0  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; bdd8  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bde0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bde8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bdf0  ........
	defb 000h,000h,000h,000h,000h,000h,002h,002h	; bdf8  ........
	defb 078h,07ch,0fch,0bch,0beh,0deh,0deh,0dfh	; be00  x|......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be18  ........
	defb 003h,003h,003h,003h,003h,001h,001h,001h	; be20  ........
	defb 0dfh,06fh,077h,003h,07dh,07ch,07ch,0fch	; be28  .ow.}||.
	defb 000h,0c0h,0e0h,0e0h,0d0h,0b8h,038h,000h	; be30  ......8.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be40  ........
	defb 000h,000h,001h,001h,001h,003h,003h,007h	; be48  ........
	defb 0feh,0fah,0fbh,0f7h,0f7h,0f7h,0efh,0efh	; be50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be68  ........
	defb 007h,00fh,01fh,01fh,03eh,068h,03fh,01fh	; be70  ....>h?.
	defb 0dfh,0dfh,09fh,01fh,01fh,00eh,01fh,01fh	; be78  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h	; be80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; be98  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; bea0  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bea8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; beb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; beb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bec0  ........
	defb 078h,0fch,0fch,0feh,0fah,0fah,0fah,0fah	; bec8  x.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bed0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bed8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bee0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bee8  ........
	defb 0fah,07ah,078h,07ch,03ch,03ch,040h,058h	; bef0  .zx|<<@X
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bef8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf10  ........
	defb 01ch,020h,032h,03eh,03eh,07ch,07ch,07ch	; bf18  . 2>>|||
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf30  ........
	defb 000h,000h,000h,000h,000h,001h,001h,000h	; bf38  ........
	defb 07ch,0f8h,0f8h,0f8h,0e0h,0e0h,0f8h,038h	; bf40  |......8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf60  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; bf68  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf80  ........
	defb 000h,000h,000h,000h,001h,001h,003h,003h	; bf88  ........
	defb 078h,07ch,0fch,0f4h,0f6h,0f6h,0eeh,0ceh	; bf90  x|......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bf98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bfa0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bfa8  ........
	defb 003h,003h,003h,003h,003h,000h,003h,003h	; bfb0  ........
	defb 0deh,0dch,0ddh,081h,09dh,03ch,0bch,07ch	; bfb8  .....<.|
	defb 000h,0c0h,0e0h,0e0h,0d0h,0b8h,038h,000h	; bfc0  ......8.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bfc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bfd0  ........
	defb 000h,000h,001h,001h,001h,003h,003h,007h	; bfd8  ........
	defb 0feh,0beh,0bfh,09fh,0dfh,0dfh,0dfh,0dfh	; bfe0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bfe8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bff0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; bff8  ........
	defb 007h,00fh,01fh,01fh,03eh,068h,03fh,01fh	; c000  ....>h?.
	defb 0dfh,0dfh,09fh,01fh,01fh,00eh,01fh,01fh	; c008  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h	; c010  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c018  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c020  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c028  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; c030  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c038  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c040  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c048  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c050  ........
	defb 078h,0fch,0fch,0feh,0fah,0fah,0fah,0fah	; c058  x.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c060  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c068  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c070  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c078  ........
	defb 0fah,07ah,078h,07ch,03ch,03ch,040h,058h	; c080  .zx|<<@X
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c088  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c090  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c098  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0a0  ........
	defb 05ch,060h,070h,07ch,07ch,07ch,07ch,078h	; c0a8  \`p||||x
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0c8  ........
	defb 078h,0f8h,0f8h,0f8h,0f0h,070h,0fch,0fch	; c0d0  x....p..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c0f0  ........
	defb 01ch,03eh,07eh,07ah,07fh,07eh,07ch,0f0h	; c0f8  .>~z.~|.
	defb 000h,000h,000h,000h,000h,000h,002h,007h	; c100  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c108  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c110  ........
	defb 001h,003h,003h,003h,007h,007h,007h,007h	; c118  ........
	defb 0f0h,0f8h,0feh,0ffh,0ffh,09fh,0e7h,0f1h	; c120  ........
	defb 007h,012h,038h,07ch,0fch,0f0h,0e0h,080h	; c128  ..8|....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c130  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c138  ........
	defb 007h,000h,00fh,00fh,00fh,007h,003h,000h	; c140  ........
	defb 0c0h,03ch,0ffh,0ffh,0ffh,0ffh,0f3h,007h	; c148  .<......
	defb 000h,000h,080h,0c0h,0c0h,0c0h,0c0h,080h	; c150  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c158  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c160  ........
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; c168  ........
	defb 017h,02fh,02fh,00fh,03ch,0bfh,08fh,0f0h	; c170  .//.<...
	defb 080h,080h,000h,000h,000h,000h,000h,000h	; c178  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c180  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c188  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; c190  ........
	defb 0f8h,038h,000h,000h,000h,000h,000h,000h	; c198  .8......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c1a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c1a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c1b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c1b8  ........
	defb 01ch,03eh,07eh,07ah,07fh,07eh,03ch,0f0h	; c1c0  .>~z.~<.
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; c1c8  ........
	defb 000h,000h,000h,000h,030h,070h,0f0h,060h	; c1d0  ....0p.`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c1d8  ........
	defb 001h,002h,005h,005h,005h,00fh,00bh,00dh	; c1e0  ........
	defb 0f6h,0f7h,0e0h,0feh,0feh,0feh,0f0h,08fh	; c1e8  ........
	defb 00fh,0ffh,03fh,0deh,0ech,0e0h,000h,080h	; c1f0  ..?.....
	defb 080h,0c0h,080h,000h,000h,000h,000h,000h	; c1f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c200  ........
	defb 000h,00fh,01fh,01fh,01fh,00fh,000h,000h	; c208  ........
	defb 07fh,0ffh,0ffh,0efh,0dfh,09fh,03eh,03eh	; c210  ......>>
	defb 0bfh,0bfh,0bfh,0bfh,007h,000h,000h,000h	; c218  ........
	defb 0c0h,0fbh,0c7h,0feh,0bch,000h,000h,000h	; c220  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c228  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c230  ........
	defb 03ch,078h,07eh,00eh,000h,000h,000h,000h	; c238  <x~.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c240  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c248  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c250  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c258  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c260  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c268  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c270  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c278  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c280  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; c288  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c290  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c298  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c2a0  ........
	defb 003h,00fh,03fh,07fh,0f7h,0f8h,07ch,03eh	; c2a8  ..?...|>
	defb 0e6h,0ffh,0ffh,0ffh,0feh,03eh,0feh,0feh	; c2b0  .....>..
	defb 000h,080h,0c3h,0ffh,0ffh,0feh,078h,000h	; c2b8  ......x.
	defb 070h,0f0h,060h,080h,080h,000h,000h,000h	; c2c0  p.`.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c2c8  ........
	defb 01eh,00ch,003h,003h,003h,001h,000h,000h	; c2d0  ........
	defb 0feh,07eh,03eh,080h,0beh,07eh,07eh,07fh	; c2d8  .~>..~~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c2e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c2e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c2f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c2f8  ........
	defb 07dh,07dh,07eh,07eh,03eh,03eh,03eh,03ch	; c300  }}~~>>><
	defb 080h,080h,0c0h,0e0h,0e0h,0f0h,0f0h,0f8h	; c308  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c310  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c318  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c320  ........
	defb 03ch,07ch,07ch,07ch,07ch,038h,0feh,0feh	; c328  <||||8..
	defb 0f8h,0f8h,07ch,07ch,07ch,01ch,03fh,03fh	; c330  ..|||.??
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; c338  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c340  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c348  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; c350  <~~z.~~8
	defb 000h,008h,00ch,01ch,00ch,000h,01ch,018h	; c358  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c360  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c368  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c370  ........
	defb 078h,07dh,0feh,0feh,0ffh,0cfh,0f7h,0fbh	; c378  x}......
	defb 010h,035h,0e7h,0dbh,03ch,0fch,0f8h,0e0h	; c380  .5..<...
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; c388  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c390  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c398  ........
	defb 0fdh,07ch,07ch,063h,09fh,0ffh,0ffh,0ffh	; c3a0  .||c....
	defb 0c0h,000h,000h,0fch,0feh,0feh,0feh,0eeh	; c3a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3c0  ........
	defb 0ffh,0e0h,07ch,07ch,07ch,07ch,07ch,07ch	; c3c8  ..||||||
	defb 01eh,03eh,03eh,03eh,01ch,01eh,00fh,003h	; c3d0  .>>>....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3e8  ........
	defb 07ch,07ch,07ch,07ch,07ch,038h,07fh,07fh	; c3f0  |||||8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c3f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c400  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c408  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c410  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c418  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c420  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c428  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c430  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c438  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c440  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c448  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c450  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c458  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c460  ........
	defb 000h,000h,000h,007h,07fh,0fdh,0fdh,07dh	; c468  .......}
	defb 000h,000h,03eh,0ffh,0fbh,0f7h,0efh,0efh	; c470  ..>.....
	defb 000h,000h,07ch,0feh,0feh,0feh,0f6h,07ch	; c478  ..|....|
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c480  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c488  ........
	defb 07dh,03eh,03eh,01eh,01eh,01eh,01eh,03eh	; c490  }>>....>
	defb 01eh,01eh,01fh,00fh,007h,083h,080h,080h	; c498  ........
	defb 010h,080h,040h,0a0h,0b8h,058h,0e0h,0f0h	; c4a0  ..@..X..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c4a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c4b0  ........
	defb 03eh,03dh,07dh,07dh,03bh,073h,0fdh,0fdh	; c4b8  >=}};s..
	defb 080h,0c0h,0c0h,0c0h,0c0h,080h,0e0h,0e0h	; c4c0  ........
	defb 060h,000h,000h,000h,000h,000h,000h,000h	; c4c8  `.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c4d0  ........
	defb 000h,000h,01eh,03fh,03dh,03fh,03fh,03fh	; c4d8  ...?=???
	defb 000h,000h,000h,000h,000h,080h,000h,000h	; c4e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; c4e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c4f0  ........
	defb 000h,000h,000h,000h,001h,001h,001h,001h	; c4f8  ........
	defb 01eh,071h,0ffh,0ffh,0ffh,0ffh,0efh,0c2h	; c500  .q......
	defb 000h,0e0h,0ffh,0ffh,0ffh,09fh,080h,040h	; c508  .......@
	defb 00fh,0f2h,0f8h,0f0h,0c0h,080h,000h,000h	; c510  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c518  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; c520  ........
	defb 0fdh,0fdh,0fdh,0c2h,01fh,01fh,01fh,00fh	; c528  ........
	defb 080h,080h,0bfh,07fh,0ffh,0ffh,0b3h,087h	; c530  ........
	defb 000h,000h,0c0h,0e0h,0e0h,0c0h,0c0h,080h	; c538  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c540  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c548  ........
	defb 00fh,00fh,00fh,00fh,007h,007h,007h,00fh	; c550  ........
	defb 08fh,09fh,08fh,09ch,0dfh,0c7h,0c0h,080h	; c558  ........
	defb 080h,000h,000h,000h,000h,080h,000h,000h	; c560  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c568  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c570  ........
	defb 00fh,00fh,00fh,00fh,00fh,007h,01fh,01fh	; c578  ........
	defb 080h,080h,080h,080h,080h,000h,0c0h,0c0h	; c580  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c588  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c590  ........
	defb 000h,000h,000h,003h,007h,00fh,00fh,00fh	; c598  ........
	defb 000h,000h,000h,000h,080h,040h,0e0h,0c0h	; c5a0  .....@..
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; c5a8  ........
	defb 000h,000h,000h,030h,070h,070h,070h,020h	; c5b0  ...0ppp 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c5b8  ........
	defb 007h,003h,001h,003h,007h,007h,006h,005h	; c5c0  ........
	defb 0c0h,08fh,03fh,07fh,0c7h,0bbh,0dbh,0e7h	; c5c8  ..?.....
	defb 007h,0ffh,0ffh,0ffh,0fch,000h,003h,08fh	; c5d0  ........
	defb 080h,0c0h,080h,000h,00fh,07fh,0ffh,0ffh	; c5d8  ........
	defb 000h,000h,000h,0fch,0bch,078h,0e0h,080h	; c5e0  .....x..
	defb 007h,007h,007h,007h,007h,002h,000h,000h	; c5e8  ........
	defb 0cfh,0dfh,09eh,0b9h,033h,00fh,01fh,01fh	; c5f0  ....3...
	defb 0dfh,03fh,0ffh,0ffh,0bch,0b0h,080h,080h	; c5f8  .?......
	defb 0fch,0e0h,080h,000h,000h,000h,000h,000h	; c600  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c608  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c610  ........
	defb 01fh,00fh,00fh,00fh,00fh,007h,007h,007h	; c618  ........
	defb 080h,080h,080h,080h,0c0h,0c0h,0c0h,080h	; c620  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c628  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c630  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c638  ........
	defb 00fh,00fh,00fh,00fh,00fh,007h,01fh,01fh	; c640  ........
	defb 080h,080h,080h,080h,080h,000h,0c0h,0c0h	; c648  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c650  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c658  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c660  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c668  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c670  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c678  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c680  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c688  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c690  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c698  ........
	defb 000h,000h,000h,000h,000h,000h,000h,003h	; c6a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,01ch	; c6a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c6b0  ........
	defb 000h,000h,000h,018h,038h,07eh,0efh,05fh	; c6b8  ....8~._
	defb 000h,001h,00eh,01eh,03fh,03fh,07fh,0fdh	; c6c0  ....??..
	defb 03fh,0ffh,0f7h,0f7h,077h,06fh,0afh,0b7h	; c6c8  ?...wo..
	defb 0feh,0ffh,0ffh,0fbh,0deh,088h,080h,0c0h	; c6d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c6d8  ........
	defb 00fh,007h,003h,001h,000h,000h,000h,000h	; c6e0  ........
	defb 0fdh,0fbh,0f7h,0f7h,0efh,00fh,00fh,00fh	; c6e8  ........
	defb 01bh,01dh,000h,00eh,08eh,086h,080h,080h	; c6f0  ........
	defb 0c0h,090h,038h,038h,018h,000h,000h,000h	; c6f8  ..88....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c700  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c708  ........
	defb 00fh,01fh,01fh,01fh,01eh,00eh,01fh,01fh	; c710  ........
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; c718  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c720  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c728  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c730  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c738  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c740  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c748  ........
	defb 000h,000h,000h,000h,00eh,07eh,0fbh,0f7h	; c750  .....~..
	defb 000h,000h,000h,000h,000h,000h,0c0h,0f0h	; c758  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c760  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c768  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c770  ........
	defb 007h,001h,000h,000h,000h,000h,000h,000h	; c778  ........
	defb 0fch,0ffh,07fh,03fh,00fh,007h,000h,000h	; c780  ...?....
	defb 000h,000h,0feh,0ffh,0ffh,0ffh,07eh,00eh	; c788  ......~.
	defb 000h,038h,07ch,040h,07fh,07fh,0ffh,0fbh	; c790  .8|@....
	defb 000h,000h,000h,000h,080h,0e0h,0fch,0feh	; c798  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c7a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c7a8  ........
	defb 03eh,01fh,00fh,00fh,00fh,00fh,00fh,00fh	; c7b0  >.......
	defb 0f7h,02eh,00fh,00fh,087h,083h,080h,080h	; c7b8  ........
	defb 0bfh,03fh,03fh,097h,09eh,040h,0e0h,0e0h	; c7c0  .??..@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c7c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c7d0  ........
	defb 00fh,01fh,01fh,01fh,01eh,00eh,01fh,01fh	; c7d8  ........
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; c7e0  ........
	defb 040h,000h,000h,000h,000h,000h,000h,000h	; c7e8  @.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c7f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c7f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c800  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c808  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c810  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c818  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c820  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c828  ........
	defb 000h,000h,000h,000h,000h,003h,007h,00fh	; c830  ........
	defb 000h,000h,000h,000h,000h,0c0h,0e0h,0e0h	; c838  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c840  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c848  ........
	defb 000h,000h,000h,000h,001h,003h,003h,007h	; c850  ........
	defb 00fh,01fh,07fh,0fdh,0f8h,0fch,0bch,0bch	; c858  ........
	defb 0a0h,0c0h,0c0h,000h,000h,000h,000h,000h	; c860  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c868  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c870  ........
	defb 007h,00fh,00fh,011h,01eh,01fh,01fh,01fh	; c878  ........
	defb 0beh,0deh,0deh,09fh,06fh,0afh,0afh,0b7h	; c880  ....o...
	defb 000h,0c0h,0d8h,058h,058h,000h,080h,080h	; c888  ...XX...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c890  ........
	defb 000h,000h,000h,01bh,03fh,07fh,0f7h,0e3h	; c898  ....?...
	defb 00fh,00fh,003h,0ffh,0ffh,0ffh,0ffh,0ffh	; c8a0  ........
	defb 0d7h,0dbh,0d3h,0b0h,0a1h,0a1h,0b8h,078h	; c8a8  .......x
	defb 0c0h,0c0h,080h,0f0h,0b0h,000h,000h,000h	; c8b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c8b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c8c0  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; c8c8  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c8d0  ........
	defb 000h,000h,000h,000h,000h,008h,01ch,01ch	; c8d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c8e0  ........
	defb 001h,003h,003h,003h,003h,003h,001h,001h	; c8e8  ........
	defb 0ffh,0f9h,0e6h,09ah,0bah,07ch,0fah,0f6h	; c8f0  .....|..
	defb 000h,0e3h,0ffh,0ffh,0feh,000h,000h,000h	; c8f8  ........
	defb 06ch,0ech,0e8h,0c0h,000h,000h,000h,000h	; c900  l.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c908  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; c910  ........
	defb 0eeh,09eh,000h,0feh,0feh,0feh,0ffh,0fbh	; c918  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c920  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c928  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c930  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; c938  ........
	defb 0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0f3h,0f3h	; c940  ........
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0c0h	; c948  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c950  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c958  ........
	defb 003h,003h,003h,003h,007h,007h,007h,001h	; c960  ........
	defb 0f7h,0e7h,0efh,0efh,0cfh,087h,0efh,0efh	; c968  ........
	defb 080h,080h,080h,080h,080h,000h,0c0h,0c0h	; c970  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c978  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c980  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c988  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,07eh,038h	; c990  <~~z.~~8
	defb 000h,000h,000h,000h,000h,000h,000h,008h	; c998  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9b0  ........
	defb 078h,07ch,0fch,0feh,0feh,0ffh,0cfh,0f7h	; c9b8  x|......
	defb 018h,016h,027h,05ah,0bch,078h,0f0h,0e0h	; c9c0  ..'Z.x..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9d8  ........
	defb 0fbh,07dh,07eh,000h,07eh,07eh,07eh,07eh	; c9e0  .}~.~~~~
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; c9e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; c9f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca00  ........
	defb 07fh,07fh,07dh,07dh,07dh,07dh,07dh,0fdh	; ca08  ..}}}}}.
	defb 000h,000h,000h,080h,080h,080h,080h,080h	; ca10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca28  ........
	defb 0fdh,0fdh,0fbh,0fbh,0fbh,073h,0fdh,0fdh	; ca30  .....s..
	defb 080h,080h,080h,080h,080h,000h,0e0h,0e0h	; ca38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca50  ........
	defb 03ch,07eh,07eh,07ah,07fh,07eh,03eh,038h	; ca58  <~~z.~>8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca78  ........
	defb 067h,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0ffh	; ca80  g.......
	defb 000h,0c0h,0ffh,0ffh,0ffh,000h,000h,000h	; ca88  ........
	defb 000h,06eh,0eeh,0eeh,0cch,000h,000h,000h	; ca90  .n......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ca98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; caa0  ........
	defb 07fh,07fh,07eh,000h,07eh,0feh,0ffh,0ffh	; caa8  ..~.~...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cab0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cab8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cac0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cac8  ........
	defb 07fh,07fh,07bh,07bh,07bh,07bh,07bh,07bh	; cad0  ..{{{{{{
	defb 000h,080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h	; cad8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cae0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cae8  ........
	defb 000h,000h,000h,001h,001h,000h,001h,001h	; caf0  ........
	defb 0fbh,0f3h,0f3h,0f3h,0f3h,0e1h,0fbh,0fbh	; caf8  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,080h,0f0h,0f0h	; cb00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb60  ........
	defb 000h,000h,000h,000h,007h,00fh,00fh,00fh	; cb68  ........
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,040h	; cb70  .......@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cb88  ........
	defb 00fh,00fh,00fh,007h,007h,00fh,00fh,01fh	; cb90  ........
	defb 0e0h,0c0h,0c0h,080h,0c0h,0e0h,0e0h,0f0h	; cb98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,01ch	; cba0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cba8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cbb0  ........
	defb 03fh,03eh,07dh,079h,078h,078h,030h,078h	; cbb8  ?>}yxx0x
	defb 070h,0f1h,0f0h,0efh,0dfh,0bfh,03fh,00fh	; cbc0  p.....?.
	defb 07fh,0e0h,01fh,0ffh,0ffh,0ffh,0ffh,0c0h	; cbc8  ........
	defb 018h,0dbh,003h,0fbh,0ffh,0ffh,0ffh,0fbh	; cbd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cbd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cbe0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cbe8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cbf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cbf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc50  ........
	defb 000h,003h,003h,003h,003h,000h,007h,007h	; cc58  ........
	defb 000h,080h,080h,080h,000h,002h,087h,08fh	; cc60  ........
	defb 000h,000h,020h,060h,0e0h,0c0h,000h,080h	; cc68  .. `....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cc70  ........
	defb 000h,008h,07eh,0eeh,0ffh,0ffh,0ffh,07ch	; cc78  ..~....|
	defb 007h,004h,003h,0dfh,0bfh,0ffh,0ffh,0ffh	; cc80  ........
	defb 09fh,07fh,0feh,0fdh,0fbh,0f7h,0efh,087h	; cc88  ........
	defb 080h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0c0h	; cc90  ........
	defb 000h,003h,083h,0ffh,0ffh,0ffh,0ffh,0fbh	; cc98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cca0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cca8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cce0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cce8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ccf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd18  ........
	defb 000h,000h,000h,007h,01fh,03fh,03fh,03fh	; cd20  .....???
	defb 000h,000h,000h,087h,0ffh,0ffh,0ffh,0bdh	; cd28  ........
	defb 000h,000h,000h,080h,0cfh,0ffh,0ffh,0ffh	; cd30  ........
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0c0h	; cd38  ........
	defb 000h,000h,060h,06eh,07fh,0ffh,0dfh,0c1h	; cd40  ..`n....
	defb 01fh,01fh,01fh,01fh,0dfh,0ffh,0ffh,0feh	; cd48  ........
	defb 0bdh,0c1h,041h,061h,061h,061h,060h,0c1h	; cd50  ..Aaaa`.
	defb 0eeh,0efh,0e2h,0e0h,0e0h,0e0h,0c0h,0e0h	; cd58  ........
	defb 0c0h,080h,000h,000h,000h,000h,000h,000h	; cd60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cd98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cda0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cda8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cde0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cde8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cdf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce00  ........
	defb 000h,000h,0dfh,0ffh,0ffh,0ffh,0dfh,0c0h	; ce08  ........
	defb 000h,000h,080h,0ffh,0fch,0fdh,0fdh,03ch	; ce10  .......<
	defb 000h,000h,0f7h,0dch,047h,0bfh,0beh,041h	; ce18  ....G..A
	defb 000h,0fch,087h,0ffh,0ffh,0feh,004h,0f8h	; ce20  ........
	defb 000h,03eh,0ffh,0ffh,0ffh,077h,07eh,010h	; ce28  .>...w~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce38  ........
	defb 03ch,07eh,07eh,063h,082h,042h,076h,014h	; ce40  <~~c.Bv.
	defb 000h,000h,060h,080h,0e0h,030h,000h,000h	; ce48  ..`..0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce60  ........
	defb 016h,032h,021h,021h,041h,045h,049h,089h	; ce68  .2!!AEI.
	defb 000h,000h,000h,000h,000h,080h,040h,040h	; ce70  ......@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ce80  ........
	defb 000h,001h,002h,00ch,010h,013h,01ch,000h	; ce88  ........
	defb 089h,012h,022h,042h,0beh,03eh,03eh,03fh	; ce90  .."B.>>?
	defb 040h,040h,040h,040h,0c0h,080h,080h,080h	; ce98  @@@@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cea0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cea8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ceb0  ........
	defb 07fh,05fh,0dfh,0efh,0efh,0efh,0f7h,0f7h	; ceb8  ._......
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0e0h	; cec0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cec8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ced0  ........
	defb 000h,000h,000h,000h,000h,000h,003h,003h	; ced8  ........
	defb 0fbh,0fbh,0f9h,0f8h,0f8h,070h,0f8h,0f8h	; cee0  .....p..
	defb 0e0h,0f0h,0f8h,0f8h,07ch,016h,0fch,0f8h	; cee8  ....|...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cef0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cef8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf00  ........
	defb 03ch,07eh,07fh,062h,082h,042h,076h,014h	; cf08  <~.b.Bv.
	defb 000h,000h,0c0h,0e0h,010h,000h,000h,000h	; cf10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf28  ........
	defb 016h,011h,021h,021h,051h,051h,051h,051h	; cf30  ..!!QQQQ
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf50  ........
	defb 051h,032h,012h,036h,024h,024h,026h,02ah	; cf58  Q2.6$$&*
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf78  ........
	defb 048h,044h,04ch,07ch,07ch,03eh,03eh,03eh	; cf80  HDL||>>>
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cf98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cfa0  ........
	defb 03eh,01fh,01fh,01fh,007h,007h,01fh,01ch	; cfa8  >.......
	defb 000h,000h,000h,000h,000h,080h,080h,000h	; cfb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cfb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cfc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cfc8  ........
	defb 03ch,07eh,07eh,063h,082h,042h,076h,014h	; cfd0  <~~c.Bv.
	defb 000h,060h,0f0h,0c0h,000h,000h,000h,000h	; cfd8  .`......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cfe0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; cfe8  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; cff0  ........
	defb 012h,022h,021h,041h,040h,0c8h,044h,044h	; cff8  ."!A@.DD
	defb 000h,000h,000h,000h,080h,080h,0c0h,040h	; d000  .......@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d008  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d010  ........
	defb 001h,002h,004h,01ch,020h,021h,01eh,000h	; d018  .... !..
	defb 046h,022h,022h,062h,0beh,03eh,03eh,03fh	; d020  F""b.>>?
	defb 040h,040h,040h,040h,040h,040h,040h,0c0h	; d028  @@@@@@@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d030  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d038  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d040  ........
	defb 07fh,07dh,0fdh,0f9h,0fbh,0fbh,0fbh,0fbh	; d048  .}......
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0e0h	; d050  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d058  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d060  ........
	defb 000h,000h,000h,000h,000h,000h,003h,003h	; d068  ........
	defb 0fbh,0fbh,0f9h,0f8h,0f8h,070h,0f8h,0f8h	; d070  .....p..
	defb 0e0h,0f0h,0f8h,0f8h,07ch,016h,0fch,0f8h	; d078  ....|...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d080  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d088  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d090  ........
	defb 03ch,07eh,07fh,062h,082h,042h,066h,014h	; d098  <~.b.Bf.
	defb 000h,000h,0c0h,0e0h,010h,000h,000h,000h	; d0a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0b8  ........
	defb 016h,021h,021h,041h,051h,051h,051h,051h	; d0c0  .!!AQQQQ
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0e0  ........
	defb 051h,052h,032h,022h,024h,024h,046h,046h	; d0e8  QR2"$$FF
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d0f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d100  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d108  ........
	defb 046h,03eh,03eh,03eh,03eh,03eh,03eh,01eh	; d110  F>>>>>>.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d118  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d120  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d128  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d130  ........
	defb 01eh,01fh,01fh,01fh,00fh,00eh,03fh,03fh	; d138  ......??
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d140  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d148  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d150  ........
	defb 000h,010h,030h,028h,050h,050h,048h,048h	; d158  ..0(PPHH
	defb 03ch,07eh,07fh,061h,082h,042h,066h,014h	; d160  <~.a.Bf.
	defb 000h,000h,080h,0e0h,070h,000h,000h,000h	; d168  ....p...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d170  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; d178  ........
	defb 0c8h,064h,013h,088h,044h,023h,018h,004h	; d180  .d..D#..
	defb 016h,0a2h,041h,041h,08dh,011h,021h,041h	; d188  ..AA..!A
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d190  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d198  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1a0  ........
	defb 003h,000h,000h,03fh,07fh,07fh,07fh,077h	; d1a8  ...?...w
	defb 0c1h,042h,042h,0c2h,0f9h,0ffh,0ffh,0ffh	; d1b0  .BB.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1c8  ........
	defb 078h,07ch,07ch,07ch,038h,078h,0f0h,0c0h	; d1d0  x|||8x..
	defb 0ffh,007h,03eh,03eh,03eh,03eh,03eh,03eh	; d1d8  ..>>>>>>
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d1f8  ........
	defb 03eh,03eh,03eh,03eh,03eh,01ch,0feh,0feh	; d200  >>>>>...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d208  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d210  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d218  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d220  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d228  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d230  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d238  ........
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; d240  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d248  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d250  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d258  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d260  ........
	defb 00eh,008h,07eh,0e3h,0e0h,0e0h,0f1h,076h	; d268  ..~....v
	defb 000h,000h,07ch,0c3h,000h,010h,010h,097h	; d270  ..|.....
	defb 000h,000h,000h,0e0h,03eh,03fh,03fh,0beh	; d278  ....>??.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d280  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d288  ........
	defb 008h,001h,002h,005h,01dh,012h,004h,009h	; d290  ........
	defb 048h,048h,088h,010h,020h,041h,081h,001h	; d298  HH.. A..
	defb 0beh,07ch,07ch,078h,078h,078h,078h,07ch	; d2a0  .||xxxx|
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d2a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d2b0  ........
	defb 006h,000h,000h,000h,000h,000h,000h,000h	; d2b8  ........
	defb 001h,003h,003h,003h,003h,001h,007h,007h	; d2c0  ........
	defb 07ch,0bch,0beh,0beh,0dch,0ceh,0bfh,0bfh	; d2c8  |.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d2d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d2d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d2e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h	; d2e8  ........
	defb 000h,000h,000h,000h,000h,001h,000h,000h	; d2f0  ........
	defb 000h,000h,078h,0fch,0c5h,007h,085h,084h	; d2f8  ..x.....
	defb 000h,000h,000h,000h,0c0h,0e0h,0c0h,000h	; d300  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d308  ........
	defb 090h,08fh,040h,020h,01eh,001h,000h,000h	; d310  ..@ ....
	defb 000h,007h,0f8h,000h,006h,0f9h,001h,002h	; d318  ........
	defb 048h,084h,002h,001h,001h,011h,008h,008h	; d320  H.......
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; d328  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d330  ........
	defb 000h,000h,003h,007h,007h,003h,003h,001h	; d338  ........
	defb 001h,002h,0feh,0ffh,0ffh,0ffh,0cdh,0e1h	; d340  ........
	defb 0f8h,000h,040h,0ffh,0f8h,0f8h,0f8h,0f0h	; d348  ..@.....
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; d350  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d358  ........
	defb 001h,000h,000h,000h,000h,001h,000h,000h	; d360  ........
	defb 0f1h,0f9h,0f1h,039h,0fbh,0e3h,003h,001h	; d368  ...9....
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0f0h	; d370  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d378  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d380  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d388  ........
	defb 001h,001h,001h,001h,001h,000h,003h,003h	; d390  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f8h,0f8h	; d398  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d3a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d3a8  ........
	defb 000h,000h,000h,00ch,00ah,00ah,009h,004h	; d3b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; d3b8  ........
	defb 000h,000h,000h,000h,001h,003h,004h,002h	; d3c0  ........
	defb 000h,000h,000h,0c0h,0e0h,0f0h,070h,030h	; d3c8  ......p0
	defb 000h,000h,000h,03fh,03dh,01eh,007h,001h	; d3d0  ...?=...
	defb 004h,002h,001h,000h,0f0h,0feh,0ffh,0ffh	; d3d8  ........
	defb 020h,01fh,000h,0c0h,03fh,000h,0c0h,0f1h	; d3e0   ...?...
	defb 002h,0f4h,008h,000h,080h,080h,09ch,012h	; d3e8  ........
	defb 038h,04ch,08ch,04ch,028h,020h,020h,020h	; d3f0  8L.L(   
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d3f8  ........
	defb 03fh,007h,001h,000h,000h,000h,000h,000h	; d400  ?.......
	defb 0fah,0fch,0ffh,0ffh,03dh,00dh,001h,001h	; d408  ....=...
	defb 009h,004h,004h,083h,0cch,0f0h,0f8h,0f8h	; d410  ........
	defb 020h,020h,020h,020h,0a0h,040h,000h,000h	; d418      .@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d420  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d428  ........
	defb 001h,001h,001h,001h,003h,003h,003h,001h	; d430  ........
	defb 0f8h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h	; d438  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d440  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d448  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d450  ........
	defb 001h,001h,001h,001h,001h,000h,003h,003h	; d458  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f8h,0f8h	; d460  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d468  ........
	defb 000h,000h,000h,000h,000h,010h,038h,028h	; d470  ......8(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d478  ........
	defb 03ch,07eh,07eh,063h,082h,042h,076h,014h	; d480  <~~c.Bv.
	defb 000h,000h,000h,080h,0c0h,0c0h,040h,000h	; d488  ......@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d490  ........
	defb 026h,021h,018h,006h,001h,000h,000h,000h	; d498  &!......
	defb 000h,0c7h,07ch,000h,0fch,003h,000h,000h	; d4a0  ..|.....
	defb 0e3h,080h,010h,028h,024h,0b0h,050h,048h	; d4a8  ...($.PH
	defb 080h,040h,040h,040h,040h,0c0h,080h,080h	; d4b0  .@@@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d4b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d4c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d4c8  ........
	defb 046h,041h,041h,07fh,07fh,07fh,0ffh,0dfh	; d4d0  FAA.....
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; d4d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d4e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d4e8  ........
	defb 000h,000h,001h,001h,001h,003h,003h,003h	; d4f0  ........
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0cfh,0cfh	; d4f8  ........
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; d500  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d508  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d510  ........
	defb 001h,001h,001h,001h,001h,000h,003h,003h	; d518  ........
	defb 0efh,0e7h,0f7h,0f7h,0f3h,0e1h,0f7h,0f7h	; d520  ........
	defb 0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,080h	; d528  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d530  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d538  ........
	defb 000h,000h,000h,000h,000h,000h,000h,010h	; d540  ........
	defb 03ch,07eh,07eh,063h,082h,042h,076h,014h	; d548  <~~c.Bv.
	defb 000h,000h,000h,0c0h,0e0h,030h,000h,000h	; d550  .....0..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d558  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d560  ........
	defb 018h,068h,094h,04ah,025h,012h,009h,004h	; d568  .h.J%...
	defb 016h,022h,023h,061h,041h,0c1h,081h,032h	; d570  ."#aA..2
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d578  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d580  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d588  ........
	defb 002h,001h,000h,000h,000h,000h,000h,000h	; d590  ........
	defb 042h,082h,042h,042h,07eh,07eh,07eh,07eh	; d598  B.BB~~~~
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5b0  ........
	defb 000h,000h,000h,001h,001h,001h,001h,001h	; d5b8  ........
	defb 0feh,0feh,0beh,0beh,0beh,0beh,0beh,0bfh	; d5c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5d8  ........
	defb 001h,001h,001h,001h,001h,000h,007h,007h	; d5e0  ........
	defb 0bfh,0bfh,0dfh,0dfh,0dfh,0ceh,0bfh,0bfh	; d5e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d5f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d600  ........
	defb 000h,000h,000h,000h,002h,005h,005h,005h	; d608  ........
	defb 03ch,07eh,07eh,063h,082h,042h,064h,024h	; d610  <~~c.Bd$
	defb 000h,000h,070h,0f8h,0e0h,000h,000h,000h	; d618  ..p.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d620  ........
	defb 030h,04fh,040h,040h,03fh,000h,000h,000h	; d628  0O@@?...
	defb 004h,0ffh,000h,000h,0feh,005h,004h,002h	; d630  ........
	defb 0c2h,001h,001h,001h,001h,001h,081h,082h	; d638  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d640  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d648  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d650  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; d658  ........
	defb 082h,082h,042h,042h,07eh,07fh,0ffh,0ffh	; d660  ..BB~...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d668  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d670  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d678  ........
	defb 000h,001h,001h,003h,003h,003h,003h,003h	; d680  ........
	defb 0feh,0feh,0deh,0deh,0deh,0deh,0deh,0deh	; d688  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d690  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d698  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6a0  ........
	defb 003h,003h,003h,003h,003h,001h,00fh,00fh	; d6a8  ........
	defb 0dfh,0cfh,0cfh,0cfh,0cfh,087h,0dfh,0dfh	; d6b0  ........
	defb 000h,000h,000h,080h,080h,000h,080h,080h	; d6b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d6e8  ........
	defb 000h,000h,000h,000h,000h,003h,007h,007h	; d6f0  ........
	defb 000h,000h,000h,000h,03ch,0feh,0e0h,030h	; d6f8  ....<..0
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d700  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d708  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d710  ........
	defb 006h,002h,003h,000h,000h,000h,000h,000h	; d718  ........
	defb 010h,008h,0c6h,0a1h,020h,020h,020h,020h	; d720  ....    
	defb 000h,000h,000h,000h,080h,040h,040h,020h	; d728  .....@@ 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d730  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d738  ........
	defb 000h,03fh,020h,028h,037h,000h,001h,001h	; d740  .? (7...
	defb 040h,0c2h,044h,08ah,097h,095h,035h,02dh	; d748  @.D...5-
	defb 020h,010h,010h,0c8h,078h,0f8h,0f8h,0f8h	; d750   ...x...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d758  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d760  ........
	defb 002h,002h,002h,00fh,00dh,000h,000h,000h	; d768  ........
	defb 06bh,05bh,04bh,08dh,085h,085h,01dh,01eh	; d770  k[K.....
	defb 0f0h,0f0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh	; d778  ........
	defb 000h,000h,000h,0d8h,0fch,0feh,0efh,0c7h	; d780  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d788  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d790  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d798  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d7e8  ........
	defb 000h,000h,000h,000h,001h,003h,003h,003h	; d7f0  ........
	defb 000h,000h,000h,000h,0e0h,0f0h,0f0h,01ch	; d7f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d800  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d808  ........
	defb 000h,000h,000h,000h,000h,000h,000h,038h	; d810  .......8
	defb 004h,002h,003h,001h,002h,004h,004h,009h	; d818  ........
	defb 016h,016h,016h,024h,020h,010h,010h,008h	; d820  ...$ ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d828  ........
	defb 018h,0dbh,0c0h,0dfh,0ffh,0ffh,0ffh,0dfh	; d830  ........
	defb 0feh,007h,0f8h,0ffh,0ffh,0ffh,0ffh,003h	; d838  ........
	defb 008h,088h,010h,0f0h,0f9h,0fdh,0feh,0f0h	; d840  ........
	defb 084h,044h,062h,092h,012h,012h,00ch,01eh	; d848  .Db.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d850  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d858  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d860  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d868  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d870  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d878  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d880  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d888  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d890  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d898  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8d0  ........
	defb 000h,000h,004h,006h,005h,004h,002h,002h	; d8d8  ........
	defb 000h,001h,001h,001h,000h,0c1h,021h,011h	; d8e0  ......!.
	defb 000h,0c0h,020h,020h,0a0h,020h,020h,020h	; d8e8  ..  .   
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d8f0  ........
	defb 000h,0c0h,0c1h,0ffh,0ffh,0ffh,0ffh,0dfh	; d8f8  ........
	defb 001h,000h,0f0h,0ffh,0ffh,0ffh,0ffh,003h	; d900  ........
	defb 009h,087h,043h,0a0h,0d0h,0e8h,0f6h,0e1h	; d908  ..C.....
	defb 020h,020h,0e0h,07fh,001h,000h,000h,0ffh	; d910    ......
	defb 000h,010h,06eh,04fh,087h,007h,0c7h,03eh	; d918  ..nO...>
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d920  ........
	defb 000h,000h,006h,001h,007h,00ch,000h,000h	; d928  ........
	defb 03ch,07eh,07eh,0c6h,041h,042h,06eh,028h	; d930  <~~.ABn(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d938  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d940  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d948  ........
	defb 000h,000h,000h,000h,000h,001h,002h,002h	; d950  ........
	defb 068h,04ch,084h,084h,082h,0a2h,092h,091h	; d958  hL......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d960  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d968  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d970  ........
	defb 002h,002h,002h,002h,003h,001h,001h,001h	; d978  ........
	defb 091h,048h,044h,042h,07dh,07ch,07ch,0fch	; d980  .HDB}||.
	defb 000h,080h,040h,030h,008h,0c8h,038h,000h	; d988  ..@0..8.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d990  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d998  ........
	defb 000h,000h,001h,001h,001h,003h,003h,007h	; d9a0  ........
	defb 0feh,0fah,0fbh,0f7h,0f7h,0f7h,0efh,0efh	; d9a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d9b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d9b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d9c0  ........
	defb 007h,00fh,01fh,01fh,03eh,068h,03fh,01fh	; d9c8  ....>h?.
	defb 0dfh,0dfh,09fh,01fh,01fh,00eh,01fh,01fh	; d9d0  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h	; d9d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d9e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d9e8  ........
	defb 000h,000h,003h,007h,008h,000h,000h,000h	; d9f0  ........
	defb 03ch,07eh,0feh,046h,041h,042h,06eh,028h	; d9f8  <~.FABn(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da18  ........
	defb 068h,088h,084h,084h,08ah,08ah,08ah,08ah	; da20  h.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da40  ........
	defb 08ah,04ch,048h,06ch,024h,024h,064h,054h	; da48  .LHl$$dT
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da68  ........
	defb 012h,022h,032h,03eh,03eh,07ch,07ch,07ch	; da70  ."2>>|||
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; da88  ........
	defb 000h,000h,000h,000h,000h,001h,001h,000h	; da90  ........
	defb 07ch,0f8h,0f8h,0f8h,0e0h,0e0h,0f8h,038h	; da98  |......8
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; daa0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; daa8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dab0  ........
	defb 000h,006h,00fh,003h,000h,000h,000h,000h	; dab8  ........
	defb 03ch,07eh,07eh,0c6h,041h,042h,06eh,028h	; dac0  <~~.ABn(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dac8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dad0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dad8  ........
	defb 000h,000h,000h,000h,001h,001h,003h,002h	; dae0  ........
	defb 048h,044h,084h,082h,002h,013h,022h,022h	; dae8  HD....""
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; daf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; daf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db00  ........
	defb 002h,002h,002h,002h,002h,002h,002h,003h	; db08  ........
	defb 062h,044h,044h,046h,07dh,07ch,07ch,0fch	; db10  bDDF}||.
	defb 080h,040h,020h,038h,004h,084h,078h,000h	; db18  .@ 8..x.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db28  ........
	defb 000h,000h,001h,001h,001h,003h,003h,007h	; db30  ........
	defb 0feh,0beh,0bfh,09fh,0dfh,0dfh,0dfh,0dfh	; db38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db50  ........
	defb 007h,00fh,01fh,01fh,03eh,068h,03fh,01fh	; db58  ....>h?.
	defb 0dfh,0dfh,09fh,01fh,01fh,00eh,01fh,01fh	; db60  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0c0h	; db68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db78  ........
	defb 000h,000h,003h,007h,008h,000h,000h,000h	; db80  ........
	defb 03ch,07eh,0feh,046h,041h,042h,066h,028h	; db88  <~.FABf(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; db98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dba0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dba8  ........
	defb 068h,084h,084h,082h,08ah,08ah,08ah,08ah	; dbb0  h.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbd0  ........
	defb 08ah,04ah,04ch,044h,024h,024h,062h,062h	; dbd8  .JLD$$bb
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbe0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbe8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbf0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dbf8  ........
	defb 062h,07ch,07ch,07ch,07ch,07ch,07ch,078h	; dc00  b||||||x
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc20  ........
	defb 078h,0f8h,0f8h,0f8h,0f0h,070h,0fch,0fch	; dc28  x....p..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc40  ........
	defb 000h,000h,001h,007h,00eh,000h,000h,000h	; dc48  ........
	defb 03ch,07eh,0feh,086h,041h,042h,066h,028h	; dc50  <~..ABf(
	defb 000h,008h,00ch,014h,00ah,00ah,012h,012h	; dc58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc70  ........
	defb 068h,045h,082h,082h,0b1h,088h,084h,082h	; dc78  hE......
	defb 013h,026h,0c8h,011h,022h,0c4h,018h,020h	; dc80  .&..".. 
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; dc88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dc98  ........
	defb 083h,042h,042h,043h,09fh,0ffh,0ffh,0ffh	; dca0  .BBC....
	defb 0c0h,000h,000h,0fch,0feh,0feh,0feh,0eeh	; dca8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dcb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dcb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dcc0  ........
	defb 0ffh,0e0h,07ch,07ch,07ch,07ch,07ch,07ch	; dcc8  ..||||||
	defb 01eh,03eh,03eh,03eh,01ch,01eh,00fh,003h	; dcd0  .>>>....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dcd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dce0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dce8  ........
	defb 07ch,07ch,07ch,07ch,07ch,038h,07fh,07fh	; dcf0  |||||8..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dcf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h	; dd50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd60  ........
	defb 000h,000h,000h,007h,07ch,0fch,0fch,07dh	; dd68  ....|..}
	defb 000h,000h,03eh,0c3h,000h,008h,008h,0e9h	; dd70  ..>.....
	defb 070h,010h,07eh,0c7h,007h,007h,08fh,06eh	; dd78  p.~....n
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dd88  ........
	defb 07dh,03eh,03eh,01eh,01eh,01eh,01eh,03eh	; dd90  }>>....>
	defb 012h,012h,011h,008h,004h,082h,081h,080h	; dd98  ........
	defb 010h,080h,040h,0a0h,0b8h,048h,020h,090h	; dda0  ..@..H .
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dda8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ddb0  ........
	defb 03eh,03dh,07dh,07dh,03bh,073h,0fdh,0fdh	; ddb8  >=}};s..
	defb 080h,0c0h,0c0h,0c0h,0c0h,080h,0e0h,0e0h	; ddc0  ........
	defb 060h,000h,000h,000h,000h,000h,000h,000h	; ddc8  `.......
	defb 000h,000h,000h,000h,003h,007h,003h,000h	; ddd0  ........
	defb 000h,000h,01eh,03fh,0a3h,0e0h,0a1h,021h	; ddd8  ...?...!
	defb 000h,000h,000h,000h,000h,080h,000h,000h	; dde0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,007h	; dde8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ddf0  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; ddf8  ........
	defb 012h,021h,040h,080h,080h,088h,010h,010h	; de00  .!@.....
	defb 000h,0e0h,01fh,000h,060h,09fh,080h,040h	; de08  ....`..@
	defb 009h,0f1h,002h,004h,078h,080h,000h,000h	; de10  ....x...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de18  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; de20  ........
	defb 01fh,000h,002h,0ffh,01fh,01fh,01fh,00fh	; de28  ........
	defb 080h,040h,07fh,0ffh,0ffh,0ffh,0b3h,087h	; de30  .@......
	defb 000h,000h,0c0h,0e0h,0e0h,0c0h,0c0h,080h	; de38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de48  ........
	defb 00fh,00fh,00fh,00fh,007h,007h,007h,00fh	; de50  ........
	defb 08fh,09fh,08fh,09ch,0dfh,0c7h,0c0h,080h	; de58  ........
	defb 080h,000h,000h,000h,000h,080h,000h,000h	; de60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de70  ........
	defb 00fh,00fh,00fh,00fh,00fh,007h,01fh,01fh	; de78  ........
	defb 080h,080h,080h,080h,080h,000h,0c0h,0c0h	; de80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; de90  ........
	defb 000h,000h,000h,003h,007h,00fh,00eh,00ch	; de98  ........
	defb 000h,000h,000h,000h,080h,0c0h,020h,040h	; dea0  ...... @
	defb 000h,000h,000h,000h,000h,000h,000h,001h	; dea8  ........
	defb 000h,000h,000h,030h,050h,050h,090h,020h	; deb0  ...0PP. 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; deb8  ........
	defb 01ch,032h,031h,032h,014h,004h,004h,004h	; dec0  .212....
	defb 040h,02fh,010h,000h,001h,001h,039h,048h	; dec8  @/....9H
	defb 004h,0f8h,000h,003h,0fch,000h,003h,08fh	; ded0  ........
	defb 020h,040h,080h,000h,00fh,07fh,0ffh,0ffh	; ded8   @......
	defb 000h,000h,000h,0fch,0bch,078h,0e0h,080h	; dee0  .....x..
	defb 004h,004h,004h,004h,005h,002h,000h,000h	; dee8  ........
	defb 090h,020h,020h,0c1h,033h,00fh,01fh,01fh	; def0  .  .3...
	defb 05fh,03fh,0ffh,0ffh,0bch,0b0h,080h,080h	; def8  _?......
	defb 0fch,0e0h,080h,000h,000h,000h,000h,000h	; df00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df10  ........
	defb 01fh,00fh,00fh,00fh,00fh,007h,007h,007h	; df18  ........
	defb 080h,080h,080h,080h,0c0h,0c0h,0c0h,080h	; df20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df38  ........
	defb 00fh,00fh,00fh,00fh,00fh,007h,01fh,01fh	; df40  ........
	defb 080h,080h,080h,080h,080h,000h,0c0h,0c0h	; df48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df60  ........
	defb 000h,000h,000h,001h,003h,003h,002h,000h	; df68  ........
	defb 03ch,07eh,07eh,0c6h,041h,042h,06eh,028h	; df70  <~~.ABn(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df78  ........
	defb 000h,000h,000h,000h,000h,008h,01ch,014h	; df80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; df88  ........
	defb 001h,002h,002h,002h,002h,003h,001h,001h	; df90  ........
	defb 0c7h,001h,008h,014h,024h,00dh,00ah,012h	; df98  ....$...
	defb 000h,0e3h,03eh,000h,03fh,0c0h,000h,000h	; dfa0  ..>.?...
	defb 064h,084h,018h,060h,080h,000h,000h,000h	; dfa8  d..`....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dfb0  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; dfb8  ........
	defb 062h,082h,082h,0feh,0feh,0feh,0ffh,0fbh	; dfc0  b.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dfc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dfd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dfd8  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; dfe0  ........
	defb 0fbh,0fbh,0fbh,0fbh,0fbh,0fbh,0f3h,0f3h	; dfe8  ........
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0c0h	; dff0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; dff8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e000  ........
	defb 003h,003h,003h,003h,007h,007h,007h,001h	; e008  ........
	defb 0f7h,0e7h,0efh,0efh,0cfh,087h,0efh,0efh	; e010  ........
	defb 080h,080h,080h,080h,080h,000h,0c0h,0c0h	; e018  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e020  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e028  ........
	defb 000h,000h,000h,003h,007h,00ch,000h,000h	; e030  ........
	defb 03ch,07eh,07eh,0c6h,041h,042h,06eh,028h	; e038  <~~.ABn(
	defb 000h,000h,000h,000h,000h,000h,000h,008h	; e040  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e048  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e050  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e058  ........
	defb 068h,044h,0c4h,086h,082h,083h,081h,04ch	; e060  hD.....L
	defb 018h,016h,029h,052h,0a4h,048h,090h,020h	; e068  ..)R.H. 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e070  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e078  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e080  ........
	defb 042h,041h,042h,042h,07eh,07eh,07eh,07eh	; e088  BABB~~~~
	defb 040h,080h,000h,000h,000h,000h,000h,000h	; e090  @.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e098  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0a8  ........
	defb 07fh,07fh,07dh,07dh,07dh,07dh,07dh,0fdh	; e0b0  ..}}}}}.
	defb 000h,000h,000h,080h,080h,080h,080h,080h	; e0b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0d0  ........
	defb 0fdh,0fdh,0fbh,0fbh,0fbh,073h,0fdh,0fdh	; e0d8  .....s..
	defb 080h,080h,080h,080h,080h,000h,0e0h,0e0h	; e0e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e0f0  ........
	defb 000h,000h,00eh,01fh,007h,000h,000h,000h	; e0f8  ........
	defb 03ch,07eh,07eh,0c6h,041h,042h,026h,024h	; e100  <~~.AB&$
	defb 000h,000h,000h,000h,040h,0a0h,0a0h,0a0h	; e108  ....@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e110  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e118  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e120  ........
	defb 043h,080h,080h,080h,080h,080h,081h,041h	; e128  C......A
	defb 020h,0ffh,000h,000h,07fh,0a0h,020h,040h	; e130   ..... @
	defb 00ch,0f2h,002h,002h,0fch,000h,000h,000h	; e138  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e140  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e148  ........
	defb 041h,041h,042h,042h,07eh,0feh,0ffh,0ffh	; e150  AABB~...
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; e158  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e160  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e168  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e170  ........
	defb 07fh,07fh,07bh,07bh,07bh,07bh,07bh,07bh	; e178  ..{{{{{{
	defb 000h,080h,080h,0c0h,0c0h,0c0h,0c0h,0c0h	; e180  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e188  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e190  ........
	defb 000h,000h,000h,001h,001h,000h,001h,001h	; e198  ........
	defb 0fbh,0f3h,0f3h,0f3h,0f3h,0e1h,0fbh,0fbh	; e1a0  ........
	defb 0c0h,0c0h,0c0h,0c0h,0c0h,080h,0f0h,0f0h	; e1a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e1f0  ........
	defb 000h,000h,000h,000h,03ch,07fh,007h,00ch	; e1f8  ....<...
	defb 000h,000h,000h,000h,000h,0c0h,0e0h,0e0h	; e200  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e208  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e210  ........
	defb 000h,000h,000h,000h,001h,002h,002h,004h	; e218  ........
	defb 008h,010h,063h,085h,004h,004h,004h,004h	; e220  ..c.....
	defb 060h,040h,0c0h,000h,000h,000h,000h,000h	; e228  `@......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e230  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e238  ........
	defb 004h,008h,008h,013h,01eh,01fh,01fh,01fh	; e240  ........
	defb 002h,043h,022h,051h,0e9h,0a9h,0ach,0b4h	; e248  .C"Q....
	defb 000h,0fch,004h,014h,0ech,000h,080h,080h	; e250  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e258  ........
	defb 000h,000h,000h,01bh,03fh,07fh,0f7h,0e3h	; e260  ....?...
	defb 00fh,00fh,003h,0ffh,0ffh,0ffh,0ffh,0ffh	; e268  ........
	defb 0d6h,0dah,0d2h,0b1h,0a1h,0a1h,0b8h,078h	; e270  .......x
	defb 040h,040h,040h,0f0h,0b0h,000h,000h,000h	; e278  @@@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e280  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e288  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e290  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e298  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2d0  ........
	defb 000h,000h,000h,000h,007h,00fh,00fh,038h	; e2d8  .......8
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0c0h	; e2e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e2f8  ........
	defb 068h,068h,068h,024h,004h,008h,008h,010h	; e300  hhh$....
	defb 020h,040h,0c0h,080h,040h,020h,020h,090h	; e308   @..@  .
	defb 000h,000h,000h,000h,000h,000h,000h,01ch	; e310  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e318  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e320  ........
	defb 021h,022h,046h,049h,048h,048h,030h,078h	; e328  !"FIHH0x
	defb 010h,011h,008h,00fh,09fh,0bfh,07fh,00fh	; e330  ........
	defb 07fh,0e0h,01fh,0ffh,0ffh,0ffh,0ffh,0c0h	; e338  ........
	defb 018h,0dbh,003h,0fbh,0ffh,0ffh,0ffh,0fbh	; e340  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e348  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e350  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e358  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e360  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e368  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e370  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e378  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e380  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e388  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e390  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e398  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3c0  ........
	defb 000h,003h,004h,004h,005h,004h,004h,004h	; e3c8  ........
	defb 000h,080h,080h,080h,000h,083h,084h,088h	; e3d0  ........
	defb 000h,000h,020h,060h,0a0h,020h,040h,040h	; e3d8  .. `. @@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e3e0  ........
	defb 000h,008h,076h,0f2h,0e1h,0e0h,0e3h,07ch	; e3e8  ..v....|
	defb 004h,004h,007h,0feh,080h,000h,000h,0ffh	; e3f0  ........
	defb 090h,0e1h,0c2h,005h,00bh,017h,06fh,087h	; e3f8  ......o.
	defb 080h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0c0h	; e400  ........
	defb 000h,003h,083h,0ffh,0ffh,0ffh,0ffh,0fbh	; e408  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e410  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e418  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,076h,014h	; e420  ...b.Bv.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e428  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e430  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e438  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e440  ........
	defb 016h,032h,021h,021h,041h,045h,049h,089h	; e448  .2!!AEI.
	defb 000h,000h,000h,000h,000h,080h,040h,040h	; e450  ......@@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e458  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e460  ........
	defb 000h,001h,002h,00ch,010h,013h,01ch,000h	; e468  ........
	defb 089h,012h,022h,042h,0beh,03eh,03eh,03fh	; e470  .."B.>>?
	defb 040h,040h,040h,040h,0c0h,080h,080h,080h	; e478  @@@@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e480  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e488  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e490  ........
	defb 07fh,05fh,0dfh,0efh,0efh,0efh,0f7h,0f7h	; e498  ._......
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0e0h	; e4a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4b0  ........
	defb 000h,000h,000h,000h,000h,000h,003h,003h	; e4b8  ........
	defb 0fbh,0fbh,0f9h,0f8h,0f8h,070h,0f8h,0f8h	; e4c0  .....p..
	defb 0e0h,0f0h,0f8h,0f8h,07ch,016h,0fch,0f8h	; e4c8  ....|...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4e0  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,076h,014h	; e4e8  ...b.Bv.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e4f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e500  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e508  ........
	defb 016h,011h,021h,021h,051h,051h,051h,051h	; e510  ..!!QQQQ
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e518  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e520  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e528  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e530  ........
	defb 051h,032h,012h,036h,024h,024h,026h,02ah	; e538  Q2.6$$&*
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e540  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e548  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e550  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e558  ........
	defb 048h,044h,04ch,07ch,07ch,03eh,03eh,03eh	; e560  HDL||>>>
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e568  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e570  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e578  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e580  ........
	defb 03eh,01fh,01fh,01fh,007h,007h,01fh,01ch	; e588  >.......
	defb 000h,000h,000h,000h,000h,080h,080h,000h	; e590  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e598  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5a8  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,076h,014h	; e5b0  ...b.Bv.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5c8  ........
	defb 000h,000h,000h,000h,000h,000h,001h,001h	; e5d0  ........
	defb 012h,022h,021h,041h,040h,0c8h,044h,044h	; e5d8  ."!A@.DD
	defb 000h,000h,000h,000h,080h,080h,0c0h,040h	; e5e0  .......@
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e5f0  ........
	defb 001h,002h,004h,01ch,020h,021h,01eh,000h	; e5f8  .... !..
	defb 046h,022h,022h,062h,0beh,03eh,03eh,03fh	; e600  F""b.>>?
	defb 040h,040h,040h,040h,040h,040h,040h,0c0h	; e608  @@@@@@@.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e610  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e618  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e620  ........
	defb 07fh,07dh,0fdh,0f9h,0fbh,0fbh,0fbh,0fbh	; e628  .}......
	defb 000h,000h,080h,080h,080h,0c0h,0c0h,0e0h	; e630  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e638  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e640  ........
	defb 000h,000h,000h,000h,000h,000h,003h,003h	; e648  ........
	defb 0fbh,0fbh,0f9h,0f8h,0f8h,070h,0f8h,0f8h	; e650  .....p..
	defb 0e0h,0f0h,0f8h,0f8h,07ch,016h,0fch,0f8h	; e658  ....|...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e660  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e668  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e670  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,066h,014h	; e678  ...b.Bf.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e680  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e688  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e690  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e698  ........
	defb 016h,021h,021h,041h,051h,051h,051h,051h	; e6a0  .!!AQQQQ
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6c0  ........
	defb 051h,052h,032h,022h,024h,024h,046h,046h	; e6c8  QR2"$$FF
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6e8  ........
	defb 046h,03eh,03eh,03eh,03eh,03eh,03eh,01eh	; e6f0  F>>>>>>.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e6f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e700  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e708  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e710  ........
	defb 01eh,01fh,01fh,01fh,00fh,00eh,03fh,03fh	; e718  ......??
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e720  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e728  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e730  ........
	defb 000h,010h,030h,028h,050h,050h,048h,048h	; e738  ..0(PPHH
	defb 0f0h,0ffh,07fh,062h,082h,042h,066h,014h	; e740  ...b.Bf.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e748  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e750  ........
	defb 001h,001h,001h,000h,000h,000h,000h,000h	; e758  ........
	defb 0c8h,064h,013h,088h,044h,023h,018h,004h	; e760  .d..D#..
	defb 016h,0a2h,041h,041h,08dh,011h,021h,041h	; e768  ..AA..!A
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e770  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e778  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e780  ........
	defb 003h,000h,000h,03fh,07fh,07fh,07fh,077h	; e788  ...?...w
	defb 0c1h,042h,042h,0c2h,0f9h,0ffh,0ffh,0ffh	; e790  .BB.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e798  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7a8  ........
	defb 078h,07ch,07ch,07ch,038h,078h,0f0h,0c0h	; e7b0  x|||8x..
	defb 0ffh,007h,03eh,03eh,03eh,03eh,03eh,03eh	; e7b8  ..>>>>>>
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7d8  ........
	defb 03eh,03eh,03eh,03eh,03eh,01ch,0feh,0feh	; e7e0  >>>>>...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e7f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e800  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e808  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e810  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e818  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e820  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e828  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e830  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e838  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e840  ........
	defb 000h,060h,07eh,063h,060h,0e0h,0f1h,0f6h	; e848  .`~c`...
	defb 000h,000h,07ch,0c3h,000h,010h,010h,097h	; e850  ..|.....
	defb 000h,000h,000h,0e0h,03eh,03fh,03fh,0beh	; e858  ....>??.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e860  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e868  ........
	defb 0c8h,001h,002h,005h,01dh,012h,004h,009h	; e870  ........
	defb 048h,048h,088h,010h,020h,041h,081h,001h	; e878  HH.. A..
	defb 0beh,07ch,07ch,078h,078h,078h,078h,07ch	; e880  .||xxxx|
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e888  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e890  ........
	defb 006h,000h,000h,000h,000h,000h,000h,000h	; e898  ........
	defb 001h,003h,003h,003h,003h,001h,007h,007h	; e8a0  ........
	defb 07ch,0bch,0beh,0beh,0dch,0ceh,0bfh,0bfh	; e8a8  |.......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e8b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e8b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e8c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,0e0h	; e8c8  ........
	defb 000h,001h,001h,000h,000h,001h,000h,000h	; e8d0  ........
	defb 000h,0e0h,0feh,0feh,0c4h,004h,084h,084h	; e8d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e8e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e8e8  ........
	defb 090h,08fh,040h,020h,01eh,001h,000h,000h	; e8f0  ..@ ....
	defb 000h,007h,0f8h,000h,006h,0f9h,001h,002h	; e8f8  ........
	defb 048h,084h,002h,001h,001h,011h,008h,008h	; e900  H.......
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; e908  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e910  ........
	defb 000h,000h,003h,007h,007h,003h,003h,001h	; e918  ........
	defb 001h,002h,0feh,0ffh,0ffh,0ffh,0cdh,0e1h	; e920  ........
	defb 0f8h,000h,040h,0ffh,0f8h,0f8h,0f8h,0f0h	; e928  ..@.....
	defb 080h,080h,080h,000h,000h,000h,000h,000h	; e930  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e938  ........
	defb 001h,000h,000h,000h,000h,001h,000h,000h	; e940  ........
	defb 0f1h,0f9h,0f1h,039h,0fbh,0e3h,003h,001h	; e948  ...9....
	defb 0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h,0f0h	; e950  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e958  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e960  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e968  ........
	defb 001h,001h,001h,001h,001h,000h,003h,003h	; e970  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f8h,0f8h	; e978  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e980  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e988  ........
	defb 000h,000h,000h,00ch,00ah,00ah,009h,004h	; e990  ........
	defb 000h,000h,000h,000h,000h,000h,000h,080h	; e998  ........
	defb 000h,000h,000h,001h,001h,003h,004h,002h	; e9a0  ........
	defb 000h,000h,0c0h,0e0h,0e0h,0f0h,070h,030h	; e9a8  ......p0
	defb 000h,000h,000h,03fh,03dh,01eh,007h,001h	; e9b0  ...?=...
	defb 004h,002h,001h,000h,0f0h,0feh,0ffh,0ffh	; e9b8  ........
	defb 020h,01fh,000h,0c0h,03fh,000h,0c0h,0f1h	; e9c0   ...?...
	defb 002h,0f4h,008h,000h,080h,080h,09ch,012h	; e9c8  ........
	defb 030h,040h,080h,040h,020h,020h,020h,020h	; e9d0  0@.@    
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; e9d8  ........
	defb 03fh,007h,001h,000h,000h,000h,000h,000h	; e9e0  ?.......
	defb 0fah,0fch,0ffh,0ffh,03dh,00dh,001h,001h	; e9e8  ....=...
	defb 009h,004h,004h,083h,0cch,0f0h,0f8h,0f8h	; e9f0  ........
	defb 020h,020h,020h,020h,0a0h,040h,000h,000h	; e9f8      .@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea08  ........
	defb 001h,001h,001h,001h,003h,003h,003h,001h	; ea10  ........
	defb 0f8h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0e0h	; ea18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea30  ........
	defb 001h,001h,001h,001h,001h,000h,003h,003h	; ea38  ........
	defb 0f0h,0f0h,0f0h,0f0h,0f0h,0e0h,0f8h,0f8h	; ea40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea48  ........
	defb 000h,000h,000h,000h,000h,010h,038h,028h	; ea50  ......8(
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea58  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,076h,014h	; ea60  ...b.Bv.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea70  ........
	defb 026h,021h,018h,006h,001h,000h,000h,000h	; ea78  &!......
	defb 000h,0c7h,07ch,000h,0fch,003h,000h,000h	; ea80  ..|.....
	defb 0e3h,080h,010h,028h,024h,0b0h,050h,048h	; ea88  ...($.PH
	defb 080h,040h,040h,040h,040h,0c0h,080h,080h	; ea90  .@@@@...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ea98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eaa0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eaa8  ........
	defb 046h,041h,041h,07fh,07fh,07fh,0ffh,0dfh	; eab0  FAA.....
	defb 080h,000h,000h,000h,000h,000h,000h,000h	; eab8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eac0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eac8  ........
	defb 000h,000h,001h,001h,001h,003h,003h,003h	; ead0  ........
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0cfh,0cfh	; ead8  ........
	defb 000h,000h,000h,000h,000h,000h,080h,080h	; eae0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eae8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eaf0  ........
	defb 001h,001h,001h,001h,001h,000h,003h,003h	; eaf8  ........
	defb 0efh,0e7h,0f7h,0f7h,0f3h,0e1h,0f7h,0f7h	; eb00  ........
	defb 0c0h,0c0h,0c0h,0c0h,0e0h,0e0h,0e0h,080h	; eb08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,010h	; eb20  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,076h,014h	; eb28  ...b.Bv.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb40  ........
	defb 018h,068h,094h,04ah,025h,012h,009h,004h	; eb48  .h.J%...
	defb 016h,022h,023h,061h,041h,0c1h,081h,032h	; eb50  ."#aA..2
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb68  ........
	defb 002h,001h,000h,000h,000h,000h,000h,000h	; eb70  ........
	defb 042h,082h,042h,042h,07eh,07eh,07eh,07eh	; eb78  B.BB~~~~
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eb90  ........
	defb 000h,000h,000h,001h,001h,001h,001h,001h	; eb98  ........
	defb 0feh,0feh,0beh,0beh,0beh,0beh,0beh,0bfh	; eba0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eba8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ebb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ebb8  ........
	defb 001h,001h,001h,001h,001h,000h,007h,007h	; ebc0  ........
	defb 0bfh,0bfh,0dfh,0dfh,0dfh,0ceh,0bfh,0bfh	; ebc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ebd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ebd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ebe0  ........
	defb 000h,000h,000h,000h,002h,005h,005h,005h	; ebe8  ........
	defb 0f0h,0ffh,07fh,062h,082h,042h,064h,024h	; ebf0  ...b.Bd$
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ebf8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec00  ........
	defb 030h,04fh,040h,040h,03fh,000h,000h,000h	; ec08  0O@@?...
	defb 004h,0ffh,000h,000h,0feh,005h,004h,002h	; ec10  ........
	defb 0c2h,001h,001h,001h,001h,001h,081h,082h	; ec18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec30  ........
	defb 001h,000h,000h,000h,000h,000h,000h,000h	; ec38  ........
	defb 082h,082h,042h,042h,07eh,07fh,0ffh,0ffh	; ec40  ..BB~...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec58  ........
	defb 000h,001h,001h,003h,003h,003h,003h,003h	; ec60  ........
	defb 0feh,0feh,0deh,0deh,0deh,0deh,0deh,0deh	; ec68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ec80  ........
	defb 003h,003h,003h,003h,003h,001h,00fh,00fh	; ec88  ........
	defb 0dfh,0cfh,0cfh,0cfh,0cfh,087h,0dfh,0dfh	; ec90  ........
	defb 000h,000h,000h,080h,080h,000h,080h,080h	; ec98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eca0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eca8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ecb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ecb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ecc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ecc8  ........
	defb 000h,000h,000h,000h,000h,003h,00fh,01fh	; ecd0  ........
	defb 000h,000h,000h,000h,080h,0c0h,0e0h,030h	; ecd8  .......0
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ece0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ece8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ecf0  ........
	defb 00eh,002h,003h,000h,000h,000h,000h,000h	; ecf8  ........
	defb 010h,008h,0c6h,0a1h,020h,020h,020h,020h	; ed00  ....    
	defb 000h,000h,000h,000h,080h,040h,040h,020h	; ed08  .....@@ 
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed18  ........
	defb 000h,03fh,020h,028h,037h,000h,001h,001h	; ed20  .? (7...
	defb 040h,0c2h,044h,08ah,097h,095h,035h,02dh	; ed28  @.D...5-
	defb 020h,010h,010h,0c8h,078h,0f8h,0f8h,0f8h	; ed30   ...x...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed40  ........
	defb 002h,002h,002h,00fh,00dh,000h,000h,000h	; ed48  ........
	defb 06bh,05bh,04bh,08dh,085h,085h,01dh,01eh	; ed50  k[K.....
	defb 0f0h,0f0h,0c0h,0ffh,0ffh,0ffh,0ffh,0ffh	; ed58  ........
	defb 000h,000h,000h,0d8h,0fch,0feh,0efh,0c7h	; ed60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ed98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eda0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eda8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; edb0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; edb8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; edc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; edc8  ........
	defb 000h,000h,000h,000h,007h,007h,003h,003h	; edd0  ........
	defb 000h,000h,000h,000h,080h,0f8h,0f8h,010h	; edd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ede0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ede8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,038h	; edf0  .......8
	defb 004h,002h,003h,001h,002h,004h,004h,009h	; edf8  ........
	defb 010h,010h,010h,020h,020h,010h,010h,008h	; ee00  ...  ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee08  ........
	defb 018h,0dbh,0c0h,0dfh,0ffh,0ffh,0ffh,0dfh	; ee10  ........
	defb 0feh,007h,0f8h,0ffh,0ffh,0ffh,0ffh,003h	; ee18  ........
	defb 008h,088h,010h,0f0h,0f9h,0fdh,0feh,0f0h	; ee20  ........
	defb 084h,044h,062h,092h,012h,012h,00ch,01eh	; ee28  .Db.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee50  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee58  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee60  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee68  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee78  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee80  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee88  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee90  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ee98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eea0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eea8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eeb0  ........
	defb 000h,000h,004h,006h,005h,004h,002h,002h	; eeb8  ........
	defb 000h,001h,001h,001h,000h,0c1h,021h,011h	; eec0  ......!.
	defb 000h,0c0h,020h,020h,0a0h,020h,020h,020h	; eec8  ..  .   
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eed0  ........
	defb 000h,0c0h,0c1h,0ffh,0ffh,0ffh,0ffh,0dfh	; eed8  ........
	defb 001h,000h,0f0h,0ffh,0ffh,0ffh,0ffh,003h	; eee0  ........
	defb 009h,087h,043h,0a0h,0d0h,0e8h,0f6h,0e1h	; eee8  ..C.....
	defb 020h,020h,0e0h,07fh,001h,000h,000h,0ffh	; eef0    ......
	defb 000h,013h,06fh,04fh,087h,006h,0c6h,03eh	; eef8  ..oO...>
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef00  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef08  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef10  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef18  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef20  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef28  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef30  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef38  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef40  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef48  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef50  ........
	defb 000h,000h,000h,000h,000h,008h,00bh,00ch	; ef58  ........
	defb 000h,000h,000h,000h,03eh,0c1h,000h,000h	; ef60  ....>...
	defb 000h,000h,000h,000h,000h,0e0h,070h,088h	; ef68  ......p.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef70  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef78  ........
	defb 004h,003h,001h,011h,011h,036h,058h,07ch	; ef80  .....6X|
	defb 07dh,083h,001h,001h,000h,0f8h,006h,001h	; ef88  }.......
	defb 0c0h,000h,000h,000h,080h,040h,0f8h,060h	; ef90  .....@.`
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ef98  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efa0  ........
	defb 033h,000h,000h,000h,000h,000h,000h,000h	; efa8  3.......
	defb 0ffh,000h,000h,000h,000h,000h,000h,000h	; efb0  ........
	defb 0c0h,060h,000h,000h,000h,000h,000h,000h	; efb8  .`......
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efc0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efc8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efd0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efd8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efe0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; efe8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eff0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; eff8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f000  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f008  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f010  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f018  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f020  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f028  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f030  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f038  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f040  ........
	defb 000h,000h,000h,010h,011h,036h,058h,07ch	; f048  .....6X|
	defb 000h,000h,000h,000h,0fch,003h,000h,000h	; f050  ........
	defb 000h,000h,000h,000h,000h,080h,060h,010h	; f058  ......`.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f060  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f068  ........
	defb 032h,003h,004h,00bh,000h,000h,000h,000h	; f070  2.......
	defb 038h,0c6h,001h,0c0h,03fh,000h,000h,000h	; f078  8...?...
	defb 00ch,0f0h,008h,0e0h,000h,000h,000h,000h	; f080  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f088  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f090  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f098  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0a8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0b0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0b8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0c8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0d0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0d8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0e0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0e8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0f0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f0f8  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f100  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f108  ........
	defb 000h,000h,000h,000h,000h,000h,00fh,008h	; f110  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h	; f118  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h	; f120  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h	; f128  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f130  ........
	defb 008h,008h,008h,00fh,004h,004h,004h,004h	; f138  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; f140  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; f148  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; f150  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f158  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f160  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f168  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f170  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f178  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f180  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f188  ........
	defb 000h,000h,000h,000h,000h,000h,001h,003h	; f190  ........
	defb 000h,000h,000h,000h,000h,000h,0c0h,0e0h	; f198  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1a0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1a8  ........
	defb 000h,000h,000h,000h,000h,001h,003h,007h	; f1b0  ........
	defb 005h,00fh,007h,007h,003h,007h,00fh,00fh	; f1b8  ........
	defb 0e0h,0e0h,0e0h,0c0h,080h,080h,080h,080h	; f1c0  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f1c8  ........
	defb 000h,000h,000h,000h,000h,000h,0ffh,001h	; f1d0  ........
	defb 006h,009h,01dh,039h,07ch,0f4h,0ffh,0c0h	; f1d8  ...9|...
	defb 09fh,09fh,0dfh,0fdh,0fah,076h,0ffh,000h	; f1e0  .....v..
	defb 080h,080h,000h,000h,000h,000h,0ffh,000h	; f1e8  ........
	defb 000h,000h,000h,000h,060h,060h,0e0h,0c0h	; f1f0  ....``..
	defb 003h,007h,00fh,0ffh,01eh,03eh,07ch,0f8h	; f1f8  .....>|.
	defb 0c0h,080h,080h,0ffh,000h,000h,000h,000h	; f200  ........
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; f208  ........
	defb 000h,000h,001h,0ffh,003h,006h,00ch,018h	; f210  ........
	defb 0c0h,0c0h,080h,080h,000h,000h,000h,000h	; f218  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f220  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f228  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f230  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f238  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f240  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f248  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f250  ........
	defb 000h,000h,000h,000h,000h,000h,03ch,07eh	; f258  ......<~
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f260  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f268  ........
	defb 000h,000h,000h,000h,000h,000h,001h,003h	; f270  ........
	defb 000h,000h,000h,000h,000h,000h,0b8h,0bfh	; f278  ........
	defb 07eh,05eh,0feh,07eh,07eh,01ch,0feh,0ffh	; f280  ~^.~~...
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f288  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; f290  ........
	defb 001h,000h,000h,000h,000h,000h,0ffh,000h	; f298  ........
	defb 0bfh,007h,0c0h,0eah,0f5h,0bdh,0ffh,00eh	; f2a0  ........
	defb 0ffh,00fh,077h,07fh,07fh,0feh,0ffh,000h	; f2a8  ..w.....
	defb 000h,000h,000h,000h,000h,000h,0ffh,000h	; f2b0  ........
	defb 000h,000h,000h,000h,060h,060h,0e0h,0c0h	; f2b8  ....``..
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h	; f2c0  ........
	defb 00fh,007h,003h,0ffh,000h,000h,000h,000h	; f2c8  ........
	defb 000h,080h,0c0h,0ffh,0e0h,0f0h,078h,03ch	; f2d0  ......x<
	defb 000h,000h,001h,0ffh,003h,006h,00ch,018h	; f2d8  ........
	defb 0c0h,0c0h,080h,080h,000h,000h,000h,000h	; f2e0  ........

; ----------------------------------------------------------------------
; DATOS hueco: Todo 0xFF
;   0xf2e8..0xf300  (24 bytes)
DATA_F2E8:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f2e8  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; f2f8  ........
