; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - el programa de sonido que va dentro de la base de datos (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00122


; ----------------------------------------------------------------------
; DATOS direcciones: La de EXTERN, la de SFX (ninguna), la de la interrupcion
;   y la tabla de sonidos
;   0x0122..0x012a  (8 bytes)

; ----------------------------------------------------------------------
; ===== TRES PROGRAMAS DE FUERA: EXTERN, SFX Y LA INTERRUPCION =====
; Al arrancar, el interprete (0xCFF3) copia estas tres direcciones a su tabla de saltos. Un cero deja lo que hubiera: por eso SFX es la del interprete.
; ----------------------------------------------------------------------
DATA_direcciones:
	defw 0027bh,00000h,0013ch,004a7h	; 0122  -> empieza_sonido 0x0000 interrupcion_de_sonido DATA_tabla_de_sonidos

; ----------------------------------------------------------------------
; DATOS sin_uso: Ceros
;   0x012a..0x013c  (18 bytes)
DATA_sin_uso:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 012a  ..................

; ======================================================================
; CODIGO 0x013c..0x01f9  (189 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO, CINCUENTA VECES POR SEGUNDO =====
; Cada vez hace de nuevo los catorce registros del PSG con los sonidos que haya sonando, hasta ocho, y los escribe. Un canal es para los ruidos y otro para las
; notas; si coinciden dos sonidos, manda el de mas volumen.
; ----------------------------------------------------------------------
interrupcion_de_sonido:
	scf			;013c   ; acarreo: para quien llama
interruptor:		; Un nop. Con un ret (0xC9), que pone la segunda parte con CALL (0x3F56), se queda callado
	nop			;013d
	push de			;013e
	push bc			;013f
	push ix		;0140
	ld hl,001f9h		;0142   ; los registros
	ld de,001fah		;0145
	ld bc,0000dh		;0148
	ld (hl),000h		;014b   ; a cero
	ldir		;014d   ; copia 13 bytes
	ld a,038h		;014f   ; tonos si, ruidos no
	ld (00200h),a		;0151   ; el mezclador (R7)
	call avanza_sonidos		;0154   ; un paso de cada uno de los ocho
	ld hl,00206h		;0157   ; del ultimo registro
	ld b,00eh		;015a   ; catorce
escribe_registros:
	push bc			;015c
	ld a,b			;015d
	dec a			;015e
	out (0a0h),a		;015f   ; el registro del PSG
	ld a,(hl)			;0161   ; su valor
	dec hl			;0162
	out (0a1h),a		;0163   ; al PSG
	pop bc			;0165
	djnz escribe_registros		;0166
	pop ix		;0168
	pop bc			;016a
	pop de			;016b
	scf			;016c
	ret			;016d
avanza_sonidos:		; Un paso de cada uno de los ocho
	ld ix,00269h		;016e   ; los que suenan
	ld b,008h		;0172   ; ocho sitios
avanza_otro:
	push bc			;0174
	call un_paso		;0175   ; pone en los registros el paso que toca del sonido de
	inc ix		;0178   ; dos bytes cada uno
	inc ix		;017a
	pop bc			;017c
	djnz avanza_otro		;017d
	ret			;017f
un_paso:		; Pone en los registros el paso que toca del sonido de (ix)
	ld a,(ix+000h)		;0180   ; cual suena
	inc a			;0183   ; 0xFF: ninguno
	ret z			;0184
	ld e,(ix+001h)		;0185   ; por que paso va
	ld hl,(00128h)		;0188   ; la tabla de sonidos
	call palabra_A		;018b   ; donde empieza el sonido
	ld a,(hl)			;018e   ; cuantos pasos tiene
	ld d,000h		;018f
	add hl,de			;0191   ; dos bytes por paso
	add hl,de			;0192
	inc hl			;0193   ; detras del primer byte
	ld d,a			;0194
	and 07fh		;0195   ; el bit 7 no cuenta
	inc e			;0197   ; el paso siguiente
	cp e			;0198   ; era el ultimo?
	jr nz,lo_pone		;0199
	ld (ix+000h),0ffh		;019b   ; si: el sitio queda libre
lo_pone:
	ld (ix+001h),e		;019f
	call lee_palabra		;01a2   ; los dos bytes del paso
	rl d		;01a5   ; el bit 7 del primer byte del sonido dice de que clase es
	ex de,hl			;01a7   ; el paso, en DE
	ld hl,00203h		;01a8   ; el volumen del canal C
	jr nc,es_un_ruido		;01ab   ; bit 7 a cero: es un ruido
	ld a,d			;01ad
	rrca			;01ae   ; el volumen, en los cuatro bits altos
	rrca			;01af
	rrca			;01b0
	rrca			;01b1
	and 00fh		;01b2
	cp (hl)			;01b4   ; suena ya otro mas fuerte
	ret c			;01b5   ; si: se deja
	ld (hl),a			;01b6
	ld (001fdh),de		;01b7   ; los doce bits de abajo son la frecuencia del canal C
	ret			;01bb
es_un_ruido:
	ld a,d			;01bc
	and 00fh		;01bd   ; el volumen, en los cuatro bits de abajo
	dec hl			;01bf   ; el del canal B
	cp (hl)			;01c0   ; suena ya otro mas fuerte
	ret c			;01c1
	ld (hl),a			;01c2
	ld a,e			;01c3   ; el segundo byte
	ld (001ffh),a		;01c4   ; el tono del ruido (R6)
	rrca			;01c7   ; y ademas hace una nota
	and 070h		;01c8
	ld e,a			;01ca
	ld a,d			;01cb
	rrca			;01cc
	rrca			;01cd
	rrca			;01ce
	rrca			;01cf
	and 00fh		;01d0
	or e			;01d2   ; el numero de la nota
	ld e,a			;01d3
	call frecuencia_de_la_nota		;01d4   ; la tabla de frecuencias
lo_apunta:
	ld (001fbh),hl		;01d7   ; la frecuencia del canal B (R2 y R3)
	ld a,e			;01da
	cp 07fh		;01db   ; la 127 quiere decir sin nota
	ld a,02ah		;01dd   ; el mezclador: ruido en B, sin tono
	jr z,pon_mezclador		;01df
	ld a,028h		;01e1   ; ruido y tono en B
pon_mezclador:
	ld (00200h),a		;01e3   ; en R7
	ret			;01e6
frecuencia_de_la_nota:		; La nota A. La tabla empieza en 0x0207 con la 24, y por eso la cuenta sale de 0x01D7
	ld hl,lo_apunta		;01e7
palabra_A:		; La palabra numero A de la tabla HL
	call suma_dos_veces		;01ea   ; suma a HL dos veces A
lee_palabra:
	ld a,(hl)			;01ed
	inc hl			;01ee
	ld h,(hl)			;01ef
	ld l,a			;01f0
	ret			;01f1
suma_dos_veces:		; Suma a HL dos veces A
	add a,a			;01f2
	add a,l			;01f3   ; y con acarreo, a la parte alta
	ld l,a			;01f4
	adc a,h			;01f5
	sub l			;01f6
	ld h,a			;01f7
	ret			;01f8

; ----------------------------------------------------------------------
; DATOS registros: Los catorce registros que se van a escribir en el PSG
;   0x01f9..0x0207  (14 bytes)
DATA_registros:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01f9  ..............

; ----------------------------------------------------------------------
; DATOS frecuencias: Las notas, de la 24 a la 71: cuatro octavas
;   0x0207..0x0267  (96 bytes)
DATA_frecuencias:
	defw 0034fh,00320h,002f3h,002c9h,002a1h,0027bh,00257h,00236h,00216h,001f8h,001dch,001c1h	; 0207
	defw 001a8h,00190h,00179h,00164h,00150h,0013dh,0012ch,0011bh,0010bh,000fch,000eeh,000e0h	; 021f
	defw 000d4h,000c8h,000bdh,000b2h,000a8h,0009fh,00096h,0008dh,00085h,0007eh,00077h,00070h	; 0237
	defw 0006ah,00064h,0005eh,00059h,00054h,0004fh,0004bh,00047h,00043h,0003fh,0003bh,00038h	; 024f

; ----------------------------------------------------------------------
; DATOS sonido_nuevo: El sonido que se ha pedido y un cero: su paso
;   0x0267..0x0269  (2 bytes)
DATA_sonido_nuevo:
	defb 000h,000h	; 0267

; ----------------------------------------------------------------------
; DATOS sonando: Los ocho que pueden sonar a la vez: cual (0xFF, ninguno) y
;   por que paso va. Los dos ultimos bytes son el tope
;   0x0269..0x027b  (18 bytes)
DATA_sonando:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0269  ................
	defb 0ffh,000h	; 0279

; ======================================================================
; CODIGO 0x027b..0x029d  (34 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EXTERN: EMPIEZA UN SONIDO =====
; ----------------------------------------------------------------------
empieza_sonido:		; El sonido A
	push bc			;027b
	ld (00267h),a		;027c   ; detras de esos dos bytes va la lista
	ld a,0ffh		;027f   ; el tope: lo que haya detras de los ocho se pierde
	ld (00279h),a		;0281
	ld hl,00269h		;0284   ; la lista
	ld bc,00002h		;0287   ; a mover, por lo menos, dos
busca_hueco:
	ld a,(hl)			;028a
	inc a			;028b   ; vacio?
	jr z,lo_mete_delante		;028c
	inc hl			;028e   ; el siguiente
	inc hl			;028f
	inc c			;0290   ; y dos mas que mover
	inc c			;0291
	jp busca_hueco		;0292
lo_mete_delante:
	ld d,h			;0295
	ld e,l			;0296
	inc de			;0297   ; un hueco de dos bytes delante
	dec hl			;0298
	lddr		;0299   ; corre los que hay y mete el nuevo
	pop bc			;029b
	ret			;029c

; ----------------------------------------------------------------------
; DATOS sonido_0: El sonido 0, disparo recibido: 16 pasos de ruido. Suenan los
;   33 primeros bytes de 64
;   0x029d..0x02dd  (64 bytes)

; ----------------------------------------------------------------------
; ===== LOS SONIDOS =====
; El primer byte es el numero de pasos y, en el bit 7, la clase. Con el bit a uno, cada paso es una palabra: volumen en los cuatro bits altos y frecuencia
; en los otros doce. A cero, dos bytes: el tono del ruido y la nota en el primero y en la mitad alta del segundo, y el volumen en la baja.
; ESTAN MAL PASADOS: cada uno ocupa justo el doble de lo que dice su primer byte, y uno de cada dos bytes sobra. Lleva la cifra baja del de antes y la
; alta del siguiente, como si alguien hubiera leido una ristra de cifras hexadecimales avanzando de una en una y no de dos en dos. Quitando los que sobran
; salen notas que suben o bajan y se apagan; el programa no los quita, y lo que suena es otra cosa.
; ----------------------------------------------------------------------
DATA_sonido_0:
	defb 010h,00fh,0ffh,0ffh,0ffh,0ffh,0f5h,05fh,0fdh,0dfh,0feh,0efh,0fdh,0dfh,0f4h,04fh	; 029d  ......._.......O
	defb 0fdh,0dfh,0fdh,0dfh,0fch,0cfh,0f3h,03fh,0fch,0cfh,0fch,0cfh,0fbh,0bfh,0f2h,02fh	; 02ad  .......?......./
	defb 0fbh,0bfh,0fbh,0bfh,0f9h,09fh,0f1h,01fh,0f9h,09fh,0fah,0afh,0f8h,08fh,0f0h,00fh	; 02bd  ................
	defb 0f8h,08fh,0f9h,09fh,0f7h,07eh,0efh,0ffh,0f7h,07fh,0f8h,08fh,0f6h,06eh,0eeh,0f0h	; 02cd  .....~.......n..

; ----------------------------------------------------------------------
; DATOS sonido_1: El sonido 1, explosion: 33 pasos de ruido. Suenan los 67
;   primeros bytes de 134
;   0x02dd..0x0363  (134 bytes)
DATA_sonido_1:
	defb 021h,01eh,0e1h,01fh,0ffh,0feh,0e1h,01fh,0ffh,0feh,0e4h,04fh,0ffh,0feh,0e7h,07fh	; 02dd  !..........O....
	defb 0ffh,0feh,0eah,0afh,0feh,0eeh,0edh,0dfh,0feh,0efh,0f0h,00fh,0feh,0eeh,0edh,0dfh	; 02ed  ................
	defb 0feh,0eeh,0eah,0afh,0fdh,0deh,0e7h,07fh,0fdh,0deh,0e4h,04fh,0fdh,0deh,0e3h,03fh	; 02fd  ...........O...?
	defb 0fch,0ceh,0e1h,01fh,0fch,0ceh,0e3h,03fh,0fbh,0beh,0e7h,07fh,0fbh,0beh,0eah,0b0h	; 030d  .......?........
	defb 0fah,0aeh,0edh,0dfh,0fah,0afh,0f0h,00fh,0f9h,09eh,0edh,0dfh,0f9h,09eh,0eah,0afh	; 031d  ................
	defb 0f8h,08eh,0e7h,07fh,0f8h,08eh,0e4h,04fh,0f8h,08eh,0e1h,01fh,0f8h,08eh,0e4h,04fh	; 032d  .......O.......O
	defb 0f7h,07eh,0e7h,07fh,0f7h,07eh,0eah,0afh,0f7h,07eh,0edh,0dfh,0f7h,07fh,0f0h,00fh	; 033d  .~...~...~......
	defb 0f6h,06eh,0edh,0dfh,0f6h,06eh,0eah,0afh,0f6h,06eh,0e7h,07fh,0f6h,06eh,0e4h,050h	; 034d  .n...n...n...n.P
	defb 0f5h,05eh,0e1h,01fh,0f5h,050h	; 035d

; ----------------------------------------------------------------------
; DATOS sonido_2: El sonido 2, disparo de la nave: 10 pasos de nota. Suenan
;   los 21 primeros bytes de 42
;   0x0363..0x038d  (42 bytes)
DATA_sonido_2:
	defb 08ah,0a2h,020h,00fh,0f3h,039h,090h,00fh,0f1h,01bh,0bch,0cfh,0f2h,025h,05eh,0efh	; 0363  .. ..9.......%^.
	defb 0f1h,012h,026h,06fh,0f2h,021h,013h,03fh,0f1h,019h,090h,00fh,0f1h,01ch,0c8h,08fh	; 0373  ..&o.!.?........
	defb 0f0h,00ch,0c8h,08fh,0f0h,006h,064h,04fh,0f0h,010h	; 0383  ......dO..

; ----------------------------------------------------------------------
; DATOS sonido_3: El sonido 3, salto hiperespacial: 36 pasos de nota. Suenan
;   los 73 primeros bytes de 146
;   0x038d..0x041f  (146 bytes)
DATA_sonido_3:
	defb 0a4h,041h,01dh,0dfh,0f2h,021h,01dh,0dfh,0f2h,021h,01eh,0ech,0c2h,021h,01eh,0ech	; 038d  .A...!...!...!..
	defb 0c2h,021h,01eh,0ech,0c2h,021h,01fh,0fbh,0b2h,021h,01fh,0fbh,0b2h,021h,01fh,0fbh	; 039d  .!...!...!...!..
	defb 0b2h,022h,020h,00ah,0a2h,022h,020h,00ah,0a2h,022h,020h,00ah,0a2h,022h,020h,009h	; 03ad  ." .." .." .." .
	defb 092h,022h,021h,019h,092h,022h,021h,019h,092h,022h,021h,019h,092h,020h,00eh,0f0h	; 03bd  ."!.."!.."!.. ..
	defb 0f1h,010h,00eh,0ech,0c1h,010h,00eh,0ech,0c1h,010h,00fh,0fbh,0b1h,010h,00fh,0fbh	; 03cd  ................
	defb 0b1h,010h,00fh,0fah,0a1h,011h,010h,00ah,0a1h,011h,010h,009h,091h,011h,010h,009h	; 03dd  ................
	defb 091h,011h,010h,009h,091h,011h,011h,018h,081h,011h,011h,018h,081h,011h,011h,018h	; 03ed  ................
	defb 081h,011h,011h,017h,071h,011h,011h,017h,071h,011h,012h,027h,071h,011h,012h,030h	; 03fd  ....q...q..'q..0
	defb 071h,011h,012h,026h,061h,011h,012h,026h,061h,011h,012h,026h,061h,011h,012h,026h	; 040d  q..&a..&a..&a..&
	defb 061h,010h	; 041d

; ----------------------------------------------------------------------
; DATOS sonido_4: El sonido 4, tecla: 6 pasos de nota. Suenan los 13 primeros
;   bytes de 26
;   0x041f..0x0439  (26 bytes)
DATA_sonido_4:
	defb 086h,069h,090h,00fh,0f1h,01ch,0c8h,08eh,0e0h,000h,00eh,0ech,0c1h,018h,087h,07ah	; 041f  .i.............z
	defb 0a0h,006h,064h,048h,080h,003h,032h,026h,060h,010h	; 042f  ..dH..2&`.

; ----------------------------------------------------------------------
; DATOS sonido_5: El sonido 5, letrero de estado: 6 pasos de nota. Suenan los
;   13 primeros bytes de 26
;   0x0439..0x0453  (26 bytes)
DATA_sonido_5:
	defb 086h,06ah,0a4h,04eh,0e1h,019h,090h,00dh,0d1h,017h,07ch,0cch,0c1h,016h,068h,08bh	; 0439  .j.N......|...h.
	defb 0b1h,015h,054h,04ah,0a1h,014h,040h,009h,091h,010h	; 0449  ..TJ..@...

; ----------------------------------------------------------------------
; DATOS sonido_6: El sonido 6, error de coordenadas: 10 pasos de nota. Suenan
;   los 21 primeros bytes de 42
;   0x0453..0x047d  (42 bytes)
DATA_sonido_6:
	defb 08ah,0a6h,06bh,0bfh,0f3h,03bh,0beh,0efh,0f3h,038h,083h,03fh,0f4h,04eh,0e5h,05fh	; 0453  ..k..;...8.?.N._
	defb 0f4h,046h,061h,01fh,0f5h,05bh,0bdh,0dfh,0f5h,055h,053h,03fh,0f6h,06dh,0dch,0ceh	; 0463  .Fa..[...US?.m..
	defb 0e6h,061h,018h,08dh,0d7h,07bh,0b0h,00ch,0c7h,070h	; 0473  .a...{...p

; ----------------------------------------------------------------------
; DATOS sonido_7: El sonido 7, cifra o final de coordenadas: 10 pasos de nota.
;   Suenan los 21 primeros bytes de 42
;   0x047d..0x04a7  (42 bytes)
DATA_sonido_7:
	defb 08ah,0a5h,050h,00fh,0f0h,002h,028h,08eh,0e0h,006h,064h,04dh,0d0h,003h,032h,02ch	; 047d  ..P...(...dM..2,
	defb 0c0h,007h,078h,08bh,0b0h,003h,03ch,0cah,0a0h,006h,064h,049h,090h,003h,032h,028h	; 048d  ..x...<...dI..2(
	defb 080h,005h,050h,007h,070h,002h,028h,086h,060h,010h	; 049d  ..P.p.(.`.

; ----------------------------------------------------------------------
; DATOS tabla_de_sonidos: Donde empieza cada uno; la primera palabra no se
;   usa, porque la cuenta empieza en uno
;   0x04a7..0x04b9  (18 bytes)
DATA_tabla_de_sonidos:
	defw 00000h,0029dh,002ddh,00363h,0038dh,0041fh,00439h,00453h	; 04a7
	defw 0047dh	; 04b7  -> DATA_sonido_7
