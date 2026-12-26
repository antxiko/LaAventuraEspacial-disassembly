; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - la base de datos de la segunda parte
; ==========================================================================

	org 00100h


; ===== LA CABECERA =====
DATA_cabecera:
; version 2 de DAAD
	defb 002h	; 0100
; el ordenador (4, MSX) y el idioma (1, español)
	defb 041h	; 0101
; la palabra vacia, _
	defb 05fh	; 0102
; cuantos hay: objetos 44, localidades 47, mensajes 164, mensajes del sistema 176 y procesos 39
	defb 02ch,02fh,0a4h,0b0h,027h	; 0103
; donde esta: letras
	defw 00579h	; 0108
; donde esta: procesos
	defw 05785h	; 010a
; donde esta: textos de objetos
	defw 0337bh	; 010c
; donde esta: textos de localidades
	defw 03ce7h	; 010e
; donde esta: textos de mensajes
	defw 03034h	; 0110
; donde esta: textos de sistema
	defw 00d6fh	; 0112
; donde esta: conexiones
	defw 03deah	; 0114
; donde esta: vocabulario
	defw 0034fh	; 0116
; donde esta: donde
	defw 03f24h	; 0118
; donde esta: nombres
	defw 03e48h	; 011a
; donde esta: pesos
	defw 03ea0h	; 011c
; donde esta: extra
	defw 03ecch	; 011e
; donde esta: el final
	defw 057d3h	; 0120

; ===== EL PROGRAMA DE SONIDO QUE VA DENTRO DE LA BASE DE DATOS (SEGUNDA PARTE) =====
DATA_programa_sonido_b:
; es un programa: esta leido en src/sonido_b.asm
	defb 07bh,002h,000h,000h,03ch,001h,049h,003h,000h,000h,000h,000h,000h,000h,000h,000h	; 0122
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,037h,000h,0d5h,0c5h,0ddh,0e5h	; 0132
	defb 021h,0f9h,001h,011h,0fah,001h,001h,00dh,000h,036h,000h,0edh,0b0h,03eh,038h,032h	; 0142
	defb 000h,002h,0cdh,06eh,001h,021h,006h,002h,006h,00eh,0c5h,078h,03dh,0d3h,0a0h,07eh	; 0152
	defb 02bh,0d3h,0a1h,0c1h,010h,0f4h,0ddh,0e1h,0c1h,0d1h,037h,0c9h,0ddh,021h,069h,002h	; 0162
	defb 006h,008h,0c5h,0cdh,080h,001h,0ddh,023h,0ddh,023h,0c1h,010h,0f5h,0c9h,0ddh,07eh	; 0172
	defb 000h,03ch,0c8h,0ddh,05eh,001h,02ah,028h,001h,0cdh,0eah,001h,07eh,016h,000h,019h	; 0182
	defb 019h,023h,057h,0e6h,07fh,01ch,0bbh,020h,004h,0ddh,036h,000h,0ffh,0ddh,073h,001h	; 0192
	defb 0cdh,0edh,001h,0cbh,012h,0ebh,021h,003h,002h,030h,00fh,07ah,00fh,00fh,00fh,00fh	; 01a2
	defb 0e6h,00fh,0beh,0d8h,077h,0edh,053h,0fdh,001h,0c9h,07ah,0e6h,00fh,02bh,0beh,0d8h	; 01b2
	defb 077h,07bh,032h,0ffh,001h,00fh,0e6h,070h,05fh,07ah,00fh,00fh,00fh,00fh,0e6h,00fh	; 01c2
	defb 0b3h,05fh,0cdh,0e7h,001h,022h,0fbh,001h,07bh,0feh,07fh,03eh,02ah,028h,002h,03eh	; 01d2
	defb 028h,032h,000h,002h,0c9h,021h,0d7h,001h,0cdh,0f2h,001h,07eh,023h,066h,06fh,0c9h	; 01e2
	defb 087h,085h,06fh,08ch,095h,067h,0c9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01f2
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,04fh,003h,020h,003h,0f3h,002h,0c9h,002h,0a1h,002h,07bh	; 0202
	defb 002h,057h,002h,036h,002h,016h,002h,0f8h,001h,0dch,001h,0c1h,001h,0a8h,001h,090h	; 0212
	defb 001h,079h,001h,064h,001h,050h,001h,03dh,001h,02ch,001h,01bh,001h,00bh,001h,0fch	; 0222
	defb 000h,0eeh,000h,0e0h,000h,0d4h,000h,0c8h,000h,0bdh,000h,0b2h,000h,0a8h,000h,09fh	; 0232
	defb 000h,096h,000h,08dh,000h,085h,000h,07eh,000h,077h,000h,070h,000h,06ah,000h,064h	; 0242
	defb 000h,05eh,000h,059h,000h,054h,000h,04fh,000h,04bh,000h,047h,000h,043h,000h,03fh	; 0252
	defb 000h,03bh,000h,038h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 0262
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0c5h,032h,067h,002h,03eh,0ffh,032h	; 0272
	defb 079h,002h,021h,069h,002h,001h,002h,000h,07eh,03ch,028h,007h,023h,023h,00ch,00ch	; 0282
	defb 0c3h,08ah,002h,054h,05dh,013h,02bh,0edh,0b8h,0c1h,0c9h,086h,069h,090h,00fh,0f1h	; 0292
	defb 01ch,0c8h,08eh,0e0h,000h,00eh,0ech,0c1h,018h,087h,07ah,0a0h,006h,064h,048h,080h	; 02a2
	defb 003h,032h,026h,060h,010h,0a4h,041h,01dh,0dfh,0f2h,021h,01dh,0dfh,0f2h,021h,01eh	; 02b2
	defb 0ech,0c2h,021h,01eh,0ech,0c2h,021h,01eh,0ech,0c2h,021h,01fh,0fbh,0b2h,021h,01fh	; 02c2
	defb 0fbh,0b2h,021h,01fh,0fbh,0b2h,022h,020h,00ah,0a2h,022h,020h,00ah,0a2h,022h,020h	; 02d2
	defb 00ah,0a2h,022h,020h,009h,092h,022h,021h,019h,092h,022h,021h,019h,092h,022h,021h	; 02e2
	defb 019h,092h,020h,00eh,0f0h,0f1h,010h,00eh,0ech,0c1h,010h,00eh,0ech,0c1h,010h,00fh	; 02f2
	defb 0fbh,0b1h,010h,00fh,0fbh,0b1h,010h,00fh,0fah,0a1h,011h,010h,00ah,0a1h,011h,010h	; 0302
	defb 009h,091h,011h,010h,009h,091h,011h,010h,009h,091h,011h,011h,018h,081h,011h,011h	; 0312
	defb 018h,081h,011h,011h,018h,081h,011h,011h,017h,071h,011h,011h,017h,071h,011h,012h	; 0322
	defb 027h,071h,011h,012h,030h,071h,011h,012h,026h,061h,011h,012h,026h,061h,011h,012h	; 0332
	defb 026h,061h,011h,012h,026h,061h,010h,000h,000h,09dh,002h,0b7h,002h	; 0342

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; ABRIR: verbo 61
	defb 0beh,0bdh,0adh,0b6h,0adh,03dh,000h	; 034f
; ACCES: nombre 98
	defb 0beh,0bch,0bch,0bah,0ach,062h,002h	; 0356
; AGUJE: nombre 86
	defb 0beh,0b8h,0aah,0b5h,0bah,056h,002h	; 035d
; ALMAC: verbo 71
	defb 0beh,0b3h,0b2h,0beh,0bch,047h,000h	; 0364
; ANGEL: verbo 69
	defb 0beh,0b1h,0b8h,0bah,0b3h,045h,000h	; 036b
; BAJAR: verbo 7
	defb 0bdh,0beh,0b5h,0beh,0adh,007h,000h	; 0372
; BARRE: nombre 93
	defb 0bdh,0beh,0adh,0adh,0bah,05dh,002h	; 0379
; BEAME: nombre 82
	defb 0bdh,0bah,0beh,0b2h,0bah,052h,002h	; 0380
; BOMB1: nombre 79
	defb 0bdh,0b0h,0b2h,0bdh,0ceh,04fh,002h	; 0387
; BOMB2: nombre 80
	defb 0bdh,0b0h,0b2h,0bdh,0cdh,050h,002h	; 038e
; BOTON: nombre 75
	defb 0bdh,0b0h,0abh,0b0h,0b1h,04bh,002h	; 0395
; CABLE: nombre 87
	defb 0bch,0beh,0bdh,0b3h,0bah,057h,002h	; 039c
; CANES: verbo 200
	defb 0bch,0beh,0b1h,0bah,0ach,0c8h,000h	; 03a3
; CERRA: verbo 62
	defb 0bch,0bah,0adh,0adh,0beh,03eh,000h	; 03aa
; CIERR: nombre 90
	defb 0bch,0b6h,0bah,0adh,0adh,05ah,002h	; 03b1
; COGER: verbo 59
	defb 0bch,0b0h,0b8h,0bah,0adh,03bh,000h	; 03b8
; COMP2: nombre 100
	defb 0bch,0b0h,0b2h,0afh,0cdh,064h,002h	; 03bf
; COMPU: nombre 99
	defb 0bch,0b0h,0b2h,0afh,0aah,063h,002h	; 03c6
; CORPA: nombre 96
	defb 0bch,0b0h,0adh,0afh,0beh,060h,002h	; 03cd
; CORPP: nombre 94
	defb 0bch,0b0h,0adh,0afh,0afh,05eh,002h	; 03d4
; CORPR: nombre 95
	defb 0bch,0b0h,0adh,0afh,0adh,05fh,002h	; 03db
; CORPS: nombre 97
	defb 0bch,0b0h,0adh,0afh,0ach,061h,002h	; 03e2
; CORTO: verbo 52
	defb 0bch,0b0h,0adh,0abh,0b0h,034h,000h	; 03e9
; CUBIC: nombre 60
	defb 0bch,0aah,0bdh,0b6h,0bch,03ch,002h	; 03f0
; DEJAR: verbo 60
	defb 0bbh,0bah,0b5h,0beh,0adh,03ch,000h	; 03f7
; DESTO: nombre 70
	defb 0bbh,0bah,0ach,0abh,0b0h,046h,002h	; 03fe
; E: verbo 3
	defb 0bah,0dfh,0dfh,0dfh,0dfh,003h,000h	; 0405
; ELAST: nombre 74
	defb 0bah,0b3h,0beh,0ach,0abh,04ah,002h	; 040c
; ENTRA: verbo 5
	defb 0bah,0b1h,0abh,0adh,0beh,005h,000h	; 0413
; ESCUC: verbo 55
	defb 0bah,0ach,0bch,0aah,0bch,037h,000h	; 041a
; ESPE1: nombre 88
	defb 0bah,0ach,0afh,0bah,0ceh,058h,002h	; 0421
; ESPE2: nombre 89
	defb 0bah,0ach,0afh,0bah,0cdh,059h,002h	; 0428
; ESPEJ: verbo 10
	defb 0bah,0ach,0afh,0bah,0b5h,00ah,000h	; 042f
; ESPER: verbo 53
	defb 0bah,0ach,0afh,0bah,0adh,035h,000h	; 0436
; EXAMI: verbo 58
	defb 0bah,0a7h,0beh,0b2h,0b6h,03ah,000h	; 043d
; FIN: verbo 74
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,04ah,000h	; 0444
; GASES: nombre 72
	defb 0b8h,0beh,0ach,0bah,0ach,048h,002h	; 044b
; HOLOM: nombre 92
	defb 0b7h,0b0h,0b3h,0b0h,0b2h,05ch,002h	; 0452
; INTER: nombre 84
	defb 0b6h,0b1h,0abh,0bah,0adh,054h,002h	; 0459
; INVEN: verbo 56
	defb 0b6h,0b1h,0a9h,0bah,0b1h,038h,000h	; 0460
; JUGAD: verbo 72
	defb 0b5h,0aah,0b8h,0beh,0bbh,048h,000h	; 0467
; LANZA: nombre 85
	defb 0b3h,0beh,0b1h,0a5h,0beh,055h,002h	; 046e
; LASER: nombre 69
	defb 0b3h,0beh,0ach,0bah,0adh,045h,002h	; 0475
; LEGIO: verbo 73
	defb 0b3h,0bah,0b8h,0b6h,0b0h,049h,000h	; 047c
; LOADC: nombre 52
	defb 0b3h,0b0h,0beh,0bbh,0bch,034h,002h	; 0483
; MAPA: verbo 9
	defb 0b2h,0beh,0afh,0beh,0dfh,009h,000h	; 048a
; MAQUI: nombre 81
	defb 0b2h,0beh,0aeh,0aah,0b6h,051h,002h	; 0491
; METER: verbo 65
	defb 0b2h,0bah,0abh,0bah,0adh,041h,000h	; 0498
; MIRAR: verbo 54
	defb 0b2h,0b6h,0adh,0beh,0adh,036h,000h	; 049f
; N: verbo 1
	defb 0b1h,0dfh,0dfh,0dfh,0dfh,001h,000h	; 04a6
; O: verbo 4
	defb 0b0h,0dfh,0dfh,0dfh,0dfh,004h,000h	; 04ad
; PANEL: nombre 91
	defb 0afh,0beh,0b1h,0bah,0b3h,05bh,002h	; 04b4
; PIEDR: verbo 67
	defb 0afh,0b6h,0bah,0bbh,0adh,043h,000h	; 04bb
; PONER: verbo 63
	defb 0afh,0b0h,0b1h,0bah,0adh,03fh,000h	; 04c2
; PSYCH: nombre 68
	defb 0afh,0ach,0a6h,0bch,0b7h,044h,002h	; 04c9
; PUERT: nombre 101
	defb 0afh,0aah,0bah,0adh,0abh,065h,002h	; 04d0
; QUITA: verbo 64
	defb 0aeh,0aah,0b6h,0abh,0beh,040h,000h	; 04d7
; RAMLO: nombre 53
	defb 0adh,0beh,0b2h,0b3h,0b0h,035h,002h	; 04de
; RAMSA: nombre 51
	defb 0adh,0beh,0b2h,0ach,0beh,033h,002h	; 04e5
; RBUZZ: nombre 76
	defb 0adh,0bdh,0aah,0a5h,0a5h,04ch,002h	; 04ec
; REMOV: nombre 73
	defb 0adh,0bah,0b2h,0b0h,0a9h,049h,002h	; 04f3
; RLASE: nombre 78
	defb 0adh,0b3h,0beh,0ach,0bah,04eh,002h	; 04fa
; ROBOT: verbo 68
	defb 0adh,0b0h,0bdh,0b0h,0abh,044h,000h	; 0501
; RREFL: nombre 77
	defb 0adh,0adh,0bah,0b9h,0b3h,04dh,002h	; 0508
; S: verbo 2
	defb 0ach,0dfh,0dfh,0dfh,0dfh,002h,000h	; 050f
; SACAR: verbo 66
	defb 0ach,0beh,0bch,0beh,0adh,042h,000h	; 0516
; SALID: verbo 51
	defb 0ach,0beh,0b3h,0b6h,0bbh,033h,000h	; 051d
; SALIR: verbo 6
	defb 0ach,0beh,0b3h,0b6h,0adh,006h,000h	; 0524
; SAURI: verbo 70
	defb 0ach,0beh,0aah,0adh,0b6h,046h,000h	; 052b
; SAVEC: nombre 50
	defb 0ach,0beh,0a9h,0bah,0bch,032h,002h	; 0532
; SUBIR: verbo 8
	defb 0ach,0aah,0bdh,0b6h,0adh,008h,000h	; 0539
; TAPA: nombre 103
	defb 0abh,0beh,0afh,0beh,0dfh,067h,002h	; 0540
; TERMI: nombre 83
	defb 0abh,0bah,0adh,0b2h,0b6h,053h,002h	; 0547
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 054e
; TRAMP: nombre 102
	defb 0abh,0adh,0beh,0b2h,0afh,066h,002h	; 0555
; USAR: verbo 57
	defb 0aah,0ach,0beh,0adh,0dfh,039h,000h	; 055c
; VENAT: nombre 201
	defb 0a9h,0bah,0b1h,0beh,0abh,0c9h,002h	; 0563
; VOLAR: verbo 11
	defb 0a9h,0b0h,0b3h,0beh,0adh,00bh,000h	; 056a
; VOZ: nombre 71
	defb 0a9h,0b0h,0a5h,0dfh,0dfh,047h,002h	; 0571
; fin del vocabulario
	defb 000h	; 0578

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0579
; 128: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 057a
; 129: "a de "
	defb 061h,020h,064h,065h,0a0h	; 057f
; 130: " está"
	defb 020h,065h,073h,074h,095h	; 0584
; 131: "s de "
	defb 073h,020h,064h,065h,0a0h	; 0589
; 132: " la "
	defb 020h,06ch,061h,0a0h	; 058e
; 133: " el "
	defb 020h,065h,06ch,0a0h	; 0592
; 134: " te "
	defb 020h,074h,065h,0a0h	; 0596
; 135: " un "
	defb 020h,075h,06eh,0a0h	; 059a
; 136: "as "
	defb 061h,073h,0a0h	; 059e
; 137: " de"
	defb 020h,064h,0e5h	; 05a1
; 138: "os "
	defb 06fh,073h,0a0h	; 05a4
; 139: "es "
	defb 065h,073h,0a0h	; 05a7
; 140: "ado"
	defb 061h,064h,0efh	; 05aa
; 141: "ent"
	defb 065h,06eh,0f4h	; 05ad
; 142: " co"
	defb 020h,063h,0efh	; 05b0
; 143: "ero"
	defb 065h,072h,0efh	; 05b3
; 144: "a "
	defb 061h,0a0h	; 05b6
; 145: "o "
	defb 06fh,0a0h	; 05b8
; 146: "e "
	defb 065h,0a0h	; 05ba
; 147: "ar"
	defb 061h,0f2h	; 05bc
; 148: "es"
	defb 065h,0f3h	; 05be
; 149: "er"
	defb 065h,0f2h	; 05c0
; 150: "an"
	defb 061h,0eeh	; 05c2
; 151: "a."
	defb 061h,0aeh	; 05c4
; 152: "en"
	defb 065h,0eeh	; 05c6
; 153: "al"
	defb 061h,0ech	; 05c8
; 154: "as"
	defb 061h,0f3h	; 05ca
; 155: "di"
	defb 064h,0e9h	; 05cc
; 156: ", "
	defb 02ch,0a0h	; 05ce
; 157: "or"
	defb 06fh,0f2h	; 05d0
; 158: "n "
	defb 06eh,0a0h	; 05d2
; 159: "id"
	defb 069h,0e4h	; 05d4
; 160: "el"
	defb 065h,0ech	; 05d6
; 161: "ci"
	defb 063h,0e9h	; 05d8
; 162: "nt"
	defb 06eh,0f4h	; 05da
; 163: "ad"
	defb 061h,0e4h	; 05dc
; 164: "s "
	defb 073h,0a0h	; 05de
; 165: ""."
	defb 022h,0aeh	; 05e0
; 166: "qu"
	defb 071h,0f5h	; 05e2
; 167: "l "
	defb 06ch,0a0h	; 05e4
; 168: ".."
	defb 02eh,0aeh	; 05e6
; 169: "y "
	defb 079h,0a0h	; 05e8
; 170: "ur"
	defb 075h,0f2h	; 05ea
; 171: "os"
	defb 06fh,0f3h	; 05ec
; 172: "o."
	defb 06fh,0aeh	; 05ee
; 173: "re"
	defb 072h,0e5h	; 05f0
; 174: "am"
	defb 061h,0edh	; 05f2
; 175: "ch"
	defb 063h,0e8h	; 05f4
; 176: "ll"
	defb 06ch,0ech	; 05f6
; 177: "te"
	defb 074h,0e5h	; 05f8
; 178: "pu"
	defb 070h,0f5h	; 05fa
; 179: "ón"
	defb 018h,0eeh	; 05fc
; 180: "on"
	defb 06fh,0eeh	; 05fe
; 181: "in"
	defb 069h,0eeh	; 0600
; 182: "ro"
	defb 072h,0efh	; 0602
; 183: "ti"
	defb 074h,0e9h	; 0604
; 184: "Es"
	defb 045h,0f3h	; 0606
; 185: "ab"
	defb 061h,0e2h	; 0608
; 186: "ri"
	defb 072h,0e9h	; 060a
; 187: "ac"
	defb 061h,0e3h	; 060c
; 188: "at"
	defb 061h,0f4h	; 060e
; 189: "tá"
	defb 074h,095h	; 0610
; 190: "tu"
	defb 074h,0f5h	; 0612
; 191: "mp"
	defb 06dh,0f0h	; 0614
; 192: "gu"
	defb 067h,0f5h	; 0616
; 193: "ed"
	defb 065h,0e4h	; 0618
; 194: ": "
	defb 03ah,0a0h	; 061a
; 195: "av"
	defb 061h,0f6h	; 061c
; 196: "ir"
	defb 069h,0f2h	; 061e
; 197: ". "
	defb 02eh,0a0h	; 0620
; 198: "un"
	defb 075h,0eeh	; 0622
; 199: "ol"
	defb 06fh,0ech	; 0624
; 200: "ce"
	defb 063h,0e5h	; 0626
; 201: "su"
	defb 073h,0f5h	; 0628
; 202: "to"
	defb 074h,0efh	; 062a
; 203: "um"
	defb 075h,0edh	; 062c
; 204: "ag"
	defb 061h,0e7h	; 062e
; 205: "ca"
	defb 063h,0e1h	; 0630
; 206: "tr"
	defb 074h,0f2h	; 0632
; 207: "is"
	defb 069h,0f3h	; 0634
; 208: "pi"
	defb 070h,0e9h	; 0636
; 209: "po"
	defb 070h,0efh	; 0638
; 210: "ra"
	defb 072h,0e1h	; 063a
; 211: "et"
	defb 065h,0f4h	; 063c
; 212: "om"
	defb 06fh,0edh	; 063e
; 213: "li"
	defb 06ch,0e9h	; 0640
; 214: "ug"
	defb 075h,0e7h	; 0642
; 215: "Un"
	defb 055h,0eeh	; 0644
; 216: "ev"
	defb 065h,0f6h	; 0646
; 217: "má"
	defb 06dh,095h	; 0648
; 218: " s"
	defb 020h,0f3h	; 064a
; 219: "ta"
	defb 074h,0e1h	; 064c
; 220: "de"
	defb 064h,0e5h	; 064e
; 221: "us"
	defb 075h,0f3h	; 0650
; 222: "Ta"
	defb 054h,0e1h	; 0652
; 223: " n"
	defb 020h,0eeh	; 0654
; 224: "la"
	defb 06ch,0e1h	; 0656
; 225: "si"
	defb 073h,0e9h	; 0658
; 226: "ha"
	defb 068h,0e1h	; 065a
; 227: "cl"
	defb 063h,0ech	; 065c
; 228: "it"
	defb 069h,0f4h	; 065e
; 229: "mu"
	defb 06dh,0f5h	; 0660
; 230: "vi"
	defb 076h,0e9h	; 0662
; 231: "!""
	defb 021h,0a2h	; 0664
; 232: ""
	defb 07fh,0ffh	; 0666
; 233: "se"
	defb 073h,0e5h	; 0668
; 234: "ez"
	defb 065h,0fah	; 066a
; 235: " l"
	defb 020h,0ech	; 066c
; 236: "ob"
	defb 06fh,0e2h	; 066e
; 237: "cu"
	defb 063h,0f5h	; 0670
; 238: "eb"
	defb 065h,0e2h	; 0672
; 239: "aj"
	defb 061h,0eah	; 0674
; 240: "co"
	defb 063h,0efh	; 0676
; 241: " m"
	defb 020h,0edh	; 0678
; 242: "ín"
	defb 017h,0eeh	; 067a
; 243: " p"
	defb 020h,0f0h	; 067c
; 244: "do"
	defb 064h,0efh	; 067e
; 245: "lu"
	defb 06ch,0f5h	; 0680
; 246: "ni"
	defb 06eh,0e9h	; 0682
; 247: "bu"
	defb 062h,0f5h	; 0684
; 248: "ec"
	defb 065h,0e3h	; 0686
; 249: "le"
	defb 06ch,0e5h	; 0688
; 250: "fi"
	defb 066h,0e9h	; 068a
; 251: "ig"
	defb 069h,0e7h	; 068c
; 252: "En"
	defb 045h,0eeh	; 068e
; 253: "ru"
	defb 072h,0f5h	; 0690
; 254: "hu"
	defb 068h,0f5h	; 0692
; 255: "."
	defb 02eh,0ffh	; 0694

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: 
	defb 0f5h	; 0696
; sistema 1: Además hay 
	defb 0beh,09bh,09ah,092h,0eah,08ch,0dfh,097h,09eh,086h,0dfh,0f5h	; 0697
; sistema 2: / >
	defb 0f2h,0c1h,0f5h	; 06a3
; sistema 3: 0
	defb 0cfh,0f5h	; 06a6
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 06a8
; sistema 5: No hay ningún sitio donde pueda meter nada. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,0e6h,091h,0dfh,08ch,096h	; 06ab
	defb 08bh,096h,090h,0dfh,09bh,090h,091h,09bh,09ah,0dfh,08fh,08ah,09ah,09bh,09eh,0dfh	; 06bb
	defb 092h,09ah,08bh,09ah,08dh,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 06cb
; sistema 6: ORDENES-CLAVE:  / 
	defb 0b0h,0adh,0bbh,0bah,0b1h,0bah,0ach,0d2h,0bch,0b3h,0beh,0a9h,0bah,0c5h,0dfh,0f2h	; 06d8
	defb 0f5h	; 06e8
; sistema 7: No hay ninguna salida. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 06e9
	defb 09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 06f9
; sistema 8: No puedo 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,0f5h	; 0701
; sistema 9: Tengo 
	defb 0abh,09ah,091h,098h,090h,0dfh,0f5h	; 070b
; sistema 10: No tengo nada de nada. / 
	defb 0b1h,090h,0dfh,08bh,09ah,091h,098h,090h,0dfh,091h,09eh,09bh,09eh,0dfh,09bh,09ah	; 0712
	defb 0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0722
; sistema 11: Tengo puesto 
	defb 0abh,09ah,091h,098h,090h,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 072a
; sistema 12: ¿Seguro? (S/N) 
	defb 0edh,0ach,09ah,098h,08ah,08dh,090h,0c0h,0dfh,0d7h,0ach,0d0h,0b1h,0d6h,0dfh,0f5h	; 0738
; sistema 13: Está cerrada. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0748
; sistema 14: 
	defb 0f5h	; 0757
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0758
; sistema 16: 
	defb 0f5h	; 075f
; sistema 17: / Turnos consumidos: 
	defb 0f2h,0abh,08ah,08dh,091h,090h,08ch,0dfh,09ch,090h,091h,08ch,08ah,092h,096h,09bh	; 0760
	defb 090h,08ch,0c5h,0dfh,0f5h	; 0770
; sistema 18: No ha lugar. / 
	defb 0b1h,090h,0dfh,097h,09eh,0dfh,093h,08ah,098h,09eh,08dh,0d1h,0f2h,0f5h	; 0775
; sistema 19: Tendré que quitarme algo antes. / 
	defb 0abh,09ah,091h,09bh,08dh,0e9h,0dfh,08eh,08ah,09ah,0dfh,08eh,08ah,096h,08bh,09eh	; 0783
	defb 08dh,092h,09ah,0dfh,09eh,093h,098h,090h,0dfh,09eh,091h,08bh,09ah,08ch,0d1h,0f2h	; 0793
	defb 0f5h	; 07a3
; sistema 20: . / 
	defb 0d1h,0f2h,0f5h	; 07a4
; sistema 21: ª
	defb 0efh,0f5h	; 07a7
; sistema 22: »
	defb 0ebh,0f5h	; 07a9
; sistema 23: Se puede poner. / 
	defb 0ach,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,08fh,090h,091h,09ah,08dh,0d1h,0f2h	; 07ab
	defb 0f5h	; 07bb
; sistema 24: Llevas _. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 07bc
; sistema 25: [
	defb 0a4h,0f5h	; 07c7
; sistema 26: Dejo caer _. / 
	defb 0bbh,09ah,095h,090h,0dfh,09ch,09eh,09ah,08dh,0dfh,0a0h,0d1h,0f2h,0f5h	; 07c9
; sistema 27: Ya no puedo llevar más trastos. / 
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,093h,093h,09ah,089h	; 07d7
	defb 09eh,08dh,0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h,0f2h	; 07e7
	defb 0f5h	; 07f7
; sistema 28: ponerme. / 
	defb 08fh,090h,091h,09ah,08dh,092h,09ah,0d1h,0f2h,0f5h	; 07f8
; sistema 29: quitarme. / 
	defb 08eh,08ah,096h,08bh,09eh,08dh,092h,09ah,0d1h,0f2h,0f5h	; 0802
; sistema 30: S
	defb 0ach,0f5h	; 080d
; sistema 31: N
	defb 0b1h,0f5h	; 080f
; sistema 32: --->
	defb 0d2h,0d2h,0d2h,0c1h,0f5h	; 0811
; sistema 33: 
	defb 0f5h	; 0816
; sistema 34: abrir nada. / 
	defb 09eh,09dh,08dh,096h,08dh,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0817
; sistema 35: Está abierto. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,090h,0d1h,0f2h,0f5h	; 0824
; sistema 36: He cogido _. / 
	defb 0b7h,09ah,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0833
; sistema 37: Me he puesto _. / 
	defb 0b2h,09ah,0dfh,097h,09ah,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0a0h,0d1h,0f2h	; 0841
	defb 0f5h	; 0851
; sistema 38: Me he quitado _. / 
	defb 0b2h,09ah,0dfh,097h,09ah,0dfh,08eh,08ah,096h,08bh,09eh,09bh,090h,0dfh,0a0h,0d1h	; 0852
	defb 0f2h,0f5h	; 0862
; sistema 39: He dejado _. / 
	defb 0b7h,09ah,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0864
; sistema 40: No puedo ponerme _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,08fh,090h,091h,09ah,08dh,092h,09ah	; 0872
	defb 0dfh,0a0h,0d1h,0f2h,0f5h	; 0882
; sistema 41: No puedo quitarme _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,08eh,08ah,096h,08bh,09eh,08dh,092h	; 0887
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0897
; sistema 42: Llevo demasiadas cosas, no puedo quitarme _. / 
	defb 0b3h,093h,09ah,089h,090h,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,09eh,08ch	; 089d
	defb 0dfh,09ch,090h,08ch,09eh,08ch,0d3h,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,090h	; 08ad
	defb 0dfh,08eh,08ah,096h,08bh,09eh,08dh,092h,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 08bd
; sistema 43: @ pesa demasiado. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 08cb
	defb 0d1h,0f2h,0f5h	; 08db
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 08de
; sistema 45: sacar. / 
	defb 08ch,09eh,09ch,09eh,08dh,0d1h,0f2h,0f5h	; 08e9
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 08f1
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 08f4
; sistema 48: . / 
	defb 0d1h,0f2h,0f5h	; 08f8
; sistema 49: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 08fb
; sistema 50: En el bolsillo hay 
	defb 0bah,091h,0dfh,09ah,093h,0dfh,09dh,090h,093h,08ch,096h,093h,093h,090h,0dfh,097h	; 0907
	defb 09eh,086h,0dfh,0f5h	; 0917
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 091b
; sistema 52: coger. / 
	defb 09ch,090h,098h,09ah,08dh,0d1h,0f2h,0f5h	; 091e
; sistema 53: dejar. / 
	defb 09bh,09ah,095h,09eh,08dh,0d1h,0f2h,0f5h	; 0926
; sistema 54: hacerlo. / 
	defb 097h,09eh,09ch,09ah,08dh,093h,090h,0d1h,0f2h,0f5h	; 092e
; sistema 55: / No hay nada para 
	defb 0f2h,0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,08fh,09eh,08dh	; 0938
	defb 09eh,0dfh,0f5h	; 0948
; sistema 56: 
	defb 0f5h	; 094b
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 094c
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 095c
; sistema 58: 
	defb 0f5h	; 0966
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0967
	defb 0f5h	; 0977
; sistema 60: Nombre del fichero: 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0978
	defb 08dh,090h,0c5h,0dfh,0f5h	; 0988
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 098d
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 099d
; sistema 62: Ya lo estaba. / 
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0d1h,0f2h,0f5h	; 09a2
; sistema 63: Está cerrado. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,090h,0d1h,0f2h,0f5h	; 09b1
; sistema 64: No hay ningún sitio de donde sacar. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,0e6h,091h,0dfh,08ch,096h	; 09c0
	defb 08bh,096h,090h,0dfh,09bh,09ah,0dfh,09bh,090h,091h,09bh,09ah,0dfh,08ch,09eh,09ch	; 09d0
	defb 09eh,08dh,0d1h,0f2h,0f5h	; 09e0
; sistema 65: No tengo nada que pueda meter. / 
	defb 0b1h,090h,0dfh,08bh,09ah,091h,098h,090h,0dfh,091h,09eh,09bh,09eh,0dfh,08eh,08ah	; 09e5
	defb 09ah,0dfh,08fh,08ah,09ah,09bh,09eh,0dfh,092h,09ah,08bh,09ah,08dh,0d1h,0f2h,0f5h	; 09f5
; sistema 66: mover _. / 
	defb 092h,090h,089h,09ah,08dh,0dfh,0a0h,0d1h,0f2h,0f5h	; 0a05
; sistema 67: cerrar nada. / 
	defb 09ch,09ah,08dh,08dh,09eh,08dh,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0a0f
; sistema 68: Te oigo alto y claro. / 
	defb 0abh,09ah,0dfh,090h,096h,098h,090h,0dfh,09eh,093h,08bh,090h,0dfh,086h,0dfh,09ch	; 0a1d
	defb 093h,09eh,08dh,090h,0d1h,0f2h,0f5h	; 0a2d
; sistema 69: Observas desilusionado que has vuelto al feo hábito del soliloquio. / 
	defb 0b0h,09dh,08ch,09ah,08dh,089h,09eh,08ch,0dfh,09bh,09ah,08ch,096h,093h,08ah,08ch	; 0a34
	defb 096h,090h,091h,09eh,09bh,090h,0dfh,08eh,08ah,09ah,0dfh,097h,09eh,08ch,0dfh,089h	; 0a44
	defb 08ah,09ah,093h,08bh,090h,0dfh,09eh,093h,0dfh,099h,09ah,090h,0dfh,097h,0eah,09dh	; 0a54
	defb 096h,08bh,090h,0dfh,09bh,09ah,093h,0dfh,08ch,090h,093h,096h,093h,090h,08eh,08ah	; 0a64
	defb 096h,090h,0d1h,0f2h,0f5h	; 0a74
; sistema 70: No hay nada que utilizar. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh	; 0a79
	defb 08ah,08bh,096h,093h,096h,085h,09eh,08dh,0d1h,0f2h,0f5h	; 0a89
; sistema 71: Está abierta. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,09eh,0d1h,0f2h,0f5h	; 0a94
; sistema 72: @ 
	defb 0bfh,0dfh,0f5h	; 0aa3
; sistema 73: no cabe en _. / 
	defb 091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0aa6
; sistema 74: 
	defb 0f5h	; 0ab5
; sistema 75: 
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0f5h	; 0ab6
; sistema 76: ]]]
	defb 0a2h,0a2h,0a2h,0f5h	; 0ac0
; sistema 77: \\\
	defb 0a3h,0a3h,0a3h,0f5h	; 0ac4
; sistema 78: ««««««««
	defb 0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0f5h	; 0ac8
; sistema 79: $ / $ / $ / $ / $ / $ / $ / $ / 
	defb 0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h	; 0ad1
	defb 0f5h	; 0ae1
; sistema 80: ç
	defb 0e3h,0f5h	; 0ae2
; sistema 81: Ç
	defb 0e2h,0f5h	; 0ae4
; sistema 82: ".
	defb 0ddh,0d1h,0f5h	; 0ae6
; sistema 83: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 0ae9
; sistema 84: SALIDAS
	defb 0ach,0beh,0b3h,0b6h,0bbh,0beh,0ach,0f5h	; 0aed
; sistema 85: CORTO
	defb 0bch,0b0h,0adh,0abh,0b0h,0f5h	; 0af5
; sistema 86: ESPERAR
	defb 0bah,0ach,0afh,0bah,0adh,0beh,0adh,0f5h	; 0afb
; sistema 87: MIRAR
	defb 0b2h,0b6h,0adh,0beh,0adh,0f5h	; 0b03
; sistema 88: ESCUCHAR
	defb 0bah,0ach,0bch,0aah,0bch,0b7h,0beh,0adh,0f5h	; 0b09
; sistema 89: INVENTARIO
	defb 0b6h,0b1h,0a9h,0bah,0b1h,0abh,0beh,0adh,0b6h,0b0h,0f5h	; 0b12
; sistema 90: USAR
	defb 0aah,0ach,0beh,0adh,0f5h	; 0b1d
; sistema 91: EXAMINAR
	defb 0bah,0a7h,0beh,0b2h,0b6h,0b1h,0beh,0adh,0f5h	; 0b22
; sistema 92: COGER
	defb 0bch,0b0h,0b8h,0bah,0adh,0f5h	; 0b2b
; sistema 93: DEJAR
	defb 0bbh,0bah,0b5h,0beh,0adh,0f5h	; 0b31
; sistema 94: ABRIR
	defb 0beh,0bdh,0adh,0b6h,0adh,0f5h	; 0b37
; sistema 95: CERRAR
	defb 0bch,0bah,0adh,0adh,0beh,0adh,0f5h	; 0b3d
; sistema 96: PONERSE
	defb 0afh,0b0h,0b1h,0bah,0adh,0ach,0bah,0f5h	; 0b44
; sistema 97: QUITARSE
	defb 0aeh,0aah,0b6h,0abh,0beh,0adh,0ach,0bah,0f5h	; 0b4c
; sistema 98: METER EN
	defb 0b2h,0bah,0abh,0bah,0adh,0dfh,0bah,0b1h,0f5h	; 0b55
; sistema 99: SACAR DE
	defb 0ach,0beh,0bch,0beh,0adh,0dfh,0bbh,0bah,0f5h	; 0b5e
; sistema 100: PIRITO
	defb 0afh,0b6h,0adh,0b6h,0abh,0b0h,0f5h	; 0b67
; sistema 101: XI-KA+
	defb 0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0f5h	; 0b6e
; sistema 102: NIMBUS
	defb 0b1h,0b6h,0b2h,0bdh,0aah,0ach,0f5h	; 0b75
; sistema 103: DINUS
	defb 0bbh,0b6h,0b1h,0aah,0ach,0f5h	; 0b7c
; sistema 104: SAVE/LOAD
	defb 0ach,0beh,0a9h,0bah,0d0h,0b3h,0b0h,0beh,0bbh,0f5h	; 0b82
; sistema 105: JUGADAS
	defb 0b5h,0aah,0b8h,0beh,0bbh,0beh,0ach,0f5h	; 0b8c
; sistema 106: ESPACIAL
	defb 0bah,0ach,0afh,0beh,0bch,0b6h,0beh,0b3h,0f5h	; 0b94
; sistema 107: FIN JUEGO
	defb 0b9h,0b6h,0b1h,0dfh,0b5h,0aah,0bah,0b8h,0b0h,0f5h	; 0b9d
; sistema 108: 
	defb 0f5h	; 0ba7
; sistema 109: TODO
	defb 0abh,0b0h,0bbh,0b0h,0f5h	; 0ba8
; sistema 110: CONTINUAR
	defb 0bch,0b0h,0b1h,0abh,0b6h,0b1h,0aah,0beh,0adh,0f5h	; 0bad
; sistema 111: OTRA PART.
	defb 0b0h,0abh,0adh,0beh,0dfh,0afh,0beh,0adh,0abh,0d1h,0f5h	; 0bb7
; sistema 112: ADIOS
	defb 0beh,0bbh,0b6h,0b0h,0ach,0f5h	; 0bc2
; sistema 113: SAVE CINTA
	defb 0ach,0beh,0a9h,0bah,0dfh,0bch,0b6h,0b1h,0abh,0beh,0f5h	; 0bc8
; sistema 114: SAVE RAM
	defb 0ach,0beh,0a9h,0bah,0dfh,0adh,0beh,0b2h,0f5h	; 0bd3
; sistema 115: LOAD CINTA
	defb 0b3h,0b0h,0beh,0bbh,0dfh,0bch,0b6h,0b1h,0abh,0beh,0f5h	; 0bdc
; sistema 116: LOAD RAM
	defb 0b3h,0b0h,0beh,0bbh,0dfh,0adh,0beh,0b2h,0f5h	; 0be7
; sistema 117: CUBICELO
	defb 0bch,0aah,0bdh,0b6h,0bch,0bah,0b3h,0b0h,0f5h	; 0bf0
; sistema 118: 
	defb 0f5h	; 0bf9
; sistema 119: 
	defb 0f5h	; 0bfa
; sistema 120: 
	defb 0f5h	; 0bfb
; sistema 121: 
	defb 0f5h	; 0bfc
; sistema 122: 
	defb 0f5h	; 0bfd
; sistema 123: 
	defb 0f5h	; 0bfe
; sistema 124: 
	defb 0f5h	; 0bff
; sistema 125: INTUICION
	defb 0b6h,0b1h,0abh,0aah,0b6h,0bch,0b6h,0b0h,0b1h,0f5h	; 0c00
; sistema 126: LASER
	defb 0b3h,0beh,0ach,0bah,0adh,0f5h	; 0c0a
; sistema 127: SUDOR
	defb 0ach,0aah,0bbh,0b0h,0adh,0f5h	; 0c10
; sistema 128: VIBROCANTO
	defb 0a9h,0b6h,0bdh,0adh,0b0h,0bch,0beh,0b1h,0abh,0b0h,0f5h	; 0c16
; sistema 129: GASES
	defb 0b8h,0beh,0ach,0bah,0ach,0f5h	; 0c21
; sistema 130: RIN
	defb 0adh,0b6h,0b1h,0f5h	; 0c27
; sistema 131: ELPREPU
	defb 0bah,0b3h,0afh,0adh,0bah,0afh,0aah,0f5h	; 0c2b
; sistema 132: PRETOTON
	defb 0afh,0adh,0bah,0abh,0b0h,0abh,0b0h,0b1h,0f5h	; 0c33
; sistema 133: ROZUMBO
	defb 0adh,0b0h,0a5h,0aah,0b2h,0bdh,0b0h,0f5h	; 0c3c
; sistema 134: BOLOREX
	defb 0bdh,0b0h,0b3h,0b0h,0adh,0bah,0a7h,0f5h	; 0c44
; sistema 135: ROEMILAS
	defb 0adh,0b0h,0bah,0b2h,0b6h,0b3h,0beh,0ach,0f5h	; 0c4c
; sistema 136: SEMIBOM-07
	defb 0ach,0bah,0b2h,0b6h,0bdh,0b0h,0b2h,0d2h,0cfh,0c8h,0f5h	; 0c55
; sistema 137: SEMIBOM-03
	defb 0ach,0bah,0b2h,0b6h,0bdh,0b0h,0b2h,0d2h,0cfh,0cch,0f5h	; 0c60
; sistema 138: MATETRA
	defb 0b2h,0beh,0abh,0bah,0abh,0adh,0beh,0f5h	; 0c6b
; sistema 139: EMIMA
	defb 0bah,0b2h,0b6h,0b2h,0beh,0f5h	; 0c73
; sistema 140: TERMOR
	defb 0abh,0bah,0adh,0b2h,0b0h,0adh,0f5h	; 0c79
; sistema 141: INTEPROTER
	defb 0b6h,0b1h,0abh,0bah,0afh,0adh,0b0h,0abh,0bah,0adh,0f5h	; 0c80
; sistema 142: RAFOTON
	defb 0adh,0beh,0b9h,0b0h,0abh,0b0h,0b1h,0f5h	; 0c8b
; sistema 143: ASPCHUP
	defb 0beh,0ach,0afh,0bch,0b7h,0aah,0afh,0f5h	; 0c93
; sistema 144: ELCABS
	defb 0bah,0b3h,0bch,0beh,0bdh,0ach,0f5h	; 0c9b
; sistema 145: CRISTALES
	defb 0bch,0adh,0b6h,0ach,0abh,0beh,0b3h,0bah,0ach,0f5h	; 0ca2
; sistema 146: CRISTAL
	defb 0bch,0adh,0b6h,0ach,0abh,0beh,0b3h,0f5h	; 0cac
; sistema 147: CICUCELO
	defb 0bch,0b6h,0bch,0aah,0bch,0bah,0b3h,0b0h,0f5h	; 0cb4
; sistema 148: UA-AB
	defb 0aah,0beh,0d2h,0beh,0bdh,0f5h	; 0cbd
; sistema 149: HOLOMAPA
	defb 0b7h,0b0h,0b3h,0b0h,0b2h,0beh,0afh,0beh,0f5h	; 0cc3
; sistema 150: BALUM
	defb 0bdh,0beh,0b3h,0aah,0b2h,0f5h	; 0ccc
; sistema 151: PIRITO
	defb 0afh,0b6h,0adh,0b6h,0abh,0b0h,0f5h	; 0cd2
; sistema 152: XI-KA+
	defb 0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0f5h	; 0cd9
; sistema 153: NIMBUS
	defb 0b1h,0b6h,0b2h,0bdh,0aah,0ach,0f5h	; 0ce0
; sistema 154: DINUS
	defb 0bbh,0b6h,0b1h,0aah,0ach,0f5h	; 0ce7
; sistema 155: UA-PP
	defb 0aah,0beh,0d2h,0afh,0afh,0f5h	; 0ced
; sistema 156: UA-E
	defb 0aah,0beh,0d2h,0bah,0f5h	; 0cf3
; sistema 157: UA-E
	defb 0aah,0beh,0d2h,0bah,0f5h	; 0cf8
; sistema 158: UA-S
	defb 0aah,0beh,0d2h,0ach,0f5h	; 0cfd
; sistema 159: UA-HO
	defb 0aah,0beh,0d2h,0b7h,0b0h,0f5h	; 0d02
; sistema 160: UA-VTD
	defb 0aah,0beh,0d2h,0a9h,0abh,0bbh,0f5h	; 0d08
; sistema 161: NORTE
	defb 0b1h,0b0h,0adh,0abh,0bah,0f5h	; 0d0f
; sistema 162: SUR
	defb 0ach,0aah,0adh,0f5h	; 0d15
; sistema 163: ESTE
	defb 0bah,0ach,0abh,0bah,0f5h	; 0d19
; sistema 164: OESTE
	defb 0b0h,0bah,0ach,0abh,0bah,0f5h	; 0d1e
; sistema 165: ENTRAR
	defb 0bah,0b1h,0abh,0adh,0beh,0adh,0f5h	; 0d24
; sistema 166: SALIR
	defb 0ach,0beh,0b3h,0b6h,0adh,0f5h	; 0d2b
; sistema 167: BAJAR
	defb 0bdh,0beh,0b5h,0beh,0adh,0f5h	; 0d31
; sistema 168: SUBIR
	defb 0ach,0aah,0bdh,0b6h,0adh,0f5h	; 0d37
; sistema 169: HOLOMAPA
	defb 0b7h,0b0h,0b3h,0b0h,0b2h,0beh,0afh,0beh,0f5h	; 0d3d
; sistema 170: CRISTAL
	defb 0bch,0adh,0b6h,0ach,0abh,0beh,0b3h,0f5h	; 0d46
; sistema 171: VOLAR
	defb 0a9h,0b0h,0b3h,0beh,0adh,0f5h	; 0d4e
; sistema 172: PIRITO
	defb 0afh,0b6h,0adh,0b6h,0abh,0b0h,0f5h	; 0d54
; sistema 173: XI-KA+
	defb 0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0f5h	; 0d5b
; sistema 174: NIMBUS
	defb 0b1h,0b6h,0b2h,0bdh,0aah,0ach,0f5h	; 0d62
; sistema 175: DINUS
	defb 0bbh,0b6h,0b1h,0aah,0ach,0f5h	; 0d69

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 00696h,00697h,006a3h,006a6h,006a8h,006abh,006d8h,006e9h	; 0d6f
	defw 00701h,0070bh,00712h,0072ah,00738h,00748h,00757h,00758h	; 0d7f
	defw 0075fh,00760h,00775h,00783h,007a4h,007a7h,007a9h,007abh	; 0d8f
	defw 007bch,007c7h,007c9h,007d7h,007f8h,00802h,0080dh,0080fh	; 0d9f
	defw 00811h,00816h,00817h,00824h,00833h,00841h,00852h,00864h	; 0daf
	defw 00872h,00887h,0089dh,008cbh,008deh,008e9h,008f1h,008f4h	; 0dbf
	defw 008f8h,008fbh,00907h,0091bh,0091eh,00926h,0092eh,00938h	; 0dcf
	defw 0094bh,0094ch,00966h,00967h,00978h,0098dh,009a2h,009b1h	; 0ddf
	defw 009c0h,009e5h,00a05h,00a0fh,00a1dh,00a34h,00a79h,00a94h	; 0def
	defw 00aa3h,00aa6h,00ab5h,00ab6h,00ac0h,00ac4h,00ac8h,00ad1h	; 0dff
	defw 00ae2h,00ae4h,00ae6h,00ae9h,00aedh,00af5h,00afbh,00b03h	; 0e0f
	defw 00b09h,00b12h,00b1dh,00b22h,00b2bh,00b31h,00b37h,00b3dh	; 0e1f
	defw 00b44h,00b4ch,00b55h,00b5eh,00b67h,00b6eh,00b75h,00b7ch	; 0e2f
	defw 00b82h,00b8ch,00b94h,00b9dh,00ba7h,00ba8h,00badh,00bb7h	; 0e3f
	defw 00bc2h,00bc8h,00bd3h,00bdch,00be7h,00bf0h,00bf9h,00bfah	; 0e4f
	defw 00bfbh,00bfch,00bfdh,00bfeh,00bffh,00c00h,00c0ah,00c10h	; 0e5f
	defw 00c16h,00c21h,00c27h,00c2bh,00c33h,00c3ch,00c44h,00c4ch	; 0e6f
	defw 00c55h,00c60h,00c6bh,00c73h,00c79h,00c80h,00c8bh,00c93h	; 0e7f
	defw 00c9bh,00ca2h,00cach,00cb4h,00cbdh,00cc3h,00ccch,00cd2h	; 0e8f
	defw 00cd9h,00ce0h,00ce7h,00cedh,00cf3h,00cf8h,00cfdh,00d02h	; 0e9f
	defw 00d08h,00d0fh,00d15h,00d19h,00d1eh,00d24h,00d2bh,00d31h	; 0eaf
	defw 00d37h,00d3dh,00d46h,00d4eh,00d54h,00d5bh,00d62h,00d69h	; 0ebf

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: Esta es la segunda parte de "La CONGA contra el CELO", creada por el equipo A.D. ya en franco alucine. Colaboraron Eva Samitier, Tim Gilberts
; y Juanjo Muñoz.
	defb 0bah,08ch,08bh,09eh,0dfh,09ah,08ch,0dfh,093h,09eh,0dfh,08ch,09ah,098h,08ah,091h	; 0ecf
	defb 09bh,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah,0dfh,0ddh,0b3h,09eh,0dfh	; 0edf
	defb 0bch,0b0h,0b1h,0b8h,0beh,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,09ah,093h,0dfh	; 0eef
	defb 0bch,0bah,0b3h,0b0h,0ddh,0d3h,0dfh,09ch,08dh,09ah,09eh,09bh,09eh,0dfh,08fh,090h	; 0eff
	defb 08dh,0dfh,09ah,093h,0dfh,09ah,08eh,08ah,096h,08fh,090h,0dfh,0beh,0d1h,0bbh,0d1h	; 0f0f
	defb 0dfh,086h,09eh,0dfh,09ah,091h,0dfh,099h,08dh,09eh,091h,09ch,090h,0dfh,09eh,093h	; 0f1f
	defb 08ah,09ch,096h,091h,09ah,0d1h,0dfh,0bch,090h,093h,09eh,09dh,090h,08dh,09eh,08dh	; 0f2f
	defb 090h,091h,0dfh,0bah,089h,09eh,0dfh,0ach,09eh,092h,096h,08bh,096h,09ah,08dh,0d3h	; 0f3f
	defb 0dfh,0abh,096h,092h,0dfh,0b8h,096h,093h,09dh,09ah,08dh,08bh,08ch,0dfh,086h,0dfh	; 0f4f
	defb 0b5h,08ah,09eh,091h,095h,090h,0dfh,0b2h,08ah,0e5h,090h,085h,0d1h,0f5h	; 0f5f
; mensaje 1: Mis poderes psíquicos no detectan nada importante.
	defb 0b2h,096h,08ch,0dfh,08fh,090h,09bh,09ah,08dh,09ah,08ch,0dfh,08fh,08ch,0e8h,08eh	; 0f6d
	defb 08ah,096h,09ch,090h,08ch,0dfh,091h,090h,0dfh,09bh,09ah,08bh,09ah,09ch,08bh,09eh	; 0f7d
	defb 091h,0dfh,091h,09eh,09bh,09eh,0dfh,096h,092h,08fh,090h,08dh,08bh,09eh,091h,08bh	; 0f8d
	defb 09ah,0d1h,0f5h	; 0f9d
; mensaje 2: Detecto acceso al interior de la O.A.
	defb 0bbh,09ah,08bh,09ah,09ch,08bh,090h,0dfh,09eh,09ch,09ch,09ah,08ch,090h,0dfh,09eh	; 0fa0
	defb 093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,0dfh,093h,09eh	; 0fb0
	defb 0dfh,0b0h,0d1h,0beh,0d1h,0f5h	; 0fc0
; mensaje 3: ¡Intuyo otra estancia detrás del Holograma!
	defb 0eeh,0b6h,091h,08bh,08ah,086h,090h,0dfh,090h,08bh,08dh,09eh,0dfh,09ah,08ch,08bh	; 0fc6
	defb 09eh,091h,09ch,096h,09eh,0dfh,09bh,09ah,08bh,08dh,0eah,08ch,0dfh,09bh,09ah,093h	; 0fd6
	defb 0dfh,0b7h,090h,093h,090h,098h,08dh,09eh,092h,09eh,0deh,0f5h	; 0fe6
; mensaje 4: @ se abre.
	defb 0bfh,0dfh,08ch,09ah,0dfh,09eh,09dh,08dh,09ah,0d1h,0f5h	; 0ff2
; mensaje 5: @ se cierra.
	defb 0bfh,0dfh,08ch,09ah,0dfh,09ch,096h,09ah,08dh,08dh,09eh,0d1h,0f5h	; 0ffd
; mensaje 6: No tengo la suficiente fuerza.
	defb 0b1h,090h,0dfh,08bh,09ah,091h,098h,090h,0dfh,093h,09eh,0dfh,08ch,08ah,099h,096h	; 100a
	defb 09ch,096h,09ah,091h,08bh,09ah,0dfh,099h,08ah,09ah,08dh,085h,09eh,0d1h,0f5h	; 101a
; mensaje 7: La UA-AB cede al empujarla... /  / {12}{11}¡WOWOWOWOWOOOOOOH!
	defb 0b3h,09eh,0dfh,0aah,0beh,0d2h,0beh,0bdh,0dfh,09ch,09ah,09bh,09ah,0dfh,09eh,093h	; 1029
	defb 0dfh,09ah,092h,08fh,08ah,095h,09eh,08dh,093h,09eh,0d1h,0d1h,0d1h,0f2h,0f2h,0f3h	; 1039
	defb 0f4h,0eeh,0a8h,0b0h,0a8h,0b0h,0a8h,0b0h,0a8h,0b0h,0a8h,0b0h,0b0h,0b0h,0b0h,0b0h	; 1049
	defb 0b0h,0b7h,0deh,0f5h	; 1059
; mensaje 8: Caigo por una especie de tobogán...{12} / ¡OUCH!
	defb 0bch,09eh,096h,098h,090h,0dfh,08fh,090h,08dh,0dfh,08ah,091h,09eh,0dfh,09ah,08ch	; 105d
	defb 08fh,09ah,09ch,096h,09ah,0dfh,09bh,09ah,0dfh,08bh,090h,09dh,090h,098h,0eah,091h	; 106d
	defb 0d1h,0d1h,0d1h,0f3h,0f2h,0eeh,0b0h,0aah,0bch,0b7h,0deh,0f5h	; 107d
; mensaje 9: @ me impide el paso.
	defb 0bfh,0dfh,092h,09ah,0dfh,096h,092h,08fh,096h,09bh,09ah,0dfh,09ah,093h,0dfh,08fh	; 1089
	defb 09eh,08ch,090h,0d1h,0f5h	; 1099
; mensaje 10: / Es evidente que mis habilidades físicas no incluyen la manipulación.
	defb 0f2h,0bah,08ch,0dfh,09ah,089h,096h,09bh,09ah,091h,08bh,09ah,0dfh,08eh,08ah,09ah	; 109e
	defb 0dfh,092h,096h,08ch,0dfh,097h,09eh,09dh,096h,093h,096h,09bh,09eh,09bh,09ah,08ch	; 10ae
	defb 0dfh,099h,0e8h,08ch,096h,09ch,09eh,08ch,0dfh,091h,090h,0dfh,096h,091h,09ch,093h	; 10be
	defb 08ah,086h,09ah,091h,0dfh,093h,09eh,0dfh,092h,09eh,091h,096h,08fh,08ah,093h,09eh	; 10ce
	defb 09ch,096h,0e7h,091h,0d1h,0f5h	; 10de
; mensaje 11: No.
	defb 0b1h,090h,0d1h,0f5h	; 10e4
; mensaje 12: ¡AAARGH! / 
	defb 0eeh,0beh,0beh,0beh,0adh,0b8h,0b7h,0deh,0f2h,0f5h	; 10e8
; mensaje 13: No hay nada que merezca la pena examinar.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh	; 10f2
	defb 092h,09ah,08dh,09ah,085h,09ch,09eh,0dfh,093h,09eh,0dfh,08fh,09ah,091h,09eh,0dfh	; 1102
	defb 09ah,087h,09eh,092h,096h,091h,09eh,08dh,0d1h,0f5h	; 1112
; mensaje 14: Es bastante antigua, pero creo que todavía puedo hacerla funcionar para teletransportarnos.
	defb 0bah,08ch,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh,09eh,091h,08bh,096h	; 111c
	defb 098h,08ah,09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,09ch,08dh,09ah,090h,0dfh,08eh	; 112c
	defb 08ah,09ah,0dfh,08bh,090h,09bh,09eh,089h,0e8h,09eh,0dfh,08fh,08ah,09ah,09bh,090h	; 113c
	defb 0dfh,097h,09eh,09ch,09ah,08dh,093h,09eh,0dfh,099h,08ah,091h,09ch,096h,090h,091h	; 114c
	defb 09eh,08dh,0dfh,08fh,09eh,08dh,09eh,0dfh,08bh,09ah,093h,09ah,08bh,08dh,09eh,091h	; 115c
	defb 08ch,08fh,090h,08dh,08bh,09eh,08dh,091h,090h,08ch,0d1h,0f5h	; 116c
; mensaje 15: Ya está encendida. Las luces empiezan a parpadear.{12} Parece bastante dañada y difícil de controlar debido a fallos intermitentes de
; energía.
	defb 0a6h,09eh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,09ch,09ah,091h,09bh,096h,09bh	; 1178
	defb 09eh,0d1h,0dfh,0b3h,09eh,08ch,0dfh,093h,08ah,09ch,09ah,08ch,0dfh,09ah,092h,08fh	; 1188
	defb 096h,09ah,085h,09eh,091h,0dfh,09eh,0dfh,08fh,09eh,08dh,08fh,09eh,09bh,09ah,09eh	; 1198
	defb 08dh,0d1h,0f3h,0dfh,0afh,09eh,08dh,09ah,09ch,09ah,0dfh,09dh,09eh,08ch,08bh,09eh	; 11a8
	defb 091h,08bh,09ah,0dfh,09bh,09eh,0e5h,09eh,09bh,09eh,0dfh,086h,0dfh,09bh,096h,099h	; 11b8
	defb 0e8h,09ch,096h,093h,0dfh,09bh,09ah,0dfh,09ch,090h,091h,08bh,08dh,090h,093h,09eh	; 11c8
	defb 08dh,0dfh,09bh,09ah,09dh,096h,09bh,090h,0dfh,09eh,0dfh,099h,09eh,093h,093h,090h	; 11d8
	defb 08ch,0dfh,096h,091h,08bh,09ah,08dh,092h,096h,08bh,09ah,091h,08bh,09ah,08ch,0dfh	; 11e8
	defb 09bh,09ah,0dfh,09ah,091h,09ah,08dh,098h,0e8h,09eh,0d1h,0f5h	; 11f8
; mensaje 16: La MATETRA está ahora a media potencia.
	defb 0b3h,09eh,0dfh,0b2h,0beh,0abh,0bah,0abh,0adh,0beh,0dfh,09ah,08ch,08bh,0eah,0dfh	; 1204
	defb 09eh,097h,090h,08dh,09eh,0dfh,09eh,0dfh,092h,09ah,09bh,096h,09eh,0dfh,08fh,090h	; 1214
	defb 08bh,09ah,091h,09ch,096h,09eh,0d1h,0f5h	; 1224
; mensaje 17: Parece funcionar, pero se están recalentando los circuitos.
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,099h,08ah,091h,09ch,096h,090h,091h,09eh,08dh	; 122c
	defb 0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,0eah,091h,0dfh	; 123c
	defb 08dh,09ah,09ch,09eh,093h,09ah,091h,08bh,09eh,091h,09bh,090h,0dfh,093h,090h,08ch	; 124c
	defb 0dfh,09ch,096h,08dh,09ch,08ah,096h,08bh,090h,08ch,0d1h,0f5h	; 125c
; mensaje 18: Operatividad total, pero por poco tiempo.
	defb 0b0h,08fh,09ah,08dh,09eh,08bh,096h,089h,096h,09bh,09eh,09bh,0dfh,08bh,090h,08bh	; 1268
	defb 09eh,093h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08fh,090h,08dh,0dfh,08fh,090h,09ch	; 1278
	defb 090h,0dfh,08bh,096h,09ah,092h,08fh,090h,0d1h,0f5h	; 1288
; mensaje 19: Con un último chispazo, la MATETRA se funde.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,0e6h,093h,08bh,096h,092h,090h,0dfh,09ch,097h	; 1292
	defb 096h,08ch,08fh,09eh,085h,090h,0d3h,0dfh,093h,09eh,0dfh,0b2h,0beh,0abh,0bah,0abh	; 12a2
	defb 0adh,0beh,0dfh,08ch,09ah,0dfh,099h,08ah,091h,09bh,09ah,0d1h,0f5h	; 12b2
; mensaje 20: La MATETRA está kaput.
	defb 0b3h,09eh,0dfh,0b2h,0beh,0abh,0bah,0abh,0adh,0beh,0dfh,09ah,08ch,08bh,0eah,0dfh	; 12bf
	defb 094h,09eh,08fh,08ah,08bh,0d1h,0f5h	; 12cf
; mensaje 21: Como casi todo en este abandonado sitio, está inerte.
	defb 0bch,090h,092h,090h,0dfh,09ch,09eh,08ch,096h,0dfh,08bh,090h,09bh,090h,0dfh,09ah	; 12d6
	defb 091h,0dfh,09ah,08ch,08bh,09ah,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh,09bh	; 12e6
	defb 090h,0dfh,08ch,096h,08bh,096h,090h,0d3h,0dfh,09ah,08ch,08bh,0eah,0dfh,096h,091h	; 12f6
	defb 09ah,08dh,08bh,09ah,0d1h,0f5h	; 1306
; mensaje 22: Es PIRITO, un durísimo ejemplar de Petrus Psíquicus.
	defb 0bah,08ch,0dfh,0afh,0b6h,0adh,0b6h,0abh,0b0h,0d3h,0dfh,08ah,091h,0dfh,09bh,08ah	; 130c
	defb 08dh,0e8h,08ch,096h,092h,090h,0dfh,09ah,095h,09ah,092h,08fh,093h,09eh,08dh,0dfh	; 131c
	defb 09bh,09ah,0dfh,0afh,09ah,08bh,08dh,08ah,08ch,0dfh,0afh,08ch,0e8h,08eh,08ah,096h	; 132c
	defb 09ch,08ah,08ch,0d1h,0f5h	; 133c
; mensaje 23: Es XI-KA+, un bello, pero mortífero modelo de SERPO.
	defb 0bah,08ch,0dfh,0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0d3h,0dfh,08ah,091h,0dfh,09dh,09ah	; 1341
	defb 093h,093h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,092h,090h,08dh,08bh,0e8h,099h	; 1351
	defb 09ah,08dh,090h,0dfh,092h,090h,09bh,09ah,093h,090h,0dfh,09bh,09ah,0dfh,0ach,0bah	; 1361
	defb 0adh,0afh,0b0h,0d1h,0f5h	; 1371
; mensaje 24: Es NIMBUS, un elegante Angélicus Volátil.
	defb 0bah,08ch,0dfh,0b1h,0b6h,0b2h,0bdh,0aah,0ach,0d3h,0dfh,08ah,091h,0dfh,09ah,093h	; 1376
	defb 09ah,098h,09eh,091h,08bh,09ah,0dfh,0beh,091h,098h,0e9h,093h,096h,09ch,08ah,08ch	; 1386
	defb 0dfh,0a9h,090h,093h,0eah,08bh,096h,093h,0d1h,0f5h	; 1396
; mensaje 25: Es DINUS, un robusto SAURIUS PEDORRUS.
	defb 0bah,08ch,0dfh,0bbh,0b6h,0b1h,0aah,0ach,0d3h,0dfh,08ah,091h,0dfh,08dh,090h,09dh	; 13a0
	defb 08ah,08ch,08bh,090h,0dfh,0ach,0beh,0aah,0adh,0b6h,0aah,0ach,0dfh,0afh,0bah,0bbh	; 13b0
	defb 0b0h,0adh,0adh,0aah,0ach,0d1h,0f5h	; 13c0
; mensaje 26: Protegido por una resistente UA-VTD, se encuentra el demente CELO. Sus hemorrágicas circunvoluciones se estremen tetánicamente al ser
; recorridas por erráticas chispas de conducción dendrítico axónica, portadoras de sadiconeuróticas elucubraciones de megalomanía
; esquizofrénica.
	defb 0afh,08dh,090h,08bh,09ah,098h,096h,09bh,090h,0dfh,08fh,090h,08dh,0dfh,08ah,091h	; 13c7
	defb 09eh,0dfh,08dh,09ah,08ch,096h,08ch,08bh,09ah,091h,08bh,09ah,0dfh,0aah,0beh,0d2h	; 13d7
	defb 0a9h,0abh,0bbh,0d3h,0dfh,08ch,09ah,0dfh,09ah,091h,09ch,08ah,09ah,091h,08bh,08dh	; 13e7
	defb 09eh,0dfh,09ah,093h,0dfh,09bh,09ah,092h,09ah,091h,08bh,09ah,0dfh,0bch,0bah,0b3h	; 13f7
	defb 0b0h,0d1h,0dfh,0ach,08ah,08ch,0dfh,097h,09ah,092h,090h,08dh,08dh,0eah,098h,096h	; 1407
	defb 09ch,09eh,08ch,0dfh,09ch,096h,08dh,09ch,08ah,091h,089h,090h,093h,08ah,09ch,096h	; 1417
	defb 090h,091h,09ah,08ch,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,08dh,09ah,092h,09ah,091h	; 1427
	defb 0dfh,08bh,09ah,08bh,0eah,091h,096h,09ch,09eh,092h,09ah,091h,08bh,09ah,0dfh,09eh	; 1437
	defb 093h,0dfh,08ch,09ah,08dh,0dfh,08dh,09ah,09ch,090h,08dh,08dh,096h,09bh,09eh,08ch	; 1447
	defb 0dfh,08fh,090h,08dh,0dfh,09ah,08dh,08dh,0eah,08bh,096h,09ch,09eh,08ch,0dfh,09ch	; 1457
	defb 097h,096h,08ch,08fh,09eh,08ch,0dfh,09bh,09ah,0dfh,09ch,090h,091h,09bh,08ah,09ch	; 1467
	defb 09ch,096h,0e7h,091h,0dfh,09bh,09ah,091h,09bh,08dh,0e8h,08bh,096h,09ch,090h,0dfh	; 1477
	defb 09eh,087h,0e7h,091h,096h,09ch,09eh,0d3h,0dfh,08fh,090h,08dh,08bh,09eh,09bh,090h	; 1487
	defb 08dh,09eh,08ch,0dfh,09bh,09ah,0dfh,08ch,09eh,09bh,096h,09ch,090h,091h,09ah,08ah	; 1497
	defb 08dh,0e7h,08bh,096h,09ch,09eh,08ch,0dfh,09ah,093h,08ah,09ch,08ah,09dh,08dh,09eh	; 14a7
	defb 09ch,096h,090h,091h,09ah,08ch,0dfh,09bh,09ah,0dfh,092h,09ah,098h,09eh,093h,090h	; 14b7
	defb 092h,09eh,091h,0e8h,09eh,0dfh,09ah,08ch,08eh,08ah,096h,085h,090h,099h,08dh,0e9h	; 14c7
	defb 091h,096h,09ch,09eh,0d1h,0f5h	; 14d7
; mensaje 27: 
	defb 0f5h	; 14dd
; mensaje 28: 
	defb 0f5h	; 14de
; mensaje 29: 
	defb 0f5h	; 14df
; mensaje 30: 
	defb 0f5h	; 14e0
; mensaje 31: 
	defb 0f5h	; 14e1
; mensaje 32: 
	defb 0f5h	; 14e2
; mensaje 33: 
	defb 0f5h	; 14e3
; mensaje 34: Es fruto de miles de años de concentración mental.
	defb 0bah,08ch,0dfh,099h,08dh,08ah,08bh,090h,0dfh,09bh,09ah,0dfh,092h,096h,093h,09ah	; 14e4
	defb 08ch,0dfh,09bh,09ah,0dfh,09eh,0e5h,090h,08ch,0dfh,09bh,09ah,0dfh,09ch,090h,091h	; 14f4
	defb 09ch,09ah,091h,08bh,08dh,09eh,09ch,096h,0e7h,091h,0dfh,092h,09ah,091h,08bh,09eh	; 1504
	defb 093h,0d1h,0f5h	; 1514
; mensaje 35: Frontal, de gran potencia y exquisita puntería.
	defb 0b9h,08dh,090h,091h,08bh,09eh,093h,0d3h,0dfh,09bh,09ah,0dfh,098h,08dh,09eh,091h	; 1517
	defb 0dfh,08fh,090h,08bh,09ah,091h,09ch,096h,09eh,0dfh,086h,0dfh,09ah,087h,08eh,08ah	; 1527
	defb 096h,08ch,096h,08bh,09eh,0dfh,08fh,08ah,091h,08bh,09ah,08dh,0e8h,09eh,0d1h,0f5h	; 1537
; mensaje 36: La herramienta definitiva. Personal e intransferible, los secretos de su manejo sólo son conocidos por su dueño.
	defb 0b3h,09eh,0dfh,097h,09ah,08dh,08dh,09eh,092h,096h,09ah,091h,08bh,09eh,0dfh,09bh	; 1547
	defb 09ah,099h,096h,091h,096h,08bh,096h,089h,09eh,0d1h,0dfh,0afh,09ah,08dh,08ch,090h	; 1557
	defb 091h,09eh,093h,0dfh,09ah,0dfh,096h,091h,08bh,08dh,09eh,091h,08ch,099h,09ah,08dh	; 1567
	defb 096h,09dh,093h,09ah,0d3h,0dfh,093h,090h,08ch,0dfh,08ch,09ah,09ch,08dh,09ah,08bh	; 1577
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,092h,09eh,091h,09ah,095h,090h,0dfh	; 1587
	defb 08ch,0e7h,093h,090h,0dfh,08ch,090h,091h,0dfh,09ch,090h,091h,090h,09ch,096h,09bh	; 1597
	defb 090h,08ch,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,0dfh,09bh,08ah,09ah,0e5h,090h,0d1h	; 15a7
	defb 0f5h	; 15b7
; mensaje 37: 
	defb 0f5h	; 15b8
; mensaje 38: Horrorosa mixtura de los más dulces aromas con las más putridas deyecciones purulentas.
	defb 0b7h,090h,08dh,08dh,090h,08dh,090h,08ch,09eh,0dfh,092h,096h,087h,08bh,08ah,08dh	; 15b9
	defb 09eh,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,092h,0eah,08ch,0dfh,09bh,08ah,093h	; 15c9
	defb 09ch,09ah,08ch,0dfh,09eh,08dh,090h,092h,09eh,08ch,0dfh,09ch,090h,091h,0dfh,093h	; 15d9
	defb 09eh,08ch,0dfh,092h,0eah,08ch,0dfh,08fh,08ah,08bh,08dh,096h,09bh,09eh,08ch,0dfh	; 15e9
	defb 09bh,09ah,086h,09ah,09ch,09ch,096h,090h,091h,09ah,08ch,0dfh,08fh,08ah,08dh,08ah	; 15f9
	defb 093h,09ah,091h,08bh,09eh,08ch,0d1h,0f5h	; 1609
; mensaje 39: Removedor Inducsónico, bastante común.
	defb 0adh,09ah,092h,090h,089h,09ah,09bh,090h,08dh,0dfh,0b6h,091h,09bh,08ah,09ch,08ch	; 1611
	defb 0e7h,091h,096h,09ch,090h,0d3h,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh	; 1621
	defb 09ch,090h,092h,0e6h,091h,0d1h,0f5h	; 1631
; mensaje 40: Un Elasto Preso Puntero.
	defb 0aah,091h,0dfh,0bah,093h,09eh,08ch,08bh,090h,0dfh,0afh,08dh,09ah,08ch,090h,0dfh	; 1638
	defb 0afh,08ah,091h,08bh,09ah,08dh,090h,0d1h,0f5h	; 1648
; mensaje 41: Botón Presionable para evacuación total.
	defb 0bdh,090h,08bh,0e7h,091h,0dfh,0afh,08dh,09ah,08ch,096h,090h,091h,09eh,09dh,093h	; 1651
	defb 09ah,0dfh,08fh,09eh,08dh,09eh,0dfh,09ah,089h,09eh,09ch,08ah,09eh,09ch,096h,0e7h	; 1661
	defb 091h,0dfh,08bh,090h,08bh,09eh,093h,0d1h,0f5h	; 1671
; mensaje 42: Robotito Zumbador. Pequeño, pero estridente en grado sumo. 
	defb 0adh,090h,09dh,090h,08bh,096h,08bh,090h,0dfh,0a5h,08ah,092h,09dh,09eh,09bh,090h	; 167a
	defb 08dh,0d1h,0dfh,0afh,09ah,08eh,08ah,09ah,0e5h,090h,0d3h,0dfh,08fh,09ah,08dh,090h	; 168a
	defb 0dfh,09ah,08ch,08bh,08dh,096h,09bh,09ah,091h,08bh,09ah,0dfh,09ah,091h,0dfh,098h	; 169a
	defb 08dh,09eh,09bh,090h,0dfh,08ch,08ah,092h,090h,0d1h,0dfh,0f5h	; 16aa
; mensaje 43: Robotito Reflector Esférico, tremendamente pulido y resbaloso.
	defb 0adh,090h,09dh,090h,08bh,096h,08bh,090h,0dfh,0adh,09ah,099h,093h,09ah,09ch,08bh	; 16b6
	defb 090h,08dh,0dfh,0bah,08ch,099h,0e9h,08dh,096h,09ch,090h,0d3h,0dfh,08bh,08dh,09ah	; 16c6
	defb 092h,09ah,091h,09bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,08fh,08ah,093h,096h,09bh	; 16d6
	defb 090h,0dfh,086h,0dfh,08dh,09ah,08ch,09dh,09eh,093h,090h,08ch,090h,0d1h,0f5h	; 16e6
; mensaje 44: Robotito Emisor Lasérico. Son rayitos débiles, pero constantes.
	defb 0adh,090h,09dh,090h,08bh,096h,08bh,090h,0dfh,0bah,092h,096h,08ch,090h,08dh,0dfh	; 16f5
	defb 0b3h,09eh,08ch,0e9h,08dh,096h,09ch,090h,0d1h,0dfh,0ach,090h,091h,0dfh,08dh,09eh	; 1705
	defb 086h,096h,08bh,090h,08ch,0dfh,09bh,0e9h,09dh,096h,093h,09ah,08ch,0d3h,0dfh,08fh	; 1715
	defb 09ah,08dh,090h,0dfh,09ch,090h,091h,08ch,08bh,09eh,091h,08bh,09ah,08ch,0d1h,0f5h	; 1725
; mensaje 45: Plastinoide de sustancia química inerte por sí sola, pero muy potente si completa la unidad molecular.
	defb 0afh,093h,09eh,08ch,08bh,096h,091h,090h,096h,09bh,09ah,0dfh,09bh,09ah,0dfh,08ch	; 1735
	defb 08ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0dfh,08eh,08ah,0e8h,092h,096h,09ch,09eh	; 1745
	defb 0dfh,096h,091h,09ah,08dh,08bh,09ah,0dfh,08fh,090h,08dh,0dfh,08ch,0e8h,0dfh,08ch	; 1755
	defb 090h,093h,09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,092h,08ah,086h,0dfh,08fh,090h	; 1765
	defb 08bh,09ah,091h,08bh,09ah,0dfh,08ch,096h,0dfh,09ch,090h,092h,08fh,093h,09ah,08bh	; 1775
	defb 09eh,0dfh,093h,09eh,0dfh,08ah,091h,096h,09bh,09eh,09bh,0dfh,092h,090h,093h,09ah	; 1785
	defb 09ch,08ah,093h,09eh,08dh,0d1h,0f5h	; 1795
; mensaje 46: Plastinoide de sustancia química inerte por si sola, pero muy potente si completa la unidad molecular.
	defb 0afh,093h,09eh,08ch,08bh,096h,091h,090h,096h,09bh,09ah,0dfh,09bh,09ah,0dfh,08ch	; 179c
	defb 08ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0dfh,08eh,08ah,0e8h,092h,096h,09ch,09eh	; 17ac
	defb 0dfh,096h,091h,09ah,08dh,08bh,09ah,0dfh,08fh,090h,08dh,0dfh,08ch,096h,0dfh,08ch	; 17bc
	defb 090h,093h,09eh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,092h,08ah,086h,0dfh,08fh,090h	; 17cc
	defb 08bh,09ah,091h,08bh,09ah,0dfh,08ch,096h,0dfh,09ch,090h,092h,08fh,093h,09ah,08bh	; 17dc
	defb 09eh,0dfh,093h,09eh,0dfh,08ah,091h,096h,09bh,09eh,09bh,0dfh,092h,090h,093h,09ah	; 17ec
	defb 09ch,08ah,093h,09eh,08dh,0d1h,0f5h	; 17fc
; mensaje 47: Máquina Tele Transportadora. Debe tener un emisor.
	defb 0b2h,0eah,08eh,08ah,096h,091h,09eh,0dfh,0abh,09ah,093h,09ah,0dfh,0abh,08dh,09eh	; 1803
	defb 091h,08ch,08fh,090h,08dh,08bh,09eh,09bh,090h,08dh,09eh,0d1h,0dfh,0bbh,09ah,09dh	; 1813
	defb 09ah,0dfh,08bh,09ah,091h,09ah,08dh,0dfh,08ah,091h,0dfh,09ah,092h,096h,08ch,090h	; 1823
	defb 08dh,0d1h,0f5h	; 1833
; mensaje 48: Emisor de Materia.
	defb 0bah,092h,096h,08ch,090h,08dh,0dfh,09bh,09ah,0dfh,0b2h,09eh,08bh,09ah,08dh,096h	; 1836
	defb 09eh,0d1h,0f5h	; 1846
; mensaje 49: Terminal de Ordenador. Con monitores y teclados llenos de signos ininteligibles al OJINENESLI{12}{11}(Ojo Inexperto En Estas Lides).{12}{11}A
; uno de sus lados veo un INTEPROTER.
	defb 0abh,09ah,08dh,092h,096h,091h,09eh,093h,0dfh,09bh,09ah,0dfh,0b0h,08dh,09bh,09ah	; 1849
	defb 091h,09eh,09bh,090h,08dh,0d1h,0dfh,0bch,090h,091h,0dfh,092h,090h,091h,096h,08bh	; 1859
	defb 090h,08dh,09ah,08ch,0dfh,086h,0dfh,08bh,09ah,09ch,093h,09eh,09bh,090h,08ch,0dfh	; 1869
	defb 093h,093h,09ah,091h,090h,08ch,0dfh,09bh,09ah,0dfh,08ch,096h,098h,091h,090h,08ch	; 1879
	defb 0dfh,096h,091h,096h,091h,08bh,09ah,093h,096h,098h,096h,09dh,093h,09ah,08ch,0dfh	; 1889
	defb 09eh,093h,0dfh,0b0h,0b5h,0b6h,0b1h,0bah,0b1h,0bah,0ach,0b3h,0b6h,0f3h,0f4h,0d7h	; 1899
	defb 0b0h,095h,090h,0dfh,0b6h,091h,09ah,087h,08fh,09ah,08dh,08bh,090h,0dfh,0bah,091h	; 18a9
	defb 0dfh,0bah,08ch,08bh,09eh,08ch,0dfh,0b3h,096h,09bh,09ah,08ch,0d6h,0d1h,0f3h,0f4h	; 18b9
	defb 0beh,0dfh,08ah,091h,090h,0dfh,09bh,09ah,0dfh,08ch,08ah,08ch,0dfh,093h,09eh,09bh	; 18c9
	defb 090h,08ch,0dfh,089h,09ah,090h,0dfh,08ah,091h,0dfh,0b6h,0b1h,0abh,0bah,0afh,0adh	; 18d9
	defb 0b0h,0abh,0bah,0adh,0d1h,0f5h	; 18e9
; mensaje 50: Es un Interface de Protección de Terminales.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,0b6h,091h,08bh,09ah,08dh,099h,09eh,09ch,09ah,0dfh	; 18ef
	defb 09bh,09ah,0dfh,0afh,08dh,090h,08bh,09ah,09ch,09ch,096h,0e7h,091h,0dfh,09bh,09ah	; 18ff
	defb 0dfh,0abh,09ah,08dh,092h,096h,091h,09eh,093h,09ah,08ch,0d1h,0f5h	; 190f
; mensaje 51: Es un lanzador de Rayos Fotónicos de alta densidad. Muy peligroso.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,093h,09eh,091h,085h,09eh,09bh,090h,08dh,0dfh,09bh	; 191c
	defb 09ah,0dfh,0adh,09eh,086h,090h,08ch,0dfh,0b9h,090h,08bh,0e7h,091h,096h,09ch,090h	; 192c
	defb 08ch,0dfh,09bh,09ah,0dfh,09eh,093h,08bh,09eh,0dfh,09bh,09ah,091h,08ch,096h,09bh	; 193c
	defb 09eh,09bh,0d1h,0dfh,0b2h,08ah,086h,0dfh,08fh,09ah,093h,096h,098h,08dh,090h,08ch	; 194c
	defb 090h,0d1h,0f5h	; 195c
; mensaje 52: Es un Aspirador Chupóptero potentísimo.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,0beh,08ch,08fh,096h,08dh,09eh,09bh,090h,08dh,0dfh	; 195f
	defb 0bch,097h,08ah,08fh,0e7h,08fh,08bh,09ah,08dh,090h,0dfh,08fh,090h,08bh,09ah,091h	; 196f
	defb 08bh,0e8h,08ch,096h,092h,090h,0d1h,0f5h	; 197f
; mensaje 53: Electro Cables que cuelgan del techo con espasmódico balanceo debido al impulso de ocasionales chispas que brotan de varias peladuras en el
; aislante.
	defb 0bah,093h,09ah,09ch,08bh,08dh,090h,0dfh,0bch,09eh,09dh,093h,09ah,08ch,0dfh,08eh	; 1987
	defb 08ah,09ah,0dfh,09ch,08ah,09ah,093h,098h,09eh,091h,0dfh,09bh,09ah,093h,0dfh,08bh	; 1997
	defb 09ah,09ch,097h,090h,0dfh,09ch,090h,091h,0dfh,09ah,08ch,08fh,09eh,08ch,092h,0e7h	; 19a7
	defb 09bh,096h,09ch,090h,0dfh,09dh,09eh,093h,09eh,091h,09ch,09ah,090h,0dfh,09bh,09ah	; 19b7
	defb 09dh,096h,09bh,090h,0dfh,09eh,093h,0dfh,096h,092h,08fh,08ah,093h,08ch,090h,0dfh	; 19c7
	defb 09bh,09ah,0dfh,090h,09ch,09eh,08ch,096h,090h,091h,09eh,093h,09ah,08ch,0dfh,09ch	; 19d7
	defb 097h,096h,08ch,08fh,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09dh,08dh,090h,08bh,09eh	; 19e7
	defb 091h,0dfh,09bh,09ah,0dfh,089h,09eh,08dh,096h,09eh,08ch,0dfh,08fh,09ah,093h,09eh	; 19f7
	defb 09bh,08ah,08dh,09eh,08ch,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,09eh,096h,08ch,093h	; 1a07
	defb 09eh,091h,08bh,09ah,0d1h,0f5h	; 1a17
; mensaje 54: Las cuatro paredes están formadas por recios cristales coloreados.
	defb 0b3h,09eh,08ch,0dfh,09ch,08ah,09eh,08bh,08dh,090h,0dfh,08fh,09eh,08dh,09ah,09bh	; 1a1d
	defb 09ah,08ch,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,099h,090h,08dh,092h,09eh,09bh,09eh	; 1a2d
	defb 08ch,0dfh,08fh,090h,08dh,0dfh,08dh,09ah,09ch,096h,090h,08ch,0dfh,09ch,08dh,096h	; 1a3d
	defb 08ch,08bh,09eh,093h,09ah,08ch,0dfh,09ch,090h,093h,090h,08dh,09ah,09eh,09bh,090h	; 1a4d
	defb 08ch,0d1h,0f5h	; 1a5d
; mensaje 55: Está hecho añicos dejando ver una estancia rodeada de coloridos cristales por tres lados.
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,090h,0dfh,09eh,0e5h,096h,09ch,090h	; 1a60
	defb 08ch,0dfh,09bh,09ah,095h,09eh,091h,09bh,090h,0dfh,089h,09ah,08dh,0dfh,08ah,091h	; 1a70
	defb 09eh,0dfh,09ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0dfh,08dh,090h,09bh,09ah,09eh	; 1a80
	defb 09bh,09eh,0dfh,09bh,09ah,0dfh,09ch,090h,093h,090h,08dh,096h,09bh,090h,08ch,0dfh	; 1a90
	defb 09ch,08dh,096h,08ch,08bh,09eh,093h,09ah,08ch,0dfh,08fh,090h,08dh,0dfh,08bh,08dh	; 1aa0
	defb 09ah,08ch,0dfh,093h,09eh,09bh,090h,08ch,0d1h,0f5h	; 1ab0
; mensaje 56: Es el Cierre del Cubícuo del CELO. Tiene complejos mecanismos electrónicos.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,0bch,096h,09ah,08dh,08dh,09ah,0dfh,09bh,09ah,093h	; 1aba
	defb 0dfh,0bch,08ah,09dh,0e8h,09ch,08ah,090h,0dfh,09bh,09ah,093h,0dfh,0bch,0bah,0b3h	; 1aca
	defb 0b0h,0d1h,0dfh,0abh,096h,09ah,091h,09ah,0dfh,09ch,090h,092h,08fh,093h,09ah,095h	; 1ada
	defb 090h,08ch,0dfh,092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,08ch,0dfh,09ah,093h	; 1aea
	defb 09ah,09ch,08bh,08dh,0e7h,091h,096h,09ch,090h,08ch,0d1h,0f5h	; 1afa
; mensaje 57: Unidad Aislante Abatible.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1b06
	defb 0beh,09dh,09eh,08bh,096h,09dh,093h,09ah,0d1h,0f5h	; 1b16
; mensaje 58: Es un holomapa tridimensional de la galaxia.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,097h,090h,093h,090h,092h,09eh,08fh,09eh,0dfh,08bh	; 1b20
	defb 08dh,096h,09bh,096h,092h,09ah,091h,08ch,096h,090h,091h,09eh,093h,0dfh,09bh,09ah	; 1b30
	defb 0dfh,093h,09eh,0dfh,098h,09eh,093h,09eh,087h,096h,09eh,0d1h,0f5h	; 1b40
; mensaje 59: Barrera Lumínica formada por apretados haces de fotones lanzados verticalmente a alta velocidad.
	defb 0bdh,09eh,08dh,08dh,09ah,08dh,09eh,0dfh,0b3h,08ah,092h,0e8h,091h,096h,09ch,09eh	; 1b4d
	defb 0dfh,099h,090h,08dh,092h,09eh,09bh,09eh,0dfh,08fh,090h,08dh,0dfh,09eh,08fh,08dh	; 1b5d
	defb 09ah,08bh,09eh,09bh,090h,08ch,0dfh,097h,09eh,09ch,09ah,08ch,0dfh,09bh,09ah,0dfh	; 1b6d
	defb 099h,090h,08bh,090h,091h,09ah,08ch,0dfh,093h,09eh,091h,085h,09eh,09bh,090h,08ch	; 1b7d
	defb 0dfh,089h,09ah,08dh,08bh,096h,09ch,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,09eh	; 1b8d
	defb 0dfh,09eh,093h,08bh,09eh,0dfh,089h,09ah,093h,090h,09ch,096h,09bh,09eh,09bh,0d1h	; 1b9d
	defb 0f5h	; 1bad
; mensaje 60: El fiable Pirito ha quedado convertido en una masa cristalizada de Silicio, Calcopirita y Berilio pegada al suelo.
	defb 0bah,093h,0dfh,099h,096h,09eh,09dh,093h,09ah,0dfh,0afh,096h,08dh,096h,08bh,090h	; 1bae
	defb 0dfh,097h,09eh,0dfh,08eh,08ah,09ah,09bh,09eh,09bh,090h,0dfh,09ch,090h,091h,089h	; 1bbe
	defb 09ah,08dh,08bh,096h,09bh,090h,0dfh,09ah,091h,0dfh,08ah,091h,09eh,0dfh,092h,09eh	; 1bce
	defb 08ch,09eh,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,096h,085h,09eh,09bh,09eh,0dfh	; 1bde
	defb 09bh,09ah,0dfh,0ach,096h,093h,096h,09ch,096h,090h,0d3h,0dfh,0bch,09eh,093h,09ch	; 1bee
	defb 090h,08fh,096h,08dh,096h,08bh,09eh,0dfh,086h,0dfh,0bdh,09ah,08dh,096h,093h,096h	; 1bfe
	defb 090h,0dfh,08fh,09ah,098h,09eh,09bh,09eh,0dfh,09eh,093h,0dfh,08ch,08ah,09ah,093h	; 1c0e
	defb 090h,0d1h,0f5h	; 1c1e
; mensaje 61: El fiel SERPO XI-KA+ ha quedado totalmente desactivado.
	defb 0bah,093h,0dfh,099h,096h,09ah,093h,0dfh,0ach,0bah,0adh,0afh,0b0h,0dfh,0a7h,0b6h	; 1c21
	defb 0d2h,0b4h,0beh,0d4h,0dfh,097h,09eh,0dfh,08eh,08ah,09ah,09bh,09eh,09bh,090h,0dfh	; 1c31
	defb 08bh,090h,08bh,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,08ch,09eh,09ch	; 1c41
	defb 08bh,096h,089h,09eh,09bh,090h,0d1h,0f5h	; 1c51
; mensaje 62: El frágil NIMBUS se ha convertido en un charquito de viscosa sustancia ambarina.
	defb 0bah,093h,0dfh,099h,08dh,0eah,098h,096h,093h,0dfh,0b1h,0b6h,0b2h,0bdh,0aah,0ach	; 1c59
	defb 0dfh,08ch,09ah,0dfh,097h,09eh,0dfh,09ch,090h,091h,089h,09ah,08dh,08bh,096h,09bh	; 1c69
	defb 090h,0dfh,09ah,091h,0dfh,08ah,091h,0dfh,09ch,097h,09eh,08dh,08eh,08ah,096h,08bh	; 1c79
	defb 090h,0dfh,09bh,09ah,0dfh,089h,096h,08ch,09ch,090h,08ch,09eh,0dfh,08ch,08ah,08ch	; 1c89
	defb 08bh,09eh,091h,09ch,096h,09eh,0dfh,09eh,092h,09dh,09eh,08dh,096h,091h,09eh,0d1h	; 1c99
	defb 0f5h	; 1ca9
; mensaje 63: El jocoso DINUS es ahora una inerme y pestilente mole de carne.
	defb 0bah,093h,0dfh,095h,090h,09ch,090h,08ch,090h,0dfh,0bbh,0b6h,0b1h,0aah,0ach,0dfh	; 1caa
	defb 09ah,08ch,0dfh,09eh,097h,090h,08dh,09eh,0dfh,08ah,091h,09eh,0dfh,096h,091h,09ah	; 1cba
	defb 08dh,092h,09ah,0dfh,086h,0dfh,08fh,09ah,08ch,08bh,096h,093h,09ah,091h,08bh,09ah	; 1cca
	defb 0dfh,092h,090h,093h,09ah,0dfh,09bh,09ah,0dfh,09ch,09eh,08dh,091h,09ah,0d1h,0f5h	; 1cda
; mensaje 64: Unidad Aislante Principal de la O.A.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1cea
	defb 0afh,08dh,096h,091h,09ch,096h,08fh,09eh,093h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh	; 1cfa
	defb 0b0h,0d1h,0beh,0d1h,0f5h	; 1d0a
; mensaje 65: Unidad Aislante Estanca.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1d0f
	defb 0bah,08ch,08bh,09eh,091h,09ch,09eh,0d1h,0f5h	; 1d1f
; mensaje 66: Unidad Aislante Estanca.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1d28
	defb 0bah,08ch,08bh,09eh,091h,09ch,09eh,0d1h,0f5h	; 1d38
; mensaje 67: Unidad Aislante Simple.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1d41
	defb 0ach,096h,092h,08fh,093h,09ah,0d1h,0f5h	; 1d51
; mensaje 68: Unidad Aislante Horizontal.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1d59
	defb 0b7h,090h,08dh,096h,085h,090h,091h,08bh,09eh,093h,0d1h,0f5h	; 1d69
; mensaje 69: Unidad Aislante Vitrea Deslizante. A prueba de todo.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0beh,096h,08ch,093h,09eh,091h,08bh,09ah,0dfh	; 1d75
	defb 0a9h,096h,08bh,08dh,09ah,09eh,0dfh,0bbh,09ah,08ch,093h,096h,085h,09eh,091h,08bh	; 1d85
	defb 09ah,0d1h,0dfh,0beh,0dfh,08fh,08dh,08ah,09ah,09dh,09eh,0dfh,09bh,09ah,0dfh,08bh	; 1d95
	defb 090h,09bh,090h,0d1h,0f5h	; 1da5
; mensaje 70: Pirito
	defb 0afh,096h,08dh,096h,08bh,090h,0f5h	; 1daa
; mensaje 71: Xi-Ka+
	defb 0a7h,096h,0d2h,0b4h,09eh,0d4h,0f5h	; 1db1
; mensaje 72: Nimbus
	defb 0b1h,096h,092h,09dh,08ah,08ch,0f5h	; 1db8
; mensaje 73: Dinus
	defb 0bbh,096h,091h,08ah,08ch,0f5h	; 1dbf
; mensaje 74: Conmigo está
	defb 0bch,090h,091h,092h,096h,098h,090h,0dfh,09ah,08ch,08bh,0eah,0f5h	; 1dc5
; mensaje 75: n
	defb 091h,0f5h	; 1dd2
; mensaje 76: Por encima de mí vuela
	defb 0afh,090h,08dh,0dfh,09ah,091h,09ch,096h,092h,09eh,0dfh,09bh,09ah,0dfh,092h,0e8h	; 1dd4
	defb 0dfh,089h,08ah,09ah,093h,09eh,0f5h	; 1de4
; mensaje 77: ¡Esto es una cúpula de amistad y apareamiento! ¡Inicio el vuelo!
	defb 0eeh,0bah,08ch,08bh,090h,0dfh,09ah,08ch,0dfh,08ah,091h,09eh,0dfh,09ch,0e6h,08fh	; 1deb
	defb 08ah,093h,09eh,0dfh,09bh,09ah,0dfh,09eh,092h,096h,08ch,08bh,09eh,09bh,0dfh,086h	; 1dfb
	defb 0dfh,09eh,08fh,09eh,08dh,09ah,09eh,092h,096h,09ah,091h,08bh,090h,0deh,0dfh,0eeh	; 1e0b
	defb 0b6h,091h,096h,09ch,096h,090h,0dfh,09ah,093h,0dfh,089h,08ah,09ah,093h,090h,0deh	; 1e1b
	defb 0f5h	; 1e2b
; mensaje 78: Levantando el vuelo, el angel exclama "
	defb 0b3h,09ah,089h,09eh,091h,08bh,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,089h,08ah	; 1e2c
	defb 09ah,093h,090h,0d3h,0dfh,09ah,093h,0dfh,09eh,091h,098h,09ah,093h,0dfh,09ah,087h	; 1e3c
	defb 09ch,093h,09eh,092h,09eh,0dfh,0ddh,0f5h	; 1e4c
; mensaje 79: / ¡Socorro! ¡Una fuerte succión superior me impide controlar el vuelo!
	defb 0f2h,0eeh,0ach,090h,09ch,090h,08dh,08dh,090h,0deh,0dfh,0eeh,0aah,091h,09eh,0dfh	; 1e54
	defb 099h,08ah,09ah,08dh,08bh,09ah,0dfh,08ch,08ah,09ch,09ch,096h,0e7h,091h,0dfh,08ch	; 1e64
	defb 08ah,08fh,09ah,08dh,096h,090h,08dh,0dfh,092h,09ah,0dfh,096h,092h,08fh,096h,09bh	; 1e74
	defb 09ah,0dfh,09ch,090h,091h,08bh,08dh,090h,093h,09eh,08dh,0dfh,09ah,093h,0dfh,089h	; 1e84
	defb 08ah,09ah,093h,090h,0deh,0f5h	; 1e94
; mensaje 80: ¡Nimbus vuela sin control! ¡Está siendo succionado hacia lo alto!
	defb 0eeh,0b1h,096h,092h,09dh,08ah,08ch,0dfh,089h,08ah,09ah,093h,09eh,0dfh,08ch,096h	; 1e9a
	defb 091h,0dfh,09ch,090h,091h,08bh,08dh,090h,093h,0deh,0dfh,0eeh,0bah,08ch,08bh,0eah	; 1eaa
	defb 0dfh,08ch,096h,09ah,091h,09bh,090h,0dfh,08ch,08ah,09ch,09ch,096h,090h,091h,09eh	; 1eba
	defb 09bh,090h,0dfh,097h,09eh,09ch,096h,09eh,0dfh,093h,090h,0dfh,09eh,093h,08bh,090h	; 1eca
	defb 0deh,0f5h	; 1eda
; mensaje 81: ¡El ASPCHUP ha absorbido a Nimbus! Un postrero vibrocanto  se corta desgarradoramente.
	defb 0eeh,0bah,093h,0dfh,0beh,0ach,0afh,0bch,0b7h,0aah,0afh,0dfh,097h,09eh,0dfh,09eh	; 1edc
	defb 09dh,08ch,090h,08dh,09dh,096h,09bh,090h,0dfh,09eh,0dfh,0b1h,096h,092h,09dh,08ah	; 1eec
	defb 08ch,0deh,0dfh,0aah,091h,0dfh,08fh,090h,08ch,08bh,08dh,09ah,08dh,090h,0dfh,089h	; 1efc
	defb 096h,09dh,08dh,090h,09ch,09eh,091h,08bh,090h,0dfh,0dfh,08ch,09ah,0dfh,09ch,090h	; 1f0c
	defb 08dh,08bh,09eh,0dfh,09bh,09ah,08ch,098h,09eh,08dh,08dh,09eh,09bh,090h,08dh,09eh	; 1f1c
	defb 092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 1f2c
; mensaje 82: ¡Negativo! ¡No tengo ningún control!
	defb 0eeh,0b1h,09ah,098h,09eh,08bh,096h,089h,090h,0deh,0dfh,0eeh,0b1h,090h,0dfh,08bh	; 1f33
	defb 09ah,091h,098h,090h,0dfh,091h,096h,091h,098h,0e6h,091h,0dfh,09ch,090h,091h,08bh	; 1f43
	defb 08dh,090h,093h,0deh,0f5h	; 1f53
; mensaje 83: Me temo que eso es lo que voy a hacer muy pronto... ¡Con mi destrozado cuerpecito serrano!
	defb 0b2h,09ah,0dfh,08bh,09ah,092h,090h,0dfh,08eh,08ah,09ah,0dfh,09ah,08ch,090h,0dfh	; 1f58
	defb 09ah,08ch,0dfh,093h,090h,0dfh,08eh,08ah,09ah,0dfh,089h,090h,086h,0dfh,09eh,0dfh	; 1f68
	defb 097h,09eh,09ch,09ah,08dh,0dfh,092h,08ah,086h,0dfh,08fh,08dh,090h,091h,08bh,090h	; 1f78
	defb 0d1h,0d1h,0d1h,0dfh,0eeh,0bch,090h,091h,0dfh,092h,096h,0dfh,09bh,09ah,08ch,08bh	; 1f88
	defb 08dh,090h,085h,09eh,09bh,090h,0dfh,09ch,08ah,09ah,08dh,08fh,09ah,09ch,096h,08bh	; 1f98
	defb 090h,0dfh,08ch,09ah,08dh,08dh,09eh,091h,090h,0deh,0f5h	; 1fa8
; mensaje 84: Gravitaré hasta la fuente de aspiración e intentaré taponarla.{12}{11}Durante unos segundos se oye a la maquinaria impulsora gorgotear.
; Finalmente se atasca. ¡La aspiración ha cesado!
	defb 0b8h,08dh,09eh,089h,096h,08bh,09eh,08dh,0e9h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh	; 1fb3
	defb 093h,09eh,0dfh,099h,08ah,09ah,091h,08bh,09ah,0dfh,09bh,09ah,0dfh,09eh,08ch,08fh	; 1fc3
	defb 096h,08dh,09eh,09ch,096h,0e7h,091h,0dfh,09ah,0dfh,096h,091h,08bh,09ah,091h,08bh	; 1fd3
	defb 09eh,08dh,0e9h,0dfh,08bh,09eh,08fh,090h,091h,09eh,08dh,093h,09eh,0d1h,0f3h,0f4h	; 1fe3
	defb 0bbh,08ah,08dh,09eh,091h,08bh,09ah,0dfh,08ah,091h,090h,08ch,0dfh,08ch,09ah,098h	; 1ff3
	defb 08ah,091h,09bh,090h,08ch,0dfh,08ch,09ah,0dfh,090h,086h,09ah,0dfh,09eh,0dfh,093h	; 2003
	defb 09eh,0dfh,092h,09eh,08eh,08ah,096h,091h,09eh,08dh,096h,09eh,0dfh,096h,092h,08fh	; 2013
	defb 08ah,093h,08ch,090h,08dh,09eh,0dfh,098h,090h,08dh,098h,090h,08bh,09ah,09eh,08dh	; 2023
	defb 0d1h,0dfh,0b9h,096h,091h,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,08ch,09ah,0dfh	; 2033
	defb 09eh,08bh,09eh,08ch,09ch,09eh,0d1h,0dfh,0eeh,0b3h,09eh,0dfh,09eh,08ch,08fh,096h	; 2043
	defb 08dh,09eh,09ch,096h,0e7h,091h,0dfh,097h,09eh,0dfh,09ch,09ah,08ch,09eh,09bh,090h	; 2053
	defb 0deh,0f5h	; 2063
; mensaje 85: El robotito corretea buscando una salida. 
	defb 0bah,093h,0dfh,08dh,090h,09dh,090h,08bh,096h,08bh,090h,0dfh,09ch,090h,08dh,08dh	; 2065
	defb 09ah,08bh,09ah,09eh,0dfh,09dh,08ah,08ch,09ch,09eh,091h,09bh,090h,0dfh,08ah,091h	; 2075
	defb 09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh,0d1h,0dfh,0f5h	; 2085
; mensaje 86: Finalmente se rinde y se queda quieto.
	defb 0b9h,096h,091h,09eh,093h,092h,09ah,091h,08bh,09ah,0dfh,08ch,09ah,0dfh,08dh,096h	; 2090
	defb 091h,09bh,09ah,0dfh,086h,0dfh,08ch,09ah,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,08eh	; 20a0
	defb 08ah,096h,09ah,08bh,090h,0d1h,0f5h	; 20b0
; mensaje 87: En un momento desaparece de mi vista.
	defb 0bah,091h,0dfh,08ah,091h,0dfh,092h,090h,092h,09ah,091h,08bh,090h,0dfh,09bh,09ah	; 20b7
	defb 08ch,09eh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,09bh,09ah,0dfh,092h,096h,0dfh,089h	; 20c7
	defb 096h,08ch,08bh,09eh,0d1h,0f5h	; 20d7
; mensaje 88: @ emite unos irritantes zumbiditos.
	defb 0bfh,0dfh,09ah,092h,096h,08bh,09ah,0dfh,08ah,091h,090h,08ch,0dfh,096h,08dh,08dh	; 20dd
	defb 096h,08bh,09eh,091h,08bh,09ah,08ch,0dfh,085h,08ah,092h,09dh,096h,09bh,096h,08bh	; 20ed
	defb 090h,08ch,0d1h,0f5h	; 20fd
; mensaje 89: , en estado zumbocatatónico
	defb 0d3h,0dfh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,09bh,090h,0dfh,085h,08ah,092h,09dh	; 2101
	defb 090h,09ch,09eh,08bh,09eh,08bh,0e7h,091h,096h,09ch,090h,0f5h	; 2111
; mensaje 90: / Gggggggh....
	defb 0f2h,0b8h,098h,098h,098h,098h,098h,098h,097h,0d1h,0d1h,0d1h,0d1h,0f5h	; 211d
; mensaje 91: @ empieza a emitir débiles microlaseres en todos los sentidos.
	defb 0bfh,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,0dfh,09eh,0dfh,09ah,092h,096h,08bh	; 212b
	defb 096h,08dh,0dfh,09bh,0e9h,09dh,096h,093h,09ah,08ch,0dfh,092h,096h,09ch,08dh,090h	; 213b
	defb 093h,09eh,08ch,09ah,08dh,09ah,08ch,0dfh,09ah,091h,0dfh,08bh,090h,09bh,090h,08ch	; 214b
	defb 0dfh,093h,090h,08ch,0dfh,08ch,09ah,091h,08bh,096h,09bh,090h,08ch,0d1h,0f5h	; 215b
; mensaje 92: No hay forma de sujetar el robotito.
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,099h,090h,08dh,092h,09eh,0dfh,09bh,09ah,0dfh	; 216a
	defb 08ch,08ah,095h,09ah,08bh,09eh,08dh,0dfh,09ah,093h,0dfh,08dh,090h,09dh,090h,08bh	; 217a
	defb 096h,08bh,090h,0d1h,0f5h	; 218a
; mensaje 93: Una persistente e iridiscente nube de micropartículas superreflectantes es todo lo que queda del Bolorex.
	defb 0aah,091h,09eh,0dfh,08fh,09ah,08dh,08ch,096h,08ch,08bh,09ah,091h,08bh,09ah,0dfh	; 218f
	defb 09ah,0dfh,096h,08dh,096h,09bh,096h,08ch,09ch,09ah,091h,08bh,09ah,0dfh,091h,08ah	; 219f
	defb 09dh,09ah,0dfh,09bh,09ah,0dfh,092h,096h,09ch,08dh,090h,08fh,09eh,08dh,08bh,0e8h	; 21af
	defb 09ch,08ah,093h,09eh,08ch,0dfh,08ch,08ah,08fh,09ah,08dh,08dh,09ah,099h,093h,09ah	; 21bf
	defb 09ch,08bh,09eh,091h,08bh,09ah,08ch,0dfh,09ah,08ch,0dfh,08bh,090h,09bh,090h,0dfh	; 21cf
	defb 093h,090h,0dfh,08eh,08ah,09ah,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09bh,09ah,093h	; 21df
	defb 0dfh,0bdh,090h,093h,090h,08dh,09ah,087h,0d1h,0f5h	; 21ef
; mensaje 94: Todo el lugar está chamuscado.
	defb 0abh,090h,09bh,090h,0dfh,09ah,093h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09ah,08ch	; 21f9
	defb 08bh,0eah,0dfh,09ch,097h,09eh,092h,08ah,08ch,09ch,09eh,09bh,090h,0d1h,0f5h	; 2209
; mensaje 95: En este lugar ha ocurrido una minihecatombe, todo está destrozado.
	defb 0bah,091h,0dfh,09ah,08ch,08bh,09ah,0dfh,093h,08ah,098h,09eh,08dh,0dfh,097h,09eh	; 2218
	defb 0dfh,090h,09ch,08ah,08dh,08dh,096h,09bh,090h,0dfh,08ah,091h,09eh,0dfh,092h,096h	; 2228
	defb 091h,096h,097h,09ah,09ch,09eh,08bh,090h,092h,09dh,09ah,0d3h,0dfh,08bh,090h,09bh	; 2238
	defb 090h,0dfh,09ah,08ch,08bh,0eah,0dfh,09bh,09ah,08ch,08bh,08dh,090h,085h,09eh,09bh	; 2248
	defb 090h,0d1h,0f5h	; 2258
; mensaje 96: ¡Los rayos inciden sobre la pulida superficie del Bolorex, milificándose en número e intensidad y reflejándose en todas direcciones!
	defb 0eeh,0b3h,090h,08ch,0dfh,08dh,09eh,086h,090h,08ch,0dfh,096h,091h,09ch,096h,09bh	; 225b
	defb 09ah,091h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,093h,09eh,0dfh,08fh,08ah,093h,096h	; 226b
	defb 09bh,09eh,0dfh,08ch,08ah,08fh,09ah,08dh,099h,096h,09ch,096h,09ah,0dfh,09bh,09ah	; 227b
	defb 093h,0dfh,0bdh,090h,093h,090h,08dh,09ah,087h,0d3h,0dfh,092h,096h,093h,096h,099h	; 228b
	defb 096h,09ch,0eah,091h,09bh,090h,08ch,09ah,0dfh,09ah,091h,0dfh,091h,0e6h,092h,09ah	; 229b
	defb 08dh,090h,0dfh,09ah,0dfh,096h,091h,08bh,09ah,091h,08ch,096h,09bh,09eh,09bh,0dfh	; 22ab
	defb 086h,0dfh,08dh,09ah,099h,093h,09ah,095h,0eah,091h,09bh,090h,08ch,09ah,0dfh,09ah	; 22bb
	defb 091h,0dfh,08bh,090h,09bh,09eh,08ch,0dfh,09bh,096h,08dh,09ah,09ch,09ch,096h,090h	; 22cb
	defb 091h,09ah,08ch,0deh,0f5h	; 22db
; mensaje 97: Oigo el eco lejano de una fuerte explosión.
	defb 0b0h,096h,098h,090h,0dfh,09ah,093h,0dfh,09ah,09ch,090h,0dfh,093h,09ah,095h,09eh	; 22e0
	defb 091h,090h,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh,099h,08ah,09ah,08dh,08bh,09ah	; 22f0
	defb 0dfh,09ah,087h,08fh,093h,090h,08ch,096h,0e7h,091h,0d1h,0f5h	; 2300
; mensaje 98: ¡ARILORILUUUUUUUUUUUU! / 
	defb 0eeh,0beh,0adh,0b6h,0b3h,0b0h,0adh,0b6h,0b3h,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; 230c
	defb 0aah,0aah,0aah,0aah,0aah,0deh,0f2h,0f5h	; 231c
; mensaje 99: ¡Que bien sienta desahogarse de vez en cuando!
	defb 0eeh,0aeh,08ah,09ah,0dfh,09dh,096h,09ah,091h,0dfh,08ch,096h,09ah,091h,08bh,09eh	; 2324
	defb 0dfh,09bh,09ah,08ch,09eh,097h,090h,098h,09eh,08dh,08ch,09ah,0dfh,09bh,09ah,0dfh	; 2334
	defb 089h,09ah,085h,0dfh,09ah,091h,0dfh,09ch,08ah,09eh,091h,09bh,090h,0deh,0f5h	; 2344
; mensaje 100: Detecto una salida tras el cristal del 
	defb 0bbh,09ah,08bh,09ah,09ch,08bh,090h,0dfh,08ah,091h,09eh,0dfh,08ch,09eh,093h,096h	; 2353
	defb 09bh,09eh,0dfh,08bh,08dh,09eh,08ch,0dfh,09ah,093h,0dfh,09ch,08dh,096h,08ch,08bh	; 2363
	defb 09eh,093h,0dfh,09bh,09ah,093h,0dfh,0f5h	; 2373
; mensaje 101: Norte
	defb 0b1h,090h,08dh,08bh,09ah,0f5h	; 237b
; mensaje 102: Sur
	defb 0ach,08ah,08dh,0f5h	; 2381
; mensaje 103: Este
	defb 0bah,08ch,08bh,09ah,0f5h	; 2385
; mensaje 104: Oeste
	defb 0b0h,09ah,08ch,08bh,09ah,0f5h	; 238a
; mensaje 105: Ante tamaña agresión vibratoria, el cristal salta hecho añicos.
	defb 0beh,091h,08bh,09ah,0dfh,08bh,09eh,092h,09eh,0e5h,09eh,0dfh,09eh,098h,08dh,09ah	; 2390
	defb 08ch,096h,0e7h,091h,0dfh,089h,096h,09dh,08dh,09eh,08bh,090h,08dh,096h,09eh,0d3h	; 23a0
	defb 0dfh,09ah,093h,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0dfh,08ch,09eh,093h,08bh	; 23b0
	defb 09eh,0dfh,097h,09ah,09ch,097h,090h,0dfh,09eh,0e5h,096h,09ch,090h,08ch,0d1h,0f5h	; 23c0
; mensaje 106: ¡Daba al vacío! ¡El aire escapa!
	defb 0eeh,0bbh,09eh,09dh,09eh,0dfh,09eh,093h,0dfh,089h,09eh,09ch,0e8h,090h,0deh,0dfh	; 23d0
	defb 0eeh,0bah,093h,0dfh,09eh,096h,08dh,09ah,0dfh,09ah,08ch,09ch,09eh,08fh,09eh,0deh	; 23e0
	defb 0f5h	; 23f0
; mensaje 107: 
	defb 0f5h	; 23f1
; mensaje 108: El cristal 
	defb 0bah,093h,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0dfh,0f5h	; 23f2
; mensaje 109: está hecho añicos. / 
	defb 0dfh,09ah,08ch,08bh,0eah,0dfh,097h,09ah,09ch,097h,090h,0dfh,09eh,0e5h,096h,09ch	; 23fe
	defb 090h,08ch,0d1h,0f2h,0f5h	; 240e
; mensaje 110: Puedo conectarme a él y desprotegerlo.
	defb 0afh,08ah,09ah,09bh,090h,0dfh,09ch,090h,091h,09ah,09ch,08bh,09eh,08dh,092h,09ah	; 2413
	defb 0dfh,09eh,0dfh,0e9h,093h,0dfh,086h,0dfh,09bh,09ah,08ch,08fh,08dh,090h,08bh,09ah	; 2423
	defb 098h,09ah,08dh,093h,090h,0d1h,0f5h	; 2433
; mensaje 111: Creo que podría descifrar sus algoritmos.
	defb 0bch,08dh,09ah,090h,0dfh,08eh,08ah,09ah,0dfh,08fh,090h,09bh,08dh,0e8h,09eh,0dfh	; 243a
	defb 09bh,09ah,08ch,09ch,096h,099h,08dh,09eh,08dh,0dfh,08ch,08ah,08ch,0dfh,09eh,093h	; 244a
	defb 098h,090h,08dh,096h,08bh,092h,090h,08ch,0d1h,0f5h	; 245a
; mensaje 112: El acceso al terminal está restringido ¡No puedo usarlo!
	defb 0bah,093h,0dfh,09eh,09ch,09ch,09ah,08ch,090h,0dfh,09eh,093h,0dfh,08bh,09ah,08dh	; 2464
	defb 092h,096h,091h,09eh,093h,0dfh,09ah,08ch,08bh,0eah,0dfh,08dh,09ah,08ch,08bh,08dh	; 2474
	defb 096h,091h,098h,096h,09bh,090h,0dfh,0eeh,0b1h,090h,0dfh,08fh,08ah,09ah,09bh,090h	; 2484
	defb 0dfh,08ah,08ch,09eh,08dh,093h,090h,0deh,0f5h	; 2494
; mensaje 113: Secuencia Hacker iniciada...{12}{11} / El terminal está desprotegido.
	defb 0ach,09ah,09ch,08ah,09ah,091h,09ch,096h,09eh,0dfh,0b7h,09eh,09ch,094h,09ah,08dh	; 249d
	defb 0dfh,096h,091h,096h,09ch,096h,09eh,09bh,09eh,0d1h,0d1h,0d1h,0f3h,0f4h,0f2h,0bah	; 24ad
	defb 093h,0dfh,08bh,09ah,08dh,092h,096h,091h,09eh,093h,0dfh,09ah,08ch,08bh,0eah,0dfh	; 24bd
	defb 09bh,09ah,08ch,08fh,08dh,090h,08bh,09ah,098h,096h,09bh,090h,0d1h,0f5h	; 24cd
; mensaje 114: Creo que si pulso ésta tecla... tiro de ésta palanca... y giro ésta llave...{12}{11}
	defb 0bch,08dh,09ah,090h,0dfh,08eh,08ah,09ah,0dfh,08ch,096h,0dfh,08fh,08ah,093h,08ch	; 24db
	defb 090h,0dfh,0e9h,08ch,08bh,09eh,0dfh,08bh,09ah,09ch,093h,09eh,0d1h,0d1h,0d1h,0dfh	; 24eb
	defb 08bh,096h,08dh,090h,0dfh,09bh,09ah,0dfh,0e9h,08ch,08bh,09eh,0dfh,08fh,09eh,093h	; 24fb
	defb 09eh,091h,09ch,09eh,0d1h,0d1h,0d1h,0dfh,086h,0dfh,098h,096h,08dh,090h,0dfh,0e9h	; 250b
	defb 08ch,08bh,09eh,0dfh,093h,093h,09eh,089h,09ah,0d1h,0d1h,0d1h,0f3h,0f4h,0f5h	; 251b
; mensaje 115: ¡Por mis gases! Parece que he logrado alterar alguna configuración estructural... / 
	defb 0eeh,0afh,090h,08dh,0dfh,092h,096h,08ch,0dfh,098h,09eh,08ch,09ah,08ch,0deh,0dfh	; 252a
	defb 0afh,09eh,08dh,09ah,09ch,09ah,0dfh,08eh,08ah,09ah,0dfh,097h,09ah,0dfh,093h,090h	; 253a
	defb 098h,08dh,09eh,09bh,090h,0dfh,09eh,093h,08bh,09ah,08dh,09eh,08dh,0dfh,09eh,093h	; 254a
	defb 098h,08ah,091h,09eh,0dfh,09ch,090h,091h,099h,096h,098h,08ah,08dh,09eh,09ch,096h	; 255a
	defb 0e7h,091h,0dfh,09ah,08ch,08bh,08dh,08ah,09ch,08bh,08ah,08dh,09eh,093h,0d1h,0d1h	; 256a
	defb 0d1h,0f2h,0f5h	; 257a
; mensaje 116: ¡Hay un informe de cambio en la posición de una UA-HO!
	defb 0eeh,0b7h,09eh,086h,0dfh,08ah,091h,0dfh,096h,091h,099h,090h,08dh,092h,09ah,0dfh	; 257d
	defb 09bh,09ah,0dfh,09ch,09eh,092h,09dh,096h,090h,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 258d
	defb 08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 259d
	defb 0aah,0beh,0d2h,0b7h,0b0h,0deh,0f5h	; 25ad
; mensaje 117: ¡Hay un informe de cambio en la posición de una UA-VTD!
	defb 0eeh,0b7h,09eh,086h,0dfh,08ah,091h,0dfh,096h,091h,099h,090h,08dh,092h,09ah,0dfh	; 25b4
	defb 09bh,09ah,0dfh,09ch,09eh,092h,09dh,096h,090h,0dfh,09ah,091h,0dfh,093h,09eh,0dfh	; 25c4
	defb 08fh,090h,08ch,096h,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,08ah,091h,09eh,0dfh	; 25d4
	defb 0aah,0beh,0d2h,0a9h,0abh,0bbh,0deh,0f5h	; 25e4
; mensaje 118: Presiono sobre ELPREPU que se estira elásticamente golpeando con su puntero 
	defb 0afh,08dh,09ah,08ch,096h,090h,091h,090h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,0bah	; 25ec
	defb 0b3h,0afh,0adh,0bah,0afh,0aah,0dfh,08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,09ah,08ch	; 25fc
	defb 08bh,096h,08dh,09eh,0dfh,09ah,093h,0eah,08ch,08bh,096h,09ch,09eh,092h,09ah,091h	; 260c
	defb 08bh,09ah,0dfh,098h,090h,093h,08fh,09ah,09eh,091h,09bh,090h,0dfh,09ch,090h,091h	; 261c
	defb 0dfh,08ch,08ah,0dfh,08fh,08ah,091h,08bh,09ah,08dh,090h,0dfh,0f5h	; 262c
; mensaje 119: la pared 
	defb 093h,09eh,0dfh,08fh,09eh,08dh,09ah,09bh,0dfh,0f5h	; 2639
; mensaje 120: el botón
	defb 09ah,093h,0dfh,09dh,090h,08bh,0e7h,091h,0f5h	; 2643
; mensaje 121: de la sala contigua
	defb 0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,08ch,09eh,093h,09eh,0dfh,09ch,090h,091h,08bh	; 264c
	defb 096h,098h,08ah,09eh,0f5h	; 265c
; mensaje 122: e inmediatamente vuelve a recuperar su tamaño normal.
	defb 0dfh,09ah,0dfh,096h,091h,092h,09ah,09bh,096h,09eh,08bh,09eh,092h,09ah,091h,08bh	; 2661
	defb 09ah,0dfh,089h,08ah,09ah,093h,089h,09ah,0dfh,09eh,0dfh,08dh,09ah,09ch,08ah,08fh	; 2671
	defb 09ah,08dh,09eh,08dh,0dfh,08ch,08ah,0dfh,08bh,09eh,092h,09eh,0e5h,090h,0dfh,091h	; 2681
	defb 090h,08dh,092h,09eh,093h,0d1h,0f5h	; 2691
; mensaje 123: ¡Una UA-HO se desliza cerrando la estancia!{12}{11} / ¡La sala comienza a llenarse de agua!
	defb 0eeh,0aah,091h,09eh,0dfh,0aah,0beh,0d2h,0b7h,0b0h,0dfh,08ch,09ah,0dfh,09bh,09ah	; 2698
	defb 08ch,093h,096h,085h,09eh,0dfh,09ch,09ah,08dh,08dh,09eh,091h,09bh,090h,0dfh,093h	; 26a8
	defb 09eh,0dfh,09ah,08ch,08bh,09eh,091h,09ch,096h,09eh,0deh,0f3h,0f4h,0f2h,0eeh,0b3h	; 26b8
	defb 09eh,0dfh,08ch,09eh,093h,09eh,0dfh,09ch,090h,092h,096h,09ah,091h,085h,09eh,0dfh	; 26c8
	defb 09eh,0dfh,093h,093h,09ah,091h,09eh,08dh,08ch,09ah,0dfh,09bh,09ah,0dfh,09eh,098h	; 26d8
	defb 08ah,09eh,0deh,0f5h	; 26e8
; mensaje 124: ¡Una enorme masa de agua se precipita en la habitación!
	defb 0eeh,0aah,091h,09eh,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,092h,09eh,08ch,09eh	; 26ec
	defb 0dfh,09bh,09ah,0dfh,09eh,098h,08ah,09eh,0dfh,08ch,09ah,0dfh,08fh,08dh,09ah,09ch	; 26fc
	defb 096h,08fh,096h,08bh,09eh,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,097h,09eh,09dh,096h	; 270c
	defb 08bh,09eh,09ch,096h,0e7h,091h,0deh,0f5h	; 271c
; mensaje 125: / ¡El nivel del agua va subiendo!
	defb 0f2h,0eeh,0bah,093h,0dfh,091h,096h,089h,09ah,093h,0dfh,09bh,09ah,093h,0dfh,09eh	; 2724
	defb 098h,08ah,09eh,0dfh,089h,09eh,0dfh,08ch,08ah,09dh,096h,09ah,091h,09bh,090h,0deh	; 2734
	defb 0f5h	; 2744
; mensaje 126: ¡Casi ha alcanzado a los chiporroteantes ELCABS!
	defb 0eeh,0bch,09eh,08ch,096h,0dfh,097h,09eh,0dfh,09eh,093h,09ch,09eh,091h,085h,09eh	; 2745
	defb 09bh,090h,0dfh,09eh,0dfh,093h,090h,08ch,0dfh,09ch,097h,096h,08fh,090h,08dh,08dh	; 2755
	defb 090h,08bh,09ah,09eh,091h,08bh,09ah,08ch,0dfh,0bah,0b3h,0bch,0beh,0bdh,0ach,0deh	; 2765
	defb 0f5h	; 2775
; mensaje 127: Todo queda chorreando al vaciarse la habitación.
	defb 0abh,090h,09bh,090h,0dfh,08eh,08ah,09ah,09bh,09eh,0dfh,09ch,097h,090h,08dh,08dh	; 2776
	defb 09ah,09eh,091h,09bh,090h,0dfh,09eh,093h,0dfh,089h,09eh,09ch,096h,09eh,08dh,08ch	; 2786
	defb 09ah,0dfh,093h,09eh,0dfh,097h,09eh,09dh,096h,08bh,09eh,09ch,096h,0e7h,091h,0d1h	; 2796
	defb 0f5h	; 27a6
; mensaje 128: Está habitacióm está inundada.
	defb 0bah,08ch,08bh,0eah,0dfh,097h,09eh,09dh,096h,08bh,09eh,09ch,096h,0e7h,092h,0dfh	; 27a7
	defb 09ah,08ch,08bh,0eah,0dfh,096h,091h,08ah,091h,09bh,09eh,09bh,09eh,0d1h,0f5h	; 27b7
; mensaje 129: Doy vueltas mil... ¡y acabo en el mismo sitio!
	defb 0bbh,090h,086h,0dfh,089h,08ah,09ah,093h,08bh,09eh,08ch,0dfh,092h,096h,093h,0d1h	; 27c6
	defb 0d1h,0d1h,0dfh,0eeh,086h,0dfh,09eh,09ch,09eh,09dh,090h,0dfh,09ah,091h,0dfh,09ah	; 27d6
	defb 093h,0dfh,092h,096h,08ch,092h,090h,0dfh,08ch,096h,08bh,096h,090h,0deh,0f5h	; 27e6
; mensaje 130: Guiado por mi infalible noveno sentido consigo hallar una salida.
	defb 0b8h,08ah,096h,09eh,09bh,090h,0dfh,08fh,090h,08dh,0dfh,092h,096h,0dfh,096h,091h	; 27f5
	defb 099h,09eh,093h,096h,09dh,093h,09ah,0dfh,091h,090h,089h,09ah,091h,090h,0dfh,08ch	; 2805
	defb 09ah,091h,08bh,096h,09bh,090h,0dfh,09ch,090h,091h,08ch,096h,098h,090h,0dfh,097h	; 2815
	defb 09eh,093h,093h,09eh,08dh,0dfh,08ah,091h,09eh,0dfh,08ch,09eh,093h,096h,09bh,09eh	; 2825
	defb 0d1h,0f5h	; 2835
; mensaje 131: ¡El suelo es una UA-HO...! ¡Se desliza abriéndose bajo nosotros!
	defb 0eeh,0bah,093h,0dfh,08ch,08ah,09ah,093h,090h,0dfh,09ah,08ch,0dfh,08ah,091h,09eh	; 2837
	defb 0dfh,0aah,0beh,0d2h,0b7h,0b0h,0d1h,0d1h,0d1h,0deh,0dfh,0eeh,0ach,09ah,0dfh,09bh	; 2847
	defb 09ah,08ch,093h,096h,085h,09eh,0dfh,09eh,09dh,08dh,096h,0e9h,091h,09bh,090h,08ch	; 2857
	defb 09ah,0dfh,09dh,09eh,095h,090h,0dfh,091h,090h,08ch,090h,08bh,08dh,090h,08ch,0deh	; 2867
	defb 0f5h	; 2877
; mensaje 132: ¡XI-KA+ y DINUS caen a la habitación inferior!
	defb 0eeh,0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0dfh,086h,0dfh,0bbh,0b6h,0b1h,0aah,0ach,0dfh	; 2878
	defb 09ch,09eh,09ah,091h,0dfh,09eh,0dfh,093h,09eh,0dfh,097h,09eh,09dh,096h,08bh,09eh	; 2888
	defb 09ch,096h,0e7h,091h,0dfh,096h,091h,099h,09ah,08dh,096h,090h,08dh,0deh,0f5h	; 2898
; mensaje 133: ¡Nos caemoooooooooooos!
	defb 0eeh,0b1h,090h,08ch,0dfh,09ch,09eh,09ah,092h,090h,090h,090h,090h,090h,090h,090h	; 28a7
	defb 090h,090h,090h,090h,090h,08ch,0deh,0f5h	; 28b7
; mensaje 134: La UA-HO está completamente abierta, permitiendo el paso a la sala inferior.
	defb 0b3h,09eh,0dfh,0aah,0beh,0d2h,0b7h,0b0h,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,090h	; 28bf
	defb 092h,08fh,093h,09ah,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,09eh,09dh,096h,09ah	; 28cf
	defb 08dh,08bh,09eh,0d3h,0dfh,08fh,09ah,08dh,092h,096h,08bh,096h,09ah,091h,09bh,090h	; 28df
	defb 0dfh,09ah,093h,0dfh,08fh,09eh,08ch,090h,0dfh,09eh,0dfh,093h,09eh,0dfh,08ch,09eh	; 28ef
	defb 093h,09eh,0dfh,096h,091h,099h,09ah,08dh,096h,090h,08dh,0d1h,0f5h	; 28ff
; mensaje 135: El RAFOTON sigue 
	defb 0bah,093h,0dfh,0adh,0beh,0b9h,0b0h,0abh,0b0h,0b1h,0dfh,08ch,096h,098h,08ah,09ah	; 290c
	defb 0dfh,0f5h	; 291c
; mensaje 136: mis movimientos.
	defb 092h,096h,08ch,0dfh,092h,090h,089h,096h,092h,096h,09ah,091h,08bh,090h,08ch,0d1h	; 291e
	defb 0f5h	; 292e
; mensaje 137: los movimientos de 
	defb 093h,090h,08ch,0dfh,092h,090h,089h,096h,092h,096h,09ah,091h,08bh,090h,08ch,0dfh	; 292f
	defb 09bh,09ah,0dfh,0f5h	; 293f
; mensaje 138: La punta del RAFOTON se ilumina... 
	defb 0b3h,09eh,0dfh,08fh,08ah,091h,08bh,09eh,0dfh,09bh,09ah,093h,0dfh,0adh,0beh,0b9h	; 2943
	defb 0b0h,0abh,0b0h,0b1h,0dfh,08ch,09ah,0dfh,096h,093h,08ah,092h,096h,091h,09eh,0d1h	; 2953
	defb 0d1h,0d1h,0dfh,0f5h	; 2963
; mensaje 139: ¡Un rayo parte del RAFOTON y 
	defb 0eeh,0aah,091h,0dfh,08dh,09eh,086h,090h,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09bh	; 2967
	defb 09ah,093h,0dfh,0adh,0beh,0b9h,0b0h,0abh,0b0h,0b1h,0dfh,086h,0dfh,0f5h	; 2977
; mensaje 140: se desintegra!
	defb 0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,096h,091h,08bh,09ah,098h,08dh,09eh,0deh,0f5h	; 2985
; mensaje 141: ¡Detecto los circuitos que controlan el CICUCELO!
	defb 0eeh,0bbh,09ah,08bh,09ah,09ch,08bh,090h,0dfh,093h,090h,08ch,0dfh,09ch,096h,08dh	; 2995
	defb 09ch,08ah,096h,08bh,090h,08ch,0dfh,08eh,08ah,09ah,0dfh,09ch,090h,091h,08bh,08dh	; 29a5
	defb 090h,093h,09eh,091h,0dfh,09ah,093h,0dfh,0bch,0b6h,0bch,0aah,0bch,0bah,0b3h,0b0h	; 29b5
	defb 0deh,0f5h	; 29c5
; mensaje 142: Es un antigüo sistema de seguridad. Consta de cinco circuitos que deben estar desactivados a la vez para abrir el CUBICELO. El problema es
; que éstos circuitos se reactivan solos. Debo actuar con rapidez.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09eh,091h,08bh,096h,098h,0e1h,090h,0dfh,08ch,096h	; 29c7
	defb 08ch,08bh,09ah,092h,09eh,0dfh,09bh,09ah,0dfh,08ch,09ah,098h,08ah,08dh,096h,09bh	; 29d7
	defb 09eh,09bh,0d1h,0dfh,0bch,090h,091h,08ch,08bh,09eh,0dfh,09bh,09ah,0dfh,09ch,096h	; 29e7
	defb 091h,09ch,090h,0dfh,09ch,096h,08dh,09ch,08ah,096h,08bh,090h,08ch,0dfh,08eh,08ah	; 29f7
	defb 09ah,0dfh,09bh,09ah,09dh,09ah,091h,0dfh,09ah,08ch,08bh,09eh,08dh,0dfh,09bh,09ah	; 2a07
	defb 08ch,09eh,09ch,08bh,096h,089h,09eh,09bh,090h,08ch,0dfh,09eh,0dfh,093h,09eh,0dfh	; 2a17
	defb 089h,09ah,085h,0dfh,08fh,09eh,08dh,09eh,0dfh,09eh,09dh,08dh,096h,08dh,0dfh,09ah	; 2a27
	defb 093h,0dfh,0bch,0aah,0bdh,0b6h,0bch,0bah,0b3h,0b0h,0d1h,0dfh,0bah,093h,0dfh,08fh	; 2a37
	defb 08dh,090h,09dh,093h,09ah,092h,09eh,0dfh,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,0e9h	; 2a47
	defb 08ch,08bh,090h,08ch,0dfh,09ch,096h,08dh,09ch,08ah,096h,08bh,090h,08ch,0dfh,08ch	; 2a57
	defb 09ah,0dfh,08dh,09ah,09eh,09ch,08bh,096h,089h,09eh,091h,0dfh,08ch,090h,093h,090h	; 2a67
	defb 08ch,0d1h,0dfh,0bbh,09ah,09dh,090h,0dfh,09eh,09ch,08bh,08ah,09eh,08dh,0dfh,09ch	; 2a77
	defb 090h,091h,0dfh,08dh,09eh,08fh,096h,09bh,09ah,085h,0d1h,0f5h	; 2a87
; mensaje 143: ¡Un circuito menos!
	defb 0eeh,0aah,091h,0dfh,09ch,096h,08dh,09ch,08ah,096h,08bh,090h,0dfh,092h,09ah,091h	; 2a93
	defb 090h,08ch,0deh,0f5h	; 2aa3
; mensaje 144: ¡Arcángeles! ¡Uno de los circuitos se ha reactivado!
	defb 0eeh,0beh,08dh,09ch,0eah,091h,098h,09ah,093h,09ah,08ch,0deh,0dfh,0eeh,0aah,091h	; 2aa7
	defb 090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch,0dfh,09ch,096h,08dh,09ch,08ah,096h,08bh	; 2ab7
	defb 090h,08ch,0dfh,08ch,09ah,0dfh,097h,09eh,0dfh,08dh,09ah,09eh,09ch,08bh,096h,089h	; 2ac7
	defb 09eh,09bh,090h,0deh,0f5h	; 2ad7
; mensaje 145: ¡Por fin! ¡El CICUCELO está desactivado! ¡Yehaa!
	defb 0eeh,0afh,090h,08dh,0dfh,099h,096h,091h,0deh,0dfh,0eeh,0bah,093h,0dfh,0bch,0b6h	; 2adc
	defb 0bch,0aah,0bch,0bah,0b3h,0b0h,0dfh,09ah,08ch,08bh,0eah,0dfh,09bh,09ah,08ch,09eh	; 2aec
	defb 09ch,08bh,096h,089h,09eh,09bh,090h,0deh,0dfh,0eeh,0a6h,09ah,097h,09eh,09eh,0deh	; 2afc
	defb 0f5h	; 2b0c
; mensaje 146: No puedo moverla. Debe estar bloqueada electrónicamente.
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,090h,0dfh,092h,090h,089h,09ah,08dh,093h,09eh	; 2b0d
	defb 0d1h,0dfh,0bbh,09ah,09dh,09ah,0dfh,09ah,08ch,08bh,09eh,08dh,0dfh,09dh,093h,090h	; 2b1d
	defb 08eh,08ah,09ah,09eh,09bh,09eh,0dfh,09ah,093h,09ah,09ch,08bh,08dh,0e7h,091h,096h	; 2b2d
	defb 09ch,09eh,092h,09ah,091h,08bh,09ah,0d1h,0f5h	; 2b3d
; mensaje 147: ¡@ se está cerrando!
	defb 0eeh,0bfh,0dfh,08ch,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh	; 2b46
	defb 091h,09bh,090h,0deh,0f5h	; 2b56
; mensaje 148: ¡@ ha vuelto a cerrarse!
	defb 0eeh,0bfh,0dfh,097h,09eh,0dfh,089h,08ah,09ah,093h,08bh,090h,0dfh,09eh,0dfh,09ch	; 2b5b
	defb 09ah,08dh,08dh,09eh,08dh,08ch,09ah,0deh,0f5h	; 2b6b
; mensaje 149: Disparo al CELO, pero los rayos rebotan en la UA-VTD.
	defb 0bbh,096h,08ch,08fh,09eh,08dh,090h,0dfh,09eh,093h,0dfh,0bch,0bah,0b3h,0b0h,0d3h	; 2b74
	defb 0dfh,08fh,09ah,08dh,090h,0dfh,093h,090h,08ch,0dfh,08dh,09eh,086h,090h,08ch,0dfh	; 2b84
	defb 08dh,09ah,09dh,090h,08bh,09eh,091h,0dfh,09ah,091h,0dfh,093h,09eh,0dfh,0aah,0beh	; 2b94
	defb 0d2h,0a9h,0abh,0bbh,0d1h,0f5h	; 2ba4
; mensaje 150: El maligno CELO invade mis circuitos con oleadas de satánico desprecio. Mi rayo nada puede contra las dura membrana que recubre sus
; circunvoluciones vitales.
	defb 0bah,093h,0dfh,092h,09eh,093h,096h,098h,091h,090h,0dfh,0bch,0bah,0b3h,0b0h,0dfh	; 2baa
	defb 096h,091h,089h,09eh,09bh,09ah,0dfh,092h,096h,08ch,0dfh,09ch,096h,08dh,09ch,08ah	; 2bba
	defb 096h,08bh,090h,08ch,0dfh,09ch,090h,091h,0dfh,090h,093h,09ah,09eh,09bh,09eh,08ch	; 2bca
	defb 0dfh,09bh,09ah,0dfh,08ch,09eh,08bh,0eah,091h,096h,09ch,090h,0dfh,09bh,09ah,08ch	; 2bda
	defb 08fh,08dh,09ah,09ch,096h,090h,0d1h,0dfh,0b2h,096h,0dfh,08dh,09eh,086h,090h,0dfh	; 2bea
	defb 091h,09eh,09bh,09eh,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,09ch,090h,091h,08bh,08dh	; 2bfa
	defb 09eh,0dfh,093h,09eh,08ch,0dfh,09bh,08ah,08dh,09eh,0dfh,092h,09ah,092h,09dh,08dh	; 2c0a
	defb 09eh,091h,09eh,0dfh,08eh,08ah,09ah,0dfh,08dh,09ah,09ch,08ah,09dh,08dh,09ah,0dfh	; 2c1a
	defb 08ch,08ah,08ch,0dfh,09ch,096h,08dh,09ch,08ah,091h,089h,090h,093h,08ah,09ch,096h	; 2c2a
	defb 090h,091h,09ah,08ch,0dfh,089h,096h,08bh,09eh,093h,09ah,08ch,0d1h,0f5h	; 2c3a
; mensaje 151: El CELO palpita de odio-miedo al ver como el ácido reblandece su asquerosa membrana protectora.
	defb 0bah,093h,0dfh,0bch,0bah,0b3h,0b0h,0dfh,08fh,09eh,093h,08fh,096h,08bh,09eh,0dfh	; 2c48
	defb 09bh,09ah,0dfh,090h,09bh,096h,090h,0d2h,092h,096h,09ah,09bh,090h,0dfh,09eh,093h	; 2c58
	defb 0dfh,089h,09ah,08dh,0dfh,09ch,090h,092h,090h,0dfh,09ah,093h,0dfh,0eah,09ch,096h	; 2c68
	defb 09bh,090h,0dfh,08dh,09ah,09dh,093h,09eh,091h,09bh,09ah,09ch,09ah,0dfh,08ch,08ah	; 2c78
	defb 0dfh,09eh,08ch,08eh,08ah,09ah,08dh,090h,08ch,09eh,0dfh,092h,09ah,092h,09dh,08dh	; 2c88
	defb 09eh,091h,09eh,0dfh,08fh,08dh,090h,08bh,09ah,09ch,08bh,090h,08dh,09eh,0d1h,0f5h	; 2c98
; mensaje 152: El rayo perfora las circunvoluciones vitales del CELO acabando con sus vías de conducción neuronal.{12}{11}¡Por mis circuitos! ¿Qué pasa
; ahora?{12}{11}¡Todo el lugar empieza a temblar!{12}{11}¡El Cerebelo Loco se está hinchando enormemente!{12}{11}¡Cuidado! !Parece que va a
; esta...!
	defb 0bah,093h,0dfh,08dh,09eh,086h,090h,0dfh,08fh,09ah,08dh,099h,090h,08dh,09eh,0dfh	; 2ca8
	defb 093h,09eh,08ch,0dfh,09ch,096h,08dh,09ch,08ah,091h,089h,090h,093h,08ah,09ch,096h	; 2cb8
	defb 090h,091h,09ah,08ch,0dfh,089h,096h,08bh,09eh,093h,09ah,08ch,0dfh,09bh,09ah,093h	; 2cc8
	defb 0dfh,0bch,0bah,0b3h,0b0h,0dfh,09eh,09ch,09eh,09dh,09eh,091h,09bh,090h,0dfh,09ch	; 2cd8
	defb 090h,091h,0dfh,08ch,08ah,08ch,0dfh,089h,0e8h,09eh,08ch,0dfh,09bh,09ah,0dfh,09ch	; 2ce8
	defb 090h,091h,09bh,08ah,09ch,09ch,096h,0e7h,091h,0dfh,091h,09ah,08ah,08dh,090h,091h	; 2cf8
	defb 09eh,093h,0d1h,0f3h,0f4h,0eeh,0afh,090h,08dh,0dfh,092h,096h,08ch,0dfh,09ch,096h	; 2d08
	defb 08dh,09ch,08ah,096h,08bh,090h,08ch,0deh,0dfh,0edh,0aeh,08ah,0e9h,0dfh,08fh,09eh	; 2d18
	defb 08ch,09eh,0dfh,09eh,097h,090h,08dh,09eh,0c0h,0f3h,0f4h,0eeh,0abh,090h,09bh,090h	; 2d28
	defb 0dfh,09ah,093h,0dfh,093h,08ah,098h,09eh,08dh,0dfh,09ah,092h,08fh,096h,09ah,085h	; 2d38
	defb 09eh,0dfh,09eh,0dfh,08bh,09ah,092h,09dh,093h,09eh,08dh,0deh,0f3h,0f4h,0eeh,0bah	; 2d48
	defb 093h,0dfh,0bch,09ah,08dh,09ah,09dh,09ah,093h,090h,0dfh,0b3h,090h,09ch,090h,0dfh	; 2d58
	defb 08ch,09ah,0dfh,09ah,08ch,08bh,0eah,0dfh,097h,096h,091h,09ch,097h,09eh,091h,09bh	; 2d68
	defb 090h,0dfh,09ah,091h,090h,08dh,092h,09ah,092h,09ah,091h,08bh,09ah,0deh,0f3h,0f4h	; 2d78
	defb 0eeh,0bch,08ah,096h,09bh,09eh,09bh,090h,0deh,0dfh,0deh,0afh,09eh,08dh,09ah,09ch	; 2d88
	defb 09ah,0dfh,08eh,08ah,09ah,0dfh,089h,09eh,0dfh,09eh,0dfh,09ah,08ch,08bh,09eh,0d1h	; 2d98
	defb 0d1h,0d1h,0deh,0f5h	; 2da8
; mensaje 153: ¡Vaya ironía! Todo esto va a estallar y yo estoy aquí en medio!{12}{11}¡Esto me pasa por COPOYO!
	defb 0eeh,0a9h,09eh,086h,09eh,0dfh,096h,08dh,090h,091h,0e8h,09eh,0deh,0dfh,0abh,090h	; 2dac
	defb 09bh,090h,0dfh,09ah,08ch,08bh,090h,0dfh,089h,09eh,0dfh,09eh,0dfh,09ah,08ch,08bh	; 2dbc
	defb 09eh,093h,093h,09eh,08dh,0dfh,086h,0dfh,086h,090h,0dfh,09ah,08ch,08bh,090h,086h	; 2dcc
	defb 0dfh,09eh,08eh,08ah,0e8h,0dfh,09ah,091h,0dfh,092h,09ah,09bh,096h,090h,0deh,0f3h	; 2ddc
	defb 0f4h,0eeh,0bah,08ch,08bh,090h,0dfh,092h,09ah,0dfh,08fh,09eh,08ch,09eh,0dfh,08fh	; 2dec
	defb 090h,08dh,0dfh,0bch,0b0h,0afh,0b0h,0a6h,0b0h,0deh,0f5h	; 2dfc
; mensaje 154: El glotóngoloso CELO devora _ con fruición.
	defb 0bah,093h,0dfh,098h,093h,090h,08bh,0e7h,091h,098h,090h,093h,090h,08ch,090h,0dfh	; 2e07
	defb 0bch,0bah,0b3h,0b0h,0dfh,09bh,09ah,089h,090h,08dh,09eh,0dfh,0a0h,0dfh,09ch,090h	; 2e17
	defb 091h,0dfh,099h,08dh,08ah,096h,09ch,096h,0e7h,091h,0d1h,0f5h	; 2e27
; mensaje 155: ª««««««««»
	defb 0efh,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ebh,0f5h	; 2e33
; mensaje 156: ç««««««««Ç
	defb 0e3h,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0e2h,0f5h	; 2e3e
; mensaje 157: {|}~
	defb 084h,083h,082h,081h,0f5h	; 2e49
; mensaje 158: ||~|
	defb 083h,083h,081h,083h,0f5h	; 2e4e
; mensaje 159: }{}}
	defb 082h,084h,082h,082h,0f5h	; 2e53
; mensaje 160: ~}{|
	defb 081h,082h,084h,083h,0f5h	; 2e58
; mensaje 161: }|~~
	defb 082h,083h,081h,081h,0f5h	; 2e5d
; mensaje 162: /     INFORME FINAL: /  / BAJAS: COPOYOS 1,2,3,4. / OSCURA AMENAZA DESTRUIDA / MISION CUMPLIDA OK. {12}{11} / ¡OPA ACERCANDOSE! /  /
; ¡COLISION INMINENTE!{12}{11}Todo ha acabado en medio de una cataclísmica explosión.{12}{11}La galactidad está a salvo, pero al terrible
; precio de las vidas de cuatro de los más valientes seres, paradígmas y ejemplo a imitar de sus respectivas razas.{12}{11} Pero mientras ésto
; lees, recibes de lleno el impacto de la OPA (Onda Expansiva)...
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0b6h,0b1h,0b9h,0b0h,0adh,0b2h,0bah,0dfh,0b9h,0b6h,0b1h	; 2e62
	defb 0beh,0b3h,0c5h,0f2h,0f2h,0bdh,0beh,0b5h,0beh,0ach,0c5h,0dfh,0bch,0b0h,0afh,0b0h	; 2e72
	defb 0a6h,0b0h,0ach,0dfh,0ceh,0d3h,0cdh,0d3h,0cch,0d3h,0cbh,0d1h,0f2h,0b0h,0ach,0bch	; 2e82
	defb 0aah,0adh,0beh,0dfh,0beh,0b2h,0bah,0b1h,0beh,0a5h,0beh,0dfh,0bbh,0bah,0ach,0abh	; 2e92
	defb 0adh,0aah,0b6h,0bbh,0beh,0f2h,0b2h,0b6h,0ach,0b6h,0b0h,0b1h,0dfh,0bch,0aah,0b2h	; 2ea2
	defb 0afh,0b3h,0b6h,0bbh,0beh,0dfh,0b0h,0b4h,0d1h,0dfh,0f3h,0f4h,0f2h,0eeh,0b0h,0afh	; 2eb2
	defb 0beh,0dfh,0beh,0bch,0bah,0adh,0bch,0beh,0b1h,0bbh,0b0h,0ach,0bah,0deh,0f2h,0f2h	; 2ec2
	defb 0eeh,0bch,0b0h,0b3h,0b6h,0ach,0b6h,0b0h,0b1h,0dfh,0b6h,0b1h,0b2h,0b6h,0b1h,0bah	; 2ed2
	defb 0b1h,0abh,0bah,0deh,0f3h,0f4h,0abh,090h,09bh,090h,0dfh,097h,09eh,0dfh,09eh,09ch	; 2ee2
	defb 09eh,09dh,09eh,09bh,090h,0dfh,09ah,091h,0dfh,092h,09ah,09bh,096h,090h,0dfh,09bh	; 2ef2
	defb 09ah,0dfh,08ah,091h,09eh,0dfh,09ch,09eh,08bh,09eh,09ch,093h,0e8h,08ch,092h,096h	; 2f02
	defb 09ch,09eh,0dfh,09ah,087h,08fh,093h,090h,08ch,096h,0e7h,091h,0d1h,0f3h,0f4h,0b3h	; 2f12
	defb 09eh,0dfh,098h,09eh,093h,09eh,09ch,08bh,096h,09bh,09eh,09bh,0dfh,09ah,08ch,08bh	; 2f22
	defb 0eah,0dfh,09eh,0dfh,08ch,09eh,093h,089h,090h,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh	; 2f32
	defb 09eh,093h,0dfh,08bh,09ah,08dh,08dh,096h,09dh,093h,09ah,0dfh,08fh,08dh,09ah,09ch	; 2f42
	defb 096h,090h,0dfh,09bh,09ah,0dfh,093h,09eh,08ch,0dfh,089h,096h,09bh,09eh,08ch,0dfh	; 2f52
	defb 09bh,09ah,0dfh,09ch,08ah,09eh,08bh,08dh,090h,0dfh,09bh,09ah,0dfh,093h,090h,08ch	; 2f62
	defb 0dfh,092h,0eah,08ch,0dfh,089h,09eh,093h,096h,09ah,091h,08bh,09ah,08ch,0dfh,08ch	; 2f72
	defb 09ah,08dh,09ah,08ch,0d3h,0dfh,08fh,09eh,08dh,09eh,09bh,0e8h,098h,092h,09eh,08ch	; 2f82
	defb 0dfh,086h,0dfh,09ah,095h,09ah,092h,08fh,093h,090h,0dfh,09eh,0dfh,096h,092h,096h	; 2f92
	defb 08bh,09eh,08dh,0dfh,09bh,09ah,0dfh,08ch,08ah,08ch,0dfh,08dh,09ah,08ch,08fh,09ah	; 2fa2
	defb 09ch,08bh,096h,089h,09eh,08ch,0dfh,08dh,09eh,085h,09eh,08ch,0d1h,0f3h,0f4h,0dfh	; 2fb2
	defb 0afh,09ah,08dh,090h,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,0e9h,08ch	; 2fc2
	defb 08bh,090h,0dfh,093h,09ah,09ah,08ch,0d3h,0dfh,08dh,09ah,09ch,096h,09dh,09ah,08ch	; 2fd2
	defb 0dfh,09bh,09ah,0dfh,093h,093h,09ah,091h,090h,0dfh,09ah,093h,0dfh,096h,092h,08fh	; 2fe2
	defb 09eh,09ch,08bh,090h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0b0h,0afh,0beh,0dfh,0d7h	; 2ff2
	defb 0b0h,091h,09bh,09eh,0dfh,0bah,087h,08fh,09eh,091h,08ch,096h,089h,09eh,0d6h,0d1h	; 3002
	defb 0d1h,0d1h,0f5h	; 3012
; mensaje 163: I  N    M  E  M  O  R  I  A  M
	defb 0b6h,0dfh,0dfh,0b1h,0dfh,0dfh,0dfh,0dfh,0b2h,0dfh,0dfh,0bah,0dfh,0dfh,0b2h,0dfh	; 3015
	defb 0dfh,0b0h,0dfh,0dfh,0adh,0dfh,0dfh,0b6h,0dfh,0dfh,0beh,0dfh,0dfh,0b2h,0f5h	; 3025

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 00ecfh,00f6dh,00fa0h,00fc6h,00ff2h,00ffdh,0100ah,01029h	; 3034
	defw 0105dh,01089h,0109eh,010e4h,010e8h,010f2h,0111ch,01178h	; 3044
	defw 01204h,0122ch,01268h,01292h,012bfh,012d6h,0130ch,01341h	; 3054
	defw 01376h,013a0h,013c7h,014ddh,014deh,014dfh,014e0h,014e1h	; 3064
	defw 014e2h,014e3h,014e4h,01517h,01547h,015b8h,015b9h,01611h	; 3074
	defw 01638h,01651h,0167ah,016b6h,016f5h,01735h,0179ch,01803h	; 3084
	defw 01836h,01849h,018efh,0191ch,0195fh,01987h,01a1dh,01a60h	; 3094
	defw 01abah,01b06h,01b20h,01b4dh,01baeh,01c21h,01c59h,01caah	; 30a4
	defw 01ceah,01d0fh,01d28h,01d41h,01d59h,01d75h,01daah,01db1h	; 30b4
	defw 01db8h,01dbfh,01dc5h,01dd2h,01dd4h,01debh,01e2ch,01e54h	; 30c4
	defw 01e9ah,01edch,01f33h,01f58h,01fb3h,02065h,02090h,020b7h	; 30d4
	defw 020ddh,02101h,0211dh,0212bh,0216ah,0218fh,021f9h,02218h	; 30e4
	defw 0225bh,022e0h,0230ch,02324h,02353h,0237bh,02381h,02385h	; 30f4
	defw 0238ah,02390h,023d0h,023f1h,023f2h,023feh,02413h,0243ah	; 3104
	defw 02464h,0249dh,024dbh,0252ah,0257dh,025b4h,025ech,02639h	; 3114
	defw 02643h,0264ch,02661h,02698h,026ech,02724h,02745h,02776h	; 3124
	defw 027a7h,027c6h,027f5h,02837h,02878h,028a7h,028bfh,0290ch	; 3134
	defw 0291eh,0292fh,02943h,02967h,02985h,02995h,029c7h,02a93h	; 3144
	defw 02aa7h,02adch,02b0dh,02b46h,02b5bh,02b74h,02baah,02c48h	; 3154
	defw 02ca8h,02dach,02e07h,02e33h,02e3eh,02e49h,02e4eh,02e53h	; 3164
	defw 02e58h,02e5dh,02e62h,03015h	; 3174

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: un CUBICELO
	defb 08ah,091h,0dfh,0bch,0aah,0bdh,0b6h,0bch,0bah,0b3h,0b0h,0f5h	; 317c
; objeto 1: 
	defb 0f5h	; 3188
; objeto 2: 
	defb 0f5h	; 3189
; objeto 3: 
	defb 0f5h	; 318a
; objeto 4: 
	defb 0f5h	; 318b
; objeto 5: 
	defb 0f5h	; 318c
; objeto 6: 
	defb 0f5h	; 318d
; objeto 7: 
	defb 0f5h	; 318e
; objeto 8: 
	defb 0f5h	; 318f
; objeto 9: un Laser
	defb 08ah,091h,0dfh,0b3h,09eh,08ch,09ah,08dh,0f5h	; 3190
; objeto 10: un SUDOR
	defb 08ah,091h,0dfh,0ach,0aah,0bbh,0b0h,0adh,0f5h	; 3199
; objeto 11: 
	defb 0f5h	; 31a2
; objeto 12: 
	defb 0f5h	; 31a3
; objeto 13: un RIN
	defb 08ah,091h,0dfh,0adh,0b6h,0b1h,0f5h	; 31a4
; objeto 14: un ELPREPU
	defb 08ah,091h,0dfh,0bah,0b3h,0afh,0adh,0bah,0afh,0aah,0f5h	; 31ab
; objeto 15: un PRETOTON
	defb 08ah,091h,0dfh,0afh,0adh,0bah,0abh,0b0h,0abh,0b0h,0b1h,0f5h	; 31b6
; objeto 16: un ROZUMBO
	defb 08ah,091h,0dfh,0adh,0b0h,0a5h,0aah,0b2h,0bdh,0b0h,0f5h	; 31c2
; objeto 17: un BOLOREX
	defb 08ah,091h,0dfh,0bdh,0b0h,0b3h,0b0h,0adh,0bah,0a7h,0f5h	; 31cd
; objeto 18: un ROEMILAS
	defb 08ah,091h,0dfh,0adh,0b0h,0bah,0b2h,0b6h,0b3h,0beh,0ach,0f5h	; 31d8
; objeto 19: un SEMIBOM-07
	defb 08ah,091h,0dfh,0ach,0bah,0b2h,0b6h,0bdh,0b0h,0b2h,0d2h,0cfh,0c8h,0f5h	; 31e4
; objeto 20: un SEMIBOM-03
	defb 08ah,091h,0dfh,0ach,0bah,0b2h,0b6h,0bdh,0b0h,0b2h,0d2h,0cfh,0cch,0f5h	; 31f2
; objeto 21: una MATETRA
	defb 08ah,091h,09eh,0dfh,0b2h,0beh,0abh,0bah,0abh,0adh,0beh,0f5h	; 3200
; objeto 22: un reluciente EMIMA central
	defb 08ah,091h,0dfh,08dh,09ah,093h,08ah,09ch,096h,09ah,091h,08bh,09ah,0dfh,0bah,0b2h	; 320c
	defb 0b6h,0b2h,0beh,0dfh,09ch,09ah,091h,08bh,08dh,09eh,093h,0f5h	; 321c
; objeto 23: un TERMOR
	defb 08ah,091h,0dfh,0abh,0bah,0adh,0b2h,0b0h,0adh,0f5h	; 3228
; objeto 24: una INTEPROTER
	defb 08ah,091h,09eh,0dfh,0b6h,0b1h,0abh,0bah,0afh,0adh,0b0h,0abh,0bah,0adh,0f5h	; 3232
; objeto 25: un RAFOTON
	defb 08ah,091h,0dfh,0adh,0beh,0b9h,0b0h,0abh,0b0h,0b1h,0f5h	; 3241
; objeto 26: un ASPCHUP
	defb 08ah,091h,0dfh,0beh,0ach,0afh,0bch,0b7h,0aah,0afh,0f5h	; 324c
; objeto 27: unos ELCABS
	defb 08ah,091h,090h,08ch,0dfh,0bah,0b3h,0bch,0beh,0bdh,0ach,0f5h	; 3257
; objeto 28: unos cristales
	defb 08ah,091h,090h,08ch,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,09ah,08ch,0f5h	; 3263
; objeto 29: un cristal roto
	defb 08ah,091h,0dfh,09ch,08dh,096h,08ch,08bh,09eh,093h,0dfh,08dh,090h,08bh,090h,0f5h	; 3272
; objeto 30: el CICUCELO
	defb 09ah,093h,0dfh,0bch,0b6h,0bch,0aah,0bch,0bah,0b3h,0b0h,0f5h	; 3282
; objeto 31: una UA-AB
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0beh,0bdh,0f5h	; 328e
; objeto 32: un Holomapa-3D
	defb 08ah,091h,0dfh,0b7h,090h,093h,090h,092h,09eh,08fh,09eh,0d2h,0cch,0bbh,0f5h	; 3298
; objeto 33: una refulgente BALUM que no deja ver claramente qué hay trás la salida
	defb 08ah,091h,09eh,0dfh,08dh,09ah,099h,08ah,093h,098h,09ah,091h,08bh,09ah,0dfh,0bdh	; 32a7
	defb 0beh,0b3h,0aah,0b2h,0dfh,08eh,08ah,09ah,0dfh,091h,090h,0dfh,09bh,09ah,095h,09eh	; 32b7
	defb 0dfh,089h,09ah,08dh,0dfh,09ch,093h,09eh,08dh,09eh,092h,09ah,091h,08bh,09ah,0dfh	; 32c7
	defb 08eh,08ah,0e9h,0dfh,097h,09eh,086h,0dfh,08bh,08dh,0eah,08ch,0dfh,093h,09eh,0dfh	; 32d7
	defb 08ch,09eh,093h,096h,09bh,09eh,0f5h	; 32e7
; objeto 34: los cachos de PIRITO
	defb 093h,090h,08ch,0dfh,09ch,09eh,09ch,097h,090h,08ch,0dfh,09bh,09ah,0dfh,0afh,0b6h	; 32ee
	defb 0adh,0b6h,0abh,0b0h,0f5h	; 32fe
; objeto 35: la chatarra de XI-KA+
	defb 093h,09eh,0dfh,09ch,097h,09eh,08bh,09eh,08dh,08dh,09eh,0dfh,09bh,09ah,0dfh,0a7h	; 3303
	defb 0b6h,0d2h,0b4h,0beh,0d4h,0f5h	; 3313
; objeto 36: los restos de NIMBUS
	defb 093h,090h,08ch,0dfh,08dh,09ah,08ch,08bh,090h,08ch,0dfh,09bh,09ah,0dfh,0b1h,0b6h	; 3319
	defb 0b2h,0bdh,0aah,0ach,0f5h	; 3329
; objeto 37: el cuerpo de DINUS
	defb 09ah,093h,0dfh,09ch,08ah,09ah,08dh,08fh,090h,0dfh,09bh,09ah,0dfh,0bbh,0b6h,0b1h	; 332e
	defb 0aah,0ach,0f5h	; 333e
; objeto 38: una UA-PP
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0afh,0afh,0f5h	; 3341
; objeto 39: una UA-E
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0bah,0f5h	; 334b
; objeto 40: una UA-E
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0bah,0f5h	; 3354
; objeto 41: una UA-S
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0ach,0f5h	; 335d
; objeto 42: una UA-HO
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0b7h,0b0h,0f5h	; 3366
; objeto 43: una UA-VTD
	defb 08ah,091h,09eh,0dfh,0aah,0beh,0d2h,0a9h,0abh,0bbh,0f5h	; 3370

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 0317ch,03188h,03189h,0318ah,0318bh,0318ch,0318dh,0318eh	; 337b
	defw 0318fh,03190h,03199h,031a2h,031a3h,031a4h,031abh,031b6h	; 338b
	defw 031c2h,031cdh,031d8h,031e4h,031f2h,03200h,0320ch,03228h	; 339b
	defw 03232h,03241h,0324ch,03257h,03263h,03272h,03282h,0328eh	; 33ab
	defw 03298h,032a7h,032eeh,03303h,03319h,0332eh,03341h,0334bh	; 33bb
	defw 03354h,0335dh,03366h,03370h	; 33cb

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: /  /                  ESPACIAL /  /           (La CONGA vs el CELO) /  /  /     II - EN LOS DOMINIOS DEL CEREBELO /  /  /         Dirección :
; Andrés Samudio /  /      Programación : Juan Manuel Medina /  /          Gráficos : Carlos Marqués /                     Juan A. Darder /  / 
; Dibujos : Vicente Misas /  /  /          (C) AVENTURAS A.D. -1990-
	defb 0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 33d3
	defb 0dfh,0dfh,0dfh,0bah,0ach,0afh,0beh,0bch,0b6h,0beh,0b3h,0f2h,0f2h,0dfh,0dfh,0dfh	; 33e3
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0d7h,0b3h,06fh,0bch,0b0h,0b1h,0b8h,0beh,0dfh	; 33f3
	defb 089h,08ch,07ah,0bch,0bah,0b3h,0b0h,0d6h,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0b6h	; 3403
	defb 0b6h,0dfh,0d2h,0dfh,0bah,0b1h,0dfh,0b3h,0b0h,0ach,0dfh,0bbh,0b0h,0b2h,0b6h,0b1h	; 3413
	defb 0b6h,0b0h,0ach,0dfh,0bbh,0bah,0b3h,0dfh,0bch,0bah,0adh,0bah,0bdh,0bah,0b3h,0b0h	; 3423
	defb 0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bbh,096h,052h,09ch,05eh	; 3433
	defb 0e7h,061h,03dh,0beh,091h,09bh,08dh,0e9h,05bh,0ach,051h,08ah,064h,090h,0f2h,0f2h	; 3443
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0afh,049h,098h,08dh,051h,09eh,05eh,0e7h,061h,03dh,0b5h	; 3453
	defb 08ah,069h,0dfh,0b2h,069h,08ah,05fh,0dfh,0b2h,09ah,064h,091h,09eh,0f2h,0f2h,0dfh	; 3463
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0b8h,08dh,0eah,005h,09ch,075h,03dh,0bch	; 3473
	defb 06ch,093h,075h,0b2h,06ch,059h,0e9h,08ch,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 3483
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0b5h,08ah,069h	; 3493
	defb 0dfh,0beh,03ah,0bbh,06ch,09bh,06ah,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 34a3
	defb 0dfh,0dfh,0dfh,0bbh,096h,008h,095h,075h,03dh,0a9h,096h,09ch,072h,06dh,0b2h,030h	; 34b3
	defb 065h,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0d7h,0bch,0d6h	; 34c3
	defb 0dfh,0beh,0a9h,0bah,0b1h,0abh,0aah,0adh,0beh,0ach,0dfh,0beh,0d1h,0bbh,03ah,0d2h	; 34d3
	defb 0ceh,0c6h,0c6h,0cfh,0d2h,0f5h	; 34e3
; localidad 1: 
	defb 0f5h	; 34e9
; localidad 2: 
	defb 0f5h	; 34ea
; localidad 3: 
	defb 0f5h	; 34eb
; localidad 4: 
	defb 0f5h	; 34ec
; localidad 5: 
	defb 0f5h	; 34ed
; localidad 6: 
	defb 0f5h	; 34ee
; localidad 7: Estoy volando cerca del techo de la cúpula
	defb 047h,035h,056h,089h,038h,069h,09bh,06eh,09ch,06ah,032h,076h,058h,04eh,050h,07fh	; 34ef
	defb 093h,06fh,09ch,0e6h,04dh,01fh,0f5h	; 34ff
; localidad 8: Estoy en la superficie de la Oscura Amenaza. Hacia el cosmos apunta un caos de antenas para todo tipo de ondas
	defb 047h,035h,056h,067h,07bh,036h,08fh,06ah,005h,05eh,09ah,076h,07bh,0b0h,08ch,09ch	; 3506
	defb 055h,06fh,0beh,092h,067h,09eh,085h,068h,0dfh,0b7h,09eh,05eh,09eh,07ah,09ch,054h	; 3516
	defb 092h,075h,09eh,04dh,05dh,09eh,078h,032h,090h,07ch,069h,08bh,067h,077h,08fh,06ch	; 3526
	defb 06fh,035h,09bh,06eh,048h,08fh,07fh,04bh,09bh,065h,0f5h	; 3536
; localidad 9: Estoy en la superficie de la Oscura Amenaza, rodeado de una muestra impresionante de detectores para toda clase de radiaciones
	defb 047h,035h,056h,067h,07bh,036h,08fh,06ah,005h,05eh,09ah,076h,07bh,0b0h,08ch,09ch	; 3541
	defb 055h,06fh,0beh,092h,067h,09eh,085h,09eh,063h,049h,023h,05ch,07fh,039h,06fh,01ah	; 3551
	defb 06bh,031h,06fh,096h,040h,08dh,06bh,096h,04bh,069h,04eh,076h,076h,04eh,09ch,08bh	; 3561
	defb 062h,074h,08fh,06ch,06fh,035h,09bh,06fh,01ch,065h,09ah,076h,0dfh,02dh,064h,09eh	; 3571
	defb 05eh,04bh,06bh,0f5h	; 3581
; localidad 10: Estoy en la superficie de la Oscura Amenaza junto a un montón de maquinaria inidentificable
	defb 047h,035h,056h,067h,07bh,036h,08fh,06ah,005h,05eh,09ah,076h,07bh,0b0h,08ch,09ch	; 3585
	defb 055h,06fh,0beh,092h,067h,09eh,085h,06fh,095h,08ah,05dh,06eh,09eh,078h,092h,090h	; 3595
	defb 05dh,04ch,076h,00eh,09eh,059h,04ah,06ch,096h,06fh,04ah,060h,072h,096h,005h,09ch	; 35a5
	defb 046h,006h,0f5h	; 35b5
; localidad 11: Ahora estoy en una pequeña habitación que en su tiempo debió ser una esclusa. Hacia el exterior queda la UA-PP y hacia el Este hay una UA-E
	defb 0beh,097h,062h,06fh,06bh,035h,056h,067h,0dfh,039h,06fh,08fh,09ah,059h,09ah,0e5h	; 35b8
	defb 06fh,097h,046h,096h,024h,05eh,0e7h,061h,059h,06dh,067h,0dfh,036h,0dfh,048h,09ah	; 35c8
	defb 040h,090h,076h,09dh,096h,0e7h,025h,06ah,0dfh,039h,06fh,06bh,01ch,022h,068h,0dfh	; 35d8
	defb 0b7h,09eh,05eh,09eh,07ah,09ah,087h,08bh,06ah,096h,062h,0dfh,059h,03eh,09eh,07bh	; 35e8
	defb 0aah,0beh,0d2h,0afh,0afh,0dfh,056h,01dh,05eh,09eh,07ah,047h,08bh,06dh,01dh,056h	; 35f8
	defb 039h,06fh,0aah,0beh,0d2h,0bah,0f5h	; 3608
; localidad 12: Avanzo por un tétrico pasillo metálico que nace en la UA-E y penetra aún más en el interior de la O.A. hasta desembocar en lo que parece ser
; una amplia estancia
	defb 0beh,089h,069h,085h,06eh,08fh,062h,078h,08bh,0e9h,08bh,045h,09ch,06eh,08fh,065h	; 360f
	defb 096h,04fh,06eh,092h,09ah,042h,02ah,09ch,06eh,059h,06dh,091h,044h,06dh,067h,07bh	; 361f
	defb 0aah,0beh,0d2h,0bah,0dfh,056h,08fh,067h,09ah,031h,06fh,09eh,0e6h,061h,026h,05bh	; 362f
	defb 067h,07ah,096h,05dh,06ah,096h,062h,076h,07bh,0b0h,0d1h,0beh,03ah,097h,065h,024h	; 363f
	defb 076h,016h,092h,09dh,090h,09ch,06ch,0dfh,067h,014h,06eh,059h,06dh,08fh,06ch,007h	; 364f
	defb 06dh,08ch,06ah,0dfh,039h,06fh,051h,08fh,02ah,06fh,06bh,08bh,069h,05eh,09eh,0f5h	; 365f
; localidad 13: Esta espaciosa cúpula debió ser una sala de reuniones o un gimnasio. Al otro lado se ve una salida
	defb 047h,08bh,06fh,06bh,08fh,09eh,05eh,054h,06fh,09ch,0e6h,04dh,01fh,076h,09dh,096h	; 366f
	defb 0e7h,025h,06ah,0dfh,039h,06fh,08ch,066h,07eh,052h,039h,096h,04bh,074h,090h,078h	; 367f
	defb 098h,096h,092h,091h,065h,096h,053h,0dfh,0beh,058h,090h,031h,06eh,093h,073h,025h	; 368f
	defb 06dh,089h,06dh,039h,06fh,08ch,066h,060h,09eh,0f5h	; 369f
; localidad 14: La serie de habitaciones que venía siguiendo parece terminar aquí. No veo ninguna salida. ¡Oh, la, la, C'est le cul de sac! exclamaría un
; nativo de la antigua Francia
	defb 0b3h,06fh,08ch,06ah,096h,09ah,076h,0dfh,097h,046h,096h,024h,05eh,04bh,074h,059h	; 36a9
	defb 06dh,089h,067h,0e8h,06fh,01eh,03fh,096h,067h,09bh,06eh,08fh,06ch,007h,06dh,08bh	; 36b9
	defb 06ah,092h,04ah,06ch,0dfh,09eh,059h,0e8h,03ah,0b1h,06eh,089h,09ah,06eh,091h,04ah	; 36c9
	defb 03fh,091h,06fh,08ch,066h,060h,068h,0dfh,0eeh,0b0h,097h,063h,01fh,063h,01fh,063h	; 36d9
	defb 0bch,0d8h,06bh,08bh,014h,06dh,012h,093h,076h,025h,044h,0deh,0dfh,09ah,087h,01ch	; 36e9
	defb 051h,06ch,0e8h,09eh,078h,091h,09eh,048h,089h,07fh,093h,06fh,069h,048h,03fh,06fh	; 36f9
	defb 0b9h,08dh,069h,05eh,09eh,0f5h	; 3709
; localidad 15: 
	defb 0f5h	; 370f
; localidad 16: 
	defb 0f5h	; 3710
; localidad 17: 
	defb 0f5h	; 3711
; localidad 18: ¡Vaya sitio más tétrico y oscuro! Las paredes oxidadas, el sucio conducto de ventilación en el techo y el montón de tubos rotos indican que
; ha sido abandonado hace tiempo. Hay una UA-E al fondo, pero dudo que algo funcione
	defb 0eeh,0a9h,09eh,086h,06fh,01eh,048h,06eh,026h,05bh,08bh,0e9h,08bh,045h,09ch,06eh	; 3712
	defb 056h,054h,09ch,055h,090h,0deh,0dfh,0b3h,077h,08fh,06ch,03eh,074h,090h,087h,060h	; 3722
	defb 05ch,065h,0d3h,07ah,036h,05eh,090h,071h,091h,09bh,08ah,09ch,08bh,07fh,089h,072h	; 3732
	defb 096h,01fh,05eh,0e7h,061h,067h,07ah,04eh,050h,06eh,086h,07ah,092h,090h,05dh,04ch	; 3742
	defb 076h,0dfh,041h,09dh,075h,049h,08bh,075h,04ah,064h,09ch,069h,0dfh,059h,06dh,097h	; 3752
	defb 06fh,08ch,060h,06eh,046h,069h,09bh,04bh,073h,0dfh,097h,044h,06dh,048h,09ah,040h	; 3762
	defb 053h,0dfh,0b7h,09eh,056h,039h,06fh,0aah,0beh,0d2h,0bah,0dfh,066h,0dfh,099h,04bh	; 3772
	defb 00bh,063h,08fh,070h,0dfh,09bh,08ah,09bh,06eh,059h,06dh,066h,098h,06eh,099h,039h	; 3782
	defb 05eh,04bh,09ah,0f5h	; 3792
; localidad 19: Ahora estoy metido en un verdadero laberinto de conductos de ventilación
	defb 0beh,097h,062h,06fh,06bh,035h,056h,092h,02ch,060h,06eh,067h,078h,089h,06ah,09bh	; 3796
	defb 05ch,070h,014h,046h,06ah,096h,05dh,07fh,09ch,04bh,09bh,08ah,09ch,035h,07ch,089h	; 37a6
	defb 072h,096h,01fh,05eh,04ch,0f5h	; 37b6
; localidad 20: 
	defb 0f5h	; 37bc
; localidad 21: 
	defb 0f5h	; 37bd
; localidad 22: 
	defb 0f5h	; 37be
; localidad 23: Estoy volando sobre la sala de control de mapas
	defb 047h,035h,056h,089h,038h,069h,09bh,06eh,08ch,013h,052h,07bh,08ch,066h,07eh,00fh	; 37bf
	defb 05dh,049h,093h,076h,00eh,09eh,08fh,065h,0f5h	; 37cf
; localidad 24: Avanzo por una extraña habitación que tiene una UA-E a un lado, una salida normal hacia el otro, y sendos agujeros en techo y suelo
	defb 0beh,089h,069h,085h,06eh,08fh,062h,0dfh,039h,06fh,09ah,087h,031h,09eh,0e5h,06fh	; 37d8
	defb 097h,046h,096h,024h,05eh,0e7h,061h,059h,06dh,048h,067h,06dh,039h,06fh,0aah,0beh	; 37e8
	defb 0d2h,0bah,0dfh,09eh,078h,093h,073h,063h,039h,06fh,08ch,066h,060h,06fh,091h,062h	; 37f8
	defb 092h,066h,0dfh,01dh,05eh,09eh,07ah,090h,08bh,049h,063h,056h,08ch,067h,09bh,075h	; 3808
	defb 09eh,03fh,095h,06ah,075h,067h,0dfh,04eh,050h,06eh,056h,036h,05fh,090h,0f5h	; 3818
; localidad 25: Me hallo bastante incómodo en una diminuta habitación. Diría más bien que es un húmedo y oscuro conducto con un agujero superior y otro hacia
; el Este por el que se ve la pared de otra habitación
	defb 0b2h,06dh,097h,066h,093h,06eh,09dh,065h,08bh,069h,08bh,06dh,04ah,09ch,0e7h,092h	; 3827
	defb 090h,09bh,06eh,067h,0dfh,039h,06fh,064h,092h,04ah,08ah,08bh,06fh,097h,046h,096h	; 3837
	defb 024h,05eh,04ch,03ah,0bbh,03bh,0e8h,06fh,026h,05bh,09dh,096h,067h,0dfh,059h,06dh	; 3847
	defb 06bh,078h,097h,0e6h,092h,03eh,06eh,056h,054h,09ch,055h,090h,071h,091h,09bh,08ah	; 3857
	defb 09ch,035h,071h,091h,078h,09eh,03fh,095h,070h,0dfh,036h,08fh,06ah,096h,062h,0dfh	; 3867
	defb 056h,090h,031h,06eh,01dh,05eh,09eh,07ah,047h,08bh,06dh,08fh,062h,07ah,059h,06dh	; 3877
	defb 08ch,06dh,089h,09ah,07bh,08fh,06ch,03eh,076h,0dfh,090h,031h,06fh,097h,046h,096h	; 3887
	defb 024h,05eh,04ch,0f5h	; 3897
; localidad 26: ¡Vaya! Esta sala es aún más húmeda y oscura que el conducto. Las oxidadas paredes están hechas un asco y del techo llegan ruidos de chapoteos
	defb 0eeh,0a9h,09eh,086h,09eh,0deh,0dfh,047h,08bh,06fh,08ch,066h,06fh,074h,09eh,0e6h	; 389b
	defb 061h,026h,05bh,097h,0e6h,092h,03eh,06fh,056h,054h,09ch,055h,06fh,059h,09ah,07ah	; 38ab
	defb 09ch,04bh,09bh,08ah,09ch,08bh,053h,0dfh,0b3h,077h,090h,087h,060h,05ch,077h,08fh	; 38bb
	defb 06ch,03eh,06bh,07dh,061h,097h,09ah,050h,065h,078h,065h,09ch,06eh,086h,076h,058h	; 38cb
	defb 04eh,050h,06eh,04fh,09ah,098h,069h,0dfh,002h,060h,090h,07ch,050h,09eh,02eh,04eh	; 38db
	defb 054h,0f5h	; 38eb
; localidad 27: Yo diría que este lugar fue originalmente una sala de mapas y navegación estelar de la Oscura Amenaza. Por doquier abundan los ignotos
; controles
	defb 0a6h,06eh,064h,08dh,0e8h,06fh,059h,06dh,06bh,08bh,06dh,093h,029h,06ch,0dfh,099h	; 38ed
	defb 08ah,06dh,062h,004h,04ah,066h,092h,072h,06dh,039h,06fh,08ch,066h,07eh,092h,09eh	; 38fd
	defb 08fh,077h,056h,091h,03ch,09ah,098h,09eh,05eh,0e7h,061h,06bh,08bh,05fh,06ch,076h	; 390d
	defb 07bh,0b0h,08ch,09ch,055h,06fh,0beh,092h,067h,09eh,085h,068h,0dfh,0afh,062h,0dfh	; 391d
	defb 00bh,059h,096h,06ah,0dfh,046h,039h,09bh,069h,014h,075h,004h,091h,090h,08bh,075h	; 392d
	defb 00fh,05dh,049h,093h,06bh,0f5h	; 393d
; localidad 28: Esta misteriosa sala es parecida a las antiguas cámaras de emisión y recepción de materia
	defb 047h,08bh,06fh,092h,030h,08bh,06ah,096h,054h,06fh,08ch,066h,06fh,074h,08fh,06ch	; 3943
	defb 007h,060h,06fh,06fh,093h,077h,069h,048h,03fh,077h,09ch,0eah,092h,06ch,09eh,07ch	; 3953
	defb 09ah,092h,030h,096h,0e7h,061h,056h,052h,037h,08fh,05eh,04ch,076h,00eh,043h,06ah	; 3963
	defb 096h,09eh,0f5h	; 3973
; localidad 29: Aparezco en una cómoda estancia, evidentemente usada como ZODE antes de que este mundo artificial fuera abandonado
	defb 0beh,08fh,06ch,015h,09ch,06eh,067h,0dfh,039h,06fh,09ch,0e7h,092h,090h,09bh,06fh	; 3976
	defb 06bh,08bh,069h,05eh,09eh,063h,027h,060h,072h,09ah,092h,072h,06dh,022h,05ch,09eh	; 3986
	defb 071h,092h,06eh,0a5h,0b0h,0bbh,0bah,0dfh,069h,04eh,07ch,059h,06dh,06bh,08bh,06dh	; 3996
	defb 092h,039h,09bh,06eh,06ch,048h,005h,05eh,066h,0dfh,099h,08ah,06ah,06fh,046h,069h	; 39a6
	defb 09bh,04bh,073h,0f5h	; 39b6
; localidad 30: Creo que he aterrizado en una de las antiguas ZODES. Está tal como quedó cuando todo el tinglado se vino abajo
	defb 0bch,052h,06eh,059h,06dh,097h,06dh,043h,06ah,045h,085h,073h,0dfh,067h,0dfh,039h	; 39ba
	defb 07eh,093h,077h,069h,048h,03fh,077h,0a5h,0b0h,0bbh,0bah,0ach,03ah,047h,042h,0dfh	; 39ca
	defb 08bh,066h,071h,092h,06eh,059h,03eh,0e7h,0dfh,012h,069h,09bh,06eh,035h,00bh,07ah	; 39da
	defb 08bh,04ah,098h,093h,073h,025h,06dh,089h,04ah,06eh,046h,010h,090h,0f5h	; 39ea
; localidad 31: Veamos... la decoración, la iluminación y el refinado equipamiento me hacen pensar que esto fue una de las varias ZODES para el personal de
; alto rango
	defb 0a9h,09ah,051h,054h,057h,0d1h,07bh,023h,09ch,062h,09eh,05eh,04ch,0d3h,07bh,096h	; 39f8
	defb 093h,034h,04ah,09eh,05eh,0e7h,061h,086h,07ah,052h,099h,04ah,073h,0dfh,09ah,059h	; 3a08
	defb 096h,08fh,051h,096h,072h,06eh,092h,06dh,097h,044h,067h,00ch,067h,08ch,06ch,0dfh	; 3a18
	defb 059h,06dh,06bh,08bh,06eh,099h,08ah,06dh,039h,07eh,093h,077h,089h,06ch,096h,077h	; 3a28
	defb 0a5h,0b0h,0bbh,0bah,0ach,00ch,06ch,09eh,07ah,08fh,06ah,08ch,04bh,066h,076h,0dfh	; 3a38
	defb 066h,08bh,06eh,08dh,069h,098h,090h,0f5h	; 3a48
; localidad 32: Esta terminal de teletransporte sólo tiene una salida hacia el Oeste
	defb 047h,08bh,06fh,08bh,06ah,092h,04ah,066h,076h,0dfh,08bh,05fh,09ah,031h,069h,08ch	; 3a50
	defb 08fh,062h,08bh,06dh,08ch,0e7h,093h,06eh,048h,067h,06dh,039h,06fh,08ch,066h,060h	; 3a60
	defb 06fh,01dh,05eh,09eh,07ah,0b0h,06bh,04eh,0f5h	; 3a70
; localidad 33: Estamos en una cómoda sala octogonal en cuyo techo aprecio una UA-HO
	defb 047h,08bh,051h,075h,067h,0dfh,039h,06fh,09ch,0e7h,092h,090h,09bh,06fh,08ch,066h	; 3a79
	defb 06fh,090h,09ch,035h,098h,04bh,066h,0dfh,067h,0dfh,012h,086h,06eh,04eh,050h,06eh	; 3a89
	defb 09eh,08fh,052h,05eh,06eh,039h,06fh,0aah,0beh,0d2h,0b7h,0b0h,0f5h	; 3a99
; localidad 34: Estoy en una sala llena de paneles con un techo muy elevado y una UA-S
	defb 047h,035h,056h,067h,0dfh,039h,06fh,08ch,066h,06fh,04fh,067h,07eh,08fh,069h,05fh	; 3aa6
	defb 074h,09ch,04bh,078h,04eh,050h,06eh,01ah,056h,05fh,027h,073h,0dfh,056h,039h,06fh	; 3ab6
	defb 0aah,0beh,0d2h,0ach,0f5h	; 3ac6
; localidad 35: Esto debe haber sido un teatro o sala de orgías. Resulta que está todo lleno de incongruentes y multicrómicos cristales polimorfos. O a lo
; mejor fue el tocador de señoras, vete a saber..
	defb 047h,035h,076h,09dh,06dh,097h,046h,06ah,025h,060h,090h,078h,04eh,043h,08dh,06eh	; 3acb
	defb 06eh,08ch,066h,07eh,062h,098h,0e8h,065h,03ah,0adh,06bh,08ah,093h,08bh,06fh,059h	; 3adb
	defb 09ah,07dh,0dfh,035h,09bh,06eh,04fh,067h,07fh,04ah,09ch,04bh,098h,002h,072h,074h	; 3aeb
	defb 056h,01ah,093h,048h,09ch,08dh,0e7h,092h,096h,09ch,075h,09ch,045h,08ch,08bh,066h	; 3afb
	defb 074h,08fh,038h,096h,092h,062h,099h,054h,03ah,0b0h,0dfh,06fh,093h,06eh,092h,09ah	; 3b0b
	defb 095h,062h,0dfh,099h,08ah,09ah,07ah,035h,09ch,073h,08dh,076h,025h,09ah,0e5h,062h	; 3b1b
	defb 065h,063h,089h,02ch,06dh,06fh,08ch,046h,06ah,057h,0f5h	; 3b2b
; localidad 36: Este enorme recinto, vacío y sin mobiliario, probablemente sirvió de almacén o depósito
	defb 047h,08bh,06dh,067h,062h,092h,06dh,052h,05eh,05dh,090h,063h,089h,044h,0e8h,06eh	; 3b36
	defb 056h,01eh,061h,092h,013h,096h,02ah,06ch,096h,090h,063h,08fh,049h,09dh,046h,006h	; 3b46
	defb 092h,072h,06dh,08ch,03bh,019h,0e7h,076h,0dfh,066h,092h,044h,0e9h,061h,090h,076h	; 3b56
	defb 08fh,0e7h,01eh,035h,0f5h	; 3b66
; localidad 37: Estoy en un oscuro viaducto tuneliforme, palpitante de emoción y esperando el mordisco alevoso del baboso Alien
	defb 047h,035h,056h,067h,078h,054h,09ch,055h,06eh,019h,05ch,08ah,09ch,08bh,06eh,041h	; 3b6b
	defb 091h,05fh,096h,099h,062h,092h,09ah,063h,08fh,066h,02fh,08bh,069h,04eh,076h,0dfh	; 3b7b
	defb 09ah,092h,090h,05eh,0e7h,061h,056h,06bh,08fh,06ah,069h,00bh,07ah,092h,062h,064h	; 3b8b
	defb 08ch,09ch,06eh,066h,027h,054h,090h,076h,058h,09dh,046h,054h,06eh,0beh,02ah,067h	; 3b9b
	defb 0f5h	; 3bab
; localidad 38: Me detengo en una oscurísima encrucijada formada por dos lúgubres y divergentes pasillos y una escalera que se pierde en las mismísimas
; entrañas de la Oscura Amenaza
	defb 0b2h,09ah,076h,08bh,067h,098h,06eh,067h,0dfh,039h,06fh,054h,09ch,055h,0e8h,01eh	; 3bac
	defb 092h,06fh,067h,09ch,002h,05eh,095h,05ch,06fh,099h,062h,092h,05ch,06fh,08fh,062h	; 3bbc
	defb 0dfh,09bh,075h,093h,0e6h,03fh,09dh,08dh,074h,056h,064h,089h,06ah,098h,072h,074h	; 3bcc
	defb 08fh,065h,096h,04fh,075h,056h,039h,06fh,06bh,09ch,066h,06ah,06fh,059h,06dh,08ch	; 3bdc
	defb 06dh,02fh,06ah,09bh,06dh,067h,014h,077h,092h,030h,092h,0e8h,01eh,092h,077h,072h	; 3bec
	defb 02dh,0e5h,09eh,07ch,093h,06fh,0b0h,08ch,09ch,055h,06fh,0beh,092h,067h,09eh,085h	; 3bfc
	defb 09eh,0f5h	; 3c0c
; localidad 39: Tétrico ambiente. Opresivas paredes de exóticas aleaciones metálicas rodeanme y danme un feo repelús
	defb 0abh,0e9h,08bh,045h,09ch,06eh,051h,09dh,096h,072h,09ah,03ah,0b0h,08fh,08dh,06bh	; 3c0e
	defb 096h,089h,077h,08fh,06ch,03eh,09ah,07ch,09ah,087h,0e7h,048h,09ch,077h,066h,09ah	; 3c1e
	defb 09eh,05eh,04bh,074h,092h,09ah,042h,02ah,09ch,077h,049h,023h,069h,092h,06dh,056h	; 3c2e
	defb 09bh,069h,092h,09ah,078h,099h,09ah,06eh,052h,08fh,05fh,0e6h,08ch,0f5h	; 3c3e
; localidad 40: Profundos ecos resuenan por las vacías y enormes paredes de ésta sala. Me da que fue un depósito o almacén
	defb 0afh,049h,099h,039h,09bh,075h,007h,075h,08dh,06bh,08ah,067h,069h,00ch,062h,014h	; 3c4c
	defb 077h,089h,044h,0e8h,077h,056h,067h,062h,092h,074h,08fh,06ch,03eh,09ah,07ch,0e9h	; 3c5c
	defb 08ch,08bh,06fh,08ch,066h,068h,0dfh,0b2h,06dh,09bh,06fh,059h,06dh,099h,08ah,09ah	; 3c6c
	defb 078h,023h,08fh,0e7h,01eh,08bh,06eh,06eh,066h,092h,044h,0e9h,091h,0f5h	; 3c7c
; localidad 41: ¡Fotones! He ido a parar a la mismísima guarida del terrible cerebelo. En su viscoso CUBICELO se halla instalado el maligno bichomonstruo
	defb 0eeh,0b9h,090h,08bh,04bh,06bh,0deh,0dfh,0b7h,06dh,060h,06eh,06fh,08fh,06ch,06ch	; 3c8a
	defb 0dfh,09eh,07bh,092h,030h,092h,0e8h,01eh,092h,06fh,03fh,06ch,060h,09eh,076h,058h	; 3c9a
	defb 08bh,06ah,045h,09dh,093h,06dh,09ch,06ah,011h,05fh,053h,0dfh,0bah,061h,036h,0dfh	; 3caa
	defb 089h,030h,09ch,054h,06eh,0bch,0aah,0bdh,0b6h,0bch,0bah,0b3h,0b0h,025h,06dh,097h	; 3cba
	defb 066h,093h,06fh,04ah,08ch,08bh,066h,073h,07ah,092h,066h,004h,091h,06eh,09dh,096h	; 3cca
	defb 050h,02bh,04bh,08ch,031h,08ah,090h,0f5h	; 3cda
; localidad 42: 
	defb 0f5h	; 3ce2
; localidad 43: 
	defb 0f5h	; 3ce3
; localidad 44: 
	defb 0f5h	; 3ce4
; localidad 45: 
	defb 0f5h	; 3ce5
; localidad 46: 
	defb 0f5h	; 3ce6

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 033d3h,034e9h,034eah,034ebh,034ech,034edh,034eeh,034efh	; 3ce7
	defw 03506h,03541h,03585h,035b8h,0360fh,0366fh,036a9h,0370fh	; 3cf7
	defw 03710h,03711h,03712h,03796h,037bch,037bdh,037beh,037bfh	; 3d07
	defw 037d8h,03827h,0389bh,038edh,03943h,03976h,039bah,039f8h	; 3d17
	defw 03a50h,03a79h,03aa6h,03acbh,03b36h,03b6bh,03bach,03c0eh	; 3d27
	defw 03c4ch,03c8ah,03ce2h,03ce3h,03ce4h,03ce5h,03ce6h	; 3d37
; desde 0: nada
	defb 0ffh	; 3d45
; desde 1: nada
	defb 0ffh	; 3d46
; desde 2: nada
	defb 0ffh	; 3d47
; desde 3: nada
	defb 0ffh	; 3d48
; desde 4: nada
	defb 0ffh	; 3d49
; desde 5: nada
	defb 0ffh	; 3d4a
; desde 6: nada
	defb 0ffh	; 3d4b
; desde 7: BAJAR a 13
	defb 007h,00dh,0ffh	; 3d4c
; desde 8: N a 9, O a 10, BAJAR a 11
	defb 001h,009h,004h,00ah,007h,00bh,0ffh	; 3d4f
; desde 9: S a 8, O a 10, BAJAR a 11
	defb 002h,008h,004h,00ah,007h,00bh,0ffh	; 3d56
; desde 10: N a 9, E a 8, BAJAR a 11
	defb 001h,009h,003h,008h,007h,00bh,0ffh	; 3d5d
; desde 11: SUBIR a 8, ENTRA a 12
	defb 008h,008h,005h,00ch,0ffh	; 3d64
; desde 12: E a 13, SALIR a 11
	defb 003h,00dh,006h,00bh,0ffh	; 3d69
; desde 13: O a 12, E a 14, VOLAR a 7
	defb 004h,00ch,003h,00eh,00bh,007h,0ffh	; 3d6e
; desde 14: O a 13, BAJAR a 18
	defb 004h,00dh,007h,012h,0ffh	; 3d75
; desde 15: nada
	defb 0ffh	; 3d7a
; desde 16: nada
	defb 0ffh	; 3d7b
; desde 17: nada
	defb 0ffh	; 3d7c
; desde 18: SUBIR a 14, E a 24, VOLAR a 19
	defb 008h,00eh,003h,018h,00bh,013h,0ffh	; 3d7d
; desde 19: N a 19, S a 19, E a 19, O a 19, BAJAR a 19, SUBIR a 19, VOLAR a 19
	defb 001h,013h,002h,013h,003h,013h,004h,013h,007h,013h,008h,013h,00bh,013h,0ffh	; 3d84
; desde 20: nada
	defb 0ffh	; 3d93
; desde 21: nada
	defb 0ffh	; 3d94
; desde 22: nada
	defb 0ffh	; 3d95
; desde 23: ESPEJ a 35, BAJAR a 34
	defb 00ah,023h,007h,022h,0ffh	; 3d96
; desde 24: VOLAR a 19, BAJAR a 25, E a 27, O a 18
	defb 00bh,013h,007h,019h,003h,01bh,004h,012h,0ffh	; 3d9b
; desde 25: VOLAR a 24, O a 26
	defb 00bh,018h,004h,01ah,0ffh	; 3da4
; desde 26: E a 25
	defb 003h,019h,0ffh	; 3da9
; desde 27: O a 24, MAPA a 28
	defb 004h,018h,009h,01ch,0ffh	; 3dac
; desde 28: MAPA a 27
	defb 009h,01bh,0ffh	; 3db1
; desde 29: nada
	defb 0ffh	; 3db4
; desde 30: nada
	defb 0ffh	; 3db5
; desde 31: nada
	defb 0ffh	; 3db6
; desde 32: O a 33
	defb 004h,021h,0ffh	; 3db7
; desde 33: E a 32, VOLAR a 35
	defb 003h,020h,00bh,023h,0ffh	; 3dba
; desde 34: O a 38, VOLAR a 23
	defb 004h,026h,00bh,017h,0ffh	; 3dbf
; desde 35: BAJAR a 33, ESPEJ a 23
	defb 007h,021h,00ah,017h,0ffh	; 3dc4
; desde 36: S a 37
	defb 002h,025h,0ffh	; 3dc9
; desde 37: N a 36, S a 38
	defb 001h,024h,002h,026h,0ffh	; 3dcc
; desde 38: N a 37, E a 34, O a 39, BAJAR a 41
	defb 001h,025h,003h,022h,004h,027h,007h,029h,0ffh	; 3dd1
; desde 39: E a 38, O a 40
	defb 003h,026h,004h,028h,0ffh	; 3dda
; desde 40: E a 39
	defb 003h,027h,0ffh	; 3ddf
; desde 41: SUBIR a 38
	defb 008h,026h,0ffh	; 3de2
; desde 42: nada
	defb 0ffh	; 3de5
; desde 43: nada
	defb 0ffh	; 3de6
; desde 44: nada
	defb 0ffh	; 3de7
; desde 45: nada
	defb 0ffh	; 3de8
; desde 46: nada
	defb 0ffh	; 3de9

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 03d45h,03d46h,03d47h,03d48h,03d49h,03d4ah,03d4bh,03d4ch	; 3dea
	defw 03d4fh,03d56h,03d5dh,03d64h,03d69h,03d6eh,03d75h,03d7ah	; 3dfa
	defw 03d7bh,03d7ch,03d7dh,03d84h,03d93h,03d94h,03d95h,03d96h	; 3e0a
	defw 03d9bh,03da4h,03da9h,03dach,03db1h,03db4h,03db5h,03db6h	; 3e1a
	defw 03db7h,03dbah,03dbfh,03dc4h,03dc9h,03dcch,03dd1h,03ddah	; 3e2a
	defw 03ddfh,03de2h,03de5h,03de6h,03de7h,03de8h,03de9h	; 3e3a

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 03ch,0ffh	; 3e48
	defb 0ffh,0ffh	; 3e4a
	defb 0ffh,0ffh	; 3e4c
	defb 0ffh,0ffh	; 3e4e
	defb 0ffh,0ffh	; 3e50
	defb 0ffh,0ffh	; 3e52
	defb 0ffh,0ffh	; 3e54
	defb 0ffh,0ffh	; 3e56
	defb 044h,0ffh	; 3e58
	defb 045h,0ffh	; 3e5a
	defb 046h,0ffh	; 3e5c
	defb 047h,0ffh	; 3e5e
	defb 048h,0ffh	; 3e60
	defb 049h,0ffh	; 3e62
	defb 04ah,0ffh	; 3e64
	defb 04bh,0ffh	; 3e66
	defb 04ch,0ffh	; 3e68
	defb 04dh,0ffh	; 3e6a
	defb 04eh,0ffh	; 3e6c
	defb 04fh,0ffh	; 3e6e
	defb 050h,0ffh	; 3e70
	defb 051h,0ffh	; 3e72
	defb 052h,0ffh	; 3e74
	defb 053h,0ffh	; 3e76
	defb 054h,0ffh	; 3e78
	defb 054h,0ffh	; 3e7a
	defb 056h,0ffh	; 3e7c
	defb 057h,0ffh	; 3e7e
	defb 058h,0ffh	; 3e80
	defb 059h,0ffh	; 3e82
	defb 05ah,0ffh	; 3e84
	defb 05bh,0ffh	; 3e86
	defb 05ch,0ffh	; 3e88
	defb 05dh,0ffh	; 3e8a
	defb 05eh,0ffh	; 3e8c
	defb 05fh,0ffh	; 3e8e
	defb 060h,0ffh	; 3e90
	defb 061h,0ffh	; 3e92
	defb 062h,0ffh	; 3e94
	defb 063h,0ffh	; 3e96
	defb 064h,0ffh	; 3e98
	defb 065h,0ffh	; 3e9a
	defb 066h,0ffh	; 3e9c
	defb 067h,0ffh	; 3e9e

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,000h,001h,001h,000h	; 3ea0
	defb 028h,028h,028h,009h,009h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3eb0
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3ec0

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 0: la 10, la 13, la 14
; 8: la 10
; 9: la 13, la 14
; 10: la 13
; 11: la 10
; 12: la 10, la 14
; 13: la 13, la 14
; 14: la 13
; 15: la 9, la 10, la 13, la 14
; 16: la 13, la 14
; 17: la 13, la 14
; 18: la 13, la 14
; 19: la 13, la 14
; 20: la 13, la 14
; 21: la 10, la 13
; 22: la 10, la 13, la 14
; 23: la 10, la 13, la 14
; 24: la 10, la 13, la 14
; 25: la 10, la 13, la 14
; 26: la 10, la 11, la 13, la 14
; 27: la 13, la 14
; 28: la 10, la 13, la 14
; 29: la 10, la 13, la 14
; 30: la 10, la 13, la 14
; 31: la 10, la 11, la 13
; 32: la 10, la 13, la 14
; 33: la 10, la 13
; 34: la 10, la 13, la 14
; 35: la 10, la 13, la 14
; 36: la 10, la 13, la 14
; 37: la 10, la 13, la 14
; 38: la 10, la 11, la 13
; 39: la 10, la 11, la 13
; 40: la 10, la 11, la 13
; 41: la 10, la 11, la 13
; 42: la 10, la 11, la 13
; 43: la 10, la 11, la 12, la 13
	defb 064h,000h	; 3ecc
	defb 000h,000h	; 3ece
	defb 000h,000h	; 3ed0
	defb 000h,000h	; 3ed2
	defb 000h,000h	; 3ed4
	defb 000h,000h	; 3ed6
	defb 000h,000h	; 3ed8
	defb 000h,000h	; 3eda
	defb 004h,000h	; 3edc
	defb 060h,000h	; 3ede
	defb 020h,000h	; 3ee0
	defb 004h,000h	; 3ee2
	defb 044h,000h	; 3ee4
	defb 060h,000h	; 3ee6
	defb 020h,000h	; 3ee8
	defb 066h,000h	; 3eea
	defb 060h,000h	; 3eec
	defb 060h,000h	; 3eee
	defb 060h,000h	; 3ef0
	defb 060h,000h	; 3ef2
	defb 060h,000h	; 3ef4
	defb 024h,000h	; 3ef6
	defb 064h,000h	; 3ef8
	defb 064h,000h	; 3efa
	defb 064h,000h	; 3efc
	defb 064h,000h	; 3efe
	defb 06ch,000h	; 3f00
	defb 060h,000h	; 3f02
	defb 064h,000h	; 3f04
	defb 064h,000h	; 3f06
	defb 064h,000h	; 3f08
	defb 02ch,000h	; 3f0a
	defb 064h,000h	; 3f0c
	defb 024h,000h	; 3f0e
	defb 064h,000h	; 3f10
	defb 064h,000h	; 3f12
	defb 064h,000h	; 3f14
	defb 064h,000h	; 3f16
	defb 02ch,000h	; 3f18
	defb 02ch,000h	; 3f1a
	defb 02ch,000h	; 3f1c
	defb 02ch,000h	; 3f1e
	defb 02ch,000h	; 3f20
	defb 03ch,000h	; 3f22

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 un CUBICELO: 41
; 1 : en ninguna parte
; 2 : en ninguna parte
; 3 : en ninguna parte
; 4 : en ninguna parte
; 5 : en ninguna parte
; 6 : en ninguna parte
; 7 : en ninguna parte
; 8 : 43
; 9 un Laser: 44
; 10 un SUDOR: 45
; 11 : 45
; 12 : 46
; 13 un RIN: 40
; 14 un ELPREPU: 27
; 15 un PRETOTON: 26
; 16 un ROZUMBO: 29
; 17 un BOLOREX: 30
; 18 un ROEMILAS: 31
; 19 un SEMIBOM-07: 36
; 20 un SEMIBOM-03: 40
; 21 una MATETRA: 27
; 22 un reluciente EMIMA central: 28
; 23 un TERMOR: 34
; 24 una INTEPROTER: en ninguna parte
; 25 un RAFOTON: 41
; 26 un ASPCHUP: 7
; 27 unos ELCABS: 18
; 28 unos cristales: 35
; 29 un cristal roto: 23
; 30 el CICUCELO: en ninguna parte
; 31 una UA-AB: 33
; 32 un Holomapa-3D: 27
; 33 una refulgente BALUM que no deja ver claramente qué hay trás la salida: 32
; 34 los cachos de PIRITO: en ninguna parte
; 35 la chatarra de XI-KA+: en ninguna parte
; 36 los restos de NIMBUS: en ninguna parte
; 37 el cuerpo de DINUS: en ninguna parte
; 38 una UA-PP: en ninguna parte
; 39 una UA-E: en ninguna parte
; 40 una UA-E: en ninguna parte
; 41 una UA-S: en ninguna parte
; 42 una UA-HO: en ninguna parte
; 43 una UA-VTD: 41
	defb 029h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,02bh,02ch,02dh,02dh,02eh,028h,01bh,01ah	; 3f24
	defb 01dh,01eh,01fh,024h,028h,01bh,01ch,022h,0fch,029h,007h,012h,023h,017h,0fch,021h	; 3f34
	defb 01bh,020h,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch,029h,0ffh	; 3f44

; ===== DOS RUTINAS PARA CALLAR EL SONIDO, DENTRO DE LA BASE DE DATOS (SEGUNDA PARTE) =====
DATA_programa_calla_b:
; es un programa: esta leido en src/calla_b.asm
	defb 0afh,032h,03dh,001h,0c9h,03eh,0c9h,032h,03dh,001h,0c9h	; 3f51
; 0, _ _: AT 0; PROCESS 7; LET 160,1; LET 161,0; LET 162,10; LET 163,0; LET 164,1; LET 165,8; LET 166,10; LET 167,50; LET 168,2; LET 169,4; LET 170,10;
; LET 171,10; LET 172,1; LET 173,8; LET 174,10; LET 175,60; LET 87,252; LET 88,252; SET 119; WINDOW 7; DESC 0; ANYKEY; CLS; PROCESS 20; WINDOW
; 3; PAPER 0; WINAT 0,32; WINSIZE 14,10; MODE 2; PRINTAT 0,0; MES 155; MES 155; MES 155; MES 155; PRINTAT 11,0; MES 156; MES 156; MES 156;
; WINAT 14,0; WINSIZE 10,42; INK 5; PRINTAT 0,1; PAUSE 1; SYSMESS 78; SYSMESS 78; SYSMESS 78; SYSMESS 78; SYSMESS 78; PRINTAT 9,1; SYSMESS 78;
; SYSMESS 78; SYSMESS 78; SYSMESS 78; SYSMESS 78; TAB 8; SYSMESS 76; WINAT 14,41; WINSIZE 10,1; SYSMESS 22; SYSMESS 79; SYSMESS 81; WINAT
; 14,12; SYSMESS 25; SYSMESS 79; SYSMESS 25; WINAT 14,0; SYSMESS 21; SYSMESS 79; SYSMESS 80; SAVEAT; INK 1; GOTO 42; RESTART
	defb 000h,000h,04bh,007h,033h,0a0h,001h,033h,0a1h,000h,033h,0a2h,00ah,033h,0a3h,000h	; 3f5c
	defb 033h,0a4h,001h,033h,0a5h,008h,033h,0a6h,00ah,033h,0a7h,032h,033h,0a8h,002h,033h	; 3f6c
	defb 0a9h,004h,033h,0aah,00ah,033h,0abh,00ah,033h,0ach,001h,033h,0adh,008h,033h,0aeh	; 3f7c
	defb 00ah,033h,0afh,03ch,033h,057h,0fch,033h,058h,0fch,02fh,077h,04eh,007h,013h,000h	; 3f8c
	defb 018h,01dh,04bh,014h,04eh,003h,041h,000h,052h,000h,020h,06bh,00eh,00ah,051h,002h	; 3f9c
	defb 063h,000h,000h,04dh,09bh,04dh,09bh,04dh,09bh,04dh,09bh,063h,00bh,000h,04dh,09ch	; 3fac
	defb 04dh,09ch,04dh,09ch,052h,00eh,000h,06bh,00ah,02ah,042h,005h,063h,000h,001h,023h	; 3fbc
	defb 001h,036h,04eh,036h,04eh,036h,04eh,036h,04eh,036h,04eh,063h,009h,001h,036h,04eh	; 3fcc
	defb 036h,04eh,036h,04eh,036h,04eh,036h,04eh,076h,008h,036h,04ch,052h,00eh,029h,06bh	; 3fdc
	defb 00ah,001h,036h,016h,036h,04fh,036h,051h,052h,00eh,00ch,036h,019h,036h,04fh,036h	; 3fec
	defb 019h,052h,00eh,000h,036h,015h,036h,04fh,036h,050h,061h,042h,001h,025h,02ah,075h	; 3ffc
	defb 0ffh	; 400c
; 0, _ _: CLEAR 28; NOTZERO 0; SET 28
	defb 030h,01ch,00ch,000h,02fh,01ch,0ffh	; 400d
; 0, _ _: AT 42; SKIP 3
	defb 000h,02ah,074h,003h,0ffh	; 4014
; 0, _ _: LET 2,175; ADD 92,2; CLEAR @2; COPYFF 92,2; ADD 2,2; ADD 2,2; PLUS 2,158; COPYBF @2,38; LET 2,44; EQ 92,2; LET 2,254
	defb 033h,002h,0afh,047h,05ch,002h,0b0h,002h,07dh,05ch,002h,047h,002h,002h,047h,002h	; 4019
	defb 002h,031h,002h,09eh,0feh,002h,026h,033h,002h,02ch,00dh,05ch,002h,033h,002h,0feh	; 4029
	defb 0ffh	; 4039
; 0, _ _: SETCO 17; COPYFF 54,184; SETCO 16; COPYFF 54,183; CLEAR 180; NOTSAME 54,166; NOTSAME 54,2; LET 180,128; PRESENT 16; SET 180
	defb 038h,011h,07dh,036h,0b8h,038h,010h,07dh,036h,0b7h,030h,0b4h,050h,036h,0a6h,050h	; 403a
	defb 036h,002h,033h,0b4h,080h,004h,010h,02fh,0b4h,0ffh	; 404a
; 0, _ _: SETCO 18; COPYFF 54,185; CLEAR 181; NOTSAME 54,166; NOTSAME 54,2; LET 181,128; PRESENT 18; SET 181
	defb 038h,012h,07dh,036h,0b9h,030h,0b5h,050h,036h,0a6h,050h,036h,002h,033h,0b5h,080h	; 4054
	defb 004h,012h,02fh,0b5h,0ffh	; 4064
; 0, _ _: NOTEQ 60,105; WINDOW 0; PROCESS 1
	defb 04fh,03ch,069h,04eh,000h,04bh,001h,0ffh	; 4069
; 0, _ _: WINDOW 1; WINAT 15,14; WINSIZE 8,25; MODE 0; CLS; NOTAT 42; EQ 180,255; NOTEQ 92,2; NOTEQ 92,4; MESSAGE 90; SKIP 1
	defb 04eh,001h,052h,00fh,00eh,06bh,008h,019h,051h,000h,01dh,001h,02ah,00dh,0b4h,0ffh	; 4071
	defb 04fh,05ch,002h,04fh,05ch,004h,026h,05ah,074h,001h,0ffh	; 4081
; 0, _ _: ZERO 28; NOTAT 42; DESC @38; SYSMESS 20; PROCESS 4
	defb 00bh,01ch,001h,02ah,093h,026h,036h,014h,04bh,004h,0ffh	; 408c
; 0, _ _: PROCESS 2
	defb 04bh,002h,0ffh	; 4097

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,05ch,03fh	; 409a
; _ _
	defb 0ffh,0ffh,00dh,040h	; 409e
; _ _
	defb 0ffh,0ffh,014h,040h	; 40a2
; _ _
	defb 0ffh,0ffh,019h,040h	; 40a6
; _ _
	defb 0ffh,0ffh,03ah,040h	; 40aa
; _ _
	defb 0ffh,0ffh,054h,040h	; 40ae
; _ _
	defb 0ffh,0ffh,069h,040h	; 40b2
; _ _
	defb 0ffh,0ffh,071h,040h	; 40b6
; _ _
	defb 0ffh,0ffh,08ch,040h	; 40ba
; _ _
	defb 0ffh,0ffh,097h,040h	; 40be
; fin del proceso 0
	defb 000h,000h	; 40c2
; 1, VOLAR _: AT 7; DONE
	defb 000h,007h,016h,0ffh	; 40c4
; 1, VOLAR _: AT 23; DONE
	defb 000h,017h,016h,0ffh	; 40c8
; 1, BAJAR _: AT 13; DONE
	defb 000h,00dh,016h,0ffh	; 40cc
; 1, BAJAR _: AT 34; DONE
	defb 000h,022h,016h,0ffh	; 40d0
; 1, _ _: CLEAR 90; CLEAR 91; AT 13; SET 91
	defb 030h,05ah,030h,05bh,000h,00dh,02fh,05bh,0ffh	; 40d4
; 1, _ _: COPYFF 38,2; ATLT 11; SET 90; LET 2,10; AT 7; SET 91; CLEAR 90; LET 2,13
	defb 07dh,026h,002h,003h,00bh,02fh,05ah,033h,002h,00ah,000h,007h,02fh,05bh,030h,05ah	; 40dd
	defb 033h,002h,00dh,0ffh	; 40ed
; 1, _ _: NOTZERO 90; LT 33,5; DONE
	defb 00ch,05ah,00fh,021h,005h,016h,0ffh	; 40f1
; 1, _ _: AT 23; LET 2,34
	defb 000h,017h,033h,002h,022h,0ffh	; 40f8
; 1, _ _: AT 36; LET 2,40
	defb 000h,024h,033h,002h,028h,0ffh	; 40fe
; 1, _ _: AT 37; LET 2,39
	defb 000h,025h,033h,002h,027h,0ffh	; 4104
; 1, _ _: PICTURE @2; DISPLAY @28
	defb 0d4h,002h,09ch,01ch,0ffh	; 410a

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; VOLAR _
	defb 00bh,0ffh,0c4h,040h	; 410f
; VOLAR _
	defb 00bh,0ffh,0c8h,040h	; 4113
; BAJAR _
	defb 007h,0ffh,0cch,040h	; 4117
; BAJAR _
	defb 007h,0ffh,0d0h,040h	; 411b
; _ _
	defb 0ffh,0ffh,0d4h,040h	; 411f
; _ _
	defb 0ffh,0ffh,0ddh,040h	; 4123
; _ _
	defb 0ffh,0ffh,0f1h,040h	; 4127
; _ _
	defb 0ffh,0ffh,0f8h,040h	; 412b
; _ _
	defb 0ffh,0ffh,0feh,040h	; 412f
; _ _
	defb 0ffh,0ffh,004h,041h	; 4133
; _ _
	defb 0ffh,0ffh,00ah,041h	; 4137
; fin del proceso 1
	defb 000h,000h	; 413b
; 2, _ _: NOTAT 42; PROCESS 3
	defb 001h,02ah,04bh,003h,0ffh	; 413d
; 2, _ _: NOTZERO 86; SKIP 2
	defb 00ch,056h,074h,002h,0ffh	; 4142
; 2, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 4147
; 2, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 4152
; 2, _ _: CLEAR 86; NOTAT 42; PROCESS 5; PROCESS 21; NOTEQ 33,53; LET 2,175; ADD 92,2; CLEAR @2; REDO
	defb 030h,056h,001h,02ah,04bh,005h,04bh,015h,04fh,021h,035h,033h,002h,0afh,047h,05ch	; 4156
	defb 002h,0b0h,002h,06ch,0ffh	; 4166
; 2, _ _: NOTAT 42; REDO
	defb 001h,02ah,06ch,0ffh	; 416b
; 2, _ _: PROCESS 28
	defb 04bh,01ch,0ffh	; 416f

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,03dh,041h	; 4172
; _ _
	defb 0ffh,0ffh,042h,041h	; 4176
; _ _
	defb 0ffh,0ffh,047h,041h	; 417a
; _ _
	defb 0ffh,0ffh,052h,041h	; 417e
; _ _
	defb 0ffh,0ffh,056h,041h	; 4182
; _ _
	defb 0ffh,0ffh,06bh,041h	; 4186
; _ _
	defb 0ffh,0ffh,06fh,041h	; 418a
; fin del proceso 2
	defb 000h,000h	; 418e
; 3, _ _: PROCESS 26; NOTZERO 152; NOTEQ 152,255; MINUS 152,1; ZERO 152; SET 170; LET 152,128; EQ 92,3; MESSAGE 12; LET 2,254; LET 3,252; PROCESS 30;
; SET 152; ANYKEY; GOTO 42; RESTART
	defb 04bh,01ah,00ch,098h,04fh,098h,0ffh,032h,098h,001h,00bh,098h,02fh,0aah,033h,098h	; 4190
	defb 080h,00dh,05ch,003h,026h,00ch,033h,002h,0feh,033h,003h,0fch,04bh,01eh,02fh,098h	; 41a0
	defb 018h,025h,02ah,075h,0ffh	; 41b0
; 3, _ _: EQ 152,128; NOTZERO 91; MESSAGE 81; SET 152
	defb 00dh,098h,080h,00ch,05bh,026h,051h,02fh,098h,0ffh	; 41b5
; 3, _ _: NOTZERO 152; LT 152,8; EQ 92,3; MESSAGE 79; DONE
	defb 00ch,098h,00fh,098h,008h,00dh,05ch,003h,026h,04fh,016h,0ffh	; 41bf
; 3, _ _: NOTZERO 152; LT 152,8; NOTEQ 92,3; NOTZERO 91; MESSAGE 80; DONE
	defb 00ch,098h,00fh,098h,008h,04fh,05ch,003h,00ch,05bh,026h,050h,016h,0ffh	; 41cb
; 3, _ _: NOTEQ 182,255; CLEAR 182; SAME 184,183; NOTSAME 184,166; LET 182,1; DESTROY 17; COPYFF 183,186
	defb 04fh,0b6h,0ffh,030h,0b6h,04ch,0b8h,0b7h,050h,0b8h,0a6h,033h,0b6h,001h,02bh,011h	; 41d9
	defb 07dh,0b7h,0bah,0ffh	; 41e9
; 3, _ _: SAME 184,185; NOTSAME 184,166; PLUS 182,2
	defb 04ch,0b8h,0b9h,050h,0b8h,0a6h,031h,0b6h,002h,0ffh	; 41ed
; 3, _ _: EQ 182,2; SET 182; MESSAGE 97; COPYFF 184,188; COPYFF 184,2; PROCESS 32
	defb 00dh,0b6h,002h,02fh,0b6h,026h,061h,07dh,0b8h,0bch,07dh,0b8h,002h,04bh,020h,0ffh	; 41f7
; 3, _ _: EQ 182,3; SET 182; MESSAGE 97; COPYFF 184,187; SET 186; COPYFF 184,2; LET 3,252; PROCESS 30; PROCESS 32
	defb 00dh,0b6h,003h,02fh,0b6h,026h,061h,07dh,0b8h,0bbh,02fh,0bah,07dh,0b8h,002h,033h	; 4207
	defb 003h,0fch,04bh,01eh,04bh,020h,0ffh	; 4217
; 3, _ _: EQ 151,20; LET 2,18; PROCESS 32; LET 151,19
	defb 00dh,097h,014h,033h,002h,012h,04bh,020h,033h,097h,013h,0ffh	; 421e
; 3, _ _: NOTZERO 151; NOTEQ 151,255; PLUS 151,1; EQ 151,255; LET 2,25; PROCESS 32; LET 2,26; PROCESS 32
	defb 00ch,097h,04fh,097h,0ffh,031h,097h,001h,00dh,097h,0ffh,033h,002h,019h,04bh,020h	; 422a
	defb 033h,002h,01ah,04bh,020h,0ffh	; 423a
; 3, _ _: AT 18; NOTZERO 151; LT 151,254; MESSAGE 125; GT 151,14; MESSAGE 126
	defb 000h,012h,00ch,097h,00fh,097h,0feh,026h,07dh,00eh,097h,00eh,026h,07eh,0ffh	; 4240
; 3, _ _: AT 25; NOTZERO 151; GT 151,253; LT 151,255; MESSAGE 125
	defb 000h,019h,00ch,097h,00eh,097h,0fdh,00fh,097h,0ffh,026h,07dh,0ffh	; 424f
; 3, _ _: NOTEQ 154,255; SYNONYM 56,60; PROCESS 37
	defb 04fh,09ah,0ffh,024h,038h,03ch,04bh,025h,0ffh	; 425c
; 3, _ _: ISAT 19,1; ISAT 20,1; AT 41; ZERO 150; SET 150; MESSAGE 151
	defb 037h,013h,001h,037h,014h,001h,000h,029h,00bh,096h,02fh,096h,026h,097h,0ffh	; 4265
; 3, _ _: NOTZERO 153; MINUS 153,1; ZERO 153; CLEAR 138; AT 41; SETCO 43; MESSAGE 148
	defb 00ch,099h,032h,099h,001h,00bh,099h,030h,08ah,000h,029h,038h,02bh,026h,094h,0ffh	; 4274
; 3, _ _: PROCESS 35; AT 41; PROCESS 36
	defb 04bh,023h,000h,029h,04bh,024h,0ffh	; 4284
; 3, _ _: NOTZERO 159; MESSAGE 153; MINUS 159,1; EQ 159,1; CLEAR 162; CLEAR 166; CLEAR 170; CLEAR 174; CLEAR 2; PROCESS 32
	defb 00ch,09fh,026h,099h,032h,09fh,001h,00dh,09fh,001h,030h,0a2h,030h,0a6h,030h,0aah	; 428b
	defb 030h,0aeh,030h,002h,04bh,020h,0ffh	; 429b

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,090h,041h	; 42a2
; _ _
	defb 0ffh,0ffh,0b5h,041h	; 42a6
; _ _
	defb 0ffh,0ffh,0bfh,041h	; 42aa
; _ _
	defb 0ffh,0ffh,0cbh,041h	; 42ae
; _ _
	defb 0ffh,0ffh,0d9h,041h	; 42b2
; _ _
	defb 0ffh,0ffh,0edh,041h	; 42b6
; _ _
	defb 0ffh,0ffh,0f7h,041h	; 42ba
; _ _
	defb 0ffh,0ffh,007h,042h	; 42be
; _ _
	defb 0ffh,0ffh,01eh,042h	; 42c2
; _ _
	defb 0ffh,0ffh,02ah,042h	; 42c6
; _ _
	defb 0ffh,0ffh,040h,042h	; 42ca
; _ _
	defb 0ffh,0ffh,04fh,042h	; 42ce
; _ _
	defb 0ffh,0ffh,05ch,042h	; 42d2
; _ _
	defb 0ffh,0ffh,065h,042h	; 42d6
; _ _
	defb 0ffh,0ffh,074h,042h	; 42da
; _ _
	defb 0ffh,0ffh,084h,042h	; 42de
; _ _
	defb 0ffh,0ffh,08bh,042h	; 42e2
; fin del proceso 3
	defb 000h,000h	; 42e6
; 4, _ _: ATGT 27; ATLT 33; CREATE 22
	defb 002h,01bh,003h,021h,02ch,016h,0ffh	; 42e8
; 4, _ _: AT @141; NOTZERO 146; CREATE 38
	defb 080h,08dh,00ch,092h,02ch,026h,0ffh	; 42ef
; 4, _ _: DESTROY 28; DESTROY 0; DESTROY 30; DESTROY 43; LISTOBJ
	defb 02bh,01ch,02bh,000h,02bh,01eh,02bh,02bh,03ch,0ffh	; 42f6
; 4, _ _: PLACE 28,35; PLACE 0,41; DESTROY 38; SETCO 30; PUTO @88; PLACE 43,41; EQ 180,255; SETCO 16; MESSAGE 88
	defb 02eh,01ch,023h,02eh,000h,029h,02bh,026h,038h,01eh,0e6h,058h,02eh,02bh,029h,00dh	; 4300
	defb 0b4h,0ffh,038h,010h,026h,058h,0ffh	; 4310
; 4, _ _: EQ 181,255; SETCO 18; MESSAGE 91; PRESENT 17; MESSAGE 96
	defb 00dh,0b5h,0ffh,038h,012h,026h,05bh,004h,011h,026h,060h,0ffh	; 4317
; 4, _ _: SET 93; PROCESS 31; ZERO 98; SKIP 6
	defb 02fh,05dh,04bh,01fh,00bh,062h,074h,006h,0ffh	; 4323
; 4, _ _: MES 74; LET 3,193; COPYFF 98,2; GT 98,1; MES 75
	defb 04dh,04ah,033h,003h,0c1h,07dh,062h,002h,00eh,062h,001h,04dh,04bh,0ffh	; 432c
; 4, _ _: SPACE
	defb 039h,0ffh	; 433a
; 4, _ _: COPYFF @3,95; MES @95; NOTEQ 95,71; NOTEQ 95,73; EQ 180,255; MES 89
	defb 0fdh,003h,05fh,0cdh,05fh,04fh,05fh,047h,04fh,05fh,049h,00dh,0b4h,0ffh,04dh,059h	; 433c
	defb 0ffh	; 434c
; 4, _ _: PLUS 3,2; MINUS 2,1; GT 2,1; SYSMESS 46; SKIP 254
	defb 031h,003h,002h,032h,002h,001h,00eh,002h,001h,036h,02eh,074h,0feh,0ffh	; 434d
; 4, _ _: ZERO 2; SYSMESS 20; SKIP 1
	defb 00bh,002h,036h,014h,074h,001h,0ffh	; 435b
; 4, _ _: SYSMESS 47; SKIP 252
	defb 036h,02fh,074h,0fch,0ffh	; 4362
; 4, _ _: LET 2,7; NOTAT 13; LET 2,23; NOTAT 34; SKIP 5
	defb 033h,002h,007h,001h,00dh,033h,002h,017h,001h,022h,074h,005h,0ffh	; 4367
; 4, _ _: COPYFF 38,89; GOTO @2; SET 93; PROCESS 31; GOTO @89; ZERO 98; SKIP 4
	defb 07dh,026h,059h,0a5h,002h,02fh,05dh,04bh,01fh,0a5h,059h,00bh,062h,074h,004h,0ffh	; 4374
; 4, _ _: MES 76; LET 3,193; COPYFF 98,2; GT 98,1; MES 75
	defb 04dh,04ch,033h,003h,0c1h,07dh,062h,002h,00eh,062h,001h,04dh,04bh,0ffh	; 4384
; 4, _ _: SPACE
	defb 039h,0ffh	; 4392
; 4, _ _: COPYFF @3,95; MES @95; PLUS 3,2; MINUS 2,1; NOTZERO 2; SYSMESS 47; SKIP 255
	defb 0fdh,003h,05fh,0cdh,05fh,031h,003h,002h,032h,002h,001h,00ch,002h,036h,02fh,074h	; 4394
	defb 0ffh,0ffh	; 43a4
; 4, _ _: SYSMESS 20
	defb 036h,014h,0ffh	; 43a6
; 4, _ _: AT 13; EQ 92,3; ZERO 152; LET 152,8; MESSAGE 77; PAUSE 255; CLS; GOTO 7; RESTART
	defb 000h,00dh,00dh,05ch,003h,00bh,098h,033h,098h,008h,026h,04dh,023h,0ffh,01dh,025h	; 43a9
	defb 007h,075h,0ffh	; 43b9
; 4, _ _: AT 13; EQ 170,13; ZERO 152; LET 152,10; MES 78; MES 77; SYSMESS 83; LET 170,7
	defb 000h,00dh,00dh,0aah,00dh,00bh,098h,033h,098h,00ah,04dh,04eh,04dh,04dh,036h,053h	; 43bc
	defb 033h,0aah,007h,0ffh	; 43cc
; 4, _ _: SAME 38,186; MESSAGE 93
	defb 04ch,026h,0bah,026h,05dh,0ffh	; 43d0
; 4, _ _: SAME 38,188; MESSAGE 94
	defb 04ch,026h,0bch,026h,05eh,0ffh	; 43d6
; 4, _ _: SAME 38,187; MESSAGE 95
	defb 04ch,026h,0bbh,026h,05fh,0ffh	; 43dc
; 4, _ _: AT 14; NOTZERO 139; MESSAGE 134
	defb 000h,00eh,00ch,08bh,026h,086h,0ffh	; 43e2
; 4, _ _: AT 18; GT 151,252; MESSAGE 127
	defb 000h,012h,00eh,097h,0fch,026h,07fh,0ffh	; 43e9
; 4, _ _: ATGT 24; ATLT 27; EQ 151,255; MESSAGE 128
	defb 002h,018h,003h,01bh,00dh,097h,0ffh,026h,080h,0ffh	; 43f1
; 4, _ _: EQ 166,14; EQ 174,14; SET 139; MESSAGE 131; NOTEQ 92,2; NOTEQ 92,4; MESSAGE 132
	defb 00dh,0a6h,00eh,00dh,0aeh,00eh,02fh,08bh,026h,083h,04fh,05ch,002h,04fh,05ch,004h	; 43fb
	defb 026h,084h,0ffh	; 440b
; 4, _ _: EQ 166,14; EQ 174,14; LET 166,18; LET 174,18; NOTEQ 92,1; NOTEQ 92,3; MESSAGE 133; GOTO 18; PAUSE 200; RESTART
	defb 00dh,0a6h,00eh,00dh,0aeh,00eh,033h,0a6h,012h,033h,0aeh,012h,04fh,05ch,001h,04fh	; 440e
	defb 05ch,003h,026h,085h,025h,012h,023h,0c8h,075h,0ffh	; 441e
; 4, _ _: GT 162,17; GT 166,17; GT 170,17; GT 174,17; ZERO 151; LET 151,1; MESSAGE 123
	defb 00eh,0a2h,011h,00eh,0a6h,011h,00eh,0aah,011h,00eh,0aeh,011h,00bh,097h,033h,097h	; 4428
	defb 001h,026h,07bh,0ffh	; 4438
; 4, _ _: AT 41; NOTZERO 153; SETCO 43; MESSAGE 147
	defb 000h,029h,00ch,099h,038h,02bh,026h,093h,0ffh	; 443c

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0e8h,042h	; 4445
; _ _
	defb 0ffh,0ffh,0efh,042h	; 4449
; _ _
	defb 0ffh,0ffh,0f6h,042h	; 444d
; _ _
	defb 0ffh,0ffh,000h,043h	; 4451
; _ _
	defb 0ffh,0ffh,017h,043h	; 4455
; _ _
	defb 0ffh,0ffh,023h,043h	; 4459
; _ _
	defb 0ffh,0ffh,02ch,043h	; 445d
; _ _
	defb 0ffh,0ffh,03ah,043h	; 4461
; _ _
	defb 0ffh,0ffh,03ch,043h	; 4465
; _ _
	defb 0ffh,0ffh,04dh,043h	; 4469
; _ _
	defb 0ffh,0ffh,05bh,043h	; 446d
; _ _
	defb 0ffh,0ffh,062h,043h	; 4471
; _ _
	defb 0ffh,0ffh,067h,043h	; 4475
; _ _
	defb 0ffh,0ffh,074h,043h	; 4479
; _ _
	defb 0ffh,0ffh,084h,043h	; 447d
; _ _
	defb 0ffh,0ffh,092h,043h	; 4481
; _ _
	defb 0ffh,0ffh,094h,043h	; 4485
; _ _
	defb 0ffh,0ffh,0a6h,043h	; 4489
; _ _
	defb 0ffh,0ffh,0a9h,043h	; 448d
; _ _
	defb 0ffh,0ffh,0bch,043h	; 4491
; _ _
	defb 0ffh,0ffh,0d0h,043h	; 4495
; _ _
	defb 0ffh,0ffh,0d6h,043h	; 4499
; _ _
	defb 0ffh,0ffh,0dch,043h	; 449d
; _ _
	defb 0ffh,0ffh,0e2h,043h	; 44a1
; _ _
	defb 0ffh,0ffh,0e9h,043h	; 44a5
; _ _
	defb 0ffh,0ffh,0f1h,043h	; 44a9
; _ _
	defb 0ffh,0ffh,0fbh,043h	; 44ad
; _ _
	defb 0ffh,0ffh,00eh,044h	; 44b1
; _ _
	defb 0ffh,0ffh,028h,044h	; 44b5
; _ _
	defb 0ffh,0ffh,03ch,044h	; 44b9
; fin del proceso 4
	defb 000h,000h	; 44bd
; 5, _ _: LET 128,51; LET 129,66; LET 3,84; LET 111,1; CLEAR 100; PROCESS 9; SYSMESS 2
	defb 033h,080h,033h,033h,081h,042h,033h,003h,054h,033h,06fh,001h,030h,064h,04bh,009h	; 44bf
	defb 036h,002h,0ffh	; 44cf
; 5, _ _: PROCESS 14; COPYFF 103,33
	defb 04bh,00eh,07dh,067h,021h,0ffh	; 44d2

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,0bfh,044h	; 44d8
; _ _
	defb 0ffh,0ffh,0d2h,044h	; 44dc
; fin del proceso 5
	defb 000h,000h	; 44e0
; 6, _ _: CLEAR 122; CLEAR 123; ZERO 98; LET 2,193
	defb 030h,07ah,030h,07bh,00bh,062h,033h,002h,0c1h,0ffh	; 44e2
; 6, _ _: COPYOF @122,3; EQ 3,255; SKIP 4
	defb 0f7h,07ah,003h,00dh,003h,0ffh,074h,004h,0ffh	; 44ec
; 6, _ _: SETCO @122; NOTEQ 119,255; HASNAT @119; SKIP 2
	defb 0b8h,07ah,04fh,077h,0ffh,0bbh,077h,074h,002h,0ffh	; 44f5
; 6, _ _: SAME 3,114; PROCESS 8; SKIP 1
	defb 04ch,003h,072h,04bh,008h,074h,001h,0ffh	; 44ff
; 6, _ _: EQ 114,249; PRESENT @122; PROCESS 8
	defb 00dh,072h,0f9h,084h,07ah,04bh,008h,0ffh	; 4507
; 6, _ _: PLUS 122,1; SKIP 251
	defb 031h,07ah,001h,074h,0fbh,0ffh	; 450f
; 6, _ _: PLACE 21,27; PLACE 23,34; PLACE 26,7; SETCO 24; PUTO @87; ATGT 27; ATLT 33; CREATE 22
	defb 02eh,015h,01bh,02eh,017h,022h,02eh,01ah,007h,038h,018h,0e6h,057h,002h,01bh,003h	; 4515
	defb 021h,02ch,016h,0ffh	; 4525
; 6, _ _: SET 119; ZERO 123; ZERO 98; PROCESS 12; CLEAR 121; NOTDONE
	defb 02fh,077h,00bh,07bh,00bh,062h,04bh,00ch,030h,079h,067h,0ffh	; 4529
; 6, _ _: NOTZERO 121; GT 123,1; LET @2,109; PLUS 2,1; SET @2; PLUS 2,1; PLUS 123,1
	defb 00ch,079h,00eh,07bh,001h,0b3h,002h,06dh,031h,002h,001h,0afh,002h,031h,002h,001h	; 4535
	defb 031h,07bh,001h,0ffh	; 4545
; 6, _ _: SET @2; ADD 123,98; LET 111,1; SET 100; CLEAR 121; PROCESS 14; CLEAR 98; SET 35; LT 103,44; SYNONYM 255,60; ADD 103,34; SETCO @103; DONE
	defb 0afh,002h,047h,07bh,062h,033h,06fh,001h,02fh,064h,030h,079h,04bh,00eh,030h,062h	; 4549
	defb 02fh,023h,00fh,067h,02ch,024h,0ffh,03ch,047h,067h,022h,0b8h,067h,016h,0ffh	; 4559
; 6, _ _: EQ 103,255; SYNONYM 255,49
	defb 00dh,067h,0ffh,024h,0ffh,031h,0ffh	; 4568

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,0e2h,044h	; 456f
; _ _
	defb 0ffh,0ffh,0ech,044h	; 4573
; _ _
	defb 0ffh,0ffh,0f5h,044h	; 4577
; _ _
	defb 0ffh,0ffh,0ffh,044h	; 457b
; _ _
	defb 0ffh,0ffh,007h,045h	; 457f
; _ _
	defb 0ffh,0ffh,00fh,045h	; 4583
; _ _
	defb 0ffh,0ffh,015h,045h	; 4587
; _ _
	defb 0ffh,0ffh,029h,045h	; 458b
; _ _
	defb 0ffh,0ffh,035h,045h	; 458f
; _ _
	defb 0ffh,0ffh,049h,045h	; 4593
; _ _
	defb 0ffh,0ffh,068h,045h	; 4597
; fin del proceso 6
	defb 000h,000h	; 459b
; 7, _ _: LET 253,253; NOTZERO 255; LET 253,252; CLEAR 255
	defb 033h,0fdh,0fdh,00ch,0ffh,033h,0fdh,0fch,030h,0ffh,0ffh	; 459d
; 7, _ _: NOTEQ 255,29; CLEAR @255
	defb 04fh,0ffh,01dh,0b0h,0ffh,0ffh	; 45a8
; 7, _ _: PLUS 255,1; SMALLER 255,253; SKIP 254
	defb 031h,0ffh,001h,071h,0ffh,0fdh,074h,0feh,0ffh	; 45ae
; 7, _ _: LET 53,64; LET 42,2; RESET; WINDOW 2; WINAT 15,2; WINSIZE 8,10; MODE 2; WINDOW 4; WINAT 4,33; WINSIZE 7,8; MODE 2; CLS; WINDOW 7; WINAT 0,0;
; WINSIZE 100,100; CLS; LET 2,3; PROCESS 19; MINUS 145,1; COPYFF 145,141; PLUS 141,8
	defb 033h,035h,040h,033h,02ah,002h,07fh,04eh,002h,052h,00fh,002h,06bh,008h,00ah,051h	; 45b7
	defb 002h,04eh,004h,052h,004h,021h,06bh,007h,008h,051h,002h,01dh,04eh,007h,052h,000h	; 45c7
	defb 000h,06bh,064h,064h,01dh,033h,002h,003h,04bh,013h,032h,091h,001h,07dh,091h,08dh	; 45d7
	defb 031h,08dh,008h,0ffh	; 45e7

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,09dh,045h	; 45eb
; _ _
	defb 0ffh,0ffh,0a8h,045h	; 45ef
; _ _
	defb 0ffh,0ffh,0aeh,045h	; 45f3
; _ _
	defb 0ffh,0ffh,0b7h,045h	; 45f7
; fin del proceso 7
	defb 000h,000h	; 45fb
; 8, _ _: LET 97,117; ADD 122,97; COPYBF @2,97; PLUS 2,1; COPYBF @2,122; PLUS 2,1; PLUS 123,1
	defb 033h,061h,075h,047h,07ah,061h,0feh,002h,061h,031h,002h,001h,0feh,002h,07ah,031h	; 45fd
	defb 002h,001h,031h,07bh,001h,0ffh	; 460d

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,0fdh,045h	; 4613
; fin del proceso 8
	defb 000h,000h	; 4617
; 9, _ _: LET 2,193; CLEAR 98; ZERO 100
	defb 033h,002h,0c1h,030h,062h,00bh,064h,0ffh	; 4619
; 9, _ _: COPYBF @2,3; PLUS 2,1; PLUS 3,1; COPYBF @2,128; PLUS 2,1; PLUS 98,1; BIGGER 129,128; PLUS 128,1; SKIP 255
	defb 0feh,002h,003h,031h,002h,001h,031h,003h,001h,0feh,002h,080h,031h,002h,001h,031h	; 4621
	defb 062h,001h,070h,081h,080h,031h,080h,001h,074h,0ffh,0ffh	; 4631
; 9, _ _: SET @2
	defb 0afh,002h,0ffh	; 463c

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,019h,046h	; 463f
; _ _
	defb 0ffh,0ffh,021h,046h	; 4643
; _ _
	defb 0ffh,0ffh,03ch,046h	; 4647
; fin del proceso 9
	defb 000h,000h	; 464b
; 10, _ _: LT 104,10
	defb 00fh,068h,00ah,0ffh	; 464d
; 10, _ _: PRINT 104
	defb 035h,068h,0ffh	; 4651

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,04dh,046h	; 4654
; _ _
	defb 0ffh,0ffh,051h,046h	; 4658
; fin del proceso 10
	defb 000h,000h	; 465c
; 11, _ _: WINDOW 3; WINAT @111,2; WINSIZE 1,10; PAPER 0; INK 4; NOTZERO 107; INK 1
	defb 04eh,003h,0d2h,06fh,002h,06bh,001h,00ah,041h,000h,042h,004h,00ch,06bh,042h,001h	; 465e
	defb 0ffh	; 466e
; 11, _ _: CLS; COPYFF 111,2; MINUS 2,15; ADD 2,2; ADD 105,2; COPYFF @2,3
	defb 01dh,07dh,06fh,002h,032h,002h,00fh,047h,002h,002h,047h,069h,002h,0fdh,002h,003h	; 466f
	defb 0ffh	; 467f
; 11, _ _: SYSMESS @3; SAVEAT
	defb 0b6h,003h,061h,0ffh	; 4680

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,05eh,046h	; 4684
; _ _
	defb 0ffh,0ffh,06fh,046h	; 4688
; _ _
	defb 0ffh,0ffh,080h,046h	; 468c
; fin del proceso 11
	defb 000h,000h	; 4690
; 12, _ _: WINDOW 2; PRINTAT 7,0; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; WINDOW 1; DONE
	defb 04eh,002h,063h,007h,000h,034h,034h,034h,034h,034h,034h,034h,034h,04eh,001h,016h	; 4692
	defb 0ffh	; 46a2

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,092h,046h	; 46a3
; fin del proceso 12
	defb 000h,000h	; 46a7
; 13, _ _: WINDOW 3; PLUS 99,1; WINAT 23,8; WINSIZE 1,3; PAPER 0; INK 5; SAVEAT; SYSMESS 76; EQ 97,108; BACKAT; SYSMESS 77; MINUS 99,1
	defb 04eh,003h,031h,063h,001h,052h,017h,008h,06bh,001h,003h,041h,000h,042h,005h,061h	; 46a9
	defb 036h,04ch,00dh,061h,06ch,062h,036h,04dh,032h,063h,001h,0ffh	; 46b9
; 13, _ _: BACKAT; EQ 97,108; PLUS 106,1; WINDOW 1; DONE
	defb 062h,00dh,061h,06ch,031h,06ah,001h,04eh,001h,016h,0ffh	; 46c5
; 13, _ _: WINAT @99,2; WINSIZE 1,10; PAPER 0; INK 4; CLS; PLUS 104,1; SYSMESS @97; SAVEAT
	defb 0d2h,063h,002h,06bh,001h,00ah,041h,000h,042h,004h,01dh,031h,068h,001h,0b6h,061h	; 46d0
	defb 061h,0ffh	; 46e0
; 13, _ _: PLUS 106,1; PLUS 97,1; WINDOW 1; EQ 33,58; PLUS 97,1
	defb 031h,06ah,001h,031h,061h,001h,04eh,001h,00dh,021h,03ah,031h,061h,001h,0ffh	; 46e2

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,0a9h,046h	; 46f1
; _ _
	defb 0ffh,0ffh,0c5h,046h	; 46f5
; _ _
	defb 0ffh,0ffh,0d0h,046h	; 46f9
; _ _
	defb 0ffh,0ffh,0e2h,046h	; 46fd
; fin del proceso 13
	defb 000h,000h	; 4701
; 14, _ _: LET 102,193; COPYFF 98,101; ZERO 100; WINDOW 1
	defb 033h,066h,0c1h,07dh,062h,065h,00bh,064h,04eh,001h,0ffh	; 4703
; 14, _ _: CLEAR 106; LET 99,14; COPYFF 102,105; CLEAR 104; GT 98,8; LET 101,8
	defb 030h,06ah,033h,063h,00eh,07dh,066h,069h,030h,068h,00eh,062h,008h,033h,065h,008h	; 470e
	defb 0ffh	; 471e
; 14, _ _: LT @102,255; COPYFF @102,97; PLUS 102,2; PROCESS 13; MINUS 101,1; NOTZERO 101; SKIP 255
	defb 08fh,066h,0ffh,0fdh,066h,061h,031h,066h,002h,04bh,00dh,032h,065h,001h,00ch,065h	; 471f
	defb 074h,0ffh,0ffh	; 472f
; 14, _ _: GT 98,8; LET 97,108; PROCESS 13
	defb 00eh,062h,008h,033h,061h,06ch,04bh,00dh,0ffh	; 4732
; 14, _ _: PROCESS 15; SAME 103,106; PROCESS 12; GT 98,8; SKIP 1
	defb 04bh,00fh,04ch,067h,06ah,04bh,00ch,00eh,062h,008h,074h,001h,0ffh	; 473b
; 14, _ _: ADD 103,103; ADD 105,103; MINUS 103,1; COPYFF @103,103; WINDOW 1; EXTERN 0,0; PROCESS 12; DONE
	defb 047h,067h,067h,047h,069h,067h,032h,067h,001h,0fdh,067h,067h,04eh,001h,03dh,000h	; 4748
	defb 000h,04bh,00ch,016h,0ffh	; 4758
; 14, _ _: PROCESS 12; LET 111,1; NOTEQ @102,255; SKIP 250
	defb 04bh,00ch,033h,06fh,001h,0cfh,066h,0ffh,074h,0fah,0ffh	; 475d
; 14, _ _: REDO
	defb 06ch,0ffh	; 4768

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,003h,047h	; 476a
; _ _
	defb 0ffh,0ffh,00eh,047h	; 476e
; _ _
	defb 0ffh,0ffh,01fh,047h	; 4772
; _ _
	defb 0ffh,0ffh,032h,047h	; 4776
; _ _
	defb 0ffh,0ffh,03bh,047h	; 477a
; _ _
	defb 0ffh,0ffh,048h,047h	; 477e
; _ _
	defb 0ffh,0ffh,05dh,047h	; 4782
; _ _
	defb 0ffh,0ffh,068h,047h	; 4786
; fin del proceso 14
	defb 000h,000h	; 478a
; 15, _ _: PLUS 111,14
	defb 031h,06fh,00eh,0ffh	; 478c
; 15, _ _: SET 107; PROCESS 11
	defb 02fh,06bh,04bh,00bh,0ffh	; 4790
; 15, _ _: PROCESS 16; ISNDONE; SKIP 255
	defb 04bh,010h,073h,074h,0ffh,0ffh	; 4795
; 15, _ _: CLEAR 107; PROCESS 11; WINDOW 1
	defb 030h,06bh,04bh,00bh,04eh,001h,0ffh	; 479b
; 15, _ _: EQ 60,113; GT 111,15; MINUS 111,1; SKIP 252
	defb 00dh,03ch,071h,00eh,06fh,00fh,032h,06fh,001h,074h,0fch,0ffh	; 47a2
; 15, _ _: EQ 60,113; COPYFF 99,111; SKIP 251
	defb 00dh,03ch,071h,07dh,063h,06fh,074h,0fbh,0ffh	; 47ae
; 15, _ _: EQ 60,97; SMALLER 111,99; PLUS 111,1; SKIP 250
	defb 00dh,03ch,061h,071h,06fh,063h,031h,06fh,001h,074h,0fah,0ffh	; 47b7
; 15, _ _: EQ 60,97; LET 111,15; SKIP 249
	defb 00dh,03ch,061h,033h,06fh,00fh,074h,0f9h,0ffh	; 47c3
; 15, _ _: EQ 60,13; MINUS 111,14; COPYFF 111,103; SKIP 7
	defb 00dh,03ch,00dh,032h,06fh,00eh,07dh,06fh,067h,074h,007h,0ffh	; 47cc
; 15, _ _: ZERO 110; EQ 60,105; WINDOW 1; TAB 1; SYSMESS 75; SYSMESS 75; SYSMESS 75; SYSMESS 75; PROCESS 12; SET 86; RESTART
	defb 00bh,06eh,00dh,03ch,069h,04eh,001h,076h,001h,036h,04bh,036h,04bh,036h,04bh,036h	; 47d8
	defb 04bh,04bh,00ch,02fh,056h,075h,0ffh	; 47e8
; 15, _ _: EQ 60,112; GT 98,8; COPYFF 106,103; SKIP 6
	defb 00dh,03ch,070h,00eh,062h,008h,07dh,06ah,067h,074h,006h,0ffh	; 47ef
; 15, _ _: GT 60,47; LT 60,58; COPYFF 60,61; CLEAR 60; PLUS 61,10; EQ 61,58; LET 61,68
	defb 00eh,03ch,02fh,00fh,03ch,03ah,07dh,03ch,03dh,030h,03ch,031h,03dh,00ah,00dh,03dh	; 47fb
	defb 03ah,033h,03dh,044h,0ffh	; 480b
; 15, _ _: NOTZERO 60; SKIP 244
	defb 00ch,03ch,074h,0f4h,0ffh	; 4810
; 15, _ _: LT 61,59; SKIP 243
	defb 00fh,03dh,03bh,074h,0f3h,0ffh	; 4815
; 15, _ _: GT 61,68; SKIP 242
	defb 00eh,03dh,044h,074h,0f2h,0ffh	; 481b
; 15, _ _: COPYFF 61,103; MINUS 103,58
	defb 07dh,03dh,067h,032h,067h,03ah,0ffh	; 4821
; 15, _ _: BIGGER 103,106; SKIP 240
	defb 070h,067h,06ah,074h,0f0h,0ffh	; 4828
; 15, _ _: COPYFF 103,111; PLUS 111,14; SET 107
	defb 07dh,067h,06fh,031h,06fh,00eh,02fh,06bh,0ffh	; 482e
; 15, _ _: SAME 103,106; GT 98,8; DONE
	defb 04ch,067h,06ah,00eh,062h,008h,016h,0ffh	; 4837
; 15, _ _: PROCESS 11; CLEAR 112; CLEAR 110; WINDOW 1; ZERO 100; SYSMESS @3; SPACE
	defb 04bh,00bh,030h,070h,030h,06eh,04eh,001h,00bh,064h,0b6h,003h,039h,0ffh	; 483f
; 15, SACAR _: SET 112
	defb 02fh,070h,0ffh	; 484d
; 15, METER _: SET 112
	defb 02fh,070h,0ffh	; 4850
; 15, USAR _: EQ 3,128; AT 35; ZERO 140; SET 112
	defb 00dh,003h,080h,000h,023h,00bh,08ch,02fh,070h,0ffh	; 4853
; 15, _ _: NOTZERO 100; SYSMESS @3; NOTZERO 112; CLEAR 112; SPACE; DONE
	defb 00ch,064h,0b6h,003h,00ch,070h,030h,070h,039h,016h,0ffh	; 485d
; 15, _ _: NOTZERO 100; NEWLINE
	defb 00ch,064h,034h,0ffh	; 4868

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,08ch,047h	; 486c
; _ _
	defb 0ffh,0ffh,090h,047h	; 4870
; _ _
	defb 0ffh,0ffh,095h,047h	; 4874
; _ _
	defb 0ffh,0ffh,09bh,047h	; 4878
; _ _
	defb 0ffh,0ffh,0a2h,047h	; 487c
; _ _
	defb 0ffh,0ffh,0aeh,047h	; 4880
; _ _
	defb 0ffh,0ffh,0b7h,047h	; 4884
; _ _
	defb 0ffh,0ffh,0c3h,047h	; 4888
; _ _
	defb 0ffh,0ffh,0cch,047h	; 488c
; _ _
	defb 0ffh,0ffh,0d8h,047h	; 4890
; _ _
	defb 0ffh,0ffh,0efh,047h	; 4894
; _ _
	defb 0ffh,0ffh,0fbh,047h	; 4898
; _ _
	defb 0ffh,0ffh,010h,048h	; 489c
; _ _
	defb 0ffh,0ffh,015h,048h	; 48a0
; _ _
	defb 0ffh,0ffh,01bh,048h	; 48a4
; _ _
	defb 0ffh,0ffh,021h,048h	; 48a8
; _ _
	defb 0ffh,0ffh,028h,048h	; 48ac
; _ _
	defb 0ffh,0ffh,02eh,048h	; 48b0
; _ _
	defb 0ffh,0ffh,037h,048h	; 48b4
; _ _
	defb 0ffh,0ffh,03fh,048h	; 48b8
; SACAR _
	defb 042h,0ffh,04dh,048h	; 48bc
; METER _
	defb 041h,0ffh,050h,048h	; 48c0
; USAR _
	defb 039h,0ffh,053h,048h	; 48c4
; _ _
	defb 0ffh,0ffh,05dh,048h	; 48c8
; _ _
	defb 0ffh,0ffh,068h,048h	; 48cc
; fin del proceso 15
	defb 000h,000h	; 48d0
; 16, _ _: INKEY; SKIP 1
	defb 06fh,074h,001h,0ffh	; 48d2
; 16, _ _: NOTDONE
	defb 067h,0ffh	; 48d6
; 16, _ _: BORDER 0
	defb 043h,000h,0ffh	; 48d8
; 16, _ _: EQ 60,81; LET 60,113; DONE
	defb 00dh,03ch,051h,033h,03ch,071h,016h,0ffh	; 48db
; 16, _ _: EQ 60,65; LET 60,97; DONE
	defb 00dh,03ch,041h,033h,03ch,061h,016h,0ffh	; 48e3
; 16, _ _: EQ 60,73; LET 60,105; DONE
	defb 00dh,03ch,049h,033h,03ch,069h,016h,0ffh	; 48eb
; 16, _ _: EQ 60,79; LET 60,111; DONE
	defb 00dh,03ch,04fh,033h,03ch,06fh,016h,0ffh	; 48f3
; 16, _ _: EQ 60,80; LET 60,112
	defb 00dh,03ch,050h,033h,03ch,070h,0ffh	; 48fb
; 16, _ _: EQ 60,109; LET 60,13
	defb 00dh,03ch,06dh,033h,03ch,00dh,0ffh	; 4902
; 16, _ _: EQ 60,77; LET 60,13
	defb 00dh,03ch,04dh,033h,03ch,00dh,0ffh	; 4909
; 16, _ _: EQ 60,32; LET 60,13
	defb 00dh,03ch,020h,033h,03ch,00dh,0ffh	; 4910

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,0d2h,048h	; 4917
; _ _
	defb 0ffh,0ffh,0d6h,048h	; 491b
; _ _
	defb 0ffh,0ffh,0d8h,048h	; 491f
; _ _
	defb 0ffh,0ffh,0dbh,048h	; 4923
; _ _
	defb 0ffh,0ffh,0e3h,048h	; 4927
; _ _
	defb 0ffh,0ffh,0ebh,048h	; 492b
; _ _
	defb 0ffh,0ffh,0f3h,048h	; 492f
; _ _
	defb 0ffh,0ffh,0fbh,048h	; 4933
; _ _
	defb 0ffh,0ffh,002h,049h	; 4937
; _ _
	defb 0ffh,0ffh,009h,049h	; 493b
; _ _
	defb 0ffh,0ffh,010h,049h	; 493f
; fin del proceso 16
	defb 000h,000h	; 4943
; 17, _ _: CLEAR 120; DOALL @114; WHATO; NOTEQ 119,255; HASNAT 119; DONE
	defb 030h,078h,0d5h,072h,064h,04fh,077h,0ffh,03bh,077h,016h,0ffh	; 4945
; 17, _ _: PLUS 120,1
	defb 031h,078h,001h,0ffh	; 4951

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,045h,049h	; 4955
; _ _
	defb 0ffh,0ffh,051h,049h	; 4959
; fin del proceso 17
	defb 000h,000h	; 495d
; 18, _ _: SYSMESS 17; DPRINT 31; SYSMESS 20; ANYKEY; CLS; NEWLINE; SYSMESS 2; LET 3,111; CLEAR 128; LET 129,1; CLEAR 100; PROCESS 9; LET 111,1; SET
; 110; PROCESS 14; NOTZERO 103; NEWLINE; QUIT; EXIT 0
	defb 036h,011h,01bh,01fh,036h,014h,018h,01dh,034h,036h,002h,033h,003h,06fh,030h,080h	; 495f
	defb 033h,081h,001h,030h,064h,04bh,009h,033h,06fh,001h,02fh,06eh,04bh,00eh,00ch,067h	; 496f
	defb 034h,014h,06eh,000h,0ffh	; 497f
; 18, _ _: GOTO 0; RESTART
	defb 025h,000h,075h,0ffh	; 4984

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,05fh,049h	; 4988
; _ _
	defb 0ffh,0ffh,084h,049h	; 498c
; fin del proceso 18
	defb 000h,000h	; 4990
; 19, _ _: RANDOM 145; MINUS 145,1
	defb 05fh,091h,032h,091h,001h,0ffh	; 4992
; 19, _ _: BIGGER 145,2; SUB 2,145; SKIP 255
	defb 070h,091h,002h,048h,002h,091h,074h,0ffh,0ffh	; 4998

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,092h,049h	; 49a1
; _ _
	defb 0ffh,0ffh,098h,049h	; 49a5
; fin del proceso 19
	defb 000h,000h	; 49a9
; 20, _ _: NOTZERO 254; DONE
	defb 00ch,0feh,016h,0ffh	; 49ab
; 20, _ _: WINDOW 7; WINAT 0,0; WINSIZE 30,60; CLS; LET 42,2; SYSMESS 6; NEWTEXT; PARSE 0; REDO
	defb 04eh,007h,052h,000h,000h,06bh,01eh,03ch,01dh,033h,02ah,002h,036h,006h,05ch,049h	; 49af
	defb 000h,06ch,0ffh	; 49bf
; 20, FIN _: QUIT; EXIT 0
	defb 014h,06eh,000h,0ffh	; 49c2
; 20, FIN _: REDO
	defb 06ch,0ffh	; 49c6
; 20, CANES VENAT: CLS; SET 254; DONE
	defb 01dh,02fh,0feh,016h,0ffh	; 49c8
; 20, _ _: REDO
	defb 06ch,0ffh	; 49cd

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ _
	defb 0ffh,0ffh,0abh,049h	; 49cf
; _ _
	defb 0ffh,0ffh,0afh,049h	; 49d3
; FIN _
	defb 04ah,0ffh,0c2h,049h	; 49d7
; FIN _
	defb 04ah,0ffh,0c6h,049h	; 49db
; CANES VENAT
	defb 0c8h,0c9h,0c8h,049h	; 49df
; _ _
	defb 0ffh,0ffh,0cdh,049h	; 49e3
; fin del proceso 20
	defb 000h,000h	; 49e7
; 21, _ _: LET 111,1; CLEAR 98; NOTAT 42; EQ 180,255; NOTEQ 92,2; NOTEQ 92,4; NOTEQ 33,52; CLEAR 100; PROCESS 12; MESSAGE 90; DONE
	defb 033h,06fh,001h,030h,062h,001h,02ah,00dh,0b4h,0ffh,04fh,05ch,002h,04fh,05ch,004h	; 49e9
	defb 04fh,021h,034h,030h,064h,04bh,00ch,026h,05ah,016h,0ffh	; 49f9
; 21, COGER _: EQ 92,1; CLEAR 100; PROCESS 12; MESSAGE 10; DONE
	defb 00dh,05ch,001h,030h,064h,04bh,00ch,026h,00ah,016h,0ffh	; 4a04
; 21, COGER _: COPYFF 38,114; SET 121; PROCESS 6; ISNDONE; SYSMESS 55; SYSMESS 52; DONE
	defb 07dh,026h,072h,02fh,079h,04bh,006h,073h,036h,037h,036h,034h,016h,0ffh	; 4a0f
; 21, COGER TODO: AT 18; SYNONYM 59,87
	defb 000h,012h,024h,03bh,057h,0ffh	; 4a1d
; 21, COGER CABLE: COPYFF 38,2; PROCESS 32
	defb 07dh,026h,002h,04bh,020h,0ffh	; 4a23
; 21, COGER TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 4a29
; 21, COGER _: HASAT 2; SYSMESS 8; SYSMESS 66; DONE
	defb 03ah,002h,036h,008h,036h,042h,016h,0ffh	; 4a2c
; 21, COGER _: WHATO; GT 51,15; LT 51,19; NOTEQ 92,2; MESSAGE 92; DONE
	defb 064h,00eh,033h,00fh,00fh,033h,013h,04fh,05ch,002h,026h,05ch,016h,0ffh	; 4a34
; 21, COGER _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 4a42
; 21, DEJAR _: LET 114,254; LET 119,5; SET 121; PROCESS 6; ISNDONE; SYSMESS 55; SYSMESS 53; DONE
	defb 033h,072h,0feh,033h,077h,005h,02fh,079h,04bh,006h,073h,036h,037h,036h,035h,016h	; 4a45
	defb 0ffh	; 4a55
; 21, DEJAR TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4a56
; 21, DEJAR _: WHATO; HASNAT 5; DONE
	defb 064h,03bh,005h,016h,0ffh	; 4a59
; 21, DEJAR _: GT 51,15; LT 51,19; AUTOD; MESSAGE 85; ATGT 27; MESSAGE 86; DONE
	defb 00eh,033h,00fh,00fh,033h,013h,020h,026h,055h,002h,01bh,026h,056h,016h,0ffh	; 4a5e
; 21, DEJAR _: GT 51,15; LT 51,19; MESSAGE 87; DESTROY @51; DONE
	defb 00eh,033h,00fh,00fh,033h,013h,026h,057h,0abh,033h,016h,0ffh	; 4a6d
; 21, DEJAR DESTO: EQ 92,3; MESSAGE 11; DONE
	defb 00dh,05ch,003h,026h,00bh,016h,0ffh	; 4a79
; 21, DEJAR _: AT 7; SYSMESS 26; PUTO 13; DONE
	defb 000h,007h,036h,01ah,066h,00dh,016h,0ffh	; 4a80
; 21, DEJAR _: AT 23; SYSMESS 26; PUTO 34; DONE
	defb 000h,017h,036h,01ah,066h,022h,016h,0ffh	; 4a88
; 21, DEJAR _: AUTOD; DONE
	defb 020h,016h,0ffh	; 4a90
; 21, PONER _: LET 114,254; LET 119,5; SET 121; PROCESS 6; ISNDONE; SYSMESS 55; SYSMESS 28; DONE
	defb 033h,072h,0feh,033h,077h,005h,02fh,079h,04bh,006h,073h,036h,037h,036h,01ch,016h	; 4a93
	defb 0ffh	; 4aa3
; 21, PONER TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4aa4
; 21, PONER _: AUTOW; DONE
	defb 021h,016h,0ffh	; 4aa7
; 21, QUITA _: LET 114,253; SET 121; PROCESS 6; ISNDONE; SYSMESS 55; SYSMESS 29; DONE
	defb 033h,072h,0fdh,02fh,079h,04bh,006h,073h,036h,037h,036h,01dh,016h,0ffh	; 4aaa
; 21, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 4ab8
; 21, QUITA _: AUTOR; DONE
	defb 022h,016h,0ffh	; 4abb
; 21, SACAR _: LET 114,249; LET 119,31; PROCESS 6; ISNDONE; NEWLINE; SYSMESS 64; DONE
	defb 033h,072h,0f9h,033h,077h,01fh,04bh,006h,073h,034h,036h,040h,016h,0ffh	; 4abe
; 21, SACAR _: COPYFF 51,126; COPYFF 51,114; PROCESS 17; NOTZERO 120; SET 109; SET 121; PROCESS 6; NEWLINE
	defb 07dh,033h,07eh,07dh,033h,072h,04bh,011h,00ch,078h,02fh,06dh,02fh,079h,04bh,006h	; 4acc
	defb 034h,0ffh	; 4adc
; 21, SACAR _: ZERO 120; SYSMESS 55; SYSMESS 45; DONE
	defb 00bh,078h,036h,037h,036h,02dh,016h,0ffh	; 4ade
; 21, SACAR TODO: DOALL @126
	defb 0d5h,07eh,0ffh	; 4ae6
; 21, SACAR _: AUTOT @126; DONE
	defb 0e9h,07eh,016h,0ffh	; 4ae9
; 21, USAR _: AT 26; PLACE 15,254
	defb 000h,01ah,02eh,00fh,0feh,0ffh	; 4aed
; 21, USAR _: AT 34; PLACE 23,254; EQ 87,34; PLACE 24,254
	defb 000h,022h,02eh,017h,0feh,00dh,057h,022h,02eh,018h,0feh,0ffh	; 4af3
; 21, USAR _: AT 27; PLACE 21,254
	defb 000h,01bh,02eh,015h,0feh,0ffh	; 4aff
; 21, USAR _: ATGT 27; ATLT 33; PLACE 22,254
	defb 002h,01bh,003h,021h,02eh,016h,0feh,0ffh	; 4b05
; 21, USAR _: LET 114,254; PROCESS 6; ISNDONE; NEWLINE; SYSMESS 70; DONE
	defb 033h,072h,0feh,04bh,006h,073h,034h,036h,046h,016h,0ffh	; 4b0d
; 21, USAR _: BORDER 0
	defb 043h,000h,0ffh	; 4b18
; 21, USAR LASER: NOTEQ 92,2; SYSMESS 18; DONE
	defb 04fh,05ch,002h,036h,012h,016h,0ffh	; 4b1b
; 21, USAR DESTO: NOTEQ 92,3; SYSMESS 18; DONE
	defb 04fh,05ch,003h,036h,012h,016h,0ffh	; 4b22
; 21, USAR PSYCH: AT @141; ISAT 38,252; MESSAGE 2; SET 146; CREATE 38; DONE
	defb 080h,08dh,037h,026h,0fch,026h,002h,02fh,092h,02ch,026h,016h,0ffh	; 4b29
; 21, USAR PSYCH: AT 19; CLS; MESSAGE 130; PAUSE 200; ZERO 142; LET 2,24; SET 142; SAME 170,162; LET 170,24; SKIP 1
	defb 000h,013h,01dh,026h,082h,023h,0c8h,00bh,08eh,033h,002h,018h,02fh,08eh,04ch,0aah	; 4b36
	defb 0a2h,033h,0aah,018h,074h,001h,0ffh	; 4b46
; 21, USAR PSYCH: AT 19; LET 2,18; CLEAR 142; SAME 170,162; LET 170,18
	defb 000h,013h,033h,002h,012h,030h,08eh,04ch,0aah,0a2h,033h,0aah,012h,0ffh	; 4b4d
; 21, USAR PSYCH: AT 19; GOTO @2; RESTART
	defb 000h,013h,0a5h,002h,075h,0ffh	; 4b5b
; 21, USAR PSYCH: AT 27; ZERO 147; MESSAGE 3; SET 147; DONE
	defb 000h,01bh,00bh,093h,026h,003h,02fh,093h,016h,0ffh	; 4b61
; 21, USAR PSYCH: AT 35; ZERO 148; SET 148; LET 2,3; PROCESS 19; MINUS 145,1; PLUS 145,1; COPYFF 145,143
	defb 000h,023h,00bh,094h,02fh,094h,033h,002h,003h,04bh,013h,032h,091h,001h,031h,091h	; 4b6b
	defb 001h,07dh,091h,08fh,0ffh	; 4b7b
; 21, USAR PSYCH: AT 35; MES 100; LET 2,100; ADD 143,2; MES @2; SYSMESS 20; DONE
	defb 000h,023h,04dh,064h,033h,002h,064h,047h,08fh,002h,0cdh,002h,036h,014h,016h,0ffh	; 4b80
; 21, USAR PSYCH: AT 41; ISAT 30,252; CREATE 30; LET 88,41; MESSAGE 141; DONE
	defb 000h,029h,037h,01eh,0fch,02ch,01eh,033h,058h,029h,026h,08dh,016h,0ffh	; 4b90
; 21, USAR PSYCH: MESSAGE 1; DONE
	defb 026h,001h,016h,0ffh	; 4b9e
; 21, USAR VOZ: AT 35; NOTZERO 140; MESSAGE 11; DONE
	defb 000h,023h,00ch,08ch,026h,00bh,016h,0ffh	; 4ba2
; 21, USAR VOZ: AT 35; ZERO 140; LET 128,1; LET 129,4; LET 3,161; LET 111,1; SET 100; PROCESS 9; PROCESS 14; MESSAGE 98; MESSAGE 105; SET 140; NOTSAME
; 103,143; LET 137,128; PAUSE 50; MESSAGE 106; COPYFF 38,2; PROCESS 32
	defb 000h,023h,00bh,08ch,033h,080h,001h,033h,081h,004h,033h,003h,0a1h,033h,06fh,001h	; 4baa
	defb 02fh,064h,04bh,009h,04bh,00eh,026h,062h,026h,069h,02fh,08ch,050h,067h,08fh,033h	; 4bba
	defb 089h,080h,023h,032h,026h,06ah,07dh,026h,002h,04bh,020h,0ffh	; 4bca
; 21, USAR VOZ: AT 35; DONE
	defb 000h,023h,016h,0ffh	; 4bd6
; 21, USAR VOZ: MESSAGE 98
	defb 026h,062h,0ffh	; 4bda
; 21, USAR VOZ: MESSAGE 99; DONE
	defb 026h,063h,016h,0ffh	; 4bdd
; 21, USAR ELAST: MES 118; NOTAT 26; NOTAT 25; MES 119; MESSAGE 122; DONE
	defb 04dh,076h,001h,01ah,001h,019h,04dh,077h,026h,07ah,016h,0ffh	; 4be1
; 21, USAR ELAST: EQ 151,255; MES 119; MESSAGE 122; DONE
	defb 00dh,097h,0ffh,04dh,077h,026h,07ah,016h,0ffh	; 4bed
; 21, USAR ELAST: MES 120; LET 151,253; AT 25; MES 121
	defb 04dh,078h,033h,097h,0fdh,000h,019h,04dh,079h,0ffh	; 4bf6
; 21, USAR ELAST: MESSAGE 122; SYNONYM 57,75
	defb 026h,07ah,024h,039h,04bh,0ffh	; 4c00
; 21, USAR BOTON: NOTZERO 151; PLACE 15,26; NOTEQ 151,255; MESSAGE 124; LET 2,26; PROCESS 32; DONE
	defb 00ch,097h,02eh,00fh,01ah,04fh,097h,0ffh,026h,07ch,033h,002h,01ah,04bh,020h,016h	; 4c06
	defb 0ffh	; 4c16
; 21, USAR BOTON: MESSAGE 21; DONE
	defb 026h,015h,016h,0ffh	; 4c17
; 21, USAR MAQUI: NOTEQ 92,4; SYSMESS 18; DONE
	defb 04fh,05ch,004h,036h,012h,016h,0ffh	; 4c1b
; 21, USAR MAQUI: ZERO 144; LET 144,29; MESSAGE 15; DONE
	defb 00bh,090h,033h,090h,01dh,026h,00fh,016h,0ffh	; 4c22
; 21, USAR MAQUI: EQ 144,32; LET 144,1; MESSAGE 19; DONE
	defb 00dh,090h,020h,033h,090h,001h,026h,013h,016h,0ffh	; 4c2b
; 21, USAR MAQUI: EQ 144,1; MESSAGE 20; DONE
	defb 00dh,090h,001h,026h,014h,016h,0ffh	; 4c35
; 21, USAR MAQUI: PLUS 144,1; COPYFF 144,2; PLUS 2,15; MINUS 2,29; MESSAGE @2; DONE
	defb 031h,090h,001h,07dh,090h,002h,031h,002h,00fh,032h,002h,01dh,0a6h,002h,016h,0ffh	; 4c3c
; 21, USAR BEAME: LT 144,2; MESSAGE 21; DONE
	defb 00fh,090h,002h,026h,015h,016h,0ffh	; 4c4c
; 21, USAR BEAME: NOTAT 28; EXTERN 1,0; PAUSE 50; GOTO 28; RESTART
	defb 001h,01ch,03dh,001h,000h,023h,032h,025h,01ch,075h,0ffh	; 4c53
; 21, USAR BEAME: GOTO @144; EXTERN 1,0; RESTART
	defb 0a5h,090h,03dh,001h,000h,075h,0ffh	; 4c5e
; 21, USAR INTER: EQ 92,2; MESSAGE 113; SET 149; DONE
	defb 00dh,05ch,002h,026h,071h,02fh,095h,016h,0ffh	; 4c65
; 21, USAR TERMI: EQ 92,4; PROCESS 34; DONE
	defb 00dh,05ch,004h,04bh,022h,016h,0ffh	; 4c6e
; 21, USAR DESTO: AT 41; PRESENT 30; NOTEQ 154,255; PROCESS 37; DONE
	defb 000h,029h,004h,01eh,04fh,09ah,0ffh,04bh,025h,016h,0ffh	; 4c75
; 21, USAR LASER: AT 41; ZERO 138; MESSAGE 149; DONE
	defb 000h,029h,00bh,08ah,026h,095h,016h,0ffh	; 4c80
; 21, USAR LASER: AT 41; NOTZERO 150; MESSAGE 152; LET 159,2; LET 2,41; PROCESS 32; DONE
	defb 000h,029h,00ch,096h,026h,098h,033h,09fh,002h,033h,002h,029h,04bh,020h,016h,0ffh	; 4c88
; 21, USAR LASER: AT 41; MESSAGE 150; DONE
	defb 000h,029h,026h,096h,016h,0ffh	; 4c98
; 21, USAR _: SYSMESS 18; DONE
	defb 036h,012h,016h,0ffh	; 4c9e
; 21, METER _: LET 114,249; LET 119,31; PROCESS 6; ISNDONE; NEWLINE; SYSMESS 5; DONE
	defb 033h,072h,0f9h,033h,077h,01fh,04bh,006h,073h,034h,036h,005h,016h,0ffh	; 4ca2
; 21, METER CUBIC: ZERO 138; NEWLINE; SYSMESS 63; DONE
	defb 00bh,08ah,034h,036h,03fh,016h,0ffh	; 4cb0
; 21, METER _: CLEAR 127; HASAT 0; SET 127
	defb 030h,07fh,03ah,000h,02fh,07fh,0ffh	; 4cb7
; 21, METER _: COPYFF 51,126; LET 114,254; PROCESS 17; NOTZERO 120; SET 109; SET 121; PROCESS 6; NEWLINE
	defb 07dh,033h,07eh,033h,072h,0feh,04bh,011h,00ch,078h,02fh,06dh,02fh,079h,04bh,006h	; 4cbe
	defb 034h,0ffh	; 4cce
; 21, METER _: ZERO 120; SYSMESS 65; DONE
	defb 00bh,078h,036h,041h,016h,0ffh	; 4cd0
; 21, METER TODO: DOALL 254
	defb 055h,0feh,0ffh	; 4cd6
; 21, METER _: HASNAT 1; NOTZERO 127; SYSMESS 72; SETCO @126; SYSMESS 73; DONE
	defb 03bh,001h,00ch,07fh,036h,048h,0b8h,07eh,036h,049h,016h,0ffh	; 4cd9
; 21, METER _: SAME 51,126; SYSMESS 8; SYSMESS 54; DONE
	defb 04ch,033h,07eh,036h,008h,036h,036h,016h,0ffh	; 4ce5
; 21, METER _: CLEAR 2; AUTOP @126; SET 2; ZERO 126; WHATO; MESSAGE 154; PUTO 1
	defb 030h,002h,0e8h,07eh,02fh,002h,00bh,07eh,064h,026h,09ah,066h,001h,0ffh	; 4cee
; 21, METER _: NOTZERO 2; DONE
	defb 00ch,002h,016h,0ffh	; 4cfc
; 21, ABRIR _: LET 114,249; LET 119,3
	defb 033h,072h,0f9h,033h,077h,003h,0ffh	; 4d00
; 21, ABRIR _: PROCESS 25; DESTROY 26; PROCESS 6; ISNDONE; NEWLINE; SYSMESS 8; SYSMESS 34; DONE
	defb 04bh,019h,02bh,01ah,04bh,006h,073h,034h,036h,008h,036h,022h,016h,0ffh	; 4d07
; 21, ABRIR PANEL: NOTEQ 92,1; NOTEQ 92,3; MESSAGE 7; PAUSE 100; MESSAGE 8; GOTO 34; RESTART
	defb 04fh,05ch,001h,04fh,05ch,003h,026h,007h,023h,064h,026h,008h,025h,022h,075h,0ffh	; 4d15
; 21, ABRIR PANEL: MESSAGE 6; DONE
	defb 026h,006h,016h,0ffh	; 4d25
; 21, ABRIR ACCES: ZERO 133; SET 133; MESSAGE 4; DONE
	defb 00bh,085h,02fh,085h,026h,004h,016h,0ffh	; 4d29
; 21, ABRIR COMP2: AT 18; SYNONYM 61,101
	defb 000h,012h,024h,03dh,065h,0ffh	; 4d31
; 21, ABRIR COMP2: AT 24; NOTZERO 135; SYSMESS 62; DONE
	defb 000h,018h,00ch,087h,036h,03eh,016h,0ffh	; 4d37
; 21, ABRIR COMP2: SET 135; MESSAGE 4; NOTZERO 151; NOTEQ 151,255; LET 151,254; MESSAGE 124; COPYFF 38,2; PROCESS 32
	defb 02fh,087h,026h,004h,00ch,097h,04fh,097h,0ffh,033h,097h,0feh,026h,07ch,07dh,026h	; 4d3f
	defb 002h,04bh,020h,0ffh	; 4d4f
; 21, ABRIR COMP2: AT 24; DONE
	defb 000h,018h,016h,0ffh	; 4d53
; 21, ABRIR COMPU: ZERO 134; SET 134; MESSAGE 4; DONE
	defb 00bh,086h,02fh,086h,026h,004h,016h,0ffh	; 4d57
; 21, ABRIR TRAMP: SYNONYM 61,103
	defb 024h,03dh,067h,0ffh	; 4d5f
; 21, ABRIR PUERT: SYNONYM 61,103
	defb 024h,03dh,067h,0ffh	; 4d63
; 21, ABRIR TAPA: MESSAGE 146; DONE
	defb 026h,092h,016h,0ffh	; 4d67
; 21, ABRIR _: SYSMESS 62; DONE
	defb 036h,03eh,016h,0ffh	; 4d6b
; 21, CERRA _: LET 114,249; LET 119,3; PROCESS 25; PROCESS 6; ISNDONE; NEWLINE; SYSMESS 8; SYSMESS 67; DONE
	defb 033h,072h,0f9h,033h,077h,003h,04bh,019h,04bh,006h,073h,034h,036h,008h,036h,043h	; 4d6f
	defb 016h,0ffh	; 4d7f
; 21, CERRA ACCES: NOTZERO 133; CLEAR 133; MESSAGE 5; DONE
	defb 00ch,085h,030h,085h,026h,005h,016h,0ffh	; 4d81
; 21, CERRA COMPU: NOTZERO 134; CLEAR 134; MESSAGE 5; DONE
	defb 00ch,086h,030h,086h,026h,005h,016h,0ffh	; 4d89
; 21, CERRA COMP2: NOTZERO 135; CLEAR 135; MESSAGE 5; DONE
	defb 00ch,087h,030h,087h,026h,005h,016h,0ffh	; 4d91
; 21, CERRA TRAMP: SYNONYM 62,103
	defb 024h,03eh,067h,0ffh	; 4d99
; 21, CERRA PUERT: SYNONYM 62,103
	defb 024h,03eh,067h,0ffh	; 4d9d
; 21, CERRA TAPA: MESSAGE 146; DONE
	defb 026h,092h,016h,0ffh	; 4da1
; 21, CERRA AGUJE: EQ 152,255; SYSMESS 62; DONE
	defb 00dh,098h,0ffh,036h,03eh,016h,0ffh	; 4da5
; 21, CERRA AGUJE: EQ 92,3; MESSAGE 83; DONE
	defb 00dh,05ch,003h,026h,053h,016h,0ffh	; 4dac
; 21, CERRA AGUJE: EQ 92,1; MESSAGE 84; SET 152; DONE
	defb 00dh,05ch,001h,026h,054h,02fh,098h,016h,0ffh	; 4db3
; 21, CERRA _: SYSMESS 62; DONE
	defb 036h,03eh,016h,0ffh	; 4dbc
; 21, EXAMI _: PROCESS 22; DONE
	defb 04bh,016h,016h,0ffh	; 4dc0
; 21, ALMAC _: LET 128,50; LET 129,52; LET 3,113; NOTZERO 252; LET 129,53
	defb 033h,080h,032h,033h,081h,034h,033h,003h,071h,00ch,0fch,033h,081h,035h,0ffh	; 4dc4
; 21, ALMAC _: SET 100; PROCESS 9; LET 111,2; PROCESS 14; COPYFF 103,34
	defb 02fh,064h,04bh,009h,033h,06fh,002h,04bh,00eh,07dh,067h,022h,0ffh	; 4dd3
; 21, ALMAC RAMSA: RAMSAVE; SET 252; SYSMESS 15; ANYKEY; LET 60,105; RESTART
	defb 03eh,02fh,0fch,036h,00fh,018h,033h,03ch,069h,075h,0ffh	; 4de0
; 21, ALMAC SAVEC: SAVE 1; LET 60,105; RESTART
	defb 019h,001h,033h,03ch,069h,075h,0ffh	; 4deb
; 21, ALMAC LOADC: ZERO 252; LOAD 1; CLEAR 252
	defb 00bh,0fch,01ah,001h,030h,0fch,0ffh	; 4df2
; 21, ALMAC LOADC: NOTZERO 252; LOAD 1; SET 252
	defb 00ch,0fch,01ah,001h,02fh,0fch,0ffh	; 4df9
; 21, ALMAC RAMLO: RAMLOAD 251
	defb 03fh,0fbh,0ffh	; 4e00
; 21, ALMAC _: RESTART
	defb 075h,0ffh	; 4e03
; 21, SALID _: PROCESS 23; DONE
	defb 04bh,017h,016h,0ffh	; 4e05
; 21, FIN _: LET 3,110; CLEAR 128; LET 129,2; SET 100; PROCESS 9; LET 111,1; PROCESS 14; EQ 103,1; GOTO 0; RESTART
	defb 033h,003h,06eh,030h,080h,033h,081h,002h,02fh,064h,04bh,009h,033h,06fh,001h,04bh	; 4e09
	defb 00eh,00dh,067h,001h,025h,000h,075h,0ffh	; 4e19
; 21, FIN _: NOTZERO 103; QUIT; EXIT 0
	defb 00ch,067h,014h,06eh,000h,0ffh	; 4e21
; 21, FIN _: LET 60,105; RESTART
	defb 033h,03ch,069h,075h,0ffh	; 4e27
; 21, JUGAD _: SYSMESS 17; DPRINT 31; SYSMESS 20; DONE
	defb 036h,011h,01bh,01fh,036h,014h,016h,0ffh	; 4e2c
; 21, _ _: CLEAR 100; PROCESS 12; NEWLINE
	defb 030h,064h,04bh,00ch,034h,0ffh	; 4e34
; 21, MIRAR _: LET 60,105; RESTART
	defb 033h,03ch,069h,075h,0ffh	; 4e3a
; 21, INVEN _: DESTROY 8; DESTROY 11; DESTROY 12; ZERO 1; SYSMESS 10
	defb 02bh,008h,02bh,00bh,02bh,00ch,00bh,001h,036h,00ah,0ffh	; 4e3f
; 21, INVEN _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 4e4a
; 21, INVEN _: PLACE 8,43; PLACE 11,45; PLACE 12,46; NOTEQ 92,2; COPYFF 92,2; PLUS 2,42; LET 3,254; PROCESS 30
	defb 02eh,008h,02bh,02eh,00bh,02dh,02eh,00ch,02eh,04fh,05ch,002h,07dh,05ch,002h,031h	; 4e51
	defb 002h,02ah,033h,003h,0feh,04bh,01eh,0ffh	; 4e61
; 21, INVEN _: DONE
	defb 016h,0ffh	; 4e69
; 21, LEGIO _: MES 0; DONE
	defb 04dh,000h,016h,0ffh	; 4e6b
; 21, ESPER _: LET 2,175; ADD 92,2; SET @2; OK
	defb 033h,002h,0afh,047h,05ch,002h,0afh,002h,017h,0ffh	; 4e6f
; 21, ESCUC _: SYSMESS 68; DONE
	defb 036h,044h,016h,0ffh	; 4e79
; 21, CORTO _: COPYFF 92,3; ADD 92,92; ADD 92,92; LET 2,156; ADD 92,2; COPYBF @2,1; PLUS 2,1; COPYBF @2,37; PLUS 2,1; COPYBF @2,38; PLUS 2,1; COPYBF @2,52;
; PLUS 3,42; LET 2,254; PROCESS 30; GOTO 42; SET 86; RESTART
	defb 07dh,05ch,003h,047h,05ch,05ch,047h,05ch,05ch,033h,002h,09ch,047h,05ch,002h,0feh	; 4e7d
	defb 002h,001h,031h,002h,001h,0feh,002h,025h,031h,002h,001h,0feh,002h,026h,031h,002h	; 4e8d
	defb 001h,0feh,002h,034h,031h,003h,02ah,033h,002h,0feh,04bh,01eh,025h,02ah,02fh,056h	; 4e9d
	defb 075h,0ffh	; 4ead
; 21, _ _: SYSMESS 8; SYSMESS 54
	defb 036h,008h,036h,036h,0ffh	; 4eaf

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,0e9h,049h	; 4eb4
; COGER _
	defb 03bh,0ffh,004h,04ah	; 4eb8
; COGER _
	defb 03bh,0ffh,00fh,04ah	; 4ebc
; COGER TODO
	defb 03bh,031h,01dh,04ah	; 4ec0
; COGER CABLE
	defb 03bh,057h,023h,04ah	; 4ec4
; COGER TODO
	defb 03bh,031h,029h,04ah	; 4ec8
; COGER _
	defb 03bh,0ffh,02ch,04ah	; 4ecc
; COGER _
	defb 03bh,0ffh,034h,04ah	; 4ed0
; COGER _
	defb 03bh,0ffh,042h,04ah	; 4ed4
; DEJAR _
	defb 03ch,0ffh,045h,04ah	; 4ed8
; DEJAR TODO
	defb 03ch,031h,056h,04ah	; 4edc
; DEJAR _
	defb 03ch,0ffh,059h,04ah	; 4ee0
; DEJAR _
	defb 03ch,0ffh,05eh,04ah	; 4ee4
; DEJAR _
	defb 03ch,0ffh,06dh,04ah	; 4ee8
; DEJAR DESTO
	defb 03ch,046h,079h,04ah	; 4eec
; DEJAR _
	defb 03ch,0ffh,080h,04ah	; 4ef0
; DEJAR _
	defb 03ch,0ffh,088h,04ah	; 4ef4
; DEJAR _
	defb 03ch,0ffh,090h,04ah	; 4ef8
; PONER _
	defb 03fh,0ffh,093h,04ah	; 4efc
; PONER TODO
	defb 03fh,031h,0a4h,04ah	; 4f00
; PONER _
	defb 03fh,0ffh,0a7h,04ah	; 4f04
; QUITA _
	defb 040h,0ffh,0aah,04ah	; 4f08
; QUITA TODO
	defb 040h,031h,0b8h,04ah	; 4f0c
; QUITA _
	defb 040h,0ffh,0bbh,04ah	; 4f10
; SACAR _
	defb 042h,0ffh,0beh,04ah	; 4f14
; SACAR _
	defb 042h,0ffh,0cch,04ah	; 4f18
; SACAR _
	defb 042h,0ffh,0deh,04ah	; 4f1c
; SACAR TODO
	defb 042h,031h,0e6h,04ah	; 4f20
; SACAR _
	defb 042h,0ffh,0e9h,04ah	; 4f24
; USAR _
	defb 039h,0ffh,0edh,04ah	; 4f28
; USAR _
	defb 039h,0ffh,0f3h,04ah	; 4f2c
; USAR _
	defb 039h,0ffh,0ffh,04ah	; 4f30
; USAR _
	defb 039h,0ffh,005h,04bh	; 4f34
; USAR _
	defb 039h,0ffh,00dh,04bh	; 4f38
; USAR _
	defb 039h,0ffh,018h,04bh	; 4f3c
; USAR LASER
	defb 039h,045h,01bh,04bh	; 4f40
; USAR DESTO
	defb 039h,046h,022h,04bh	; 4f44
; USAR PSYCH
	defb 039h,044h,029h,04bh	; 4f48
; USAR PSYCH
	defb 039h,044h,036h,04bh	; 4f4c
; USAR PSYCH
	defb 039h,044h,04dh,04bh	; 4f50
; USAR PSYCH
	defb 039h,044h,05bh,04bh	; 4f54
; USAR PSYCH
	defb 039h,044h,061h,04bh	; 4f58
; USAR PSYCH
	defb 039h,044h,06bh,04bh	; 4f5c
; USAR PSYCH
	defb 039h,044h,080h,04bh	; 4f60
; USAR PSYCH
	defb 039h,044h,090h,04bh	; 4f64
; USAR PSYCH
	defb 039h,044h,09eh,04bh	; 4f68
; USAR VOZ
	defb 039h,047h,0a2h,04bh	; 4f6c
; USAR VOZ
	defb 039h,047h,0aah,04bh	; 4f70
; USAR VOZ
	defb 039h,047h,0d6h,04bh	; 4f74
; USAR VOZ
	defb 039h,047h,0dah,04bh	; 4f78
; USAR VOZ
	defb 039h,047h,0ddh,04bh	; 4f7c
; USAR ELAST
	defb 039h,04ah,0e1h,04bh	; 4f80
; USAR ELAST
	defb 039h,04ah,0edh,04bh	; 4f84
; USAR ELAST
	defb 039h,04ah,0f6h,04bh	; 4f88
; USAR ELAST
	defb 039h,04ah,000h,04ch	; 4f8c
; USAR BOTON
	defb 039h,04bh,006h,04ch	; 4f90
; USAR BOTON
	defb 039h,04bh,017h,04ch	; 4f94
; USAR MAQUI
	defb 039h,051h,01bh,04ch	; 4f98
; USAR MAQUI
	defb 039h,051h,022h,04ch	; 4f9c
; USAR MAQUI
	defb 039h,051h,02bh,04ch	; 4fa0
; USAR MAQUI
	defb 039h,051h,035h,04ch	; 4fa4
; USAR MAQUI
	defb 039h,051h,03ch,04ch	; 4fa8
; USAR BEAME
	defb 039h,052h,04ch,04ch	; 4fac
; USAR BEAME
	defb 039h,052h,053h,04ch	; 4fb0
; USAR BEAME
	defb 039h,052h,05eh,04ch	; 4fb4
; USAR INTER
	defb 039h,054h,065h,04ch	; 4fb8
; USAR TERMI
	defb 039h,053h,06eh,04ch	; 4fbc
; USAR DESTO
	defb 039h,046h,075h,04ch	; 4fc0
; USAR LASER
	defb 039h,045h,080h,04ch	; 4fc4
; USAR LASER
	defb 039h,045h,088h,04ch	; 4fc8
; USAR LASER
	defb 039h,045h,098h,04ch	; 4fcc
; USAR _
	defb 039h,0ffh,09eh,04ch	; 4fd0
; METER _
	defb 041h,0ffh,0a2h,04ch	; 4fd4
; METER CUBIC
	defb 041h,03ch,0b0h,04ch	; 4fd8
; METER _
	defb 041h,0ffh,0b7h,04ch	; 4fdc
; METER _
	defb 041h,0ffh,0beh,04ch	; 4fe0
; METER _
	defb 041h,0ffh,0d0h,04ch	; 4fe4
; METER TODO
	defb 041h,031h,0d6h,04ch	; 4fe8
; METER _
	defb 041h,0ffh,0d9h,04ch	; 4fec
; METER _
	defb 041h,0ffh,0e5h,04ch	; 4ff0
; METER _
	defb 041h,0ffh,0eeh,04ch	; 4ff4
; METER _
	defb 041h,0ffh,0fch,04ch	; 4ff8
; ABRIR _
	defb 03dh,0ffh,000h,04dh	; 4ffc
; ABRIR _
	defb 03dh,0ffh,007h,04dh	; 5000
; ABRIR PANEL
	defb 03dh,05bh,015h,04dh	; 5004
; ABRIR PANEL
	defb 03dh,05bh,025h,04dh	; 5008
; ABRIR ACCES
	defb 03dh,062h,029h,04dh	; 500c
; ABRIR COMP2
	defb 03dh,064h,031h,04dh	; 5010
; ABRIR COMP2
	defb 03dh,064h,037h,04dh	; 5014
; ABRIR COMP2
	defb 03dh,064h,03fh,04dh	; 5018
; ABRIR COMP2
	defb 03dh,064h,053h,04dh	; 501c
; ABRIR COMPU
	defb 03dh,063h,057h,04dh	; 5020
; ABRIR TRAMP
	defb 03dh,066h,05fh,04dh	; 5024
; ABRIR PUERT
	defb 03dh,065h,063h,04dh	; 5028
; ABRIR TAPA
	defb 03dh,067h,067h,04dh	; 502c
; ABRIR _
	defb 03dh,0ffh,06bh,04dh	; 5030
; CERRA _
	defb 03eh,0ffh,06fh,04dh	; 5034
; CERRA ACCES
	defb 03eh,062h,081h,04dh	; 5038
; CERRA COMPU
	defb 03eh,063h,089h,04dh	; 503c
; CERRA COMP2
	defb 03eh,064h,091h,04dh	; 5040
; CERRA TRAMP
	defb 03eh,066h,099h,04dh	; 5044
; CERRA PUERT
	defb 03eh,065h,09dh,04dh	; 5048
; CERRA TAPA
	defb 03eh,067h,0a1h,04dh	; 504c
; CERRA AGUJE
	defb 03eh,056h,0a5h,04dh	; 5050
; CERRA AGUJE
	defb 03eh,056h,0ach,04dh	; 5054
; CERRA AGUJE
	defb 03eh,056h,0b3h,04dh	; 5058
; CERRA _
	defb 03eh,0ffh,0bch,04dh	; 505c
; EXAMI _
	defb 03ah,0ffh,0c0h,04dh	; 5060
; ALMAC _
	defb 047h,0ffh,0c4h,04dh	; 5064
; ALMAC _
	defb 047h,0ffh,0d3h,04dh	; 5068
; ALMAC RAMSA
	defb 047h,033h,0e0h,04dh	; 506c
; ALMAC SAVEC
	defb 047h,032h,0ebh,04dh	; 5070
; ALMAC LOADC
	defb 047h,034h,0f2h,04dh	; 5074
; ALMAC LOADC
	defb 047h,034h,0f9h,04dh	; 5078
; ALMAC RAMLO
	defb 047h,035h,000h,04eh	; 507c
; ALMAC _
	defb 047h,0ffh,003h,04eh	; 5080
; SALID _
	defb 033h,0ffh,005h,04eh	; 5084
; FIN _
	defb 04ah,0ffh,009h,04eh	; 5088
; FIN _
	defb 04ah,0ffh,021h,04eh	; 508c
; FIN _
	defb 04ah,0ffh,027h,04eh	; 5090
; JUGAD _
	defb 048h,0ffh,02ch,04eh	; 5094
; _ _
	defb 0ffh,0ffh,034h,04eh	; 5098
; MIRAR _
	defb 036h,0ffh,03ah,04eh	; 509c
; INVEN _
	defb 038h,0ffh,03fh,04eh	; 50a0
; INVEN _
	defb 038h,0ffh,04ah,04eh	; 50a4
; INVEN _
	defb 038h,0ffh,051h,04eh	; 50a8
; INVEN _
	defb 038h,0ffh,069h,04eh	; 50ac
; LEGIO _
	defb 049h,0ffh,06bh,04eh	; 50b0
; ESPER _
	defb 035h,0ffh,06fh,04eh	; 50b4
; ESCUC _
	defb 037h,0ffh,079h,04eh	; 50b8
; CORTO _
	defb 034h,0ffh,07dh,04eh	; 50bc
; _ _
	defb 0ffh,0ffh,0afh,04eh	; 50c0
; fin del proceso 21
	defb 000h,000h	; 50c4
; 22, _ _: LET 2,193; CLEAR 98; SET @2; PROCESS 25; LET 114,249; LET 119,5; PROCESS 6; ISNDONE; NEWLINE; PROCESS 26; MESSAGE 13; DONE
	defb 033h,002h,0c1h,030h,062h,0afh,002h,04bh,019h,033h,072h,0f9h,033h,077h,005h,04bh	; 50c6
	defb 006h,073h,034h,04bh,01ah,026h,00dh,016h,0ffh	; 50d6
; 22, _ _: PROCESS 26; COPYFF 103,128; PLUS 128,26; MESSAGE @128; WHATO; SET 130; LET 131,50; HASNAT 4; LET 131,49
	defb 04bh,01ah,07dh,067h,080h,031h,080h,01ah,0a6h,080h,064h,02fh,082h,033h,083h,032h	; 50df
	defb 03bh,004h,033h,083h,031h,0ffh	; 50ef
; 22, _ AGUJE: SKIP 4
	defb 074h,004h,0ffh	; 50f5
; 22, _ _: WHATO; HASNAT 3; SKIP 3
	defb 064h,03bh,003h,074h,003h,0ffh	; 50f8
; 22, _ _: LET 2,95; ADD 51,2; HASAT 6; LET 3,63; NOTZERO @2; LET 3,35
	defb 033h,002h,05fh,047h,033h,002h,03ah,006h,033h,003h,03fh,08ch,002h,033h,003h,023h	; 50fe
	defb 0ffh	; 510e
; 22, _ _: HASNAT 6; LET 3,13; NOTZERO @2; LET 3,71
	defb 03bh,006h,033h,003h,00dh,08ch,002h,033h,003h,047h,0ffh	; 510f
; 22, _ _: SYSMESS @3
	defb 0b6h,003h,0ffh	; 511a
; 22, _ ESPE1: NOTZERO 140; MES 108; LET 2,100; ADD 143,2; MES @2; MES 109
	defb 00ch,08ch,04dh,06ch,033h,002h,064h,047h,08fh,002h,0cdh,002h,04dh,06dh,0ffh	; 511d
; 22, _ MAQUI: EQ 92,4; MESSAGE 14
	defb 00dh,05ch,004h,026h,00eh,0ffh	; 512c
; 22, _ TERMI: LET 87,34; CREATE 24; EQ 92,4; MESSAGE 111
	defb 033h,057h,022h,02ch,018h,00dh,05ch,004h,026h,06fh,0ffh	; 5132
; 22, _ INTER: EQ 92,2; MESSAGE 110
	defb 00dh,05ch,002h,026h,06eh,0ffh	; 513d
; 22, _ CIERR: EQ 92,3; MESSAGE 142
	defb 00dh,05ch,003h,026h,08eh,0ffh	; 5143
; 22, _ _: NOTWORN @51; HASAT 23; SYSMESS 23
	defb 087h,033h,03ah,017h,036h,017h,0ffh	; 5149
; 22, _ _: HASAT 31; NOTZERO 130; COPYFF 51,114; PROCESS 17; NOTZERO 120; SYSMESS @131; LISTAT @114
	defb 03ah,01fh,00ch,082h,07dh,033h,072h,04bh,011h,00ch,078h,0b6h,083h,0cah,072h,0ffh	; 5150

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,0c6h,050h	; 5160
; _ _
	defb 0ffh,0ffh,0dfh,050h	; 5164
; _ AGUJE
	defb 0ffh,056h,0f5h,050h	; 5168
; _ _
	defb 0ffh,0ffh,0f8h,050h	; 516c
; _ _
	defb 0ffh,0ffh,0feh,050h	; 5170
; _ _
	defb 0ffh,0ffh,00fh,051h	; 5174
; _ _
	defb 0ffh,0ffh,01ah,051h	; 5178
; _ ESPE1
	defb 0ffh,058h,01dh,051h	; 517c
; _ MAQUI
	defb 0ffh,051h,02ch,051h	; 5180
; _ TERMI
	defb 0ffh,053h,032h,051h	; 5184
; _ INTER
	defb 0ffh,054h,03dh,051h	; 5188
; _ CIERR
	defb 0ffh,05ah,043h,051h	; 518c
; _ _
	defb 0ffh,0ffh,049h,051h	; 5190
; _ _
	defb 0ffh,0ffh,050h,051h	; 5194
; fin del proceso 22
	defb 000h,000h	; 5198
; 23, _ _: LET 33,1; LET 3,0; LET 2,193
	defb 033h,021h,001h,033h,003h,000h,033h,002h,0c1h,0ffh	; 519a
; 23, _ _: COPYFF 38,116; PROCESS 24; ISNDONE; MOVE 116; LET 97,160; ADD 33,97; COPYBF @2,97; PLUS 2,1; COPYBF @2,33; PLUS 2,1; PLUS 3,1
	defb 07dh,026h,074h,04bh,018h,073h,06ah,074h,033h,061h,0a0h,047h,021h,061h,0feh,002h	; 51a4
	defb 061h,031h,002h,001h,0feh,002h,021h,031h,002h,001h,031h,003h,001h,0ffh	; 51b4
; 23, _ _: PLUS 33,1; LT 33,12; SKIP 254
	defb 031h,021h,001h,00fh,021h,00ch,074h,0feh,0ffh	; 51c2
; 23, _ _: ZERO 3; PROCESS 12; NEWLINE; SYSMESS 7; DONE
	defb 00bh,003h,04bh,00ch,034h,036h,007h,016h,0ffh	; 51cb
; 23, _ _: SET @2; SET 100; COPYFF 3,98; LET 111,1; PROCESS 14; COPYFF 103,33
	defb 0afh,002h,02fh,064h,07dh,003h,062h,033h,06fh,001h,04bh,00eh,07dh,067h,021h,0ffh	; 51d4
; 23, _ _: PRESENT 33; SETCO 33; MESSAGE 9; DONE
	defb 004h,021h,038h,021h,026h,009h,016h,0ffh	; 51e4
; 23, _ _: AT 19; MESSAGE 129; DONE
	defb 000h,013h,026h,081h,016h,0ffh	; 51ec
; 23, SUBIR _: AT 11; GOTO @141
	defb 000h,00bh,0a5h,08dh,0ffh	; 51f2
; 23, BAJAR _: AT 7; EQ 92,3; NOTZERO 152; LT 152,127; MESSAGE 82; DONE
	defb 000h,007h,00dh,05ch,003h,00ch,098h,00fh,098h,07fh,026h,052h,016h,0ffh	; 51f7
; 23, VOLAR _: AT 13; EQ 92,3; EQ 152,255; MESSAGE 11; DONE
	defb 000h,00dh,00dh,05ch,003h,00dh,098h,0ffh,026h,00bh,016h,0ffh	; 5205
; 23, _ _: COPYFF 38,116; MOVE 38; LET 2,162; LET 3,176; PROCESS 27
	defb 07dh,026h,074h,06ah,026h,033h,002h,0a2h,033h,003h,0b0h,04bh,01bh,0ffh	; 5211
; 23, _ _: RESTART
	defb 075h,0ffh	; 521f

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; _ _
	defb 0ffh,0ffh,09ah,051h	; 5221
; _ _
	defb 0ffh,0ffh,0a4h,051h	; 5225
; _ _
	defb 0ffh,0ffh,0c2h,051h	; 5229
; _ _
	defb 0ffh,0ffh,0cbh,051h	; 522d
; _ _
	defb 0ffh,0ffh,0d4h,051h	; 5231
; _ _
	defb 0ffh,0ffh,0e4h,051h	; 5235
; _ _
	defb 0ffh,0ffh,0ech,051h	; 5239
; SUBIR _
	defb 008h,0ffh,0f2h,051h	; 523d
; BAJAR _
	defb 007h,0ffh,0f7h,051h	; 5241
; VOLAR _
	defb 00bh,0ffh,005h,052h	; 5245
; _ _
	defb 0ffh,0ffh,011h,052h	; 5249
; _ _
	defb 0ffh,0ffh,01fh,052h	; 524d
; fin del proceso 23
	defb 000h,000h	; 5251
; 24, VOLAR _: NOTEQ 92,1; NOTEQ 92,3; DONE
	defb 04fh,05ch,001h,04fh,05ch,003h,016h,0ffh	; 5253
; 24, VOLAR _: AT 33; ZERO 137; DONE
	defb 000h,021h,00bh,089h,016h,0ffh	; 525b
; 24, SUBIR _: AT 18; NOTEQ 92,1; NOTEQ 92,3; DONE
	defb 000h,012h,04fh,05ch,001h,04fh,05ch,003h,016h,0ffh	; 5261
; 24, SUBIR _: AT 18; ZERO 139; DONE
	defb 000h,012h,00bh,08bh,016h,0ffh	; 526b
; 24, BAJAR _: AT 14; ZERO 139; DONE
	defb 000h,00eh,00bh,08bh,016h,0ffh	; 5271
; 24, BAJAR _: AT 35; ZERO 137; DONE
	defb 000h,023h,00bh,089h,016h,0ffh	; 5277
; 24, ESPEJ _: ZERO 140; DONE
	defb 00bh,08ch,016h,0ffh	; 527d
; 24, O _: AT 34; ZERO 136; DONE
	defb 000h,022h,00bh,088h,016h,0ffh	; 5281
; 24, E _: AT 38; ZERO 136; DONE
	defb 000h,026h,00bh,088h,016h,0ffh	; 5287
; 24, BAJAR _: NOTZERO 90; NOTAT @141; DONE
	defb 00ch,05ah,081h,08dh,016h,0ffh	; 528d
; 24, BAJAR _: AT @141; ZERO 133; DONE
	defb 080h,08dh,00bh,085h,016h,0ffh	; 5293
; 24, SUBIR _: AT 11; ZERO 133; DONE
	defb 000h,00bh,00bh,085h,016h,0ffh	; 5299
; 24, ENTRA _: AT 11; ZERO 134; DONE
	defb 000h,00bh,00bh,086h,016h,0ffh	; 529f
; 24, SALIR _: AT 12; ZERO 134; DONE
	defb 000h,00ch,00bh,086h,016h,0ffh	; 52a5
; 24, SUBIR _: AT 18; NOTZERO 151; DONE
	defb 000h,012h,00ch,097h,016h,0ffh	; 52ab
; 24, E _: AT 18; ZERO 135; DONE
	defb 000h,012h,00bh,087h,016h,0ffh	; 52b1
; 24, O _: AT 24; ZERO 135; DONE
	defb 000h,018h,00bh,087h,016h,0ffh	; 52b7
; 24, MAPA _: ZERO 147; DONE
	defb 00bh,093h,016h,0ffh	; 52bd

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; VOLAR _
	defb 00bh,0ffh,053h,052h	; 52c1
; VOLAR _
	defb 00bh,0ffh,05bh,052h	; 52c5
; SUBIR _
	defb 008h,0ffh,061h,052h	; 52c9
; SUBIR _
	defb 008h,0ffh,06bh,052h	; 52cd
; BAJAR _
	defb 007h,0ffh,071h,052h	; 52d1
; BAJAR _
	defb 007h,0ffh,077h,052h	; 52d5
; ESPEJ _
	defb 00ah,0ffh,07dh,052h	; 52d9
; O _
	defb 004h,0ffh,081h,052h	; 52dd
; E _
	defb 003h,0ffh,087h,052h	; 52e1
; BAJAR _
	defb 007h,0ffh,08dh,052h	; 52e5
; BAJAR _
	defb 007h,0ffh,093h,052h	; 52e9
; SUBIR _
	defb 008h,0ffh,099h,052h	; 52ed
; ENTRA _
	defb 005h,0ffh,09fh,052h	; 52f1
; SALIR _
	defb 006h,0ffh,0a5h,052h	; 52f5
; SUBIR _
	defb 008h,0ffh,0abh,052h	; 52f9
; E _
	defb 003h,0ffh,0b1h,052h	; 52fd
; O _
	defb 004h,0ffh,0b7h,052h	; 5301
; MAPA _
	defb 009h,0ffh,0bdh,052h	; 5305
; fin del proceso 24
	defb 000h,000h	; 5309
; 25, _ _: AT @141; NOTZERO 146; CREATE 38
	defb 080h,08dh,00ch,092h,02ch,026h,0ffh	; 530b
; 25, _ _: AT 11; CREATE 38; CREATE 39
	defb 000h,00bh,02ch,026h,02ch,027h,0ffh	; 5312
; 25, _ _: AT 12; CREATE 39
	defb 000h,00ch,02ch,027h,0ffh	; 5319
; 25, _ _: ATGT 17; NOTAT 19; NOTAT 23; ATLT 25; CREATE 40
	defb 002h,011h,001h,013h,001h,017h,003h,019h,02ch,028h,0ffh	; 531e
; 25, _ _: ATGT 32; ATLT 36; NOTAT 34; CREATE 42
	defb 002h,020h,003h,024h,001h,022h,02ch,02ah,0ffh	; 5329
; 25, _ _: AT 34; CREATE 41
	defb 000h,022h,02ch,029h,0ffh	; 5332
; 25, _ _: AT 38; CREATE 41
	defb 000h,026h,02ch,029h,0ffh	; 5337

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,00bh,053h	; 533c
; _ _
	defb 0ffh,0ffh,012h,053h	; 5340
; _ _
	defb 0ffh,0ffh,019h,053h	; 5344
; _ _
	defb 0ffh,0ffh,01eh,053h	; 5348
; _ _
	defb 0ffh,0ffh,029h,053h	; 534c
; _ _
	defb 0ffh,0ffh,032h,053h	; 5350
; _ _
	defb 0ffh,0ffh,037h,053h	; 5354
; fin del proceso 25
	defb 000h,000h	; 5358
; 26, _ _: DESTROY 38; DESTROY 39; DESTROY 40; DESTROY 42; DESTROY 41
	defb 02bh,026h,02bh,027h,02bh,028h,02bh,02ah,02bh,029h,0ffh	; 535a

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; _ _
	defb 0ffh,0ffh,05ah,053h	; 5365
; fin del proceso 26
	defb 000h,000h	; 5369
; 27, SUBIR _: AT 14; SYNONYM 11,255
	defb 000h,00eh,024h,00bh,0ffh,0ffh	; 536b
; 27, VOLAR _: EQ 2,166; PLUS 2,4; PLUS 3,1
	defb 00dh,002h,0a6h,031h,002h,004h,031h,003h,001h,0ffh	; 5371
; 27, VOLAR _: EQ 2,174; DONE
	defb 00dh,002h,0aeh,016h,0ffh	; 537b
; 27, _ _: SAME @2,116; ZERO @3; MOVE @2
	defb 0cch,002h,074h,08bh,003h,0eah,002h,0ffh	; 5380
; 27, _ _: NOTEQ 2,174; PLUS 2,4; PLUS 3,1; REDO
	defb 04fh,002h,0aeh,031h,002h,004h,031h,003h,001h,06ch,0ffh	; 5388

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; SUBIR _
	defb 008h,0ffh,06bh,053h	; 5393
; VOLAR _
	defb 00bh,0ffh,071h,053h	; 5397
; VOLAR _
	defb 00bh,0ffh,07bh,053h	; 539b
; _ _
	defb 0ffh,0ffh,080h,053h	; 539f
; _ _
	defb 0ffh,0ffh,088h,053h	; 53a3
; fin del proceso 27
	defb 000h,000h	; 53a7
; 28, _ _: NOTEQ 33,71; PROCESS 29
	defb 04fh,021h,047h,04bh,01dh,0ffh	; 53a9
; 28, _ _: WINDOW 4; CLS; WINDOW 3; LET 128,67; LET 129,74; LET 3,100; CLEAR 100; PROCESS 9; LET 111,1; SET 110; EQ 159,1; PROCESS 38
	defb 04eh,004h,01dh,04eh,003h,033h,080h,043h,033h,081h,04ah,033h,003h,064h,030h,064h	; 53af
	defb 04bh,009h,033h,06fh,001h,02fh,06eh,00dh,09fh,001h,04bh,026h,0ffh	; 53bf
; 28, _ _: WINDOW 1; NEWLINE; SYSMESS 2; PROCESS 14; COPYFF 103,33; GT 103,70; PROCESS 21; SKIP 254
	defb 04eh,001h,034h,036h,002h,04bh,00eh,07dh,067h,021h,00eh,067h,046h,04bh,015h,074h	; 53cc
	defb 0feh,0ffh	; 53dc
; 28, _ _: PROCESS 12; MINUS 103,66; COPYFF 103,92; COPYFF 103,2; PLUS 2,42; LET 3,254; PROCESS 30; ADD 103,103; ADD 103,103; LET 2,156; ADD 103,2;
; COPYFF @2,1; PLUS 2,1; COPYFF @2,37; PLUS 2,1; COPYFF @2,3; PLUS 2,1; COPYFF @2,52; SET 86; EQ 3,255; PROCESS 29; REDO
	defb 04bh,00ch,032h,067h,042h,07dh,067h,05ch,07dh,067h,002h,031h,002h,02ah,033h,003h	; 53de
	defb 0feh,04bh,01eh,047h,067h,067h,047h,067h,067h,033h,002h,09ch,047h,067h,002h,0fdh	; 53ee
	defb 002h,001h,031h,002h,001h,0fdh,002h,025h,031h,002h,001h,0fdh,002h,003h,031h,002h	; 53fe
	defb 001h,0fdh,002h,034h,02fh,056h,00dh,003h,0ffh,04bh,01dh,06ch,0ffh	; 540e
; 28, _ _: COPYFF 3,38; PROCESS 29; LET 2,46; ADD 92,2; WINDOW 4; PICTURE @2
	defb 07dh,003h,026h,04bh,01dh,033h,002h,02eh,047h,05ch,002h,04eh,004h,0d4h,002h,0ffh	; 541b
; 28, _ _: DISPLAY 0; RESTART
	defb 01ch,000h,075h,0ffh	; 542b

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,0a9h,053h	; 542f
; _ _
	defb 0ffh,0ffh,0afh,053h	; 5433
; _ _
	defb 0ffh,0ffh,0cch,053h	; 5437
; _ _
	defb 0ffh,0ffh,0deh,053h	; 543b
; _ _
	defb 0ffh,0ffh,01bh,054h	; 543f
; _ _
	defb 0ffh,0ffh,02bh,054h	; 5443
; fin del proceso 28
	defb 000h,000h	; 5447
; 29, _ _: WINDOW 4; CLS; LET 2,157; LET 84,3; CALL 86,63; SFX 15,6; SFX 15,8; SFX 247,7
	defb 04eh,004h,01dh,033h,002h,09dh,033h,054h,003h,065h,056h,03fh,012h,00fh,006h,012h	; 5449
	defb 00fh,008h,012h,0f7h,007h,0ffh	; 5459
; 29, _ _: COPYFF 2,3; LET 83,14; PRINTAT 0,0
	defb 07dh,002h,003h,033h,053h,00eh,063h,000h,000h,0ffh	; 545f
; 29, _ _: MES @3; SAVEAT; PLUS 3,1; GT 3,161; LET 3,157
	defb 0cdh,003h,061h,031h,003h,001h,00eh,003h,0a1h,033h,003h,09dh,0ffh	; 5469
; 29, _ _: MINUS 83,1; NOTZERO 83; SKIP 254
	defb 032h,053h,001h,00ch,053h,074h,0feh,0ffh	; 5476
; 29, _ _: NOTEQ 2,161; PLUS 2,1; SKIP 252
	defb 04fh,002h,0a1h,031h,002h,001h,074h,0fch,0ffh	; 547e
; 29, _ _: NOTZERO 84; MINUS 84,1; LET 2,157; SKIP 251
	defb 00ch,054h,032h,054h,001h,033h,002h,09dh,074h,0fbh,0ffh	; 5487
; 29, _ _: CLS; SFX 0,6; SFX 0,8; SFX 255,7; CALL 81,63
	defb 01dh,012h,000h,006h,012h,000h,008h,012h,0ffh,007h,065h,051h,03fh,0ffh	; 5492

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,049h,054h	; 54a0
; _ _
	defb 0ffh,0ffh,05fh,054h	; 54a4
; _ _
	defb 0ffh,0ffh,069h,054h	; 54a8
; _ _
	defb 0ffh,0ffh,076h,054h	; 54ac
; _ _
	defb 0ffh,0ffh,07eh,054h	; 54b0
; _ _
	defb 0ffh,0ffh,087h,054h	; 54b4
; _ _
	defb 0ffh,0ffh,092h,054h	; 54b8
; fin del proceso 29
	defb 000h,000h	; 54bc
; 30, _ _: DOALL @2; PUTO @3
	defb 0d5h,002h,0e6h,003h,0ffh	; 54be

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,0beh,054h	; 54c3
; fin del proceso 30
	defb 000h,000h	; 54c7
; 31, _ _: LET 2,193; LET 3,1; CLEAR 98; LET 94,162; LET 95,70
	defb 033h,002h,0c1h,033h,003h,001h,030h,062h,033h,05eh,0a2h,033h,05fh,046h,0ffh	; 54c9
; 31, _ _: NOTSAME 3,92; SAME @94,38; COPYBF @2,95; PLUS 2,1; PLUS 95,1; COPYBF @2,3; PLUS 2,1; PLUS 3,1; PLUS 94,4; PLUS 98,1; LT 3,5; SKIP 255
	defb 050h,003h,05ch,0cch,05eh,026h,0feh,002h,05fh,031h,002h,001h,031h,05fh,001h,0feh	; 54d8
	defb 002h,003h,031h,002h,001h,031h,003h,001h,031h,05eh,004h,031h,062h,001h,00fh,003h	; 54e8
	defb 005h,074h,0ffh,0ffh	; 54f8
; 31, _ _: PLUS 3,1; PLUS 95,1; PLUS 94,4; LT 3,5; SKIP 254
	defb 031h,003h,001h,031h,05fh,001h,031h,05eh,004h,00fh,003h,005h,074h,0feh,0ffh	; 54fc
; 31, _ _: SET @2
	defb 0afh,002h,0ffh	; 550b

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,0c9h,054h	; 550e
; _ _
	defb 0ffh,0ffh,0d8h,054h	; 5512
; _ _
	defb 0ffh,0ffh,0fch,054h	; 5516
; _ _
	defb 0ffh,0ffh,00bh,055h	; 551a
; fin del proceso 31
	defb 000h,000h	; 551e
; 32, _ _: COPYFF 2,84; LET 2,254; COPYFF 92,3; PLUS 3,42; PROCESS 30; COPYFF 84,2; LET 3,162; LET 83,34; LET 84,43
	defb 07dh,002h,054h,033h,002h,0feh,07dh,05ch,003h,031h,003h,02ah,04bh,01eh,07dh,054h	; 5520
	defb 002h,033h,003h,0a2h,033h,053h,022h,033h,054h,02bh,0ffh	; 5530
; 32, _ _: SAME @3,2; SET @3; SETCO @83; PUTO @2; PROCESS 33; AT 41; ZERO 159; MES 138
	defb 0cch,003h,002h,0afh,003h,0b8h,053h,0e6h,002h,04bh,021h,000h,029h,00bh,09fh,04dh	; 553b
	defb 08ah,0ffh	; 554b
; 32, _ _: NOTEQ 3,174; PLUS 3,4; PLUS 83,1; PLUS 84,1; SKIP 254
	defb 04fh,003h,0aeh,031h,003h,004h,031h,053h,001h,031h,054h,001h,074h,0feh,0ffh	; 554d
; 32, _ _: COPYFF 92,3; ADD 3,3; ADD 3,3; PLUS 3,158; EQ @3,255; MESSAGE 12; ANYKEY; GOTO 42; RESTART
	defb 07dh,05ch,003h,047h,003h,003h,047h,003h,003h,031h,003h,09eh,08dh,003h,0ffh,026h	; 555c
	defb 00ch,018h,025h,02ah,075h,0ffh	; 556c
; 32, _ _: COPYFF 92,2; PLUS 2,42; LET 3,254; PROCESS 30
	defb 07dh,05ch,002h,031h,002h,02ah,033h,003h,0feh,04bh,01eh,0ffh	; 5572

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,020h,055h	; 557e
; _ _
	defb 0ffh,0ffh,03bh,055h	; 5582
; _ _
	defb 0ffh,0ffh,04dh,055h	; 5586
; _ _
	defb 0ffh,0ffh,05ch,055h	; 558a
; _ _
	defb 0ffh,0ffh,072h,055h	; 558e
; fin del proceso 32
	defb 000h,000h	; 5592
; 33, _ _: DOALL @84; HASAT 5; PUTO @2; DONE
	defb 0d5h,054h,03ah,005h,0e6h,002h,016h,0ffh	; 5594
; 33, _ _: PUTO 252
	defb 066h,0fch,0ffh	; 559c

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,094h,055h	; 559f
; _ _
	defb 0ffh,0ffh,09ch,055h	; 55a3
; fin del proceso 33
	defb 000h,000h	; 55a7
; 34, USAR TERMI: ZERO 149; MESSAGE 112; DONE
	defb 00bh,095h,026h,070h,016h,0ffh	; 55a9
; 34, USAR TERMI: MESSAGE 114; CHANCE 20; SETCO 41; SYNONYM 61,101; NOTZERO 136; SYNONYM 62,101
	defb 026h,072h,00ah,014h,038h,029h,024h,03dh,065h,00ch,088h,024h,03eh,065h,0ffh	; 55af
; 34, USAR TERMI: MES 115; NOTEQ 137,128; CHANCE 30; SYNONYM 61,102; NOTZERO 137; SYNONYM 62,102
	defb 04dh,073h,04fh,089h,080h,00ah,01eh,024h,03dh,066h,00ch,089h,024h,03eh,066h,0ffh	; 55be
; 34, USAR TERMI: EQ 154,255; ZERO 138; MESSAGE 117; SET 138; LET 153,4
	defb 00dh,09ah,0ffh,00bh,08ah,026h,075h,02fh,08ah,033h,099h,004h,0ffh	; 55ce
; 34, _ TRAMP: MESSAGE 116; SET 137; EQ 33,62; CLEAR 137
	defb 026h,074h,02fh,089h,00dh,021h,03eh,030h,089h,0ffh	; 55db
; 34, ABRIR PUERT: MESSAGE 4; SET 136
	defb 026h,004h,02fh,088h,0ffh	; 55e5
; 34, CERRA PUERT: MESSAGE 5; CLEAR 136
	defb 026h,005h,030h,088h,0ffh	; 55ea

; ----- proceso 34: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_34:
; USAR TERMI
	defb 039h,053h,0a9h,055h	; 55ef
; USAR TERMI
	defb 039h,053h,0afh,055h	; 55f3
; USAR TERMI
	defb 039h,053h,0beh,055h	; 55f7
; USAR TERMI
	defb 039h,053h,0ceh,055h	; 55fb
; _ TRAMP
	defb 0ffh,066h,0dbh,055h	; 55ff
; ABRIR PUERT
	defb 03dh,065h,0e5h,055h	; 5603
; CERRA PUERT
	defb 03eh,065h,0eah,055h	; 5607
; fin del proceso 34
	defb 000h,000h	; 560b
; 35, _ _: ZERO 189; SKIP 3
	defb 00bh,0bdh,074h,003h,0ffh	; 560d
; 35, _ _: COPYFF 189,2; ADD 2,2; ADD 2,2; PLUS 2,158; NOTEQ @2,41; SKIP 2
	defb 07dh,0bdh,002h,047h,002h,002h,047h,002h,002h,031h,002h,09eh,0cfh,002h,029h,074h	; 5612
	defb 002h,0ffh	; 5622
; 35, _ _: MINUS 190,1; ZERO 190; LET @2,2; LET 2,2; PROCESS 32
	defb 032h,0beh,001h,00bh,0beh,0b3h,002h,002h,033h,002h,002h,04bh,020h,0ffh	; 5624
; 35, _ _: DONE
	defb 016h,0ffh	; 5632
; 35, _ _: LET 189,4
	defb 033h,0bdh,004h,0ffh	; 5634
; 35, _ _: COPYFF 189,2; ADD 2,2; ADD 2,2; PLUS 2,158; EQ @2,41; LET 190,3; DONE
	defb 07dh,0bdh,002h,047h,002h,002h,047h,002h,002h,031h,002h,09eh,08dh,002h,029h,033h	; 5638
	defb 0beh,003h,016h,0ffh	; 5648
; 35, _ _: NOTEQ 189,1; MINUS 189,1; SKIP 254
	defb 04fh,0bdh,001h,032h,0bdh,001h,074h,0feh,0ffh	; 564c
; 35, _ _: CLEAR 189; DONE
	defb 030h,0bdh,016h,0ffh	; 5655

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,00dh,056h	; 5659
; _ _
	defb 0ffh,0ffh,012h,056h	; 565d
; _ _
	defb 0ffh,0ffh,024h,056h	; 5661
; _ _
	defb 0ffh,0ffh,032h,056h	; 5665
; _ _
	defb 0ffh,0ffh,034h,056h	; 5669
; _ _
	defb 0ffh,0ffh,038h,056h	; 566d
; _ _
	defb 0ffh,0ffh,04ch,056h	; 5671
; _ _
	defb 0ffh,0ffh,055h,056h	; 5675
; fin del proceso 35
	defb 000h,000h	; 5679
; 36, _ _: LET 2,69; ADD 189,2; ZERO 190; MES 139; MES @2; MESSAGE 140; DONE
	defb 033h,002h,045h,047h,0bdh,002h,00bh,0beh,04dh,08bh,0cdh,002h,026h,08ch,016h,0ffh	; 567b
; 36, _ _: MES 135; SAME 189,92; MESSAGE 136; DONE
	defb 04dh,087h,04ch,0bdh,05ch,026h,088h,016h,0ffh	; 568b
; 36, _ _: MES 137; MES @2; SYSMESS 20
	defb 04dh,089h,0cdh,002h,036h,014h,0ffh	; 5694

; ----- proceso 36: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_36:
; _ _
	defb 0ffh,0ffh,07bh,056h	; 569b
; _ _
	defb 0ffh,0ffh,08bh,056h	; 569f
; _ _
	defb 0ffh,0ffh,094h,056h	; 56a3
; fin del proceso 36
	defb 000h,000h	; 56a7
; 37, _ _: LET 2,154; CLEAR 3
	defb 033h,002h,09ah,030h,003h,0ffh	; 56a9
; 37, USAR DESTO: ZERO @2; ZERO 3; LET @2,6; LET 3,128; MESSAGE 143
	defb 08bh,002h,00bh,003h,0b3h,002h,006h,033h,003h,080h,026h,08fh,0ffh	; 56af
; 37, USAR DESTO: ZERO @2; NOTZERO 3; SET 3
	defb 08bh,002h,00ch,003h,02fh,003h,0ffh	; 56bc
; 37, INVEN CUBIC: NOTZERO @2; MINUS @2,1; ZERO @2; EQ 92,3; AT 41; MESSAGE 144
	defb 08ch,002h,0b2h,002h,001h,08bh,002h,00dh,05ch,003h,000h,029h,026h,090h,0ffh	; 56c3
; 37, _ _: NOTEQ 2,158; PLUS 2,1; SKIP 252
	defb 04fh,002h,09eh,031h,002h,001h,074h,0fch,0ffh	; 56d2
; 37, USAR DESTO: EQ 3,128; MESSAGE 145; SET 154
	defb 00dh,003h,080h,026h,091h,02fh,09ah,0ffh	; 56db

; ----- proceso 37: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_37:
; _ _
	defb 0ffh,0ffh,0a9h,056h	; 56e3
; USAR DESTO
	defb 039h,046h,0afh,056h	; 56e7
; USAR DESTO
	defb 039h,046h,0bch,056h	; 56eb
; INVEN CUBIC
	defb 038h,03ch,0c3h,056h	; 56ef
; _ _
	defb 0ffh,0ffh,0d2h,056h	; 56f3
; USAR DESTO
	defb 039h,046h,0dbh,056h	; 56f7
; fin del proceso 37
	defb 000h,000h	; 56fb
; 38, _ _: WINDOW 1; MESSAGE 162; PAUSE 255
	defb 04eh,001h,026h,0a2h,023h,0ffh,0ffh	; 56fd
; 38, _ _: CLEAR 2; CLEAR 3
	defb 030h,002h,030h,003h,0ffh	; 5704
; 38, _ _: WINDOW 7; COPYFF 2,83; EQ 2,1; LET 83,7
	defb 04eh,007h,07dh,002h,053h,00dh,002h,001h,033h,053h,007h,0ffh	; 5709
; 38, _ _: EQ 2,7; LET 83,1
	defb 00dh,002h,007h,033h,053h,001h,0ffh	; 5715
; 38, _ _: PAUSE 1; CLS; PAPER @83; NOTEQ 2,7; PLUS 2,1; SKIP 253
	defb 023h,001h,01dh,0c1h,053h,04fh,002h,007h,031h,002h,001h,074h,0fdh,0ffh	; 571c
; 38, _ _: WINDOW 7; COPYFF 2,83; EQ 2,1; LET 83,7
	defb 04eh,007h,07dh,002h,053h,00dh,002h,001h,033h,053h,007h,0ffh	; 572a
; 38, _ _: EQ 2,7; LET 83,1
	defb 00dh,002h,007h,033h,053h,001h,0ffh	; 5736
; 38, _ _: PAPER @83; PAUSE 1; CLS; WINDOW 3; PAPER @83; INK 1; WINAT 12,0; WINSIZE 1,30; CENTRE; MES 163; BACKAT; NOTZERO 2; MINUS 2,1; SKIP 253
	defb 0c1h,053h,023h,001h,01dh,04eh,003h,0c1h,053h,042h,001h,052h,00ch,000h,06bh,001h	; 573d
	defb 01eh,06dh,04dh,0a3h,062h,00ch,002h,032h,002h,001h,074h,0fdh,0ffh	; 574d
; 38, _ _: ANYKEY; GOTO 0; RESTART
	defb 018h,025h,000h,075h,0ffh	; 575a

; ----- proceso 38: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_38:
; _ _
	defb 0ffh,0ffh,0fdh,056h	; 575f
; _ _
	defb 0ffh,0ffh,004h,057h	; 5763
; _ _
	defb 0ffh,0ffh,009h,057h	; 5767
; _ _
	defb 0ffh,0ffh,015h,057h	; 576b
; _ _
	defb 0ffh,0ffh,01ch,057h	; 576f
; _ _
	defb 0ffh,0ffh,02ah,057h	; 5773
; _ _
	defb 0ffh,0ffh,036h,057h	; 5777
; _ _
	defb 0ffh,0ffh,03dh,057h	; 577b
; _ _
	defb 0ffh,0ffh,05ah,057h	; 577f
; fin del proceso 38
	defb 000h,000h	; 5783

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 0409ah,0410fh,04172h,042a2h,04445h,044d8h,0456fh,045ebh	; 5785
	defw 04613h,0463fh,04654h,04684h,046a3h,046f1h,0476ah,0486ch	; 5795
	defw 04917h,04955h,04988h,049a1h,049cfh,04eb4h,05160h,05221h	; 57a5
	defw 052c1h,0533ch,05365h,05393h,0542fh,054a0h,054c3h,0550eh	; 57b5
	defw 0557eh,0559fh,055efh,05659h,0569bh,056e3h,0575fh	; 57c5
