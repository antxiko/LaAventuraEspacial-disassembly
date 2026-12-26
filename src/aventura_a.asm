; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - la base de datos de la primera parte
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
; cuantos hay: objetos 22, localidades 21, mensajes 149, mensajes del sistema 187 y procesos 46
	defb 016h,015h,095h,0bbh,02eh	; 0103
; donde esta: letras
	defw 00650h	; 0108
; donde esta: procesos
	defw 05183h	; 010a
; donde esta: textos de objetos
	defw 0333eh	; 010c
; donde esta: textos de localidades
	defw 037cdh	; 010e
; donde esta: textos de mensajes
	defw 03156h	; 0110
; donde esta: textos de sistema
	defw 00f36h	; 0112
; donde esta: conexiones
	defw 03818h	; 0114
; donde esta: vocabulario
	defw 004b9h	; 0116
; donde esta: donde
	defw 038b0h	; 0118
; donde esta: nombres
	defw 03842h	; 011a
; donde esta: pesos
	defw 0386eh	; 011c
; donde esta: extra
	defw 03884h	; 011e
; donde esta: el final
	defw 051dfh	; 0120

; ===== EL PROGRAMA DE SONIDO QUE VA DENTRO DE LA BASE DE DATOS (PRIMERA PARTE) =====
DATA_programa_sonido_a:
; es un programa: esta leido en src/sonido_a.asm
	defb 07bh,002h,000h,000h,03ch,001h,0a7h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; 0122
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
	defb 0c3h,08ah,002h,054h,05dh,013h,02bh,0edh,0b8h,0c1h,0c9h,010h,00fh,0ffh,0ffh,0ffh	; 0292
	defb 0ffh,0f5h,05fh,0fdh,0dfh,0feh,0efh,0fdh,0dfh,0f4h,04fh,0fdh,0dfh,0fdh,0dfh,0fch	; 02a2
	defb 0cfh,0f3h,03fh,0fch,0cfh,0fch,0cfh,0fbh,0bfh,0f2h,02fh,0fbh,0bfh,0fbh,0bfh,0f9h	; 02b2
	defb 09fh,0f1h,01fh,0f9h,09fh,0fah,0afh,0f8h,08fh,0f0h,00fh,0f8h,08fh,0f9h,09fh,0f7h	; 02c2
	defb 07eh,0efh,0ffh,0f7h,07fh,0f8h,08fh,0f6h,06eh,0eeh,0f0h,021h,01eh,0e1h,01fh,0ffh	; 02d2
	defb 0feh,0e1h,01fh,0ffh,0feh,0e4h,04fh,0ffh,0feh,0e7h,07fh,0ffh,0feh,0eah,0afh,0feh	; 02e2
	defb 0eeh,0edh,0dfh,0feh,0efh,0f0h,00fh,0feh,0eeh,0edh,0dfh,0feh,0eeh,0eah,0afh,0fdh	; 02f2
	defb 0deh,0e7h,07fh,0fdh,0deh,0e4h,04fh,0fdh,0deh,0e3h,03fh,0fch,0ceh,0e1h,01fh,0fch	; 0302
	defb 0ceh,0e3h,03fh,0fbh,0beh,0e7h,07fh,0fbh,0beh,0eah,0b0h,0fah,0aeh,0edh,0dfh,0fah	; 0312
	defb 0afh,0f0h,00fh,0f9h,09eh,0edh,0dfh,0f9h,09eh,0eah,0afh,0f8h,08eh,0e7h,07fh,0f8h	; 0322
	defb 08eh,0e4h,04fh,0f8h,08eh,0e1h,01fh,0f8h,08eh,0e4h,04fh,0f7h,07eh,0e7h,07fh,0f7h	; 0332
	defb 07eh,0eah,0afh,0f7h,07eh,0edh,0dfh,0f7h,07fh,0f0h,00fh,0f6h,06eh,0edh,0dfh,0f6h	; 0342
	defb 06eh,0eah,0afh,0f6h,06eh,0e7h,07fh,0f6h,06eh,0e4h,050h,0f5h,05eh,0e1h,01fh,0f5h	; 0352
	defb 050h,08ah,0a2h,020h,00fh,0f3h,039h,090h,00fh,0f1h,01bh,0bch,0cfh,0f2h,025h,05eh	; 0362
	defb 0efh,0f1h,012h,026h,06fh,0f2h,021h,013h,03fh,0f1h,019h,090h,00fh,0f1h,01ch,0c8h	; 0372
	defb 08fh,0f0h,00ch,0c8h,08fh,0f0h,006h,064h,04fh,0f0h,010h,0a4h,041h,01dh,0dfh,0f2h	; 0382
	defb 021h,01dh,0dfh,0f2h,021h,01eh,0ech,0c2h,021h,01eh,0ech,0c2h,021h,01eh,0ech,0c2h	; 0392
	defb 021h,01fh,0fbh,0b2h,021h,01fh,0fbh,0b2h,021h,01fh,0fbh,0b2h,022h,020h,00ah,0a2h	; 03a2
	defb 022h,020h,00ah,0a2h,022h,020h,00ah,0a2h,022h,020h,009h,092h,022h,021h,019h,092h	; 03b2
	defb 022h,021h,019h,092h,022h,021h,019h,092h,020h,00eh,0f0h,0f1h,010h,00eh,0ech,0c1h	; 03c2
	defb 010h,00eh,0ech,0c1h,010h,00fh,0fbh,0b1h,010h,00fh,0fbh,0b1h,010h,00fh,0fah,0a1h	; 03d2
	defb 011h,010h,00ah,0a1h,011h,010h,009h,091h,011h,010h,009h,091h,011h,010h,009h,091h	; 03e2
	defb 011h,011h,018h,081h,011h,011h,018h,081h,011h,011h,018h,081h,011h,011h,017h,071h	; 03f2
	defb 011h,011h,017h,071h,011h,012h,027h,071h,011h,012h,030h,071h,011h,012h,026h,061h	; 0402
	defb 011h,012h,026h,061h,011h,012h,026h,061h,011h,012h,026h,061h,010h,086h,069h,090h	; 0412
	defb 00fh,0f1h,01ch,0c8h,08eh,0e0h,000h,00eh,0ech,0c1h,018h,087h,07ah,0a0h,006h,064h	; 0422
	defb 048h,080h,003h,032h,026h,060h,010h,086h,06ah,0a4h,04eh,0e1h,019h,090h,00dh,0d1h	; 0432
	defb 017h,07ch,0cch,0c1h,016h,068h,08bh,0b1h,015h,054h,04ah,0a1h,014h,040h,009h,091h	; 0442
	defb 010h,08ah,0a6h,06bh,0bfh,0f3h,03bh,0beh,0efh,0f3h,038h,083h,03fh,0f4h,04eh,0e5h	; 0452
	defb 05fh,0f4h,046h,061h,01fh,0f5h,05bh,0bdh,0dfh,0f5h,055h,053h,03fh,0f6h,06dh,0dch	; 0462
	defb 0ceh,0e6h,061h,018h,08dh,0d7h,07bh,0b0h,00ch,0c7h,070h,08ah,0a5h,050h,00fh,0f0h	; 0472
	defb 002h,028h,08eh,0e0h,006h,064h,04dh,0d0h,003h,032h,02ch,0c0h,007h,078h,08bh,0b0h	; 0482
	defb 003h,03ch,0cah,0a0h,006h,064h,049h,090h,003h,032h,028h,080h,005h,050h,007h,070h	; 0492
	defb 002h,028h,086h,060h,010h,000h,000h,09dh,002h,0ddh,002h,063h,003h,08dh,003h,01fh	; 04a2
	defb 004h,039h,004h,053h,004h,07dh,004h	; 04b2

; ===== EL VOCABULARIO: cinco letras (al reves de bits), numero y clase =====
DATA_vocabulario:
; ABRIR: verbo 61
	defb 0beh,0bdh,0adh,0b6h,0adh,03dh,000h	; 04b9
; ALMAC: verbo 67
	defb 0beh,0b3h,0b2h,0beh,0bch,043h,000h	; 04c0
; ANTLI: nombre 103
	defb 0beh,0b1h,0abh,0b3h,0b6h,067h,002h	; 04c7
; BAJAR: verbo 4
	defb 0bdh,0beh,0b5h,0beh,0adh,004h,000h	; 04ce
; BOTAS: nombre 81
	defb 0bdh,0b0h,0abh,0beh,0ach,051h,002h	; 04d5
; BURBU: nombre 74
	defb 0bdh,0aah,0adh,0bdh,0aah,04ah,002h	; 04dc
; CAMPO: nombre 61
	defb 0bch,0beh,0b2h,0afh,0b0h,03dh,002h	; 04e3
; CARIN: nombre 104
	defb 0bch,0beh,0adh,0b6h,0b1h,068h,002h	; 04ea
; CARLI: verbo 3
	defb 0bch,0beh,0adh,0b3h,0b6h,003h,000h	; 04f1
; CASCO: nombre 63
	defb 0bch,0beh,0ach,0bch,0b0h,03fh,002h	; 04f8
; CERRA: verbo 62
	defb 0bch,0bah,0adh,0adh,0beh,03eh,000h	; 04ff
; CHIP: nombre 78
	defb 0bch,0b7h,0b6h,0afh,0dfh,04eh,002h	; 0506
; COGER: verbo 59
	defb 0bch,0b0h,0b8h,0bah,0adh,03bh,000h	; 050d
; COMPU: nombre 60
	defb 0bch,0b0h,0b2h,0afh,0aah,03ch,002h	; 0514
; DEJAR: verbo 60
	defb 0bbh,0bah,0b5h,0beh,0adh,03ch,000h	; 051b
; DIAPA: nombre 73
	defb 0bbh,0b6h,0beh,0afh,0beh,049h,002h	; 0522
; ENTRA: verbo 1
	defb 0bah,0b1h,0abh,0adh,0beh,001h,000h	; 0529
; ESCUC: verbo 55
	defb 0bah,0ach,0bch,0aah,0bch,037h,000h	; 0530
; ESPER: verbo 53
	defb 0bah,0ach,0afh,0bah,0adh,035h,000h	; 0537
; EXAMI: verbo 58
	defb 0bah,0a7h,0beh,0b2h,0b6h,03ah,000h	; 053e
; FIN: verbo 70
	defb 0b9h,0b6h,0b1h,0dfh,0dfh,046h,000h	; 0545
; GUANT: nombre 65
	defb 0b8h,0aah,0beh,0b1h,0abh,041h,002h	; 054c
; HABLA: verbo 56
	defb 0b7h,0beh,0bdh,0b3h,0beh,038h,000h	; 0553
; HIBER: nombre 69
	defb 0b7h,0b6h,0bdh,0bah,0adh,045h,002h	; 055a
; INSTR: nombre 80
	defb 0b6h,0b1h,0ach,0abh,0adh,050h,002h	; 0561
; INVEN: verbo 52
	defb 0b6h,0b1h,0a9h,0bah,0b1h,034h,000h	; 0568
; JUGAD: verbo 68
	defb 0b5h,0aah,0b8h,0beh,0bbh,044h,000h	; 056f
; LEGIO: verbo 69
	defb 0b3h,0bah,0b8h,0b6h,0b0h,045h,000h	; 0576
; LIRAE: nombre 105
	defb 0b3h,0b6h,0adh,0beh,0bah,069h,002h	; 057d
; LLAVE: nombre 75
	defb 0b3h,0b3h,0beh,0a9h,0bah,04bh,002h	; 0584
; LOADC: nombre 52
	defb 0b3h,0b0h,0beh,0bbh,0bch,034h,002h	; 058b
; METER: verbo 65
	defb 0b2h,0bah,0abh,0bah,0adh,041h,000h	; 0592
; MIRAR: verbo 54
	defb 0b2h,0b6h,0adh,0beh,0adh,036h,000h	; 0599
; NUCLE: nombre 72
	defb 0b1h,0aah,0bch,0b3h,0bah,048h,002h	; 05a0
; OB6: nombre 66
	defb 0b0h,0bdh,0c9h,0dfh,0dfh,042h,002h	; 05a7
; OB7: nombre 67
	defb 0b0h,0bdh,0c8h,0dfh,0dfh,043h,002h	; 05ae
; OB8: nombre 68
	defb 0b0h,0bdh,0c7h,0dfh,0dfh,044h,002h	; 05b5
; PI: verbo 101
	defb 0afh,0b6h,0dfh,0dfh,0dfh,065h,000h	; 05bc
; PLACA: nombre 64
	defb 0afh,0b3h,0beh,0bch,0beh,040h,002h	; 05c3
; PONER: verbo 63
	defb 0afh,0b0h,0b1h,0bah,0adh,03fh,000h	; 05ca
; PRISM: nombre 79
	defb 0afh,0adh,0b6h,0ach,0b2h,04fh,002h	; 05d1
; PSI: verbo 102
	defb 0afh,0ach,0b6h,0dfh,0dfh,066h,000h	; 05d8
; PUERT: nombre 70
	defb 0afh,0aah,0bah,0adh,0abh,046h,002h	; 05df
; PULVE: nombre 76
	defb 0afh,0aah,0b3h,0a9h,0bah,04ch,002h	; 05e6
; QUITA: verbo 64
	defb 0aeh,0aah,0b6h,0abh,0beh,040h,000h	; 05ed
; RAMLO: nombre 53
	defb 0adh,0beh,0b2h,0b3h,0b0h,035h,002h	; 05f4
; RAMSA: nombre 51
	defb 0adh,0beh,0b2h,0ach,0beh,033h,002h	; 05fb
; SACAR: verbo 66
	defb 0ach,0beh,0bch,0beh,0adh,042h,000h	; 0602
; SALID: verbo 51
	defb 0ach,0beh,0b3h,0b6h,0bbh,033h,000h	; 0609
; SALIR: verbo 2
	defb 0ach,0beh,0b3h,0b6h,0adh,002h,000h	; 0610
; SAVEC: nombre 50
	defb 0ach,0beh,0a9h,0bah,0bch,032h,002h	; 0617
; SOBRE: nombre 77
	defb 0ach,0b0h,0bdh,0adh,0bah,04dh,002h	; 061e
; SUBIR: verbo 5
	defb 0ach,0aah,0bdh,0b6h,0adh,005h,000h	; 0625
; TARJE: nombre 71
	defb 0abh,0beh,0adh,0b5h,0bah,047h,002h	; 062c
; TAU: verbo 100
	defb 0abh,0beh,0aah,0dfh,0dfh,064h,000h	; 0633
; TODO: nombre 49
	defb 0abh,0b0h,0bbh,0b0h,0dfh,031h,002h	; 063a
; TRAJE: nombre 62
	defb 0abh,0adh,0beh,0b5h,0bah,03eh,002h	; 0641
; USAR: verbo 57
	defb 0aah,0ach,0beh,0adh,0dfh,039h,000h	; 0648
; fin del vocabulario
	defb 000h	; 064f

; ===== LOS 128 TROZOS DE TEXTO QUE SE REPITEN: el bit 7 marca la ultima letra =====
DATA_trozos:
; el primero esta vacio
	defb 0ffh	; 0650
; 128: "o de "
	defb 06fh,020h,064h,065h,0a0h	; 0651
; 129: "a de "
	defb 061h,020h,064h,065h,0a0h	; 0656
; 130: " está"
	defb 020h,065h,073h,074h,095h	; 065b
; 131: "s de "
	defb 073h,020h,064h,065h,0a0h	; 0660
; 132: " la "
	defb 020h,06ch,061h,0a0h	; 0665
; 133: " el "
	defb 020h,065h,06ch,0a0h	; 0669
; 134: " te "
	defb 020h,074h,065h,0a0h	; 066d
; 135: " un "
	defb 020h,075h,06eh,0a0h	; 0671
; 136: "as "
	defb 061h,073h,0a0h	; 0675
; 137: " de"
	defb 020h,064h,0e5h	; 0678
; 138: "os "
	defb 06fh,073h,0a0h	; 067b
; 139: "es "
	defb 065h,073h,0a0h	; 067e
; 140: "ado"
	defb 061h,064h,0efh	; 0681
; 141: "ent"
	defb 065h,06eh,0f4h	; 0684
; 142: " co"
	defb 020h,063h,0efh	; 0687
; 143: "ero"
	defb 065h,072h,0efh	; 068a
; 144: "a "
	defb 061h,0a0h	; 068d
; 145: "o "
	defb 06fh,0a0h	; 068f
; 146: "e "
	defb 065h,0a0h	; 0691
; 147: "ar"
	defb 061h,0f2h	; 0693
; 148: "es"
	defb 065h,0f3h	; 0695
; 149: "er"
	defb 065h,0f2h	; 0697
; 150: "an"
	defb 061h,0eeh	; 0699
; 151: "a."
	defb 061h,0aeh	; 069b
; 152: "en"
	defb 065h,0eeh	; 069d
; 153: "al"
	defb 061h,0ech	; 069f
; 154: "as"
	defb 061h,0f3h	; 06a1
; 155: "di"
	defb 064h,0e9h	; 06a3
; 156: ", "
	defb 02ch,0a0h	; 06a5
; 157: "or"
	defb 06fh,0f2h	; 06a7
; 158: "n "
	defb 06eh,0a0h	; 06a9
; 159: "id"
	defb 069h,0e4h	; 06ab
; 160: "el"
	defb 065h,0ech	; 06ad
; 161: "ci"
	defb 063h,0e9h	; 06af
; 162: "nt"
	defb 06eh,0f4h	; 06b1
; 163: "ad"
	defb 061h,0e4h	; 06b3
; 164: "s "
	defb 073h,0a0h	; 06b5
; 165: ""."
	defb 022h,0aeh	; 06b7
; 166: "qu"
	defb 071h,0f5h	; 06b9
; 167: "l "
	defb 06ch,0a0h	; 06bb
; 168: ".."
	defb 02eh,0aeh	; 06bd
; 169: "y "
	defb 079h,0a0h	; 06bf
; 170: "ur"
	defb 075h,0f2h	; 06c1
; 171: "os"
	defb 06fh,0f3h	; 06c3
; 172: "o."
	defb 06fh,0aeh	; 06c5
; 173: "re"
	defb 072h,0e5h	; 06c7
; 174: "am"
	defb 061h,0edh	; 06c9
; 175: "ch"
	defb 063h,0e8h	; 06cb
; 176: "ll"
	defb 06ch,0ech	; 06cd
; 177: "te"
	defb 074h,0e5h	; 06cf
; 178: "pu"
	defb 070h,0f5h	; 06d1
; 179: "ón"
	defb 018h,0eeh	; 06d3
; 180: "on"
	defb 06fh,0eeh	; 06d5
; 181: "in"
	defb 069h,0eeh	; 06d7
; 182: "ro"
	defb 072h,0efh	; 06d9
; 183: "ti"
	defb 074h,0e9h	; 06db
; 184: "Es"
	defb 045h,0f3h	; 06dd
; 185: "ab"
	defb 061h,0e2h	; 06df
; 186: "ri"
	defb 072h,0e9h	; 06e1
; 187: "ac"
	defb 061h,0e3h	; 06e3
; 188: "at"
	defb 061h,0f4h	; 06e5
; 189: "tá"
	defb 074h,095h	; 06e7
; 190: "tu"
	defb 074h,0f5h	; 06e9
; 191: "mp"
	defb 06dh,0f0h	; 06eb
; 192: "gu"
	defb 067h,0f5h	; 06ed
; 193: "ed"
	defb 065h,0e4h	; 06ef
; 194: ": "
	defb 03ah,0a0h	; 06f1
; 195: "av"
	defb 061h,0f6h	; 06f3
; 196: "ir"
	defb 069h,0f2h	; 06f5
; 197: ". "
	defb 02eh,0a0h	; 06f7
; 198: "un"
	defb 075h,0eeh	; 06f9
; 199: "ol"
	defb 06fh,0ech	; 06fb
; 200: "ce"
	defb 063h,0e5h	; 06fd
; 201: "su"
	defb 073h,0f5h	; 06ff
; 202: "to"
	defb 074h,0efh	; 0701
; 203: "um"
	defb 075h,0edh	; 0703
; 204: "ag"
	defb 061h,0e7h	; 0705
; 205: "ca"
	defb 063h,0e1h	; 0707
; 206: "tr"
	defb 074h,0f2h	; 0709
; 207: "is"
	defb 069h,0f3h	; 070b
; 208: "pi"
	defb 070h,0e9h	; 070d
; 209: "po"
	defb 070h,0efh	; 070f
; 210: "ra"
	defb 072h,0e1h	; 0711
; 211: "et"
	defb 065h,0f4h	; 0713
; 212: "om"
	defb 06fh,0edh	; 0715
; 213: "li"
	defb 06ch,0e9h	; 0717
; 214: "ug"
	defb 075h,0e7h	; 0719
; 215: "Un"
	defb 055h,0eeh	; 071b
; 216: "ev"
	defb 065h,0f6h	; 071d
; 217: "má"
	defb 06dh,095h	; 071f
; 218: " s"
	defb 020h,0f3h	; 0721
; 219: "ta"
	defb 074h,0e1h	; 0723
; 220: "de"
	defb 064h,0e5h	; 0725
; 221: "us"
	defb 075h,0f3h	; 0727
; 222: "Ta"
	defb 054h,0e1h	; 0729
; 223: " n"
	defb 020h,0eeh	; 072b
; 224: "la"
	defb 06ch,0e1h	; 072d
; 225: "si"
	defb 073h,0e9h	; 072f
; 226: "ha"
	defb 068h,0e1h	; 0731
; 227: "cl"
	defb 063h,0ech	; 0733
; 228: "it"
	defb 069h,0f4h	; 0735
; 229: "mu"
	defb 06dh,0f5h	; 0737
; 230: "vi"
	defb 076h,0e9h	; 0739
; 231: "!""
	defb 021h,0a2h	; 073b
; 232: ""
	defb 07fh,0ffh	; 073d
; 233: "se"
	defb 073h,0e5h	; 073f
; 234: "ez"
	defb 065h,0fah	; 0741
; 235: " l"
	defb 020h,0ech	; 0743
; 236: "ob"
	defb 06fh,0e2h	; 0745
; 237: "cu"
	defb 063h,0f5h	; 0747
; 238: "eb"
	defb 065h,0e2h	; 0749
; 239: "aj"
	defb 061h,0eah	; 074b
; 240: "co"
	defb 063h,0efh	; 074d
; 241: " m"
	defb 020h,0edh	; 074f
; 242: "ín"
	defb 017h,0eeh	; 0751
; 243: " p"
	defb 020h,0f0h	; 0753
; 244: "do"
	defb 064h,0efh	; 0755
; 245: "lu"
	defb 06ch,0f5h	; 0757
; 246: "ni"
	defb 06eh,0e9h	; 0759
; 247: "bu"
	defb 062h,0f5h	; 075b
; 248: "ec"
	defb 065h,0e3h	; 075d
; 249: "le"
	defb 06ch,0e5h	; 075f
; 250: "fi"
	defb 066h,0e9h	; 0761
; 251: "ig"
	defb 069h,0e7h	; 0763
; 252: "En"
	defb 045h,0eeh	; 0765
; 253: "ru"
	defb 072h,0f5h	; 0767
; 254: "hu"
	defb 068h,0f5h	; 0769
; 255: "."
	defb 02eh,0ffh	; 076b

; ===== LOS MENSAJES DEL SISTEMA: los textos, con los bits al reves =====
DATA_mensajes_del_sistema_0:
; sistema 0: 
	defb 0f5h	; 076d
; sistema 1: Además hay 
	defb 0beh,09bh,09ah,092h,0eah,08ch,0dfh,097h,09eh,086h,0dfh,0f5h	; 076e
; sistema 2: / >
	defb 0f2h,0c1h,0f5h	; 077a
; sistema 3: 0
	defb 0cfh,0f5h	; 077d
; sistema 4: . 
	defb 0d1h,0dfh,0f5h	; 077f
; sistema 5: No hay ningún sitio donde se pueda meter nada. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,0e6h,091h,0dfh,08ch,096h	; 0782
	defb 08bh,096h,090h,0dfh,09bh,090h,091h,09bh,09ah,0dfh,08ch,09ah,0dfh,08fh,08ah,09ah	; 0792
	defb 09bh,09eh,0dfh,092h,09ah,08bh,09ah,08dh,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 07a2
; sistema 6: La entropía del universo aumenta inexorablemente. / 
	defb 0b3h,09eh,0dfh,09ah,091h,08bh,08dh,090h,08fh,0e8h,09eh,0dfh,09bh,09ah,093h,0dfh	; 07b2
	defb 08ah,091h,096h,089h,09ah,08dh,08ch,090h,0dfh,09eh,08ah,092h,09ah,091h,08bh,09eh	; 07c2
	defb 0dfh,096h,091h,09ah,087h,090h,08dh,09eh,09dh,093h,09ah,092h,09ah,091h,08bh,09ah	; 07d2
	defb 0d1h,0f2h,0f5h	; 07e2
; sistema 7: No hay ninguna salida. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,08ah,091h,09eh,0dfh,08ch	; 07e5
	defb 09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 07f5
; sistema 8: No puedes 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,0f5h	; 07fd
; sistema 9: Tienes 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,0f5h	; 0808
; sistema 10: No tienes nada de nada. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0dfh,09bh	; 0810
	defb 09ah,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0820
; sistema 11: Tienes puesto 
	defb 0abh,096h,09ah,091h,09ah,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0f5h	; 0829
; sistema 12: ¿Seguro? (S/N) 
	defb 0edh,0ach,09ah,098h,08ah,08dh,090h,0c0h,0dfh,0d7h,0ach,0d0h,0b1h,0d6h,0dfh,0f5h	; 0838
; sistema 13: Está cerrada. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0848
; sistema 14: 
	defb 0f5h	; 0857
; sistema 15: Vale. / 
	defb 0a9h,09eh,093h,09ah,0d1h,0f2h,0f5h	; 0858
; sistema 16: 
	defb 0f5h	; 085f
; sistema 17: / Turnos consumidos: 
	defb 0f2h,0abh,08ah,08dh,091h,090h,08ch,0dfh,09ch,090h,091h,08ch,08ah,092h,096h,09bh	; 0860
	defb 090h,08ch,0c5h,0dfh,0f5h	; 0870
; sistema 18: No ha lugar. / 
	defb 0b1h,090h,0dfh,097h,09eh,0dfh,093h,08ah,098h,09eh,08dh,0d1h,0f2h,0f5h	; 0875
; sistema 19: Tendrás que quitarte algo antes. / 
	defb 0abh,09ah,091h,09bh,08dh,0eah,08ch,0dfh,08eh,08ah,09ah,0dfh,08eh,08ah,096h,08bh	; 0883
	defb 09eh,08dh,08bh,09ah,0dfh,09eh,093h,098h,090h,0dfh,09eh,091h,08bh,09ah,08ch,0d1h	; 0893
	defb 0f2h,0f5h	; 08a3
; sistema 20: . / 
	defb 0d1h,0f2h,0f5h	; 08a5
; sistema 21: ª
	defb 0efh,0f5h	; 08a8
; sistema 22: »
	defb 0ebh,0f5h	; 08aa
; sistema 23: Se puede poner. / 
	defb 0ach,09ah,0dfh,08fh,08ah,09ah,09bh,09ah,0dfh,08fh,090h,091h,09ah,08dh,0d1h,0f2h	; 08ac
	defb 0f5h	; 08bc
; sistema 24: Llevas _. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,0a0h,0d1h,0f2h,0f5h	; 08bd
; sistema 25: [
	defb 0a4h,0f5h	; 08c8
; sistema 26: 
	defb 0f5h	; 08ca
; sistema 27: Ya no puedes llevar más trastos. / 
	defb 0a6h,09eh,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,093h,093h,09ah	; 08cb
	defb 089h,09eh,08dh,0dfh,092h,0eah,08ch,0dfh,08bh,08dh,09eh,08ch,08bh,090h,08ch,0d1h	; 08db
	defb 0f2h,0f5h	; 08eb
; sistema 28: ponerte. / 
	defb 08fh,090h,091h,09ah,08dh,08bh,09ah,0d1h,0f2h,0f5h	; 08ed
; sistema 29: quitarte. / 
	defb 08eh,08ah,096h,08bh,09eh,08dh,08bh,09ah,0d1h,0f2h,0f5h	; 08f7
; sistema 30: S
	defb 0ach,0f5h	; 0902
; sistema 31: N
	defb 0b1h,0f5h	; 0904
; sistema 32: --->
	defb 0d2h,0d2h,0d2h,0c1h,0f5h	; 0906
; sistema 33: 
	defb 0f5h	; 090b
; sistema 34: abrir nada. / 
	defb 09eh,09dh,08dh,096h,08dh,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 090c
; sistema 35: Está abierto. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,090h,0d1h,0f2h,0f5h	; 0919
; sistema 36: Has cogido _. / 
	defb 0b7h,09eh,08ch,0dfh,09ch,090h,098h,096h,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0928
; sistema 37: Te has puesto _. / 
	defb 0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08fh,08ah,09ah,08ch,08bh,090h,0dfh,0a0h,0d1h	; 0937
	defb 0f2h,0f5h	; 0947
; sistema 38: Te has quitado _. / 
	defb 0abh,09ah,0dfh,097h,09eh,08ch,0dfh,08eh,08ah,096h,08bh,09eh,09bh,090h,0dfh,0a0h	; 0949
	defb 0d1h,0f2h,0f5h	; 0959
; sistema 39: Has dejado _. / 
	defb 0b7h,09eh,08ch,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,0a0h,0d1h,0f2h,0f5h	; 095c
; sistema 40: No puedes ponerte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08fh,090h,091h,09ah,08dh,08bh	; 096b
	defb 09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 097b
; sistema 41: No puedes quitarte _. / 
	defb 0b1h,090h,0dfh,08fh,08ah,09ah,09bh,09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh	; 0981
	defb 08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 0991
; sistema 42: Llevas demasiadas cosas, no puedes quitarte _. / 
	defb 0b3h,093h,09ah,089h,09eh,08ch,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,09eh	; 0998
	defb 08ch,0dfh,09ch,090h,08ch,09eh,08ch,0d3h,0dfh,091h,090h,0dfh,08fh,08ah,09ah,09bh	; 09a8
	defb 09ah,08ch,0dfh,08eh,08ah,096h,08bh,09eh,08dh,08bh,09ah,0dfh,0a0h,0d1h,0f2h,0f5h	; 09b8
; sistema 43: @ pesa demasiado. / 
	defb 0bfh,0dfh,08fh,09ah,08ch,09eh,0dfh,09bh,09ah,092h,09eh,08ch,096h,09eh,09bh,090h	; 09c8
	defb 0d1h,0f2h,0f5h	; 09d8
; sistema 44: @ está en 
	defb 0bfh,0dfh,09ah,08ch,08bh,0eah,0dfh,09ah,091h,0dfh,0f5h	; 09db
; sistema 45: sacar. / 
	defb 08ch,09eh,09ch,09eh,08dh,0d1h,0f2h,0f5h	; 09e6
; sistema 46: , 
	defb 0d3h,0dfh,0f5h	; 09ee
; sistema 47: y 
	defb 0dfh,086h,0dfh,0f5h	; 09f1
; sistema 48: . / 
	defb 0d1h,0f2h,0f5h	; 09f5
; sistema 49: Dentro hay 
	defb 0bbh,09ah,091h,08bh,08dh,090h,0dfh,097h,09eh,086h,0dfh,0f5h	; 09f8
; sistema 50: En el bolsillo hay 
	defb 0bah,091h,0dfh,09ah,093h,0dfh,09dh,090h,093h,08ch,096h,093h,093h,090h,0dfh,097h	; 0a04
	defb 09eh,086h,0dfh,0f5h	; 0a14
; sistema 51: . / 
	defb 0d1h,0f2h,0f5h	; 0a18
; sistema 52: coger. / 
	defb 09ch,090h,098h,09ah,08dh,0d1h,0f2h,0f5h	; 0a1b
; sistema 53: dejar. / 
	defb 09bh,09ah,095h,09eh,08dh,0d1h,0f2h,0f5h	; 0a23
; sistema 54: hacerlo. / 
	defb 097h,09eh,09ch,09ah,08dh,093h,090h,0d1h,0f2h,0f5h	; 0a2b
; sistema 55: / No hay nada para 
	defb 0f2h,0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,08fh,09eh,08dh	; 0a35
	defb 09eh,0dfh,0f5h	; 0a45
; sistema 56: 
	defb 0f5h	; 0a48
; sistema 57: Error de entrada/salida. / 
	defb 0bah,08dh,08dh,090h,08dh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh,09bh,09eh	; 0a49
	defb 0d0h,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f2h,0f5h	; 0a59
; sistema 58: 
	defb 0f5h	; 0a63
; sistema 59: Nombre erróneo. / 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09ah,08dh,08dh,0e7h,091h,09ah,090h,0d1h,0f2h	; 0a64
	defb 0f5h	; 0a74
; sistema 60: Nombre del fichero: 
	defb 0b1h,090h,092h,09dh,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,099h,096h,09ch,097h,09ah	; 0a75
	defb 08dh,090h,0c5h,0dfh,0f5h	; 0a85
; sistema 61: Prepara la cinta... / 
	defb 0afh,08dh,09ah,08fh,09eh,08dh,09eh,0dfh,093h,09eh,0dfh,09ch,096h,091h,08bh,09eh	; 0a8a
	defb 0d1h,0d1h,0d1h,0f2h,0f5h	; 0a9a
; sistema 62: Ya lo estaba. / 
	defb 0a6h,09eh,0dfh,093h,090h,0dfh,09ah,08ch,08bh,09eh,09dh,09eh,0d1h,0f2h,0f5h	; 0a9f
; sistema 63: Está cerrado. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09ch,09ah,08dh,08dh,09eh,09bh,090h,0d1h,0f2h,0f5h	; 0aae
; sistema 64: No hay ningún sitio de donde sacar. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,096h,091h,098h,0e6h,091h,0dfh,08ch,096h	; 0abd
	defb 08bh,096h,090h,0dfh,09bh,09ah,0dfh,09bh,090h,091h,09bh,09ah,0dfh,08ch,09eh,09ch	; 0acd
	defb 09eh,08dh,0d1h,0f2h,0f5h	; 0add
; sistema 65: No tienes nada que puedas meter. / 
	defb 0b1h,090h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,091h,09eh,09bh,09eh,0dfh,08eh	; 0ae2
	defb 08ah,09ah,0dfh,08fh,08ah,09ah,09bh,09eh,08ch,0dfh,092h,09ah,08bh,09ah,08dh,0d1h	; 0af2
	defb 0f2h,0f5h	; 0b02
; sistema 66: mover _. / 
	defb 092h,090h,089h,09ah,08dh,0dfh,0a0h,0d1h,0f2h,0f5h	; 0b04
; sistema 67: cerrar nada. / 
	defb 09ch,09ah,08dh,08dh,09eh,08dh,0dfh,091h,09eh,09bh,09eh,0d1h,0f2h,0f5h	; 0b0e
; sistema 68: Nunca pensaste que pudieras echar de menos los servomecanismos y las supercomputadoras del Anillo Dorado que tanto te habían fastidiado hasta
; ahora. / 
	defb 0b1h,08ah,091h,09ch,09eh,0dfh,08fh,09ah,091h,08ch,09eh,08ch,08bh,09ah,0dfh,08eh	; 0b1c
	defb 08ah,09ah,0dfh,08fh,08ah,09bh,096h,09ah,08dh,09eh,08ch,0dfh,09ah,09ch,097h,09eh	; 0b2c
	defb 08dh,0dfh,09bh,09ah,0dfh,092h,09ah,091h,090h,08ch,0dfh,093h,090h,08ch,0dfh,08ch	; 0b3c
	defb 09ah,08dh,089h,090h,092h,09ah,09ch,09eh,091h,096h,08ch,092h,090h,08ch,0dfh,086h	; 0b4c
	defb 0dfh,093h,09eh,08ch,0dfh,08ch,08ah,08fh,09ah,08dh,09ch,090h,092h,08fh,08ah,08bh	; 0b5c
	defb 09eh,09bh,090h,08dh,09eh,08ch,0dfh,09bh,09ah,093h,0dfh,0beh,091h,096h,093h,093h	; 0b6c
	defb 090h,0dfh,0bbh,090h,08dh,09eh,09bh,090h,0dfh,08eh,08ah,09ah,0dfh,08bh,09eh,091h	; 0b7c
	defb 08bh,090h,0dfh,08bh,09ah,0dfh,097h,09eh,09dh,0e8h,09eh,091h,0dfh,099h,09eh,08ch	; 0b8c
	defb 08bh,096h,09bh,096h,09eh,09bh,090h,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,09eh,097h	; 0b9c
	defb 090h,08dh,09eh,0d1h,0f2h,0f5h	; 0bac
; sistema 69: Observas desilusionado que vuelves al feo hábito del soliloquio. / 
	defb 0b0h,09dh,08ch,09ah,08dh,089h,09eh,08ch,0dfh,09bh,09ah,08ch,096h,093h,08ah,08ch	; 0bb2
	defb 096h,090h,091h,09eh,09bh,090h,0dfh,08eh,08ah,09ah,0dfh,089h,08ah,09ah,093h,089h	; 0bc2
	defb 09ah,08ch,0dfh,09eh,093h,0dfh,099h,09ah,090h,0dfh,097h,0eah,09dh,096h,08bh,090h	; 0bd2
	defb 0dfh,09bh,09ah,093h,0dfh,08ch,090h,093h,096h,093h,090h,08eh,08ah,096h,090h,0d1h	; 0be2
	defb 0f2h,0f5h	; 0bf2
; sistema 70: No hay nada que utilizar. / 
	defb 0b1h,090h,0dfh,097h,09eh,086h,0dfh,091h,09eh,09bh,09eh,0dfh,08eh,08ah,09ah,0dfh	; 0bf4
	defb 08ah,08bh,096h,093h,096h,085h,09eh,08dh,0d1h,0f2h,0f5h	; 0c04
; sistema 71: Está abierta. / 
	defb 0bah,08ch,08bh,0eah,0dfh,09eh,09dh,096h,09ah,08dh,08bh,09eh,0d1h,0f2h,0f5h	; 0c0f
; sistema 72: @ 
	defb 0bfh,0dfh,0f5h	; 0c1e
; sistema 73: no cabe en _. / 
	defb 091h,090h,0dfh,09ch,09eh,09dh,09ah,0dfh,09ah,091h,0dfh,0a0h,0d1h,0f2h,0f5h	; 0c21
; sistema 74: 
	defb 0f5h	; 0c30
; sistema 75: Estás muerto. / 
	defb 0bah,08ch,08bh,0eah,08ch,0dfh,092h,08ah,09ah,08dh,08bh,090h,0d1h,0f2h,0f5h	; 0c31
; sistema 76: 
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0f5h	; 0c40
; sistema 77: ]]]
	defb 0a2h,0a2h,0a2h,0f5h	; 0c4a
; sistema 78: \\\
	defb 0a3h,0a3h,0a3h,0f5h	; 0c4e
; sistema 79: ««««««««
	defb 0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0f5h	; 0c52
; sistema 80: $ / $ / $ / $ / $ / $ / $ / $ / 
	defb 0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h,0dbh,0f2h	; 0c5b
	defb 0f5h	; 0c6b
; sistema 81: ç
	defb 0e3h,0f5h	; 0c6c
; sistema 82: Ç
	defb 0e2h,0f5h	; 0c6e
; sistema 83: ".
	defb 0ddh,0d1h,0f5h	; 0c70
; sistema 84: ". / 
	defb 0ddh,0d1h,0f2h,0f5h	; 0c73
; sistema 85: SALIDAS
	defb 0ach,0beh,0b3h,0b6h,0bbh,0beh,0ach,0f5h	; 0c77
; sistema 86: INVENTARIO
	defb 0b6h,0b1h,0a9h,0bah,0b1h,0abh,0beh,0adh,0b6h,0b0h,0f5h	; 0c7f
; sistema 87: ESPERAR
	defb 0bah,0ach,0afh,0bah,0adh,0beh,0adh,0f5h	; 0c8a
; sistema 88: MIRAR
	defb 0b2h,0b6h,0adh,0beh,0adh,0f5h	; 0c92
; sistema 89: ESCUCHAR
	defb 0bah,0ach,0bch,0aah,0bch,0b7h,0beh,0adh,0f5h	; 0c98
; sistema 90: HABLAR
	defb 0b7h,0beh,0bdh,0b3h,0beh,0adh,0f5h	; 0ca1
; sistema 91: USAR
	defb 0aah,0ach,0beh,0adh,0f5h	; 0ca8
; sistema 92: EXAMINAR
	defb 0bah,0a7h,0beh,0b2h,0b6h,0b1h,0beh,0adh,0f5h	; 0cad
; sistema 93: COGER
	defb 0bch,0b0h,0b8h,0bah,0adh,0f5h	; 0cb6
; sistema 94: DEJAR
	defb 0bbh,0bah,0b5h,0beh,0adh,0f5h	; 0cbc
; sistema 95: ABRIR
	defb 0beh,0bdh,0adh,0b6h,0adh,0f5h	; 0cc2
; sistema 96: CERRAR
	defb 0bch,0bah,0adh,0adh,0beh,0adh,0f5h	; 0cc8
; sistema 97: PONERSE
	defb 0afh,0b0h,0b1h,0bah,0adh,0ach,0bah,0f5h	; 0ccf
; sistema 98: QUITARSE
	defb 0aeh,0aah,0b6h,0abh,0beh,0adh,0ach,0bah,0f5h	; 0cd7
; sistema 99: METER EN
	defb 0b2h,0bah,0abh,0bah,0adh,0dfh,0bah,0b1h,0f5h	; 0ce0
; sistema 100: SACAR DE
	defb 0ach,0beh,0bch,0beh,0adh,0dfh,0bbh,0bah,0f5h	; 0ce9
; sistema 101: SAVE/LOAD
	defb 0ach,0beh,0a9h,0bah,0d0h,0b3h,0b0h,0beh,0bbh,0f5h	; 0cf2
; sistema 102: JUGADAS
	defb 0b5h,0aah,0b8h,0beh,0bbh,0beh,0ach,0f5h	; 0cfc
; sistema 103: ESPACIAL
	defb 0bah,0ach,0afh,0beh,0bch,0b6h,0beh,0b3h,0f5h	; 0d04
; sistema 104: FIN JUEGO
	defb 0b9h,0b6h,0b1h,0dfh,0b5h,0aah,0bah,0b8h,0b0h,0f5h	; 0d0d
; sistema 105: 
	defb 0f5h	; 0d17
; sistema 106: TODO
	defb 0abh,0b0h,0bbh,0b0h,0f5h	; 0d18
; sistema 107: CONTINUAR
	defb 0bch,0b0h,0b1h,0abh,0b6h,0b1h,0aah,0beh,0adh,0f5h	; 0d1d
; sistema 108: OTRA PART.
	defb 0b0h,0abh,0adh,0beh,0dfh,0afh,0beh,0adh,0abh,0d1h,0f5h	; 0d27
; sistema 109: ADIOS
	defb 0beh,0bbh,0b6h,0b0h,0ach,0f5h	; 0d32
; sistema 110: SAVE CINTA
	defb 0ach,0beh,0a9h,0bah,0dfh,0bch,0b6h,0b1h,0abh,0beh,0f5h	; 0d38
; sistema 111: SAVE RAM
	defb 0ach,0beh,0a9h,0bah,0dfh,0adh,0beh,0b2h,0f5h	; 0d43
; sistema 112: LOAD CINTA
	defb 0b3h,0b0h,0beh,0bbh,0dfh,0bch,0b6h,0b1h,0abh,0beh,0f5h	; 0d4c
; sistema 113: LOAD RAM
	defb 0b3h,0b0h,0beh,0bbh,0dfh,0adh,0beh,0b2h,0f5h	; 0d57
; sistema 114: UA-E-VEECO
	defb 0aah,0beh,0d2h,0bah,0d2h,0a9h,0bah,0bah,0bch,0b0h,0f5h	; 0d60
; sistema 115: CAFU
	defb 0bch,0beh,0b9h,0aah,0f5h	; 0d6b
; sistema 116: UPM-CO
	defb 0aah,0afh,0b2h,0d2h,0bch,0b0h,0f5h	; 0d70
; sistema 117: UPS-CO
	defb 0aah,0afh,0ach,0d2h,0bch,0b0h,0f5h	; 0d77
; sistema 118: SERPO
	defb 0ach,0bah,0adh,0afh,0b0h,0f5h	; 0d7e
; sistema 119: UPP-MN
	defb 0aah,0afh,0afh,0d2h,0b2h,0b1h,0f5h	; 0d84
; sistema 120: 
	defb 0f5h	; 0d8b
; sistema 121: 
	defb 0f5h	; 0d8c
; sistema 122: 
	defb 0f5h	; 0d8d
; sistema 123: COSASU
	defb 0bch,0b0h,0ach,0beh,0ach,0aah,0f5h	; 0d8e
; sistema 124: PUERTA
	defb 0afh,0aah,0bah,0adh,0abh,0beh,0f5h	; 0d95
; sistema 125: TIGA
	defb 0abh,0b6h,0b8h,0beh,0f5h	; 0d9c
; sistema 126: DIPAS
	defb 0bbh,0b6h,0afh,0beh,0ach,0f5h	; 0da1
; sistema 127: ELSON
	defb 0bah,0b3h,0ach,0b0h,0b1h,0f5h	; 0da7
; sistema 128: UVIR
	defb 0aah,0a9h,0b6h,0adh,0f5h	; 0dad
; sistema 129: MAGOLLA
	defb 0b2h,0beh,0b8h,0b0h,0b3h,0b3h,0beh,0f5h	; 0db2
; sistema 130: MAPUL
	defb 0b2h,0beh,0afh,0aah,0b3h,0f5h	; 0dba
; sistema 131: PD-AA
	defb 0afh,0bbh,0d2h,0beh,0beh,0f5h	; 0dc0
; sistema 132: CHAPO
	defb 0bch,0b7h,0beh,0afh,0b0h,0f5h	; 0dc6
; sistema 133: PRILU
	defb 0afh,0adh,0b6h,0b3h,0aah,0f5h	; 0dcc
; sistema 134: HODOSE
	defb 0b7h,0b0h,0bbh,0b0h,0ach,0bah,0f5h	; 0dd2
; sistema 135: UPI-CO
	defb 0aah,0afh,0b6h,0d2h,0bch,0b0h,0f5h	; 0dd9
; sistema 136: ENTRAR
	defb 0bah,0b1h,0abh,0adh,0beh,0adh,0f5h	; 0de0
; sistema 137: SALIR
	defb 0ach,0beh,0b3h,0b6h,0adh,0f5h	; 0de7
; sistema 138: CARLINGA
	defb 0bch,0beh,0adh,0b3h,0b6h,0b1h,0b8h,0beh,0f5h	; 0ded
; sistema 139: BAJAR
	defb 0bdh,0beh,0b5h,0beh,0adh,0f5h	; 0df6
; sistema 140: SUBIR
	defb 0ach,0aah,0bdh,0b6h,0adh,0f5h	; 0dfc
; sistema 141: UA-VACU
	defb 0aah,0beh,0d2h,0a9h,0beh,0bch,0aah,0f5h	; 0e02
; sistema 142: VEECO
	defb 0a9h,0bah,0bah,0bch,0b0h,0f5h	; 0e0a
; sistema 143: 
	defb 0f5h	; 0e10
; sistema 144: 
	defb 0f5h	; 0e11
; sistema 145: PANELES
	defb 0afh,0beh,0b1h,0bah,0b3h,0bah,0ach,0f5h	; 0e12
; sistema 146: CAJA
	defb 0bch,0beh,0b5h,0beh,0f5h	; 0e1a
; sistema 147: CRISTALES
	defb 0bch,0adh,0b6h,0ach,0abh,0beh,0b3h,0bah,0ach,0f5h	; 0e1f
; sistema 148: SECUENCIAS
	defb 0ach,0bah,0bch,0aah,0bah,0b1h,0bch,0b6h,0beh,0ach,0f5h	; 0e29
; sistema 149: 
	defb 0f5h	; 0e34
; sistema 150: 
	defb 0f5h	; 0e35
; sistema 151: RAMAUT
	defb 0adh,0beh,0b2h,0beh,0aah,0abh,0f5h	; 0e36
; sistema 152: FOCOEX
	defb 0b9h,0b0h,0bch,0b0h,0bah,0a7h,0f5h	; 0e3d
; sistema 153: SERPOS
	defb 0ach,0bah,0adh,0afh,0b0h,0ach,0f5h	; 0e44
; sistema 154: UA-E
	defb 0aah,0beh,0d2h,0bah,0f5h	; 0e4b
; sistema 155: CUPULA
	defb 0bch,0aah,0afh,0aah,0b3h,0beh,0f5h	; 0e50
; sistema 156: SER ALADO
	defb 0ach,0bah,0adh,0dfh,0beh,0b3h,0beh,0bbh,0b0h,0f5h	; 0e57
; sistema 157: 
	defb 0f5h	; 0e61
; sistema 158: 
	defb 0f5h	; 0e62
; sistema 159: LEGAMO
	defb 0b3h,0bah,0b8h,0beh,0b2h,0b0h,0f5h	; 0e63
; sistema 160: SAURIOS
	defb 0ach,0beh,0aah,0adh,0b6h,0b0h,0ach,0f5h	; 0e6a
; sistema 161: 
	defb 0f5h	; 0e72
; sistema 162: 
	defb 0f5h	; 0e73
; sistema 163: ROJO
	defb 0adh,0b0h,0b5h,0b0h,0f5h	; 0e74
; sistema 164: AMARILLO
	defb 0beh,0b2h,0beh,0adh,0b6h,0b3h,0b3h,0b0h,0f5h	; 0e79
; sistema 165: VERDE
	defb 0a9h,0bah,0adh,0bbh,0bah,0f5h	; 0e82
; sistema 166: AZUL
	defb 0beh,0a5h,0aah,0b3h,0f5h	; 0e88
; sistema 167: PLATEADO
	defb 0afh,0b3h,0beh,0abh,0bah,0beh,0bbh,0b0h,0f5h	; 0e8d
; sistema 168: NARANJA
	defb 0b1h,0beh,0adh,0beh,0b1h,0b5h,0beh,0f5h	; 0e96
; sistema 169: BLANCO
	defb 0bdh,0b3h,0beh,0b1h,0bch,0b0h,0f5h	; 0e9e
; sistema 170: GRIS
	defb 0b8h,0adh,0b6h,0ach,0f5h	; 0ea5
; sistema 171: VIOLETA
	defb 0a9h,0b6h,0b0h,0b3h,0bah,0abh,0beh,0f5h	; 0eaa
; sistema 172: NIPROSTATO
	defb 0b1h,0b6h,0afh,0adh,0b0h,0ach,0abh,0beh,0abh,0b0h,0f5h	; 0eb2
; sistema 173: BUTAZONITO
	defb 0bdh,0aah,0abh,0beh,0a5h,0b0h,0b1h,0b6h,0abh,0b0h,0f5h	; 0ebd
; sistema 174: METAFAZOSO
	defb 0b2h,0bah,0abh,0beh,0b9h,0beh,0a5h,0b0h,0ach,0b0h,0f5h	; 0ec8
; sistema 175: SULFíDRICO
	defb 0ach,0aah,0b3h,0b9h,0e8h,0bbh,0adh,0b6h,0bch,0b0h,0f5h	; 0ed3
; sistema 176: OXILíTICO
	defb 0b0h,0a7h,0b6h,0b3h,0e8h,0abh,0b6h,0bch,0b0h,0f5h	; 0ede
; sistema 177: ANHIDRIDO
	defb 0beh,0b1h,0b7h,0b6h,0bbh,0adh,0b6h,0bbh,0b0h,0f5h	; 0ee8
; sistema 178: FLATOPASTO
	defb 0b9h,0b3h,0beh,0abh,0b0h,0afh,0beh,0ach,0abh,0b0h,0f5h	; 0ef2
; sistema 179: GASNURITO
	defb 0b8h,0beh,0ach,0b1h,0aah,0adh,0b6h,0abh,0b0h,0f5h	; 0efd
; sistema 180: MESKINATO
	defb 0b2h,0bah,0ach,0b4h,0b6h,0b1h,0beh,0abh,0b0h,0f5h	; 0f07
; sistema 181: MZ-5
	defb 0b2h,0a5h,0d2h,0cah,0f5h	; 0f11
; sistema 182: XI-KA+
	defb 0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0f5h	; 0f16
; sistema 183: ROMI
	defb 0adh,0b0h,0b2h,0b6h,0f5h	; 0f1d
; sistema 184: NIMBUS
	defb 0b1h,0b6h,0b2h,0bdh,0aah,0ach,0f5h	; 0f22
; sistema 185: DINUS
	defb 0bbh,0b6h,0b1h,0aah,0ach,0f5h	; 0f29
; sistema 186: PIRITO
	defb 0afh,0b6h,0adh,0b6h,0abh,0b0h,0f5h	; 0f2f

; ===== LOS MENSAJES DEL SISTEMA: donde esta cada texto =====
DATA_mensajes_del_sistema:
; donde empieza cada uno
	defw 0076dh,0076eh,0077ah,0077dh,0077fh,00782h,007b2h,007e5h	; 0f36
	defw 007fdh,00808h,00810h,00829h,00838h,00848h,00857h,00858h	; 0f46
	defw 0085fh,00860h,00875h,00883h,008a5h,008a8h,008aah,008ach	; 0f56
	defw 008bdh,008c8h,008cah,008cbh,008edh,008f7h,00902h,00904h	; 0f66
	defw 00906h,0090bh,0090ch,00919h,00928h,00937h,00949h,0095ch	; 0f76
	defw 0096bh,00981h,00998h,009c8h,009dbh,009e6h,009eeh,009f1h	; 0f86
	defw 009f5h,009f8h,00a04h,00a18h,00a1bh,00a23h,00a2bh,00a35h	; 0f96
	defw 00a48h,00a49h,00a63h,00a64h,00a75h,00a8ah,00a9fh,00aaeh	; 0fa6
	defw 00abdh,00ae2h,00b04h,00b0eh,00b1ch,00bb2h,00bf4h,00c0fh	; 0fb6
	defw 00c1eh,00c21h,00c30h,00c31h,00c40h,00c4ah,00c4eh,00c52h	; 0fc6
	defw 00c5bh,00c6ch,00c6eh,00c70h,00c73h,00c77h,00c7fh,00c8ah	; 0fd6
	defw 00c92h,00c98h,00ca1h,00ca8h,00cadh,00cb6h,00cbch,00cc2h	; 0fe6
	defw 00cc8h,00ccfh,00cd7h,00ce0h,00ce9h,00cf2h,00cfch,00d04h	; 0ff6
	defw 00d0dh,00d17h,00d18h,00d1dh,00d27h,00d32h,00d38h,00d43h	; 1006
	defw 00d4ch,00d57h,00d60h,00d6bh,00d70h,00d77h,00d7eh,00d84h	; 1016
	defw 00d8bh,00d8ch,00d8dh,00d8eh,00d95h,00d9ch,00da1h,00da7h	; 1026
	defw 00dadh,00db2h,00dbah,00dc0h,00dc6h,00dcch,00dd2h,00dd9h	; 1036
	defw 00de0h,00de7h,00dedh,00df6h,00dfch,00e02h,00e0ah,00e10h	; 1046
	defw 00e11h,00e12h,00e1ah,00e1fh,00e29h,00e34h,00e35h,00e36h	; 1056
	defw 00e3dh,00e44h,00e4bh,00e50h,00e57h,00e61h,00e62h,00e63h	; 1066
	defw 00e6ah,00e72h,00e73h,00e74h,00e79h,00e82h,00e88h,00e8dh	; 1076
	defw 00e96h,00e9eh,00ea5h,00eaah,00eb2h,00ebdh,00ec8h,00ed3h	; 1086
	defw 00edeh,00ee8h,00ef2h,00efdh,00f07h,00f11h,00f16h,00f1dh	; 1096
	defw 00f22h,00f29h,00f2fh	; 10a6

; ===== LOS MENSAJES: los textos, con los bits al reves =====
DATA_mensajes_0:
; mensaje 0: Primera parte de "La CONGA contra el CELO", creada por el equipo A.D. en un período de sobredosis y con la colaboración de Eva Samitier, Tim
; Gilberts y Juanjo Muñoz.
	defb 0afh,08dh,096h,092h,09ah,08dh,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,09bh,09ah	; 10ac
	defb 0dfh,0ddh,0b3h,09eh,0dfh,0bch,0b0h,0b1h,0b8h,0beh,0dfh,09ch,090h,091h,08bh,08dh	; 10bc
	defb 09eh,0dfh,09ah,093h,0dfh,0bch,0bah,0b3h,0b0h,0ddh,0d3h,0dfh,09ch,08dh,09ah,09eh	; 10cc
	defb 09bh,09eh,0dfh,08fh,090h,08dh,0dfh,09ah,093h,0dfh,09ah,08eh,08ah,096h,08fh,090h	; 10dc
	defb 0dfh,0beh,0d1h,0bbh,0d1h,0dfh,09ah,091h,0dfh,08ah,091h,0dfh,08fh,09ah,08dh,0e8h	; 10ec
	defb 090h,09bh,090h,0dfh,09bh,09ah,0dfh,08ch,090h,09dh,08dh,09ah,09bh,090h,08ch,096h	; 10fc
	defb 08ch,0dfh,086h,0dfh,09ch,090h,091h,0dfh,093h,09eh,0dfh,09ch,090h,093h,09eh,09dh	; 110c
	defb 090h,08dh,09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,0bah,089h,09eh,0dfh,0ach	; 111c
	defb 09eh,092h,096h,08bh,096h,09ah,08dh,0d3h,0dfh,0abh,096h,092h,0dfh,0b8h,096h,093h	; 112c
	defb 09dh,09ah,08dh,08bh,08ch,0dfh,086h,0dfh,0b5h,08ah,09eh,091h,095h,090h,0dfh,0b2h	; 113c
	defb 08ah,0e5h,090h,085h,0d1h,0f5h	; 114c
; mensaje 1: -
	defb 0d2h,0f5h	; 1152
; mensaje 2: 0
	defb 0cfh,0f5h	; 1154
; mensaje 3: OPCION DENEGADA
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0b0h,0afh,0bch	; 1156
	defb 0b6h,0b0h,0b1h,0dfh,0bbh,0bah,0b1h,0bah,0b8h,0beh,0bbh,0beh,0f5h	; 1166
; mensaje 4: UA-E EXTERIORES ABIERTAS
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0aah,0beh,0d2h,0bah,0dfh,0bah,0a7h	; 1173
	defb 0abh,0bah,0adh,0b6h,0b0h,0adh,0bah,0ach,0dfh,0beh,0bdh,0b6h,0bah,0adh,0abh,0beh	; 1183
	defb 0ach,0f5h	; 1193
; mensaje 5: UA-E DEPOSITO ABIERTA
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0aah,0beh,0d2h,0bah,0dfh,0bbh	; 1195
	defb 0bah,0afh,0b0h,0ach,0b6h,0abh,0b0h,0dfh,0beh,0bdh,0b6h,0bah,0adh,0abh,0beh,0f5h	; 11a5
; mensaje 6: UA-E CERRADAS
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0aah,0beh,0d2h	; 11b5
	defb 0bah,0dfh,0bch,0bah,0adh,0adh,0beh,0bbh,0beh,0ach,0f5h	; 11c5
; mensaje 7: SECUENCIA DE DESPEGUE ACTIVADA
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0ach,0bah,0bch,0aah,0bah,0b1h,0bch,0b6h,0beh,0dfh	; 11d0
	defb 0bbh,0bah,0dfh,0bbh,0bah,0ach,0afh,0bah,0b8h,0aah,0bah,0dfh,0beh,0bch,0abh,0b6h	; 11e0
	defb 0a9h,0beh,0bbh,0beh,0f5h	; 11f0
; mensaje 8: SECUENCIA DE APROXIMACION ACTIVADA
	defb 0dfh,0dfh,0dfh,0dfh,0ach,0bah,0bch,0aah,0bah,0b1h,0bch,0b6h,0beh,0dfh,0bbh,0bah	; 11f5
	defb 0dfh,0beh,0afh,0adh,0b0h,0a7h,0b6h,0b2h,0beh,0bch,0b6h,0b0h,0b1h,0dfh,0beh,0bch	; 1205
	defb 0abh,0b6h,0a9h,0beh,0bbh,0beh,0f5h	; 1215
; mensaje 9: MANIOBRA DE APROXIMACION EN PROGRESO
	defb 0dfh,0dfh,0dfh,0b2h,0beh,0b1h,0b6h,0b0h,0bdh,0adh,0beh,0dfh,0bbh,0bah,0dfh,0beh	; 121c
	defb 0afh,0adh,0b0h,0a7h,0b6h,0b2h,0beh,0bch,0b6h,0b0h,0b1h,0dfh,0bah,0b1h,0dfh,0afh	; 122c
	defb 0adh,0b0h,0b8h,0adh,0bah,0ach,0b0h,0f5h	; 123c
; mensaje 10: CONTACTO CON SUPERFICIE
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bch,0b0h,0b1h,0abh,0beh,0bch,0abh	; 1244
	defb 0b0h,0dfh,0bch,0b0h,0b1h,0dfh,0ach,0aah,0afh,0bah,0adh,0b9h,0b6h,0bch,0b6h,0bah	; 1254
	defb 0f5h	; 1264
; mensaje 11: ESTAMOS EN
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bah,0ach,0abh,0beh	; 1265
	defb 0b2h,0b0h,0ach,0dfh,0bah,0b1h,0f5h	; 1275
; mensaje 12: INTERIOR DEL ANILLO DORADO
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0b6h,0b1h,0abh,0bah,0adh,0b6h,0b0h,0adh	; 127c
	defb 0dfh,0bbh,0bah,0b3h,0dfh,0beh,0b1h,0b6h,0b3h,0b3h,0b0h,0dfh,0bbh,0b0h,0adh,0beh	; 128c
	defb 0bbh,0b0h,0f5h	; 129c
; mensaje 13: <N H> /     X    Y    Z           X    Y    Z
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 129f
	defb 0dfh,0dfh,0c3h,0b1h,0dfh,0b7h,0c1h,0f2h,0dfh,0dfh,0dfh,0dfh,0a7h,0dfh,0dfh,0dfh	; 12af
	defb 0dfh,0a6h,0dfh,0dfh,0dfh,0dfh,0a5h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 12bf
	defb 0dfh,0dfh,0a7h,0dfh,0dfh,0dfh,0dfh,0a6h,0dfh,0dfh,0dfh,0dfh,0a5h,0f5h	; 12cf
; mensaje 14: ERR 
	defb 0bah,0adh,0adh,0dfh,0f5h	; 12dd
; mensaje 15: SALTO HIPERESPACIAL ACTIVADO
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0ach,0beh,0b3h,0abh,0b0h,0dfh,0b7h,0b6h,0afh	; 12e2
	defb 0bah,0adh,0bah,0ach,0afh,0beh,0bch,0b6h,0beh,0b3h,0dfh,0beh,0bch,0abh,0b6h,0a9h	; 12f2
	defb 0beh,0bbh,0b0h,0f5h	; 1302
; mensaje 16: COMUNICADO DE LA BASE
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bch,0b0h,0b2h,0aah,0b1h,0b6h	; 1306
	defb 0bch,0beh,0bbh,0b0h,0dfh,0bbh,0bah,0dfh,0b3h,0beh,0dfh,0bdh,0beh,0ach,0bah,0f5h	; 1316
; mensaje 17: /        ¡REUNASE CON SUS SUPERIORES!
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0eeh,0adh,0bah,0aah,0b1h,0beh,0ach,0bah	; 1326
	defb 0dfh,0bch,0b0h,0b1h,0dfh,0ach,0aah,0ach,0dfh,0ach,0aah,0afh,0bah,0adh,0b6h,0b0h	; 1336
	defb 0adh,0bah,0ach,0deh,0f5h	; 1346
; mensaje 18: COMUNICADO DEL CRUCERO IMPERIAL VICTORIA
	defb 0bch,0b0h,0b2h,0aah,0b1h,0b6h,0bch,0beh,0bbh,0b0h,0dfh,0bbh,0bah,0b3h,0dfh,0bch	; 134b
	defb 0adh,0aah,0bch,0bah,0adh,0b0h,0dfh,0b6h,0b2h,0afh,0bah,0adh,0b6h,0beh,0b3h,0dfh	; 135b
	defb 0a9h,0b6h,0bch,0abh,0b0h,0adh,0b6h,0beh,0f5h	; 136b
; mensaje 19: ATAQUE DE VESUCOS
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0beh,0abh,0beh	; 1374
	defb 0aeh,0aah,0bah,0dfh,0bbh,0bah,0dfh,0a9h,0bah,0ach,0aah,0bch,0b0h,0ach,0f5h	; 1384
; mensaje 20: ¡CAÑONES EN POSICION!
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0eeh,0bch,0beh,0e4h,0b0h,0b1h	; 1393
	defb 0bah,0ach,0dfh,0bah,0b1h,0dfh,0afh,0b0h,0ach,0b6h,0bch,0b6h,0b0h,0b1h,0deh,0f5h	; 13a3
; mensaje 21: ¡FUEGO!
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 13b3
	defb 0eeh,0b9h,0aah,0bah,0b8h,0b0h,0deh,0f5h	; 13c3
; mensaje 22: ¡BLANCO!
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 13cb
	defb 0eeh,0bdh,0b3h,0beh,0b1h,0bch,0b0h,0deh,0f5h	; 13db
; mensaje 23: IMPACTO RECIBIDO
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0b6h,0b2h,0afh,0beh	; 13e4
	defb 0bch,0abh,0b0h,0dfh,0adh,0bah,0bch,0b6h,0bdh,0b6h,0bbh,0b0h,0f5h	; 13f4
; mensaje 24: SE INICIA AUTORREPACION
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0ach,0bah,0dfh,0b6h,0b1h,0b6h,0bch	; 1401
	defb 0b6h,0beh,0dfh,0beh,0aah,0abh,0b0h,0adh,0adh,0bah,0afh,0beh,0bch,0b6h,0b0h,0b1h	; 1411
	defb 0f5h	; 1421
; mensaje 25: AUTORREPARACION COMPLETA
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0beh,0aah,0abh,0b0h,0adh,0adh,0bah	; 1422
	defb 0afh,0beh,0adh,0beh,0bch,0b6h,0b0h,0b1h,0dfh,0bch,0b0h,0b2h,0afh,0b3h,0bah,0abh	; 1432
	defb 0beh,0f5h	; 1442
; mensaje 26: NAVE:   ASC. /         DEC. /  / BLANCO: ASC. /         DEC. /  / ESCUDOS:
	defb 0b1h,0beh,0a9h,0bah,0c5h,0dfh,0dfh,0dfh,0beh,0ach,0bch,0d1h,0f2h,0dfh,0dfh,0dfh	; 1444
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0bbh,0bah,0bch,0d1h,0f2h,0f2h,0bdh,0b3h,0beh,0b1h,0bch	; 1454
	defb 0b0h,0c5h,0dfh,0beh,0ach,0bch,0d1h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 1464
	defb 0bbh,0bah,0bch,0d1h,0f2h,0f2h,0bah,0ach,0bch,0aah,0bbh,0b0h,0ach,0c5h,0f5h	; 1474
; mensaje 27: +
	defb 0d4h,0f5h	; 1483
; mensaje 28: -
	defb 0d2h,0f5h	; 1485
; mensaje 29: «
	defb 0ech,0f5h	; 1487
; mensaje 30: %%%%%%%%%%%%%
	defb 0dah,0dah,0dah,0dah,0dah,0dah,0dah,0dah,0dah,0dah,0dah,0dah,0dah,0f5h	; 1489
; mensaje 31: *
	defb 0d5h,0f5h	; 1497
; mensaje 32: %
	defb 0dah,0f5h	; 1499
; mensaje 33: &
	defb 0d9h,0f5h	; 149b
; mensaje 34: / Agotados los escudos, tu VEECO se desintegra en una espectacular explosión. Eres ya un COMUCO.{12}{11} / COMUCO = Comando Muerto en
; Combate.
	defb 0f2h,0beh,098h,090h,08bh,09eh,09bh,090h,08ch,0dfh,093h,090h,08ch,0dfh,09ah,08ch	; 149d
	defb 09ch,08ah,09bh,090h,08ch,0d3h,0dfh,08bh,08ah,0dfh,0a9h,0bah,0bah,0bch,0b0h,0dfh	; 14ad
	defb 08ch,09ah,0dfh,09bh,09ah,08ch,096h,091h,08bh,09ah,098h,08dh,09eh,0dfh,09ah,091h	; 14bd
	defb 0dfh,08ah,091h,09eh,0dfh,09ah,08ch,08fh,09ah,09ch,08bh,09eh,09ch,08ah,093h,09eh	; 14cd
	defb 08dh,0dfh,09ah,087h,08fh,093h,090h,08ch,096h,0e7h,091h,0d1h,0dfh,0bah,08dh,09ah	; 14dd
	defb 08ch,0dfh,086h,09eh,0dfh,08ah,091h,0dfh,0bch,0b0h,0b2h,0aah,0bch,0b0h,0d1h,0f3h	; 14ed
	defb 0f4h,0f2h,0bch,0b0h,0b2h,0aah,0bch,0b0h,0dfh,0c2h,0dfh,0bch,090h,092h,09eh,091h	; 14fd
	defb 09bh,090h,0dfh,0b2h,08ah,09ah,08dh,08bh,090h,0dfh,09ah,091h,0dfh,0bch,090h,092h	; 150d
	defb 09dh,09eh,08bh,09ah,0d1h,0f5h	; 151d
; mensaje 35: Te aproximas a la OSCURA AMENAZA. Procedes con la reanimación y transmutación de los COPOYOS a su superficie.{12}{11}La MIFI va a
; comenzar.{12}{11}ORDENES-CLAVE:  /  / CANES VENATICI
	defb 0abh,09ah,0dfh,09eh,08fh,08dh,090h,087h,096h,092h,09eh,08ch,0dfh,09eh,0dfh,093h	; 1523
	defb 09eh,0dfh,0b0h,0ach,0bch,0aah,0adh,0beh,0dfh,0beh,0b2h,0bah,0b1h,0beh,0a5h,0beh	; 1533
	defb 0d1h,0dfh,0afh,08dh,090h,09ch,09ah,09bh,09ah,08ch,0dfh,09ch,090h,091h,0dfh,093h	; 1543
	defb 09eh,0dfh,08dh,09ah,09eh,091h,096h,092h,09eh,09ch,096h,0e7h,091h,0dfh,086h,0dfh	; 1553
	defb 08bh,08dh,09eh,091h,08ch,092h,08ah,08bh,09eh,09ch,096h,0e7h,091h,0dfh,09bh,09ah	; 1563
	defb 0dfh,093h,090h,08ch,0dfh,0bch,0b0h,0afh,0b0h,0a6h,0b0h,0ach,0dfh,09eh,0dfh,08ch	; 1573
	defb 08ah,0dfh,08ch,08ah,08fh,09ah,08dh,099h,096h,09ch,096h,09ah,0d1h,0f3h,0f4h,0b3h	; 1583
	defb 09eh,0dfh,0b2h,0b6h,0b9h,0b6h,0dfh,089h,09eh,0dfh,09eh,0dfh,09ch,090h,092h,09ah	; 1593
	defb 091h,085h,09eh,08dh,0d1h,0f3h,0f4h,0b0h,0adh,0bbh,0bah,0b1h,0bah,0ach,0d2h,0bch	; 15a3
	defb 0b3h,0beh,0a9h,0bah,0c5h,0dfh,0f2h,0f2h,0bch,0beh,0b1h,0bah,0ach,0dfh,0a9h,0bah	; 15b3
	defb 0b1h,0beh,0abh,0b6h,0bch,0b6h,0f5h	; 15c3
; mensaje 36: ORDENES-CLAVE:
	defb 0b0h,0adh,0bbh,0bah,0b1h,0bah,0ach,0d2h,0bch,0b3h,0beh,0a9h,0bah,0c5h,0f5h	; 15ca
; mensaje 37: Al contacto con la TIGA, el mecanismo del OPTOLOCK se activa y la UA-E-VEECO se abre con un silbido.
	defb 0beh,093h,0dfh,09ch,090h,091h,08bh,09eh,09ch,08bh,090h,0dfh,09ch,090h,091h,0dfh	; 15d9
	defb 093h,09eh,0dfh,0abh,0b6h,0b8h,0beh,0d3h,0dfh,09ah,093h,0dfh,092h,09ah,09ch,09eh	; 15e9
	defb 091h,096h,08ch,092h,090h,0dfh,09bh,09ah,093h,0dfh,0b0h,0afh,0abh,0b0h,0b3h,0b0h	; 15f9
	defb 0bch,0b4h,0dfh,08ch,09ah,0dfh,09eh,09ch,08bh,096h,089h,09eh,0dfh,086h,0dfh,093h	; 1609
	defb 09eh,0dfh,0aah,0beh,0d2h,0bah,0d2h,0a9h,0bah,0bah,0bch,0b0h,0dfh,08ch,09ah,0dfh	; 1619
	defb 09eh,09dh,08dh,09ah,0dfh,09ch,090h,091h,0dfh,08ah,091h,0dfh,08ch,096h,093h,09dh	; 1629
	defb 096h,09bh,090h,0d1h,0f5h	; 1639
; mensaje 38: Al contacto con tu mano, el CHAPO vibra. Sientes un raro cosquilleo.
	defb 0beh,093h,0dfh,09ch,090h,091h,08bh,09eh,09ch,08bh,090h,0dfh,09ch,090h,091h,0dfh	; 163e
	defb 08bh,08ah,0dfh,092h,09eh,091h,090h,0d3h,0dfh,09ah,093h,0dfh,0bch,0b7h,0beh,0afh	; 164e
	defb 0b0h,0dfh,089h,096h,09dh,08dh,09eh,0d1h,0dfh,0ach,096h,09ah,091h,08bh,09ah,08ch	; 165e
	defb 0dfh,08ah,091h,0dfh,08dh,09eh,08dh,090h,0dfh,09ch,090h,08ch,08eh,08ah,096h,093h	; 166e
	defb 093h,09ah,090h,0d1h,0f5h	; 167e
; mensaje 39: Con un suave "Puff", el PD-AA se desmoleculariza al penetrar aire en su interior.
	defb 0bch,090h,091h,0dfh,08ah,091h,0dfh,08ch,08ah,09eh,089h,09ah,0dfh,0ddh,0afh,08ah	; 1683
	defb 099h,099h,0ddh,0d3h,0dfh,09ah,093h,0dfh,0afh,0bbh,0d2h,0beh,0beh,0dfh,08ch,09ah	; 1693
	defb 0dfh,09bh,09ah,08ch,092h,090h,093h,09ah,09ch,08ah,093h,09eh,08dh,096h,085h,09eh	; 16a3
	defb 0dfh,09eh,093h,0dfh,08fh,09ah,091h,09ah,08bh,08dh,09eh,08dh,0dfh,09eh,096h,08dh	; 16b3
	defb 09ah,0dfh,09ah,091h,0dfh,08ch,08ah,0dfh,096h,091h,08bh,09ah,08dh,096h,090h,08dh	; 16c3
	defb 0d1h,0f5h	; 16d3
; mensaje 40: Un HODOSE se forma en el interior del PD-AA.{12}{11}Pronto el HODOSE comienza parpadear y a desvanecerse.
	defb 0aah,091h,0dfh,0b7h,0b0h,0bbh,0b0h,0ach,0bah,0dfh,08ch,09ah,0dfh,099h,090h,08dh	; 16d5
	defb 092h,09eh,0dfh,09ah,091h,0dfh,09ah,093h,0dfh,096h,091h,08bh,09ah,08dh,096h,090h	; 16e5
	defb 08dh,0dfh,09bh,09ah,093h,0dfh,0afh,0bbh,0d2h,0beh,0beh,0d1h,0f3h,0f4h,0afh,08dh	; 16f5
	defb 090h,091h,08bh,090h,0dfh,09ah,093h,0dfh,0b7h,0b0h,0bbh,0b0h,0ach,0bah,0dfh,09ch	; 1705
	defb 090h,092h,096h,09ah,091h,085h,09eh,0dfh,08fh,09eh,08dh,08fh,09eh,09bh,09ah,09eh	; 1715
	defb 08dh,0dfh,086h,0dfh,09eh,0dfh,09bh,09ah,08ch,089h,09eh,091h,09ah,09ch,09ah,08dh	; 1725
	defb 08ch,09ah,0d1h,0f5h	; 1735
; mensaje 41: En cuestión de segundos el HODOSE se apaga y el PD-AA se desmoleculariza en tus manos.
	defb 0bah,091h,0dfh,09ch,08ah,09ah,08ch,08bh,096h,0e7h,091h,0dfh,09bh,09ah,0dfh,08ch	; 1739
	defb 09ah,098h,08ah,091h,09bh,090h,08ch,0dfh,09ah,093h,0dfh,0b7h,0b0h,0bbh,0b0h,0ach	; 1749
	defb 0bah,0dfh,08ch,09ah,0dfh,09eh,08fh,09eh,098h,09eh,0dfh,086h,0dfh,09ah,093h,0dfh	; 1759
	defb 0afh,0bbh,0d2h,0beh,0beh,0dfh,08ch,09ah,0dfh,09bh,09ah,08ch,092h,090h,093h,09ah	; 1769
	defb 09ch,08ah,093h,09eh,08dh,096h,085h,09eh,0dfh,09ah,091h,0dfh,08bh,08ah,08ch,0dfh	; 1779
	defb 092h,09eh,091h,090h,08ch,0d1h,0f5h	; 1789
; mensaje 42: Con tus torpes manipulaciones la UVIR explota, decorando el paisaje con tus MUSAVIS.
	defb 0bch,090h,091h,0dfh,08bh,08ah,08ch,0dfh,08bh,090h,08dh,08fh,09ah,08ch,0dfh,092h	; 1790
	defb 09eh,091h,096h,08fh,08ah,093h,09eh,09ch,096h,090h,091h,09ah,08ch,0dfh,093h,09eh	; 17a0
	defb 0dfh,0aah,0a9h,0b6h,0adh,0dfh,09ah,087h,08fh,093h,090h,08bh,09eh,0d3h,0dfh,09bh	; 17b0
	defb 09ah,09ch,090h,08dh,09eh,091h,09bh,090h,0dfh,09ah,093h,0dfh,08fh,09eh,096h,08ch	; 17c0
	defb 09eh,095h,09ah,0dfh,09ch,090h,091h,0dfh,08bh,08ah,08ch,0dfh,0b2h,0aah,0ach,0beh	; 17d0
	defb 0a9h,0b6h,0ach,0d1h,0f5h	; 17e0
; mensaje 43: ¡Error garrafal!. Sin presión ni atmósfera, pronto estás dando graciosas BOTIPESECS.{12}{11}BOTIPESEC : Boqueadas Tipo Pez en Secano.
	defb 0eeh,0bah,08dh,08dh,090h,08dh,0dfh,098h,09eh,08dh,08dh,09eh,099h,09eh,093h,0deh	; 17e5
	defb 0d1h,0dfh,0ach,096h,091h,0dfh,08fh,08dh,09ah,08ch,096h,0e7h,091h,0dfh,091h,096h	; 17f5
	defb 0dfh,09eh,08bh,092h,0e7h,08ch,099h,09ah,08dh,09eh,0d3h,0dfh,08fh,08dh,090h,091h	; 1805
	defb 08bh,090h,0dfh,09ah,08ch,08bh,0eah,08ch,0dfh,09bh,09eh,091h,09bh,090h,0dfh,098h	; 1815
	defb 08dh,09eh,09ch,096h,090h,08ch,09eh,08ch,0dfh,0bdh,0b0h,0abh,0b6h,0afh,0bah,0ach	; 1825
	defb 0bah,0bch,0ach,0d1h,0f3h,0f4h,0bdh,0b0h,0abh,0b6h,0afh,0bah,0ach,0bah,0bch,0dfh	; 1835
	defb 0c5h,0dfh,0bdh,090h,08eh,08ah,09ah,09eh,09bh,09eh,08ch,0dfh,0abh,096h,08fh,090h	; 1845
	defb 0dfh,0afh,09ah,085h,0dfh,09ah,091h,0dfh,0ach,09ah,09ch,09eh,091h,090h,0d1h,0f5h	; 1855
; mensaje 44: Has dejado a 
	defb 0b7h,09eh,08ch,0dfh,09bh,09ah,095h,09eh,09bh,090h,0dfh,09eh,0dfh,0f5h	; 1865
; mensaje 45: en Animación Suspendida, sus moléculas pasan directamente al DEPO de tu VEECO.
	defb 0dfh,09ah,091h,0dfh,0beh,091h,096h,092h,09eh,09ch,096h,0e7h,091h,0dfh,0ach,08ah	; 1873
	defb 08ch,08fh,09ah,091h,09bh,096h,09bh,09eh,0d3h,0dfh,08ch,08ah,08ch,0dfh,092h,090h	; 1883
	defb 093h,0e9h,09ch,08ah,093h,09eh,08ch,0dfh,08fh,09eh,08ch,09eh,091h,0dfh,09bh,096h	; 1893
	defb 08dh,09ah,09ch,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,09eh,093h,0dfh,0bbh,0bah	; 18a3
	defb 0afh,0b0h,0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,0a9h,0bah,0bah,0bch,0b0h,0d1h,0f5h	; 18b3
; mensaje 46: /         ¡ENHORABUENA! /  / CONTACTO CON COPOYOS POSITIVO. /  /       PROCEDA FASE FINAL. /  /         SIGUEN INSTRUCCIONES:{12}{11} /  
; 1-NUEVAS COO: HCL MED QBD /   2-NUEVA MISION: DESTRUCCION /     CELO DE LA OA /   3-COPOYOS SON SACRIFICABLES /   4-DETECTADO AUMENTO EN LA /
; CONCENTRACION DE VESUCOS /  / ------------SUERTE------------
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0eeh,0bah,0b1h,0b7h,0b0h,0adh,0beh	; 18c3
	defb 0bdh,0aah,0bah,0b1h,0beh,0deh,0f2h,0f2h,0bch,0b0h,0b1h,0abh,0beh,0bch,0abh,0b0h	; 18d3
	defb 0dfh,0bch,0b0h,0b1h,0dfh,0bch,0b0h,0afh,0b0h,0a6h,0b0h,0ach,0dfh,0afh,0b0h,0ach	; 18e3
	defb 0b6h,0abh,0b6h,0a9h,0b0h,0d1h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0afh,0adh	; 18f3
	defb 0b0h,0bch,0bah,0bbh,0beh,0dfh,0b9h,0beh,0ach,0bah,0dfh,0b9h,0b6h,0b1h,0beh,0b3h	; 1903
	defb 0d1h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0ach,0b6h,0b8h,0aah,0bah	; 1913
	defb 0b1h,0dfh,0b6h,0b1h,0ach,0abh,0adh,0aah,0bch,0bch,0b6h,0b0h,0b1h,0bah,0ach,0c5h	; 1923
	defb 0f3h,0f4h,0f2h,0dfh,0dfh,0ceh,0d2h,0b1h,0aah,0bah,0a9h,0beh,0ach,0dfh,0bch,0b0h	; 1933
	defb 0b0h,0c5h,0dfh,0b7h,0bch,0b3h,0dfh,0b2h,0bah,0bbh,0dfh,0aeh,0bdh,0bbh,0f2h,0dfh	; 1943
	defb 0dfh,0cdh,0d2h,0b1h,0aah,0bah,0a9h,0beh,0dfh,0b2h,0b6h,0ach,0b6h,0b0h,0b1h,0c5h	; 1953
	defb 0dfh,0bbh,0bah,0ach,0abh,0adh,0aah,0bch,0bch,0b6h,0b0h,0b1h,0f2h,0dfh,0dfh,0dfh	; 1963
	defb 0dfh,0bch,0bah,0b3h,0b0h,0dfh,0bbh,0bah,0dfh,0b3h,0beh,0dfh,0b0h,0beh,0f2h,0dfh	; 1973
	defb 0dfh,0cch,0d2h,0bch,0b0h,0afh,0b0h,0a6h,0b0h,0ach,0dfh,0ach,0b0h,0b1h,0dfh,0ach	; 1983
	defb 0beh,0bch,0adh,0b6h,0b9h,0b6h,0bch,0beh,0bdh,0b3h,0bah,0ach,0f2h,0dfh,0dfh,0cbh	; 1993
	defb 0d2h,0bbh,0bah,0abh,0bah,0bch,0abh,0beh,0bbh,0b0h,0dfh,0beh,0aah,0b2h,0bah,0b1h	; 19a3
	defb 0abh,0b0h,0dfh,0bah,0b1h,0dfh,0b3h,0beh,0f2h,0dfh,0dfh,0dfh,0dfh,0bch,0b0h,0b1h	; 19b3
	defb 0bch,0bah,0b1h,0abh,0adh,0beh,0bch,0b6h,0b0h,0b1h,0dfh,0bbh,0bah,0dfh,0a9h,0bah	; 19c3
	defb 0ach,0aah,0bch,0b0h,0ach,0f2h,0f2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h	; 19d3
	defb 0d2h,0d2h,0d2h,0ach,0aah,0bah,0adh,0abh,0bah,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h,0d2h	; 19e3
	defb 0d2h,0d2h,0d2h,0d2h,0d2h,0f5h	; 19f3
; mensaje 47: Active secuencia cromática.
	defb 0beh,09ch,08bh,096h,089h,09ah,0dfh,08ch,09ah,09ch,08ah,09ah,091h,09ch,096h,09eh	; 19f9
	defb 0dfh,09ch,08dh,090h,092h,0eah,08bh,096h,09ch,09eh,0d1h,0f5h	; 1a09
; mensaje 48: Los pétreos devuelven secuencias de color con 
	defb 0b3h,090h,08ch,0dfh,08fh,0e9h,08bh,08dh,09ah,090h,08ch,0dfh,09bh,09ah,089h,08ah	; 1a15
	defb 09ah,093h,089h,09ah,091h,0dfh,08ch,09ah,09ch,08ah,09ah,091h,09ch,096h,09eh,08ch	; 1a25
	defb 0dfh,09bh,09ah,0dfh,09ch,090h,093h,090h,08dh,0dfh,09ch,090h,091h,0dfh,0f5h	; 1a35
; mensaje 49: un tono negro y dos blancos.
	defb 08ah,091h,0dfh,08bh,090h,091h,090h,0dfh,091h,09ah,098h,08dh,090h,0dfh,086h,0dfh	; 1a44
	defb 09bh,090h,08ch,0dfh,09dh,093h,09eh,091h,09ch,090h,08ch,0d1h,0f5h	; 1a54
; mensaje 50: dos tonos negros y uno blanco.
	defb 09bh,090h,08ch,0dfh,08bh,090h,091h,090h,08ch,0dfh,091h,09ah,098h,08dh,090h,08ch	; 1a61
	defb 0dfh,086h,0dfh,08ah,091h,090h,0dfh,09dh,093h,09eh,091h,09ch,090h,0d1h,0f5h	; 1a71
; mensaje 51: tres tonos negros.
	defb 08bh,08dh,09ah,08ch,0dfh,08bh,090h,091h,090h,08ch,0dfh,091h,09ah,098h,08dh,090h	; 1a80
	defb 08ch,0d1h,0f5h	; 1a90
; mensaje 52: {12}{11}Un Petreo se desprende de la formación rocosa y se te aproxima.
	defb 0f3h,0f4h,0aah,091h,0dfh,0afh,09ah,08bh,08dh,09ah,090h,0dfh,08ch,09ah,0dfh,09bh	; 1a93
	defb 09ah,08ch,08fh,08dh,09ah,091h,09bh,09ah,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,099h	; 1aa3
	defb 090h,08dh,092h,09eh,09ch,096h,0e7h,091h,0dfh,08dh,090h,09ch,090h,08ch,09eh,0dfh	; 1ab3
	defb 086h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh,09eh,08fh,08dh,090h,087h,096h,092h,09eh	; 1ac3
	defb 0d1h,0f5h	; 1ad3
; mensaje 53: Los angelicales vibrocantan en tono más bajo.
	defb 0b3h,090h,08ch,0dfh,09eh,091h,098h,09ah,093h,096h,09ch,09eh,093h,09ah,08ch,0dfh	; 1ad5
	defb 089h,096h,09dh,08dh,090h,09ch,09eh,091h,08bh,09eh,091h,0dfh,09ah,091h,0dfh,08bh	; 1ae5
	defb 090h,091h,090h,0dfh,092h,0eah,08ch,0dfh,09dh,09eh,095h,090h,0d1h,0f5h	; 1af5
; mensaje 54: Los angelicales vibrocantan en tono más alto.
	defb 0b3h,090h,08ch,0dfh,09eh,091h,098h,09ah,093h,096h,09ch,09eh,093h,09ah,08ch,0dfh	; 1b03
	defb 089h,096h,09dh,08dh,090h,09ch,09eh,091h,08bh,09eh,091h,0dfh,09ah,091h,0dfh,08bh	; 1b13
	defb 090h,091h,090h,0dfh,092h,0eah,08ch,0dfh,09eh,093h,08bh,090h,0d1h,0f5h	; 1b23
; mensaje 55: Un refulgente angelical cesa en sus evoluciones aéreas y se te acerca.
	defb 0aah,091h,0dfh,08dh,09ah,099h,08ah,093h,098h,09ah,091h,08bh,09ah,0dfh,09eh,091h	; 1b31
	defb 098h,09ah,093h,096h,09ch,09eh,093h,0dfh,09ch,09ah,08ch,09eh,0dfh,09ah,091h,0dfh	; 1b41
	defb 08ch,08ah,08ch,0dfh,09ah,089h,090h,093h,08ah,09ch,096h,090h,091h,09ah,08ch,0dfh	; 1b51
	defb 09eh,0e9h,08dh,09ah,09eh,08ch,0dfh,086h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh,09eh	; 1b61
	defb 09ch,09ah,08dh,09ch,09eh,0d1h,0f5h	; 1b71
; mensaje 56: Active emisión olfativa.
	defb 0beh,09ch,08bh,096h,089h,09ah,0dfh,09ah,092h,096h,08ch,096h,0e7h,091h,0dfh,090h	; 1b78
	defb 093h,099h,09eh,08bh,096h,089h,09eh,0d1h,0f5h	; 1b88
; mensaje 57: Los saurios contraen sus bolsas gaseosas y emiten 
	defb 0b3h,090h,08ch,0dfh,08ch,09eh,08ah,08dh,096h,090h,08ch,0dfh,09ch,090h,091h,08bh	; 1b91
	defb 08dh,09eh,09ah,091h,0dfh,08ch,08ah,08ch,0dfh,09dh,090h,093h,08ch,09eh,08ch,0dfh	; 1ba1
	defb 098h,09eh,08ch,09ah,090h,08ch,09eh,08ch,0dfh,086h,0dfh,09ah,092h,096h,08bh,09ah	; 1bb1
	defb 091h,0dfh,0f5h	; 1bc1
; mensaje 58: un olor fétido y dos aromáticos.
	defb 08ah,091h,0dfh,090h,093h,090h,08dh,0dfh,099h,0e9h,08bh,096h,09bh,090h,0dfh,086h	; 1bc4
	defb 0dfh,09bh,090h,08ch,0dfh,09eh,08dh,090h,092h,0eah,08bh,096h,09ch,090h,08ch,0d1h	; 1bd4
	defb 0f5h	; 1be4
; mensaje 59: dos olores fétidos y uno aromático.
	defb 09bh,090h,08ch,0dfh,090h,093h,090h,08dh,09ah,08ch,0dfh,099h,0e9h,08bh,096h,09bh	; 1be5
	defb 090h,08ch,0dfh,086h,0dfh,08ah,091h,090h,0dfh,09eh,08dh,090h,092h,0eah,08bh,096h	; 1bf5
	defb 09ch,090h,0d1h,0f5h	; 1c05
; mensaje 60: tres olores altamente apestosos.
	defb 08bh,08dh,09ah,08ch,0dfh,090h,093h,090h,08dh,09ah,08ch,0dfh,09eh,093h,08bh,09eh	; 1c09
	defb 092h,09ah,091h,08bh,09ah,0dfh,09eh,08fh,09ah,08ch,08bh,090h,08ch,090h,08ch,0d1h	; 1c19
	defb 0f5h	; 1c29
; mensaje 61: {11}Un pesado Saurio sale de su charco y se te aproxima.
	defb 0f4h,0aah,091h,0dfh,08fh,09ah,08ch,09eh,09bh,090h,0dfh,0ach,09eh,08ah,08dh,096h	; 1c2a
	defb 090h,0dfh,08ch,09eh,093h,09ah,0dfh,09bh,09ah,0dfh,08ch,08ah,0dfh,09ch,097h,09eh	; 1c3a
	defb 08dh,09ch,090h,0dfh,086h,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh,09eh,08fh,08dh,090h	; 1c4a
	defb 087h,096h,092h,09eh,0d1h,0f5h	; 1c5a
; mensaje 62: DUROLITIA
	defb 0bbh,0aah,0adh,0b0h,0b3h,0b6h,0abh,0b6h,0beh,0f5h	; 1c60
; mensaje 63: TECNODIA
	defb 0abh,0bah,0bch,0b1h,0b0h,0bbh,0b6h,0beh,0f5h	; 1c6a
; mensaje 64: PARADISO
	defb 0afh,0beh,0adh,0beh,0bbh,0b6h,0ach,0b0h,0f5h	; 1c73
; mensaje 65: VIPERIA
	defb 0a9h,0b6h,0afh,0bah,0adh,0b6h,0beh,0f5h	; 1c7c
; mensaje 66: Has vuelto al Anillo Dorado.{12}{11}Saliste como un COSME, debías volver como un orgulloso CORME; pero ahora eres un vulgar
; COFRATO.{12}{11}Según  normas de la CONGA acabas de ganarte el pase al rango de BG. (Tu más secreta ilusión).
	defb 0b7h,09eh,08ch,0dfh,089h,08ah,09ah,093h,08bh,090h,0dfh,09eh,093h,0dfh,0beh,091h	; 1c84
	defb 096h,093h,093h,090h,0dfh,0bbh,090h,08dh,09eh,09bh,090h,0d1h,0f3h,0f4h,0ach,09eh	; 1c94
	defb 093h,096h,08ch,08bh,09ah,0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,0dfh,0bch,0b0h	; 1ca4
	defb 0ach,0b2h,0bah,0d3h,0dfh,09bh,09ah,09dh,0e8h,09eh,08ch,0dfh,089h,090h,093h,089h	; 1cb4
	defb 09ah,08dh,0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,0dfh,090h,08dh,098h,08ah,093h	; 1cc4
	defb 093h,090h,08ch,090h,0dfh,0bch,0b0h,0adh,0b2h,0bah,0c4h,0dfh,08fh,09ah,08dh,090h	; 1cd4
	defb 0dfh,09eh,097h,090h,08dh,09eh,0dfh,09ah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh,089h	; 1ce4
	defb 08ah,093h,098h,09eh,08dh,0dfh,0bch,0b0h,0b9h,0adh,0beh,0abh,0b0h,0d1h,0f3h,0f4h	; 1cf4
	defb 0ach,09ah,098h,0e6h,091h,0dfh,0dfh,091h,090h,08dh,092h,09eh,08ch,0dfh,09bh,09ah	; 1d04
	defb 0dfh,093h,09eh,0dfh,0bch,0b0h,0b1h,0b8h,0beh,0dfh,09eh,09ch,09eh,09dh,09eh,08ch	; 1d14
	defb 0dfh,09bh,09ah,0dfh,098h,09eh,091h,09eh,08dh,08bh,09ah,0dfh,09ah,093h,0dfh,08fh	; 1d24
	defb 09eh,08ch,09ah,0dfh,09eh,093h,0dfh,08dh,09eh,091h,098h,090h,0dfh,09bh,09ah,0dfh	; 1d34
	defb 0bdh,0b8h,0d1h,0dfh,0d7h,0abh,08ah,0dfh,092h,0eah,08ch,0dfh,08ch,09ah,09ch,08dh	; 1d44
	defb 09ah,08bh,09eh,0dfh,096h,093h,08ah,08ch,096h,0e7h,091h,0d6h,0d1h,0f5h	; 1d54
; mensaje 67: Pronto aparece un grupo de SERPOS.
	defb 0afh,08dh,090h,091h,08bh,090h,0dfh,09eh,08fh,09eh,08dh,09ah,09ch,09ah,0dfh,08ah	; 1d62
	defb 091h,0dfh,098h,08dh,08ah,08fh,090h,0dfh,09bh,09ah,0dfh,0ach,0bah,0adh,0afh,0b0h	; 1d72
	defb 0ach,0d1h,0f5h	; 1d82
; mensaje 68: Están inactivados.
	defb 0bah,08ch,08bh,0eah,091h,0dfh,096h,091h,09eh,09ch,08bh,096h,089h,09eh,09bh,090h	; 1d85
	defb 08ch,0d1h,0f5h	; 1d95
; mensaje 69: BIPBOPBIPBOPBOPBIPBOPBOP BOPBOPBOPBOPBIPBIPBIPBOP BOPBIPBOPBOPBIPBIPBOPBOP
	defb 0bdh,0b6h,0afh,0bdh,0b0h,0afh,0bdh,0b6h,0afh,0bdh,0b0h,0afh,0bdh,0b0h,0afh,0bdh	; 1d98
	defb 0b6h,0afh,0bdh,0b0h,0afh,0bdh,0b0h,0afh,0dfh,0bdh,0b0h,0afh,0bdh,0b0h,0afh,0bdh	; 1da8
	defb 0b0h,0afh,0bdh,0b0h,0afh,0bdh,0b6h,0afh,0bdh,0b6h,0afh,0bdh,0b6h,0afh,0bdh,0b0h	; 1db8
	defb 0afh,0dfh,0bdh,0b0h,0afh,0bdh,0b6h,0afh,0bdh,0b0h,0afh,0bdh,0b0h,0afh,0bdh,0b6h	; 1dc8
	defb 0afh,0bdh,0b6h,0afh,0bdh,0b0h,0afh,0bdh,0b0h,0afh,0f5h	; 1dd8
; mensaje 70: Oyes el zumbido de los sistemas de soporte vital de tu UMP-CO.
	defb 0b0h,086h,09ah,08ch,0dfh,09ah,093h,0dfh,085h,08ah,092h,09dh,096h,09bh,090h,0dfh	; 1de3
	defb 09bh,09ah,0dfh,093h,090h,08ch,0dfh,08ch,096h,08ch,08bh,09ah,092h,09eh,08ch,0dfh	; 1df3
	defb 09bh,09ah,0dfh,08ch,090h,08fh,090h,08dh,08bh,09ah,0dfh,089h,096h,08bh,09eh,093h	; 1e03
	defb 0dfh,09bh,09ah,0dfh,08bh,08ah,0dfh,0aah,0b2h,0afh,0d2h,0bch,0b0h,0d1h,0f5h	; 1e13
; mensaje 71: Una descarga de alta tensión proveniente del maltratado ZOCHA acaba con tu triste sino.
	defb 0aah,091h,09eh,0dfh,09bh,09ah,08ch,09ch,09eh,08dh,098h,09eh,0dfh,09bh,09ah,0dfh	; 1e22
	defb 09eh,093h,08bh,09eh,0dfh,08bh,09ah,091h,08ch,096h,0e7h,091h,0dfh,08fh,08dh,090h	; 1e32
	defb 089h,09ah,091h,096h,09ah,091h,08bh,09ah,0dfh,09bh,09ah,093h,0dfh,092h,09eh,093h	; 1e42
	defb 08bh,08dh,09eh,08bh,09eh,09bh,090h,0dfh,0a5h,0b0h,0bch,0b7h,0beh,0dfh,09eh,09ch	; 1e52
	defb 09eh,09dh,09eh,0dfh,09ch,090h,091h,0dfh,08bh,08ah,0dfh,08bh,08dh,096h,08ch,08bh	; 1e62
	defb 09ah,0dfh,08ch,096h,091h,090h,0d1h,0f5h	; 1e72
; mensaje 72: El SERPO se inactiva.
	defb 0bah,093h,0dfh,0ach,0bah,0adh,0afh,0b0h,0dfh,08ch,09ah,0dfh,096h,091h,09eh,09ch	; 1e7a
	defb 08bh,096h,089h,09eh,0d1h,0f5h	; 1e8a
; mensaje 73: El MZ-5 activado entra en fase de Destrucción Urgente. Eres lo primero detectado y por consiguiente, eliminado.
	defb 0bah,093h,0dfh,0b2h,0a5h,0d2h,0cah,0dfh,09eh,09ch,08bh,096h,089h,09eh,09bh,090h	; 1e90
	defb 0dfh,09ah,091h,08bh,08dh,09eh,0dfh,09ah,091h,0dfh,099h,09eh,08ch,09ah,0dfh,09bh	; 1ea0
	defb 09ah,0dfh,0bbh,09ah,08ch,08bh,08dh,08ah,09ch,09ch,096h,0e7h,091h,0dfh,0aah,08dh	; 1eb0
	defb 098h,09ah,091h,08bh,09ah,0d1h,0dfh,0bah,08dh,09ah,08ch,0dfh,093h,090h,0dfh,08fh	; 1ec0
	defb 08dh,096h,092h,09ah,08dh,090h,0dfh,09bh,09ah,08bh,09ah,09ch,08bh,09eh,09bh,090h	; 1ed0
	defb 0dfh,086h,0dfh,08fh,090h,08dh,0dfh,09ch,090h,091h,08ch,096h,098h,08ah,096h,09ah	; 1ee0
	defb 091h,08bh,09ah,0d3h,0dfh,09ah,093h,096h,092h,096h,091h,09eh,09bh,090h,0d1h,0f5h	; 1ef0
; mensaje 74: La XI-KA+ se mueve y dice: COMUNICO ENTRADA EN SERVICIO.
	defb 0b3h,09eh,0dfh,0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0dfh,08ch,09ah,0dfh,092h,08ah,09ah	; 1f00
	defb 089h,09ah,0dfh,086h,0dfh,09bh,096h,09ch,09ah,0c5h,0dfh,0bch,0b0h,0b2h,0aah,0b1h	; 1f10
	defb 0b6h,0bch,0b0h,0dfh,0bah,0b1h,0abh,0adh,0beh,0bbh,0beh,0dfh,0bah,0b1h,0dfh,0ach	; 1f20
	defb 0bah,0adh,0a9h,0b6h,0bch,0b6h,0b0h,0d1h,0f5h	; 1f30
; mensaje 75: El ROMI activado te limpia el traje mientras emite una curiosa secuencia de pitiditos no del todo carente de ritmo.
	defb 0bah,093h,0dfh,0adh,0b0h,0b2h,0b6h,0dfh,09eh,09ch,08bh,096h,089h,09eh,09bh,090h	; 1f39
	defb 0dfh,08bh,09ah,0dfh,093h,096h,092h,08fh,096h,09eh,0dfh,09ah,093h,0dfh,08bh,08dh	; 1f49
	defb 09eh,095h,09ah,0dfh,092h,096h,09ah,091h,08bh,08dh,09eh,08ch,0dfh,09ah,092h,096h	; 1f59
	defb 08bh,09ah,0dfh,08ah,091h,09eh,0dfh,09ch,08ah,08dh,096h,090h,08ch,09eh,0dfh,08ch	; 1f69
	defb 09ah,09ch,08ah,09ah,091h,09ch,096h,09eh,0dfh,09bh,09ah,0dfh,08fh,096h,08bh,096h	; 1f79
	defb 09bh,096h,08bh,090h,08ch,0dfh,091h,090h,0dfh,09bh,09ah,093h,0dfh,08bh,090h,09bh	; 1f89
	defb 090h,0dfh,09ch,09eh,08dh,09ah,091h,08bh,09ah,0dfh,09bh,09ah,0dfh,08dh,096h,08bh	; 1f99
	defb 092h,090h,0d1h,0f5h	; 1fa9
; mensaje 76: Intentas retirarle el CHAPO de la ZOCHA a la XI-KA+ y recibes una descarga eléctrica como aviso.{12}{11}Este tipo de SERPO no es desactivable
; hasta que no haya cumplido su misión.
	defb 0b6h,091h,08bh,09ah,091h,08bh,09eh,08ch,0dfh,08dh,09ah,08bh,096h,08dh,09eh,08dh	; 1fad
	defb 093h,09ah,0dfh,09ah,093h,0dfh,0bch,0b7h,0beh,0afh,0b0h,0dfh,09bh,09ah,0dfh,093h	; 1fbd
	defb 09eh,0dfh,0a5h,0b0h,0bch,0b7h,0beh,0dfh,09eh,0dfh,093h,09eh,0dfh,0a7h,0b6h,0d2h	; 1fcd
	defb 0b4h,0beh,0d4h,0dfh,086h,0dfh,08dh,09ah,09ch,096h,09dh,09ah,08ch,0dfh,08ah,091h	; 1fdd
	defb 09eh,0dfh,09bh,09ah,08ch,09ch,09eh,08dh,098h,09eh,0dfh,09ah,093h,0e9h,09ch,08bh	; 1fed
	defb 08dh,096h,09ch,09eh,0dfh,09ch,090h,092h,090h,0dfh,09eh,089h,096h,08ch,090h,0d1h	; 1ffd
	defb 0f3h,0f4h,0bah,08ch,08bh,09ah,0dfh,08bh,096h,08fh,090h,0dfh,09bh,09ah,0dfh,0ach	; 200d
	defb 0bah,0adh,0afh,0b0h,0dfh,091h,090h,0dfh,09ah,08ch,0dfh,09bh,09ah,08ch,09eh,09ch	; 201d
	defb 08bh,096h,089h,09eh,09dh,093h,09ah,0dfh,097h,09eh,08ch,08bh,09eh,0dfh,08eh,08ah	; 202d
	defb 09ah,0dfh,091h,090h,0dfh,097h,09eh,086h,09eh,0dfh,09ch,08ah,092h,08fh,093h,096h	; 203d
	defb 09bh,090h,0dfh,08ch,08ah,0dfh,092h,096h,08ch,096h,0e7h,091h,0d1h,0f5h	; 204d
; mensaje 77: En su parte frontal hay una ZOCHA. 
	defb 0bah,091h,0dfh,08ch,08ah,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,099h,08dh,090h,091h	; 205b
	defb 08bh,09eh,093h,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,0a5h,0b0h,0bch,0b7h	; 206b
	defb 0beh,0d1h,0dfh,0f5h	; 207b
; mensaje 78: Tiene un CHAPO insertado.
	defb 0abh,096h,09ah,091h,09ah,0dfh,08ah,091h,0dfh,0bch,0b7h,0beh,0afh,0b0h,0dfh,096h	; 207f
	defb 091h,08ch,09ah,08dh,08bh,09eh,09bh,090h,0d1h,0f5h	; 208f
; mensaje 79: ^
	defb 0a1h,0f5h	; 2099
; mensaje 80: {12}{11}Algunos pétreos empiezan a emitir vivos destellos rojizos.
	defb 0f3h,0f4h,0beh,093h,098h,08ah,091h,090h,08ch,0dfh,08fh,0e9h,08bh,08dh,09ah,090h	; 209b
	defb 08ch,0dfh,09ah,092h,08fh,096h,09ah,085h,09eh,091h,0dfh,09eh,0dfh,09ah,092h,096h	; 20ab
	defb 08bh,096h,08dh,0dfh,089h,096h,089h,090h,08ch,0dfh,09bh,09ah,08ch,08bh,09ah,093h	; 20bb
	defb 093h,090h,08ch,0dfh,08dh,090h,095h,096h,085h,090h,08ch,0d1h,0f5h	; 20cb
; mensaje 81: {12}{11}En algún sitio se activa una alarma de detección de NO-SERPOS.
	defb 0f3h,0f4h,0bah,091h,0dfh,09eh,093h,098h,0e6h,091h,0dfh,08ch,096h,08bh,096h,090h	; 20d8
	defb 0dfh,08ch,09ah,0dfh,09eh,09ch,08bh,096h,089h,09eh,0dfh,08ah,091h,09eh,0dfh,09eh	; 20e8
	defb 093h,09eh,08dh,092h,09eh,0dfh,09bh,09ah,0dfh,09bh,09ah,08bh,09ah,09ch,09ch,096h	; 20f8
	defb 0e7h,091h,0dfh,09bh,09ah,0dfh,0b1h,0b0h,0d2h,0ach,0bah,0adh,0afh,0b0h,0ach,0d1h	; 2108
	defb 0f5h	; 2118
; mensaje 82: / {12}{11}El cántico de los angelicales ya no es tan melódico como antes.
	defb 0f2h,0f3h,0f4h,0bah,093h,0dfh,09ch,0eah,091h,08bh,096h,09ch,090h,0dfh,09bh,09ah	; 2119
	defb 0dfh,093h,090h,08ch,0dfh,09eh,091h,098h,09ah,093h,096h,09ch,09eh,093h,09ah,08ch	; 2129
	defb 0dfh,086h,09eh,0dfh,091h,090h,0dfh,09ah,08ch,0dfh,08bh,09eh,091h,0dfh,092h,09ah	; 2139
	defb 093h,0e7h,09bh,096h,09ch,090h,0dfh,09ch,090h,092h,090h,0dfh,09eh,091h,08bh,09ah	; 2149
	defb 08ch,0d1h,0f5h	; 2159
; mensaje 83: {12}{11}Has logrado atraer la atención de un buen número de saurios que parecen  encontrarte bastante interesante.
	defb 0f3h,0f4h,0b7h,09eh,08ch,0dfh,093h,090h,098h,08dh,09eh,09bh,090h,0dfh,09eh,08bh	; 215c
	defb 08dh,09eh,09ah,08dh,0dfh,093h,09eh,0dfh,09eh,08bh,09ah,091h,09ch,096h,0e7h,091h	; 216c
	defb 0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,09dh,08ah,09ah,091h,0dfh,091h,0e6h,092h,09ah	; 217c
	defb 08dh,090h,0dfh,09bh,09ah,0dfh,08ch,09eh,08ah,08dh,096h,090h,08ch,0dfh,08eh,08ah	; 218c
	defb 09ah,0dfh,08fh,09eh,08dh,09ah,09ch,09ah,091h,0dfh,0dfh,09ah,091h,09ch,090h,091h	; 219c
	defb 08bh,08dh,09eh,08dh,08bh,09ah,0dfh,09dh,09eh,08ch,08bh,09eh,091h,08bh,09ah,0dfh	; 21ac
	defb 096h,091h,08bh,09ah,08dh,09ah,08ch,09eh,091h,08bh,09ah,0d1h,0f5h	; 21bc
; mensaje 84: {12}{11}Los destellos se están volviendo de un rojo sangre y son cada vez más frecuentes.
	defb 0f3h,0f4h,0b3h,090h,08ch,0dfh,09bh,09ah,08ch,08bh,09ah,093h,093h,090h,08ch,0dfh	; 21c9
	defb 08ch,09ah,0dfh,09ah,08ch,08bh,0eah,091h,0dfh,089h,090h,093h,089h,096h,09ah,091h	; 21d9
	defb 09bh,090h,0dfh,09bh,09ah,0dfh,08ah,091h,0dfh,08dh,090h,095h,090h,0dfh,08ch,09eh	; 21e9
	defb 091h,098h,08dh,09ah,0dfh,086h,0dfh,08ch,090h,091h,0dfh,09ch,09eh,09bh,09eh,0dfh	; 21f9
	defb 089h,09ah,085h,0dfh,092h,0eah,08ch,0dfh,099h,08dh,09ah,09ch,08ah,09ah,091h,08bh	; 2209
	defb 09ah,08ch,0d1h,0f5h	; 2219
; mensaje 85: {12}{11}Oyes un rítmico golpeteo de metal contra metal. Parecen los pesados pasos de algún gigantesco SUPERSERPO.
	defb 0f3h,0f4h,0b0h,086h,09ah,08ch,0dfh,08ah,091h,0dfh,08dh,0e8h,08bh,092h,096h,09ch	; 221d
	defb 090h,0dfh,098h,090h,093h,08fh,09ah,08bh,09ah,090h,0dfh,09bh,09ah,0dfh,092h,09ah	; 222d
	defb 08bh,09eh,093h,0dfh,09ch,090h,091h,08bh,08dh,09eh,0dfh,092h,09ah,08bh,09eh,093h	; 223d
	defb 0d1h,0dfh,0afh,09eh,08dh,09ah,09ch,09ah,091h,0dfh,093h,090h,08ch,0dfh,08fh,09ah	; 224d
	defb 08ch,09eh,09bh,090h,08ch,0dfh,08fh,09eh,08ch,090h,08ch,0dfh,09bh,09ah,0dfh,09eh	; 225d
	defb 093h,098h,0e6h,091h,0dfh,098h,096h,098h,09eh,091h,08bh,09ah,08ch,09ch,090h,0dfh	; 226d
	defb 0ach,0aah,0afh,0bah,0adh,0ach,0bah,0adh,0afh,0b0h,0d1h,0f5h	; 227d
; mensaje 86: / {12}{11}Los angelicales vuelan en círculo sobre tu cabeza. La música se ha convertido en  una sucesión de chillidos discordantes
; repetitivos.
	defb 0f2h,0f3h,0f4h,0b3h,090h,08ch,0dfh,09eh,091h,098h,09ah,093h,096h,09ch,09eh,093h	; 2289
	defb 09ah,08ch,0dfh,089h,08ah,09ah,093h,09eh,091h,0dfh,09ah,091h,0dfh,09ch,0e8h,08dh	; 2299
	defb 09ch,08ah,093h,090h,0dfh,08ch,090h,09dh,08dh,09ah,0dfh,08bh,08ah,0dfh,09ch,09eh	; 22a9
	defb 09dh,09ah,085h,09eh,0d1h,0dfh,0b3h,09eh,0dfh,092h,0e6h,08ch,096h,09ch,09eh,0dfh	; 22b9
	defb 08ch,09ah,0dfh,097h,09eh,0dfh,09ch,090h,091h,089h,09ah,08dh,08bh,096h,09bh,090h	; 22c9
	defb 0dfh,09ah,091h,0dfh,0dfh,08ah,091h,09eh,0dfh,08ch,08ah,09ch,09ah,08ch,096h,0e7h	; 22d9
	defb 091h,0dfh,09bh,09ah,0dfh,09ch,097h,096h,093h,093h,096h,09bh,090h,08ch,0dfh,09bh	; 22e9
	defb 096h,08ch,09ch,090h,08dh,09bh,09eh,091h,08bh,09ah,08ch,0dfh,08dh,09ah,08fh,09ah	; 22f9
	defb 08bh,096h,08bh,096h,089h,090h,08ch,0d1h,0f5h	; 2309
; mensaje 87: {12}{11}Cada vez aparecen más saurios que se te acercan lentamente y sin quitarte  ojo.
	defb 0f3h,0f4h,0bch,09eh,09bh,09eh,0dfh,089h,09ah,085h,0dfh,09eh,08fh,09eh,08dh,09ah	; 2312
	defb 09ch,09ah,091h,0dfh,092h,0eah,08ch,0dfh,08ch,09eh,08ah,08dh,096h,090h,08ch,0dfh	; 2322
	defb 08eh,08ah,09ah,0dfh,08ch,09ah,0dfh,08bh,09ah,0dfh,09eh,09ch,09ah,08dh,09ch,09eh	; 2332
	defb 091h,0dfh,093h,09ah,091h,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,086h,0dfh,08ch	; 2342
	defb 096h,091h,0dfh,08eh,08ah,096h,08bh,09eh,08dh,08bh,09ah,0dfh,0dfh,090h,095h,090h	; 2352
	defb 0d1h,0f5h	; 2362
; mensaje 88: {12}{11}De repente, varios pétreos, envueltos en un vivo fulgor escarlata, gravitan violentamente hacia tí.{12}{11}Antes de que puedas
; esquivarlos quedas enterrado bajo un montón de rocas relucientes.
	defb 0f3h,0f4h,0bbh,09ah,0dfh,08dh,09ah,08fh,09ah,091h,08bh,09ah,0d3h,0dfh,089h,09eh	; 2364
	defb 08dh,096h,090h,08ch,0dfh,08fh,0e9h,08bh,08dh,09ah,090h,08ch,0d3h,0dfh,09ah,091h	; 2374
	defb 089h,08ah,09ah,093h,08bh,090h,08ch,0dfh,09ah,091h,0dfh,08ah,091h,0dfh,089h,096h	; 2384
	defb 089h,090h,0dfh,099h,08ah,093h,098h,090h,08dh,0dfh,09ah,08ch,09ch,09eh,08dh,093h	; 2394
	defb 09eh,08bh,09eh,0d3h,0dfh,098h,08dh,09eh,089h,096h,08bh,09eh,091h,0dfh,089h,096h	; 23a4
	defb 090h,093h,09ah,091h,08bh,09eh,092h,09ah,091h,08bh,09ah,0dfh,097h,09eh,09ch,096h	; 23b4
	defb 09eh,0dfh,08bh,0e8h,0d1h,0f3h,0f4h,0beh,091h,08bh,09ah,08ch,0dfh,09bh,09ah,0dfh	; 23c4
	defb 08eh,08ah,09ah,0dfh,08fh,08ah,09ah,09bh,09eh,08ch,0dfh,09ah,08ch,08eh,08ah,096h	; 23d4
	defb 089h,09eh,08dh,093h,090h,08ch,0dfh,08eh,08ah,09ah,09bh,09eh,08ch,0dfh,09ah,091h	; 23e4
	defb 08bh,09ah,08dh,08dh,09eh,09bh,090h,0dfh,09dh,09eh,095h,090h,0dfh,08ah,091h,0dfh	; 23f4
	defb 092h,090h,091h,08bh,0e7h,091h,0dfh,09bh,09ah,0dfh,08dh,090h,09ch,09eh,08ch,0dfh	; 2404
	defb 08dh,09ah,093h,08ah,09ch,096h,09ah,091h,08bh,09ah,08ch,0d1h,0f5h	; 2414
; mensaje 89: {12}{11}Una UA-E se abre y tienes ante ti nada menos que a un TERMINATOR.{12}{11}Mostrando un total desprecio hacia la Primera ley de la
; Robótica, te enfoca con su láser.{12}{11}Un nanosegundo después, eres un MOCAGALRA.{12}{11}MOCAGALRA = Montón de Caca Galáctica Radioactiva.
	defb 0f3h,0f4h,0aah,091h,09eh,0dfh,0aah,0beh,0d2h,0bah,0dfh,08ch,09ah,0dfh,09eh,09dh	; 2421
	defb 08dh,09ah,0dfh,086h,0dfh,08bh,096h,09ah,091h,09ah,08ch,0dfh,09eh,091h,08bh,09ah	; 2431
	defb 0dfh,08bh,096h,0dfh,091h,09eh,09bh,09eh,0dfh,092h,09ah,091h,090h,08ch,0dfh,08eh	; 2441
	defb 08ah,09ah,0dfh,09eh,0dfh,08ah,091h,0dfh,0abh,0bah,0adh,0b2h,0b6h,0b1h,0beh,0abh	; 2451
	defb 0b0h,0adh,0d1h,0f3h,0f4h,0b2h,090h,08ch,08bh,08dh,09eh,091h,09bh,090h,0dfh,08ah	; 2461
	defb 091h,0dfh,08bh,090h,08bh,09eh,093h,0dfh,09bh,09ah,08ch,08fh,08dh,09ah,09ch,096h	; 2471
	defb 090h,0dfh,097h,09eh,09ch,096h,09eh,0dfh,093h,09eh,0dfh,0afh,08dh,096h,092h,09ah	; 2481
	defb 08dh,09eh,0dfh,093h,09ah,086h,0dfh,09bh,09ah,0dfh,093h,09eh,0dfh,0adh,090h,09dh	; 2491
	defb 0e7h,08bh,096h,09ch,09eh,0d3h,0dfh,08bh,09ah,0dfh,09ah,091h,099h,090h,09ch,09eh	; 24a1
	defb 0dfh,09ch,090h,091h,0dfh,08ch,08ah,0dfh,093h,0eah,08ch,09ah,08dh,0d1h,0f3h,0f4h	; 24b1
	defb 0aah,091h,0dfh,091h,09eh,091h,090h,08ch,09ah,098h,08ah,091h,09bh,090h,0dfh,09bh	; 24c1
	defb 09ah,08ch,08fh,08ah,0e9h,08ch,0d3h,0dfh,09ah,08dh,09ah,08ch,0dfh,08ah,091h,0dfh	; 24d1
	defb 0b2h,0b0h,0bch,0beh,0b8h,0beh,0b3h,0adh,0beh,0d1h,0f3h,0f4h,0b2h,0b0h,0bch,0beh	; 24e1
	defb 0b8h,0beh,0b3h,0adh,0beh,0dfh,0c2h,0dfh,0b2h,090h,091h,08bh,0e7h,091h,0dfh,09bh	; 24f1
	defb 09ah,0dfh,0bch,09eh,09ch,09eh,0dfh,0b8h,09eh,093h,0eah,09ch,08bh,096h,09ch,09eh	; 2501
	defb 0dfh,0adh,09eh,09bh,096h,090h,09eh,09ch,08bh,096h,089h,09eh,0d1h,0f5h	; 2511
; mensaje 90: / {12}{11}Pronto los chillidos adquieren un tono tan agudo que tu UPS-CO comienza a resquebrajarse.{12}{11}El aire del planeta penetra por
; las grietas y en un par de minutos has muerto BOBESU.{12}{11}BOBESU = boqueando como un besugo...
	defb 0f2h,0f3h,0f4h,0afh,08dh,090h,091h,08bh,090h,0dfh,093h,090h,08ch,0dfh,09ch,097h	; 251f
	defb 096h,093h,093h,096h,09bh,090h,08ch,0dfh,09eh,09bh,08eh,08ah,096h,09ah,08dh,09ah	; 252f
	defb 091h,0dfh,08ah,091h,0dfh,08bh,090h,091h,090h,0dfh,08bh,09eh,091h,0dfh,09eh,098h	; 253f
	defb 08ah,09bh,090h,0dfh,08eh,08ah,09ah,0dfh,08bh,08ah,0dfh,0aah,0afh,0ach,0d2h,0bch	; 254f
	defb 0b0h,0dfh,09ch,090h,092h,096h,09ah,091h,085h,09eh,0dfh,09eh,0dfh,08dh,09ah,08ch	; 255f
	defb 08eh,08ah,09ah,09dh,08dh,09eh,095h,09eh,08dh,08ch,09ah,0d1h,0f3h,0f4h,0bah,093h	; 256f
	defb 0dfh,09eh,096h,08dh,09ah,0dfh,09bh,09ah,093h,0dfh,08fh,093h,09eh,091h,09ah,08bh	; 257f
	defb 09eh,0dfh,08fh,09ah,091h,09ah,08bh,08dh,09eh,0dfh,08fh,090h,08dh,0dfh,093h,09eh	; 258f
	defb 08ch,0dfh,098h,08dh,096h,09ah,08bh,09eh,08ch,0dfh,086h,0dfh,09ah,091h,0dfh,08ah	; 259f
	defb 091h,0dfh,08fh,09eh,08dh,0dfh,09bh,09ah,0dfh,092h,096h,091h,08ah,08bh,090h,08ch	; 25af
	defb 0dfh,097h,09eh,08ch,0dfh,092h,08ah,09ah,08dh,08bh,090h,0dfh,0bdh,0b0h,0bdh,0bah	; 25bf
	defb 0ach,0aah,0d1h,0f3h,0f4h,0bdh,0b0h,0bdh,0bah,0ach,0aah,0dfh,0c2h,0dfh,09dh,090h	; 25cf
	defb 08eh,08ah,09ah,09eh,091h,09bh,090h,0dfh,09ch,090h,092h,090h,0dfh,08ah,091h,0dfh	; 25df
	defb 09dh,09ah,08ch,08ah,098h,090h,0d1h,0d1h,0d1h,0f5h	; 25ef
; mensaje 91: {12}{11}Los irritados saurios te rodean.{12}{11}Poco a poco van estrechando el círculo.{12}{11}Cinco minutos después reposas en los estómagos
; de al menos una docena de ellos.
	defb 0f3h,0f4h,0b3h,090h,08ch,0dfh,096h,08dh,08dh,096h,08bh,09eh,09bh,090h,08ch,0dfh	; 25f9
	defb 08ch,09eh,08ah,08dh,096h,090h,08ch,0dfh,08bh,09ah,0dfh,08dh,090h,09bh,09ah,09eh	; 2609
	defb 091h,0d1h,0f3h,0f4h,0afh,090h,09ch,090h,0dfh,09eh,0dfh,08fh,090h,09ch,090h,0dfh	; 2619
	defb 089h,09eh,091h,0dfh,09ah,08ch,08bh,08dh,09ah,09ch,097h,09eh,091h,09bh,090h,0dfh	; 2629
	defb 09ah,093h,0dfh,09ch,0e8h,08dh,09ch,08ah,093h,090h,0d1h,0f3h,0f4h,0bch,096h,091h	; 2639
	defb 09ch,090h,0dfh,092h,096h,091h,08ah,08bh,090h,08ch,0dfh,09bh,09ah,08ch,08fh,08ah	; 2649
	defb 0e9h,08ch,0dfh,08dh,09ah,08fh,090h,08ch,09eh,08ch,0dfh,09ah,091h,0dfh,093h,090h	; 2659
	defb 08ch,0dfh,09ah,08ch,08bh,0e7h,092h,09eh,098h,090h,08ch,0dfh,09bh,09ah,0dfh,09eh	; 2669
	defb 093h,0dfh,092h,09ah,091h,090h,08ch,0dfh,08ah,091h,09eh,0dfh,09bh,090h,09ch,09ah	; 2679
	defb 091h,09eh,0dfh,09bh,09ah,0dfh,09ah,093h,093h,090h,08ch,0d1h,0f5h	; 2689
; mensaje 92: Unidad de Aislamiento Estanco ZOCONEX-ZOCACO. Ahora sellada hasta que el VEECO haya abandonado la Base A.D.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,09bh,09ah,0dfh,0beh,096h,08ch,093h,09eh,092h	; 2696
	defb 096h,09ah,091h,08bh,090h,0dfh,0bah,08ch,08bh,09eh,091h,09ch,090h,0dfh,0a5h,0b0h	; 26a6
	defb 0bch,0b0h,0b1h,0bah,0a7h,0d2h,0a5h,0b0h,0bch,0beh,0bch,0b0h,0d1h,0dfh,0beh,097h	; 26b6
	defb 090h,08dh,09eh,0dfh,08ch,09ah,093h,093h,09eh,09bh,09eh,0dfh,097h,09eh,08ch,08bh	; 26c6
	defb 09eh,0dfh,08eh,08ah,09ah,0dfh,09ah,093h,0dfh,0a9h,0bah,0bah,0bch,0b0h,0dfh,097h	; 26d6
	defb 09eh,086h,09eh,0dfh,09eh,09dh,09eh,091h,09bh,090h,091h,09eh,09bh,090h,0dfh,093h	; 26e6
	defb 09eh,0dfh,0bdh,09eh,08ch,09ah,0dfh,0beh,0d1h,0bbh,0d1h,0f5h	; 26f6
; mensaje 93: Es el Vehiculo Espacial de Exploración y Combate asignado a tu misión.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,0a9h,09ah,097h,096h,09ch,08ah,093h,090h,0dfh,0bah	; 2702
	defb 08ch,08fh,09eh,09ch,096h,09eh,093h,0dfh,09bh,09ah,0dfh,0bah,087h,08fh,093h,090h	; 2712
	defb 08dh,09eh,09ch,096h,0e7h,091h,0dfh,086h,0dfh,0bch,090h,092h,09dh,09eh,08bh,09ah	; 2722
	defb 0dfh,09eh,08ch,096h,098h,091h,09eh,09bh,090h,0dfh,09eh,0dfh,08bh,08ah,0dfh,092h	; 2732
	defb 096h,08ch,096h,0e7h,091h,0d1h,0f5h	; 2742
; mensaje 94: {
	defb 084h,0f5h	; 2749
; mensaje 95: |
	defb 083h,0f5h	; 274b
; mensaje 96: Son tu garantía de seguridad. Producen, conservan y controlan los escudos de antimateria que rodean y protegen tu VEECO.
	defb 0ach,090h,091h,0dfh,08bh,08ah,0dfh,098h,09eh,08dh,09eh,091h,08bh,0e8h,09eh,0dfh	; 274d
	defb 09bh,09ah,0dfh,08ch,09ah,098h,08ah,08dh,096h,09bh,09eh,09bh,0d1h,0dfh,0afh,08dh	; 275d
	defb 090h,09bh,08ah,09ch,09ah,091h,0d3h,0dfh,09ch,090h,091h,08ch,09ah,08dh,089h,09eh	; 276d
	defb 091h,0dfh,086h,0dfh,09ch,090h,091h,08bh,08dh,090h,093h,09eh,091h,0dfh,093h,090h	; 277d
	defb 08ch,0dfh,09ah,08ch,09ch,08ah,09bh,090h,08ch,0dfh,09bh,09ah,0dfh,09eh,091h,08bh	; 278d
	defb 096h,092h,09eh,08bh,09ah,08dh,096h,09eh,0dfh,08eh,08ah,09ah,0dfh,08dh,090h,09bh	; 279d
	defb 09ah,09eh,091h,0dfh,086h,0dfh,08fh,08dh,090h,08bh,09ah,098h,09ah,091h,0dfh,08bh	; 27ad
	defb 08ah,0dfh,0a9h,0bah,0bah,0bch,0b0h,0d1h,0f5h	; 27bd
; mensaje 97: Alberga el acumulador energético estelar y los controles hipertemporales que capacitan al VEECO para el SAHI.
	defb 0beh,093h,09dh,09ah,08dh,098h,09eh,0dfh,09ah,093h,0dfh,09eh,09ch,08ah,092h,08ah	; 27c6
	defb 093h,09eh,09bh,090h,08dh,0dfh,09ah,091h,09ah,08dh,098h,0e9h,08bh,096h,09ch,090h	; 27d6
	defb 0dfh,09ah,08ch,08bh,09ah,093h,09eh,08dh,0dfh,086h,0dfh,093h,090h,08ch,0dfh,09ch	; 27e6
	defb 090h,091h,08bh,08dh,090h,093h,09ah,08ch,0dfh,097h,096h,08fh,09ah,08dh,08bh,09ah	; 27f6
	defb 092h,08fh,090h,08dh,09eh,093h,09ah,08ch,0dfh,08eh,08ah,09ah,0dfh,09ch,09eh,08fh	; 2806
	defb 09eh,09ch,096h,08bh,09eh,091h,0dfh,09eh,093h,0dfh,0a9h,0bah,0bah,0bch,0b0h,0dfh	; 2816
	defb 08fh,09eh,08dh,09eh,0dfh,09ah,093h,0dfh,0ach,0beh,0b7h,0b6h,0d1h,0f5h	; 2826
; mensaje 98: Son los Petrus Psíquicus, seres que controlan este planeta.
	defb 0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,0afh,09ah,08bh,08dh,08ah,08ch,0dfh,0afh	; 2834
	defb 08ch,0e8h,08eh,08ah,096h,09ch,08ah,08ch,0d3h,0dfh,08ch,09ah,08dh,09ah,08ch,0dfh	; 2844
	defb 08eh,08ah,09ah,0dfh,09ch,090h,091h,08bh,08dh,090h,093h,09eh,091h,0dfh,09ah,08ch	; 2854
	defb 08bh,09ah,0dfh,08fh,093h,09eh,091h,09ah,08bh,09eh,0d1h,0f5h	; 2864
; mensaje 99: Son destellos cromáticos en grupos de tres, sirven de medio de comunicación a los Petrus.
	defb 0ach,090h,091h,0dfh,09bh,09ah,08ch,08bh,09ah,093h,093h,090h,08ch,0dfh,09ch,08dh	; 2870
	defb 090h,092h,0eah,08bh,096h,09ch,090h,08ch,0dfh,09ah,091h,0dfh,098h,08dh,08ah,08fh	; 2880
	defb 090h,08ch,0dfh,09bh,09ah,0dfh,08bh,08dh,09ah,08ch,0d3h,0dfh,08ch,096h,08dh,089h	; 2890
	defb 09ah,091h,0dfh,09bh,09ah,0dfh,092h,09ah,09bh,096h,090h,0dfh,09bh,09ah,0dfh,09ch	; 28a0
	defb 090h,092h,08ah,091h,096h,09ch,09eh,09ch,096h,0e7h,091h,0dfh,09eh,0dfh,093h,090h	; 28b0
	defb 08ch,0dfh,0afh,09ah,08bh,08dh,08ah,08ch,0d1h,0f5h	; 28c0
; mensaje 100: 
	defb 0f5h	; 28ca
; mensaje 101: 
	defb 0f5h	; 28cb
; mensaje 102: Es una Rampa Magnética Automática. Penetra a través del FOCOEX hasta una zona de almacenamiento.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,0adh,09eh,092h,08fh,09eh,0dfh,0b2h,09eh,098h	; 28cc
	defb 091h,0e9h,08bh,096h,09ch,09eh,0dfh,0beh,08ah,08bh,090h,092h,0eah,08bh,096h,09ch	; 28dc
	defb 09eh,0d1h,0dfh,0afh,09ah,091h,09ah,08bh,08dh,09eh,0dfh,09eh,0dfh,08bh,08dh,09eh	; 28ec
	defb 089h,0e9h,08ch,0dfh,09bh,09ah,093h,0dfh,0b9h,0b0h,0bch,0b0h,0bah,0a7h,0dfh,097h	; 28fc
	defb 09eh,08ch,08bh,09eh,0dfh,08ah,091h,09eh,0dfh,085h,090h,091h,09eh,0dfh,09bh,09ah	; 290c
	defb 0dfh,09eh,093h,092h,09eh,09ch,09ah,091h,09eh,092h,096h,09ah,091h,08bh,090h,0d1h	; 291c
	defb 0f5h	; 292c
; mensaje 103: Fortaleza de Contacto con el Exterior: Son inexpugnables estructuras que enlazan a los jefes SERPOS con el Mundo Exterior.
	defb 0b9h,090h,08dh,08bh,09eh,093h,09ah,085h,09eh,0dfh,09bh,09ah,0dfh,0bch,090h,091h	; 292d
	defb 08bh,09eh,09ch,08bh,090h,0dfh,09ch,090h,091h,0dfh,09ah,093h,0dfh,0bah,087h,08bh	; 293d
	defb 09ah,08dh,096h,090h,08dh,0c5h,0dfh,0ach,090h,091h,0dfh,096h,091h,09ah,087h,08fh	; 294d
	defb 08ah,098h,091h,09eh,09dh,093h,09ah,08ch,0dfh,09ah,08ch,08bh,08dh,08ah,09ch,08bh	; 295d
	defb 08ah,08dh,09eh,08ch,0dfh,08eh,08ah,09ah,0dfh,09ah,091h,093h,09eh,085h,09eh,091h	; 296d
	defb 0dfh,09eh,0dfh,093h,090h,08ch,0dfh,095h,09ah,099h,09ah,08ch,0dfh,0ach,0bah,0adh	; 297d
	defb 0afh,0b0h,0ach,0dfh,09ch,090h,091h,0dfh,09ah,093h,0dfh,0b2h,08ah,091h,09bh,090h	; 298d
	defb 0dfh,0bah,087h,08bh,09ah,08dh,096h,090h,08dh,0d1h,0f5h	; 299d
; mensaje 104: Seres Positrónicos. Los hay de diferentes modelos.
	defb 0ach,09ah,08dh,09ah,08ch,0dfh,0afh,090h,08ch,096h,08bh,08dh,0e7h,091h,096h,09ch	; 29a8
	defb 090h,08ch,0d1h,0dfh,0b3h,090h,08ch,0dfh,097h,09eh,086h,0dfh,09bh,09ah,0dfh,09bh	; 29b8
	defb 096h,099h,09ah,08dh,09ah,091h,08bh,09ah,08ch,0dfh,092h,090h,09bh,09ah,093h,090h	; 29c8
	defb 08ch,0d1h,0f5h	; 29d8
; mensaje 105: Unidad de Aislamiento Deslizante. Firmemente cerrada.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,09bh,09ah,0dfh,0beh,096h,08ch,093h,09eh,092h	; 29db
	defb 096h,09ah,091h,08bh,090h,0dfh,0bbh,09ah,08ch,093h,096h,085h,09eh,091h,08bh,09ah	; 29eb
	defb 0d1h,0dfh,0b9h,096h,08dh,092h,09ah,092h,09ah,091h,08bh,09ah,0dfh,09ch,09ah,08dh	; 29fb
	defb 08dh,09eh,09bh,09eh,0d1h,0f5h	; 2a0b
; mensaje 106: Estructura típica de gran importancia en este planeta. Sirve a los nativos de lugar de reunión y para las danzas de apareamiento. En la parte
; superior hay una apertura de entrada y salida.
	defb 0bah,08ch,08bh,08dh,08ah,09ch,08bh,08ah,08dh,09eh,0dfh,08bh,0e8h,08fh,096h,09ch	; 2a11
	defb 09eh,0dfh,09bh,09ah,0dfh,098h,08dh,09eh,091h,0dfh,096h,092h,08fh,090h,08dh,08bh	; 2a21
	defb 09eh,091h,09ch,096h,09eh,0dfh,09ah,091h,0dfh,09ah,08ch,08bh,09ah,0dfh,08fh,093h	; 2a31
	defb 09eh,091h,09ah,08bh,09eh,0d1h,0dfh,0ach,096h,08dh,089h,09ah,0dfh,09eh,0dfh,093h	; 2a41
	defb 090h,08ch,0dfh,091h,09eh,08bh,096h,089h,090h,08ch,0dfh,09bh,09ah,0dfh,093h,08ah	; 2a51
	defb 098h,09eh,08dh,0dfh,09bh,09ah,0dfh,08dh,09ah,08ah,091h,096h,0e7h,091h,0dfh,086h	; 2a61
	defb 0dfh,08fh,09eh,08dh,09eh,0dfh,093h,09eh,08ch,0dfh,09bh,09eh,091h,085h,09eh,08ch	; 2a71
	defb 0dfh,09bh,09ah,0dfh,09eh,08fh,09eh,08dh,09ah,09eh,092h,096h,09ah,091h,08bh,090h	; 2a81
	defb 0d1h,0dfh,0bah,091h,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,08ch,08ah	; 2a91
	defb 08fh,09ah,08dh,096h,090h,08dh,0dfh,097h,09eh,086h,0dfh,08ah,091h,09eh,0dfh,09eh	; 2aa1
	defb 08fh,09ah,08dh,08bh,08ah,08dh,09eh,0dfh,09bh,09ah,0dfh,09ah,091h,08bh,08dh,09eh	; 2ab1
	defb 09bh,09eh,0dfh,086h,0dfh,08ch,09eh,093h,096h,09bh,09eh,0d1h,0f5h	; 2ac1
; mensaje 107: Son los Angélicus Volátiles famosos por sus vibrocantos en altísimas frecuencias, aunque para comunicarse usan el rango audible de cada 
; especie.
	defb 0ach,090h,091h,0dfh,093h,090h,08ch,0dfh,0beh,091h,098h,0e9h,093h,096h,09ch,08ah	; 2ace
	defb 08ch,0dfh,0a9h,090h,093h,0eah,08bh,096h,093h,09ah,08ch,0dfh,099h,09eh,092h,090h	; 2ade
	defb 08ch,090h,08ch,0dfh,08fh,090h,08dh,0dfh,08ch,08ah,08ch,0dfh,089h,096h,09dh,08dh	; 2aee
	defb 090h,09ch,09eh,091h,08bh,090h,08ch,0dfh,09ah,091h,0dfh,09eh,093h,08bh,0e8h,08ch	; 2afe
	defb 096h,092h,09eh,08ch,0dfh,099h,08dh,09ah,09ch,08ah,09ah,091h,09ch,096h,09eh,08ch	; 2b0e
	defb 0d3h,0dfh,09eh,08ah,091h,08eh,08ah,09ah,0dfh,08fh,09eh,08dh,09eh,0dfh,09ch,090h	; 2b1e
	defb 092h,08ah,091h,096h,09ch,09eh,08dh,08ch,09ah,0dfh,08ah,08ch,09eh,091h,0dfh,09ah	; 2b2e
	defb 093h,0dfh,08dh,09eh,091h,098h,090h,0dfh,09eh,08ah,09bh,096h,09dh,093h,09ah,0dfh	; 2b3e
	defb 09bh,09ah,0dfh,09ch,09eh,09bh,09eh,0dfh,0dfh,09ah,08ch,08fh,09ah,09ch,096h,09ah	; 2b4e
	defb 0d1h,0f5h	; 2b5e
; mensaje 108: 
	defb 0f5h	; 2b60
; mensaje 109: 
	defb 0f5h	; 2b61
; mensaje 110: Es el burbujeante y fétido fango donde viven los Saurios.
	defb 0bah,08ch,0dfh,09ah,093h,0dfh,09dh,08ah,08dh,09dh,08ah,095h,09ah,09eh,091h,08bh	; 2b62
	defb 09ah,0dfh,086h,0dfh,099h,0e9h,08bh,096h,09bh,090h,0dfh,099h,09eh,091h,098h,090h	; 2b72
	defb 0dfh,09bh,090h,091h,09bh,09ah,0dfh,089h,096h,089h,09ah,091h,0dfh,093h,090h,08ch	; 2b82
	defb 0dfh,0ach,09eh,08ah,08dh,096h,090h,08ch,0d1h,0f5h	; 2b92
; mensaje 111: Son robustos Saurius Pedorrus, amos del sulfuroso planeta.
	defb 0ach,090h,091h,0dfh,08dh,090h,09dh,08ah,08ch,08bh,090h,08ch,0dfh,0ach,09eh,08ah	; 2b9c
	defb 08dh,096h,08ah,08ch,0dfh,0afh,09ah,09bh,090h,08dh,08dh,08ah,08ch,0d3h,0dfh,09eh	; 2bac
	defb 092h,090h,08ch,0dfh,09bh,09ah,093h,0dfh,08ch,08ah,093h,099h,08ah,08dh,090h,08ch	; 2bbc
	defb 090h,0dfh,08fh,093h,09eh,091h,09ah,08bh,09eh,0d1h,0f5h	; 2bcc
; mensaje 112: $ $ /     $ $ /     $ $ /     $ $ /     ç$Ç /      $ / ª«««««««««» $         $ $         $ ç«««««««««Ç
	defb 0dfh,0dfh,0dfh,0dfh,0dbh,0dfh,0dbh,0f2h,0dfh,0dfh,0dfh,0dfh,0dbh,0dfh,0dbh,0f2h	; 2bd7
	defb 0dfh,0dfh,0dfh,0dfh,0dbh,0dfh,0dbh,0f2h,0dfh,0dfh,0dfh,0dfh,0dbh,0dfh,0dbh,0f2h	; 2be7
	defb 0dfh,0dfh,0dfh,0dfh,0e3h,0dbh,0e2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dbh,0f2h,0efh	; 2bf7
	defb 0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ebh,0dfh,0dbh,0dfh,0dfh,0dfh,0dfh	; 2c07
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dbh,0dfh,0dbh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 2c17
	defb 0dfh,0dbh,0dfh,0e3h,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0ech,0e2h,0f5h	; 2c27
; mensaje 113: Es un enorme MAZINGER, versión 5.4, pero todavía en servicio.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09ah,091h,090h,08dh,092h,09ah,0dfh,0b2h,0beh,0a5h	; 2c36
	defb 0b6h,0b1h,0b8h,0bah,0adh,0d3h,0dfh,089h,09ah,08dh,08ch,096h,0e7h,091h,0dfh,0cah	; 2c46
	defb 0d1h,0cbh,0d3h,0dfh,08fh,09ah,08dh,090h,0dfh,08bh,090h,09bh,09eh,089h,0e8h,09eh	; 2c56
	defb 0dfh,09ah,091h,0dfh,08ch,09ah,08dh,089h,096h,09ch,096h,090h,0d1h,0f5h	; 2c66
; mensaje 114: Es una Ginecoide de Exploración y Combate.
	defb 0bah,08ch,0dfh,08ah,091h,09eh,0dfh,0b8h,096h,091h,09ah,09ch,090h,096h,09bh,09ah	; 2c74
	defb 0dfh,09bh,09ah,0dfh,0bah,087h,08fh,093h,090h,08dh,09eh,09ch,096h,0e7h,091h,0dfh	; 2c84
	defb 086h,0dfh,0bch,090h,092h,09dh,09eh,08bh,09ah,0d1h,0f5h	; 2c94
; mensaje 115: Es un Robot de Mantenimiento e Información.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,0adh,090h,09dh,090h,08bh,0dfh,09bh,09ah,0dfh,0b2h	; 2c9f
	defb 09eh,091h,08bh,09ah,091h,096h,092h,096h,09ah,091h,08bh,090h,0dfh,09ah,0dfh,0b6h	; 2caf
	defb 091h,099h,090h,08dh,092h,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 2cbf
; mensaje 116: Es un bello ejemplar de Angélicus Volátil. 
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09dh,09ah,093h,093h,090h,0dfh,09ah,095h,09ah,092h	; 2ccb
	defb 08fh,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0beh,091h,098h,0e9h,093h,096h,09ch,08ah	; 2cdb
	defb 08ch,0dfh,0a9h,090h,093h,0eah,08bh,096h,093h,0d1h,0dfh,0f5h	; 2ceb
; mensaje 117: Es un fuerte ejemplar de Saurius Pedorrus.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,099h,08ah,09ah,08dh,08bh,09ah,0dfh,09ah,095h,09ah	; 2cf7
	defb 092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0ach,09eh,08ah,08dh,096h,08ah,08ch	; 2d07
	defb 0dfh,0afh,09ah,09bh,090h,08dh,08dh,08ah,08ch,0d1h,0f5h	; 2d17
; mensaje 118: Es un durísimo ejemplar de Petrus Psíquicus.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,09bh,08ah,08dh,0e8h,08ch,096h,092h,090h,0dfh,09ah	; 2d22
	defb 095h,09ah,092h,08fh,093h,09eh,08dh,0dfh,09bh,09ah,0dfh,0afh,09ah,08bh,08dh,08ah	; 2d32
	defb 08ch,0dfh,0afh,08ch,0e8h,08eh,08ah,096h,09ch,08ah,08ch,0d1h,0f5h	; 2d42
; mensaje 119: Unidad de Aislamiento Estanco de acceso a tu VEECO. A un lado hay un OPTOLOCK.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,09bh,09ah,0dfh,0beh,096h,08ch,093h,09eh,092h	; 2d4f
	defb 096h,09ah,091h,08bh,090h,0dfh,0bah,08ch,08bh,09eh,091h,09ch,090h,0dfh,09bh,09ah	; 2d5f
	defb 0dfh,09eh,09ch,09ch,09ah,08ch,090h,0dfh,09eh,0dfh,08bh,08ah,0dfh,0a9h,0bah,0bah	; 2d6f
	defb 0bch,0b0h,0d1h,0dfh,0beh,0dfh,08ah,091h,0dfh,093h,09eh,09bh,090h,0dfh,097h,09eh	; 2d7f
	defb 086h,0dfh,08ah,091h,0dfh,0b0h,0afh,0abh,0b0h,0b3h,0b0h,0bch,0b4h,0d1h,0f5h	; 2d8f
; mensaje 120: Es un Campo de Fuerza que ocupa toda la parte posterior del DEPO.
	defb 0bah,08ch,0dfh,08ah,091h,0dfh,0bch,09eh,092h,08fh,090h,0dfh,09bh,09ah,0dfh,0b9h	; 2d9e
	defb 08ah,09ah,08dh,085h,09eh,0dfh,08eh,08ah,09ah,0dfh,090h,09ch,08ah,08fh,09eh,0dfh	; 2dae
	defb 08bh,090h,09bh,09eh,0dfh,093h,09eh,0dfh,08fh,09eh,08dh,08bh,09ah,0dfh,08fh,090h	; 2dbe
	defb 08ch,08bh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,093h,0dfh,0bbh,0bah,0afh,0b0h	; 2dce
	defb 0d1h,0f5h	; 2dde
; mensaje 121: Unidad Protectora Media de Combate.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0afh,08dh,090h,08bh,09ah,09ch,08bh,090h,08dh	; 2de0
	defb 09eh,0dfh,0b2h,09ah,09bh,096h,09eh,0dfh,09bh,09ah,0dfh,0bch,090h,092h,09dh,09eh	; 2df0
	defb 08bh,09ah,0d1h,0f5h	; 2e00
; mensaje 122: Unidad Protectora Superior de Combate.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0afh,08dh,090h,08bh,09ah,09ch,08bh,090h,08dh	; 2e04
	defb 09eh,0dfh,0ach,08ah,08fh,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,0dfh,0bch,090h	; 2e14
	defb 092h,09dh,09eh,08bh,09ah,0d1h,0f5h	; 2e24
; mensaje 123: 
	defb 0f5h	; 2e2b
; mensaje 124: Unidad Protectora Periférica de Manipulación.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0afh,08dh,090h,08bh,09ah,09ch,08bh,090h,08dh	; 2e2c
	defb 09eh,0dfh,0afh,09ah,08dh,096h,099h,0e9h,08dh,096h,09ch,09eh,0dfh,09bh,09ah,0dfh	; 2e3c
	defb 0b2h,09eh,091h,096h,08fh,08ah,093h,09eh,09ch,096h,0e7h,091h,0d1h,0f5h	; 2e4c
; mensaje 125: 
	defb 0f5h	; 2e5a
; mensaje 126: 
	defb 0f5h	; 2e5b
; mensaje 127: 
	defb 0f5h	; 2e5c
; mensaje 128: Contenedor de Seres en Animación Suspendida. En una pequeña pantalla a su lado se lee: / 
	defb 0bch,090h,091h,08bh,09ah,091h,09ah,09bh,090h,08dh,0dfh,09bh,09ah,0dfh,0ach,09ah	; 2e5d
	defb 08dh,09ah,08ch,0dfh,09ah,091h,0dfh,0beh,091h,096h,092h,09eh,09ch,096h,0e7h,091h	; 2e6d
	defb 0dfh,0ach,08ah,08ch,08fh,09ah,091h,09bh,096h,09bh,09eh,0d1h,0dfh,0bah,091h,0dfh	; 2e7d
	defb 08ah,091h,09eh,0dfh,08fh,09ah,08eh,08ah,09ah,0e5h,09eh,0dfh,08fh,09eh,091h,08bh	; 2e8d
	defb 09eh,093h,093h,09eh,0dfh,09eh,0dfh,08ch,08ah,0dfh,093h,09eh,09bh,090h,0dfh,08ch	; 2e9d
	defb 09ah,0dfh,093h,09ah,09ah,0c5h,0f2h,0f5h	; 2ead
; mensaje 129: 
	defb 0f5h	; 2eb5
; mensaje 130: Tarjeta de Identificación Galáctica. Adaptada molecularmente a tu personalidad.
	defb 0abh,09eh,08dh,095h,09ah,08bh,09eh,0dfh,09bh,09ah,0dfh,0b6h,09bh,09ah,091h,08bh	; 2eb6
	defb 096h,099h,096h,09ch,09eh,09ch,096h,0e7h,091h,0dfh,0b8h,09eh,093h,0eah,09ch,08bh	; 2ec6
	defb 096h,09ch,09eh,0d1h,0dfh,0beh,09bh,09eh,08fh,08bh,09eh,09bh,09eh,0dfh,092h,090h	; 2ed6
	defb 093h,09ah,09ch,08ah,093h,09eh,08dh,092h,09ah,091h,08bh,09ah,0dfh,09eh,0dfh,08bh	; 2ee6
	defb 08ah,0dfh,08fh,09ah,08dh,08ch,090h,091h,09eh,093h,096h,09bh,09eh,09bh,0d1h,0f5h	; 2ef6
; mensaje 131: Digitalizador Protéico de Animación Suspendida.
	defb 0bbh,096h,098h,096h,08bh,09eh,093h,096h,085h,09eh,09bh,090h,08dh,0dfh,0afh,08dh	; 2f06
	defb 090h,08bh,0e9h,096h,09ch,090h,0dfh,09bh,09ah,0dfh,0beh,091h,096h,092h,09eh,09ch	; 2f16
	defb 096h,0e7h,091h,0dfh,0ach,08ah,08ch,08fh,09ah,091h,09bh,096h,09bh,09eh,0d1h,0f5h	; 2f26
; mensaje 132: Electro Diapasón.
	defb 0bah,093h,09ah,09ch,08bh,08dh,090h,0dfh,0bbh,096h,09eh,08fh,09eh,08ch,0e7h,091h	; 2f36
	defb 0d1h,0f5h	; 2f46
; mensaje 133: Unidad Vital Respiratoria. Contiene O2.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0a9h,096h,08bh,09eh,093h,0dfh,0adh,09ah,08ch	; 2f48
	defb 08fh,096h,08dh,09eh,08bh,090h,08dh,096h,09eh,0d1h,0dfh,0bch,090h,091h,08bh,096h	; 2f58
	defb 09ah,091h,09ah,0dfh,0b0h,0cdh,0d1h,0f5h	; 2f68
; mensaje 134: Magneto Llave.
	defb 0b2h,09eh,098h,091h,09ah,08bh,090h,0dfh,0b3h,093h,09eh,089h,09ah,0d1h,0f5h	; 2f70
; mensaje 135: Magneto Pulverizador.
	defb 0b2h,09eh,098h,091h,09ah,08bh,090h,0dfh,0afh,08ah,093h,089h,09ah,08dh,096h,085h	; 2f7f
	defb 09eh,09bh,090h,08dh,0d1h,0f5h	; 2f8f
; mensaje 136: Porta Documento. Modelo Autodestrucción en Atmosfera. Cerrado.
	defb 0afh,090h,08dh,08bh,09eh,0dfh,0bbh,090h,09ch,08ah,092h,09ah,091h,08bh,090h,0d1h	; 2f95
	defb 0dfh,0b2h,090h,09bh,09ah,093h,090h,0dfh,0beh,08ah,08bh,090h,09bh,09ah,08ch,08bh	; 2fa5
	defb 08dh,08ah,09ch,09ch,096h,0e7h,091h,0dfh,09ah,091h,0dfh,0beh,08bh,092h,090h,08ch	; 2fb5
	defb 099h,09ah,08dh,09eh,0d1h,0dfh,0bch,09ah,08dh,08dh,09eh,09bh,090h,0d1h,0f5h	; 2fc5
; mensaje 137: Chip Activador Positrónico.
	defb 0bch,097h,096h,08fh,0dfh,0beh,09ch,08bh,096h,089h,09eh,09bh,090h,08dh,0dfh,0afh	; 2fd4
	defb 090h,08ch,096h,08bh,08dh,0e7h,091h,096h,09ch,090h,0d1h,0f5h	; 2fe4
; mensaje 138: Prisma Luminiscente.
	defb 0afh,08dh,096h,08ch,092h,09eh,0dfh,0b3h,08ah,092h,096h,091h,096h,08ch,09ch,09ah	; 2ff0
	defb 091h,08bh,09ah,0d1h,0f5h	; 3000
; mensaje 139: MISION COD. GA-3346-4E  /      AGENTE KK4465 /  1- Contacte COPOYOS en /        coordenadas /   LNM     UFD     UUY /   EWQ     RTS     BOD /
; SWY     FCD     POI /   OPK     IUO     YTX /  / 2- Espere nuevas instrucciones.{12}{11}
	defb 0b2h,0b6h,0ach,0b6h,0b0h,0b1h,0dfh,0bch,0b0h,0bbh,0d1h,0dfh,0b8h,0beh,0d2h,0cch	; 3005
	defb 0cch,0cbh,0c9h,0d2h,0cbh,0bah,0dfh,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0beh,0b8h,0bah	; 3015
	defb 0b1h,0abh,0bah,0dfh,0b4h,0b4h,0cbh,0cbh,0c9h,0cah,0f2h,0dfh,0ceh,0d2h,0dfh,0bch	; 3025
	defb 090h,091h,08bh,09eh,09ch,08bh,09ah,0dfh,0bch,0b0h,0afh,0b0h,0a6h,0b0h,0ach,0dfh	; 3035
	defb 09ah,091h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,09ch,090h,090h,08dh,09bh,09ah	; 3045
	defb 091h,09eh,09bh,09eh,08ch,0f2h,0dfh,0dfh,0b3h,0b1h,0b2h,0dfh,0dfh,0dfh,0dfh,0dfh	; 3055
	defb 0aah,0b9h,0bbh,0dfh,0dfh,0dfh,0dfh,0dfh,0aah,0aah,0a6h,0f2h,0dfh,0dfh,0bah,0a8h	; 3065
	defb 0aeh,0dfh,0dfh,0dfh,0dfh,0dfh,0adh,0abh,0ach,0dfh,0dfh,0dfh,0dfh,0dfh,0bdh,0b0h	; 3075
	defb 0bbh,0f2h,0dfh,0dfh,0ach,0a8h,0a6h,0dfh,0dfh,0dfh,0dfh,0dfh,0b9h,0bch,0bbh,0dfh	; 3085
	defb 0dfh,0dfh,0dfh,0dfh,0afh,0b0h,0b6h,0f2h,0dfh,0dfh,0b0h,0afh,0b4h,0dfh,0dfh,0dfh	; 3095
	defb 0dfh,0dfh,0b6h,0aah,0b0h,0dfh,0dfh,0dfh,0dfh,0dfh,0a6h,0abh,0a7h,0f2h,0f2h,0cdh	; 30a5
	defb 0d2h,0dfh,0bah,08ch,08fh,09ah,08dh,09ah,0dfh,091h,08ah,09ah,089h,09eh,08ch,0dfh	; 30b5
	defb 096h,091h,08ch,08bh,08dh,08ah,09ch,09ch,096h,090h,091h,09ah,08ch,0d1h,0f3h,0f4h	; 30c5
	defb 0f5h	; 30d5
; mensaje 140: Unidad Protectora Inferior de Combate. Una para cada pie.
	defb 0aah,091h,096h,09bh,09eh,09bh,0dfh,0afh,08dh,090h,08bh,09ah,09ch,08bh,090h,08dh	; 30d6
	defb 09eh,0dfh,0b6h,091h,099h,09ah,08dh,096h,090h,08dh,0dfh,09bh,09ah,0dfh,0bch,090h	; 30e6
	defb 092h,09dh,09eh,08bh,09ah,0d1h,0dfh,0aah,091h,09eh,0dfh,08fh,09eh,08dh,09eh,0dfh	; 30f6
	defb 09ch,09eh,09bh,09eh,0dfh,08fh,096h,09ah,0d1h,0f5h	; 3106
; mensaje 141: Aquí está 
	defb 0beh,08eh,08ah,0e8h,0dfh,09ah,08ch,08bh,0eah,0dfh,0f5h	; 3110
; mensaje 142: Pirito
	defb 0afh,096h,08dh,096h,08bh,090h,0f5h	; 311b
; mensaje 143: XI-KA+
	defb 0a7h,0b6h,0d2h,0b4h,0beh,0d4h,0f5h	; 3122
; mensaje 144: Nimbus
	defb 0b1h,096h,092h,09dh,08ah,08ch,0f5h	; 3129
; mensaje 145: Dinus
	defb 0bbh,096h,091h,08ah,08ch,0f5h	; 3130
; mensaje 146: CONTENEDOR 
	defb 0bch,0b0h,0b1h,0abh,0bah,0b1h,0bah,0bbh,0b0h,0adh,0dfh,0f5h	; 3136
; mensaje 147: : LIBRE.
	defb 0c5h,0dfh,0b3h,0b6h,0bdh,0adh,0bah,0d1h,0f5h	; 3142
; mensaje 148: : OCUPADO.
	defb 0c5h,0dfh,0b0h,0bch,0aah,0afh,0beh,0bbh,0b0h,0d1h,0f5h	; 314b

; ===== LOS MENSAJES: donde esta cada texto =====
DATA_mensajes:
; donde empieza cada uno
	defw 010ach,01152h,01154h,01156h,01173h,01195h,011b5h,011d0h	; 3156
	defw 011f5h,0121ch,01244h,01265h,0127ch,0129fh,012ddh,012e2h	; 3166
	defw 01306h,01326h,0134bh,01374h,01393h,013b3h,013cbh,013e4h	; 3176
	defw 01401h,01422h,01444h,01483h,01485h,01487h,01489h,01497h	; 3186
	defw 01499h,0149bh,0149dh,01523h,015cah,015d9h,0163eh,01683h	; 3196
	defw 016d5h,01739h,01790h,017e5h,01865h,01873h,018c3h,019f9h	; 31a6
	defw 01a15h,01a44h,01a61h,01a80h,01a93h,01ad5h,01b03h,01b31h	; 31b6
	defw 01b78h,01b91h,01bc4h,01be5h,01c09h,01c2ah,01c60h,01c6ah	; 31c6
	defw 01c73h,01c7ch,01c84h,01d62h,01d85h,01d98h,01de3h,01e22h	; 31d6
	defw 01e7ah,01e90h,01f00h,01f39h,01fadh,0205bh,0207fh,02099h	; 31e6
	defw 0209bh,020d8h,02119h,0215ch,021c9h,0221dh,02289h,02312h	; 31f6
	defw 02364h,02421h,0251fh,025f9h,02696h,02702h,02749h,0274bh	; 3206
	defw 0274dh,027c6h,02834h,02870h,028cah,028cbh,028cch,0292dh	; 3216
	defw 029a8h,029dbh,02a11h,02aceh,02b60h,02b61h,02b62h,02b9ch	; 3226
	defw 02bd7h,02c36h,02c74h,02c9fh,02ccbh,02cf7h,02d22h,02d4fh	; 3236
	defw 02d9eh,02de0h,02e04h,02e2bh,02e2ch,02e5ah,02e5bh,02e5ch	; 3246
	defw 02e5dh,02eb5h,02eb6h,02f06h,02f36h,02f48h,02f70h,02f7fh	; 3256
	defw 02f95h,02fd4h,02ff0h,03005h,030d6h,03110h,0311bh,03122h	; 3266
	defw 03129h,03130h,03136h,03142h,0314bh	; 3276

; ===== LOS OBJETOS: los textos, con los bits al reves =====
DATA_nombres_de_objetos_0:
; objeto 0: 
	defb 0f5h	; 3280
; objeto 1: un brillante CAFU central
	defb 08ah,091h,0dfh,09dh,08dh,096h,093h,093h,09eh,091h,08bh,09ah,0dfh,0bch,0beh,0b9h	; 3281
	defb 0aah,0dfh,09ch,09ah,091h,08bh,08dh,09eh,093h,0f5h	; 3291
; objeto 2: una UPM-CO
	defb 08ah,091h,09eh,0dfh,0aah,0afh,0b2h,0d2h,0bch,0b0h,0f5h	; 329b
; objeto 3: una UPS-CO
	defb 08ah,091h,09eh,0dfh,0aah,0afh,0ach,0d2h,0bch,0b0h,0f5h	; 32a6
; objeto 4: Un ZOCHA
	defb 0aah,091h,0dfh,0a5h,0b0h,0bch,0b7h,0beh,0f5h	; 32b1
; objeto 5: unas UPP-MN
	defb 08ah,091h,09eh,08ch,0dfh,0aah,0afh,0afh,0d2h,0b2h,0b1h,0f5h	; 32ba
; objeto 6: 
	defb 0f5h	; 32c6
; objeto 7: 
	defb 0f5h	; 32c7
; objeto 8: 
	defb 0f5h	; 32c8
; objeto 9: un COSASU
	defb 08ah,091h,0dfh,0bch,0b0h,0ach,0beh,0ach,0aah,0f5h	; 32c9
; objeto 10: 
	defb 0f5h	; 32d3
; objeto 11: una TIGA
	defb 08ah,091h,09eh,0dfh,0abh,0b6h,0b8h,0beh,0f5h	; 32d4
; objeto 12: un DIPAS
	defb 08ah,091h,0dfh,0bbh,0b6h,0afh,0beh,0ach,0f5h	; 32dd
; objeto 13: un ELSON
	defb 08ah,091h,0dfh,0bah,0b3h,0ach,0b0h,0b1h,0f5h	; 32e6
; objeto 14: una UVIR
	defb 08ah,091h,09eh,0dfh,0aah,0a9h,0b6h,0adh,0f5h	; 32ef
; objeto 15: una MAGOLLA
	defb 08ah,091h,09eh,0dfh,0b2h,0beh,0b8h,0b0h,0b3h,0b3h,0beh,0f5h	; 32f8
; objeto 16: un MAPUL
	defb 08ah,091h,0dfh,0b2h,0beh,0afh,0aah,0b3h,0f5h	; 3304
; objeto 17: un PD-AA
	defb 08ah,091h,0dfh,0afh,0bbh,0d2h,0beh,0beh,0f5h	; 330d
; objeto 18: un CHAPO
	defb 08ah,091h,0dfh,0bch,0b7h,0beh,0afh,0b0h,0f5h	; 3316
; objeto 19: un PRILU
	defb 08ah,091h,0dfh,0afh,0adh,0b6h,0b3h,0aah,0f5h	; 331f
; objeto 20: un HODOSE
	defb 08ah,091h,0dfh,0b7h,0b0h,0bbh,0b0h,0ach,0bah,0f5h	; 3328
; objeto 21: unas UPI-CO
	defb 08ah,091h,09eh,08ch,0dfh,0aah,0afh,0b6h,0d2h,0bch,0b0h,0f5h	; 3332

; ===== LOS OBJETOS: donde esta cada texto =====
DATA_nombres_de_objetos:
; donde empieza cada uno
	defw 03280h,03281h,0329bh,032a6h,032b1h,032bah,032c6h,032c7h	; 333e
	defw 032c8h,032c9h,032d3h,032d4h,032ddh,032e6h,032efh,032f8h	; 334e
	defw 03304h,0330dh,03316h,0331fh,03328h,03332h	; 335e

; ===== LAS LOCALIDADES: los textos, con los bits al reves =====
DATA_localidades_0:
; localidad 0: /                  ESPACIAL /  /           (La CONGA vs el CELO) /  /  /           I - EXPLORANDO MUNDOS /  /         Dirección : Andrés
; Samudio /  /      Programación : Juan Manuel Medina /  /          Gráficos : Carlos Marqués /                     Juan A. Darder /  /        
; Dibujos : Vicente Misas /  /  /          (C) AVENTURAS A.D. -1990-{12}{11} /  /                   ---- /  /  / Elegido entre millones,
; sabiamente entrenado en el ANILLO DORADO y graduado como uno de los más prometedores comandos, sales en busca de aventuras. / Tu primera
; misión es recorrer la galaxia. Entre sus exóticas razas se encuentran ocultos tus selectos COPOYOS. /  / Si has contactado con ellos,
; actuarás como su ENCEN en la próxima y definitiva misión. /  /  /                   ----
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 336a
	defb 0dfh,0dfh,0bah,0ach,0afh,0beh,0bch,0b6h,0beh,0b3h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh	; 337a
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0d7h,0b3h,06fh,0bch,0b0h,0b1h,0b8h,0beh,0dfh,089h	; 338a
	defb 08ch,07ah,0bch,0bah,0b3h,0b0h,0d6h,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 339a
	defb 0dfh,0dfh,0dfh,0dfh,0b6h,0dfh,0d2h,0dfh,0bah,0a7h,0afh,0b3h,0b0h,0adh,0beh,0b1h	; 33aa
	defb 0bbh,0b0h,0dfh,0b2h,0aah,0b1h,0bbh,0b0h,0ach,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh	; 33ba
	defb 0dfh,0dfh,0dfh,0bbh,096h,052h,09ch,05eh,0e7h,061h,03dh,0beh,091h,09bh,08dh,0e9h	; 33ca
	defb 05bh,0ach,051h,08ah,064h,090h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0afh,049h,098h	; 33da
	defb 08dh,051h,09eh,05eh,0e7h,061h,03dh,0b5h,08ah,069h,0dfh,0b2h,069h,08ah,05fh,0dfh	; 33ea
	defb 0b2h,09ah,064h,091h,09eh,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 33fa
	defb 0b8h,08dh,0eah,005h,09ch,075h,03dh,0bch,06ch,093h,075h,0b2h,06ch,059h,0e9h,08ch	; 340a
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 341a
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0b5h,08ah,069h,0dfh,0beh,03ah,0bbh,06ch,09bh,06ah,0f2h	; 342a
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0bbh,096h,008h,095h,075h	; 343a
	defb 03dh,0a9h,096h,09ch,072h,06dh,0b2h,030h,065h,0f2h,0f2h,0f2h,0dfh,0dfh,0dfh,0dfh	; 344a
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0d7h,0bch,0d6h,0dfh,0beh,0a9h,0bah,0b1h,0abh,0aah,0adh	; 345a
	defb 0beh,0ach,0dfh,0beh,0d1h,0bbh,03ah,0d2h,0ceh,0c6h,0c6h,0cfh,0d2h,0f3h,0f4h,0f2h	; 346a
	defb 0f2h,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 347a
	defb 0dfh,0dfh,0dfh,0d2h,0d2h,0d2h,0d2h,0f2h,0f2h,0f2h,0bah,006h,098h,060h,06eh,072h	; 348a
	defb 08dh,06dh,092h,096h,04fh,04bh,06bh,063h,08ch,046h,096h,051h,072h,06dh,072h,08dh	; 349a
	defb 067h,073h,0dfh,067h,07ah,0beh,0b1h,0b6h,0b3h,0b3h,0b0h,0dfh,0bbh,0b0h,0adh,0beh	; 34aa
	defb 0bbh,0b0h,0dfh,056h,098h,08dh,05ch,08ah,073h,071h,092h,06eh,039h,07fh,093h,075h	; 34ba
	defb 026h,05bh,08fh,049h,092h,09ah,04eh,09bh,062h,074h,09ch,02bh,069h,09bh,054h,063h	; 34ca
	defb 08ch,066h,074h,067h,0dfh,09dh,022h,09ch,07eh,03ch,072h,055h,065h,0d1h,0f2h,0abh	; 34da
	defb 08ah,00ch,045h,092h,06ah,06fh,092h,030h,096h,0e7h,061h,074h,052h,09ch,062h,08dh	; 34ea
	defb 06ah,07bh,098h,066h,09eh,087h,096h,068h,0dfh,0bah,05dh,08dh,06dh,036h,05bh,09ah	; 34fa
	defb 087h,0e7h,048h,09ch,077h,02dh,085h,077h,08ch,06dh,067h,012h,072h,08dh,069h,0dfh	; 350a
	defb 090h,012h,093h,08bh,075h,041h,05bh,08ch,05fh,007h,08bh,075h,0bch,0b0h,0afh,0b0h	; 351a
	defb 0a6h,0b0h,0ach,0d1h,0f2h,0f2h,0ach,096h,0dfh,097h,077h,00fh,05dh,044h,08bh,073h	; 352a
	defb 071h,061h,05fh,093h,054h,063h,044h,041h,06ch,0eah,08ch,071h,092h,06eh,036h,0dfh	; 353a
	defb 0bah,0b1h,0bch,0bah,0b1h,0dfh,067h,07bh,08fh,08dh,0e7h,087h,096h,092h,06fh,086h	; 354a
	defb 076h,099h,04ah,096h,048h,089h,06fh,092h,030h,096h,04ch,0d1h,0f2h,0f2h,0f2h,0dfh	; 355a
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh,0dfh	; 356a
	defb 0dfh,0d2h,0d2h,0d2h,0d2h,0f5h	; 357a
; localidad 1: 
	defb 0f5h	; 3580
; localidad 2: 
	defb 0f5h	; 3581
; localidad 3: 
	defb 0f5h	; 3582
; localidad 4: 
	defb 0f5h	; 3583
; localidad 5: 
	defb 0f5h	; 3584
; localidad 6: 
	defb 0f5h	; 3585
; localidad 7: 
	defb 0f5h	; 3586
; localidad 8: 
	defb 0f5h	; 3587
; localidad 9: 
	defb 0f5h	; 3588
; localidad 10: Sector 0 - ZOCE / Estás en la Zona de Con- tacto Exterior. De aquí parten y llegan todas las misiones. La UA-V se cierra aislándote. / Ves un
; reluciente VEECO
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0ach,007h,08bh,062h,0dfh,0cfh,0dfh,0d2h,0dfh,0a5h,0b0h	; 3589
	defb 0bch,0bah,0f2h,047h,042h,05bh,067h,07bh,0a5h,04bh,07eh,0bch,04bh,0d2h,0dfh,08bh	; 3599
	defb 044h,08bh,06eh,0bah,087h,08bh,06ah,096h,062h,03ah,0bbh,06dh,09eh,059h,0e8h,00ch	; 35a9
	defb 06ch,08bh,067h,0dfh,056h,04fh,09ah,098h,069h,0dfh,035h,09bh,077h,093h,077h,092h	; 35b9
	defb 030h,096h,04bh,06bh,03ah,0b3h,06fh,0aah,0beh,0d2h,0a9h,025h,06dh,05eh,06ah,08dh	; 35c9
	defb 06fh,09eh,030h,093h,0eah,091h,00bh,04eh,0d1h,0f2h,0a9h,06bh,078h,08dh,05fh,08ah	; 35d9
	defb 05eh,072h,06dh,0a9h,0bah,0bah,0bch,0b0h,0f5h	; 35e9
; localidad 11: 
	defb 0f5h	; 35f2
; localidad 12: DEPO - VEECO / El Depósito tiene gran importancia en un pequeño vehículo. Está atiborrado de paneles defensores y material de vital
; importancia. A un lado hay una alargada caja supersellada
	defb 0dfh,0dfh,0dfh,0dfh,0dfh,0bbh,0bah,0afh,0b0h,0dfh,0d2h,0dfh,0a9h,0bah,0bah,0bch	; 35f3
	defb 0b0h,0f2h,0bah,058h,0bbh,09ah,08fh,0e7h,01eh,08bh,06eh,048h,067h,06dh,098h,08dh	; 3603
	defb 069h,0dfh,096h,040h,062h,08bh,069h,05eh,06fh,067h,078h,08fh,09ah,059h,09ah,0e5h	; 3613
	defb 06eh,089h,09ah,097h,0e8h,012h,093h,053h,0dfh,047h,042h,0dfh,09eh,048h,09dh,062h	; 3623
	defb 08dh,05ch,07fh,08fh,069h,05fh,06bh,076h,099h,067h,08ch,062h,074h,056h,092h,043h	; 3633
	defb 06ah,096h,066h,076h,0dfh,089h,01bh,066h,0dfh,096h,040h,062h,08bh,069h,05eh,068h	; 3643
	defb 0dfh,0beh,078h,093h,073h,0dfh,01dh,056h,039h,06fh,066h,06ch,098h,05ch,06fh,032h	; 3653
	defb 095h,06fh,036h,08fh,06ah,08ch,05fh,093h,05ch,09eh,0f5h	; 3663
; localidad 13: Este planeta está formado por truncados cañones pétreos. La ausencia de vegetación es total. Destacan bellas formaciones de durísimo cristal.
; Algunos emiten débiles secuencias lumínicas
	defb 047h,08bh,06dh,08fh,093h,069h,02ch,09eh,07dh,0dfh,099h,062h,092h,073h,00ch,062h	; 366e
	defb 0dfh,031h,039h,09ch,05ch,075h,032h,0e5h,04bh,074h,08fh,0e9h,08bh,052h,054h,03ah	; 367e
	defb 0b3h,06fh,09eh,022h,067h,05eh,07eh,089h,09ah,098h,02ch,09eh,05eh,0e7h,061h,074h	; 368e
	defb 035h,08bh,066h,03ah,0bbh,06bh,08bh,044h,069h,0dfh,09dh,05fh,093h,077h,099h,062h	; 369e
	defb 092h,09eh,05eh,04bh,09ah,07ch,09bh,055h,0e8h,01eh,092h,06eh,09ch,045h,08ch,08bh	; 36ae
	defb 066h,03ah,0beh,093h,03fh,091h,075h,09ah,092h,01bh,067h,0dfh,09bh,0e9h,09dh,096h	; 36be
	defb 093h,074h,016h,012h,067h,05eh,077h,093h,034h,00dh,096h,09ch,065h,0f5h	; 36ce
; localidad 14: 
	defb 0f5h	; 36dc
; localidad 15: Bajas de la nave y caminas entre los rascacielos de la ciudad. En un FOCOEX cercano subes a una RAMAUT
	defb 0bdh,010h,09eh,07ch,093h,06fh,091h,03ch,06dh,056h,09ch,051h,04ah,077h,072h,08dh	; 36dd
	defb 06dh,093h,075h,08dh,065h,032h,05eh,05fh,090h,07ch,093h,06fh,05eh,08ah,09bh,05ch	; 36ed
	defb 03ah,003h,078h,0b9h,0b0h,0bch,0b0h,0bah,0a7h,0dfh,09ch,06ah,09ch,069h,06eh,036h	; 36fd
	defb 09dh,074h,06fh,039h,06fh,0adh,0beh,0b2h,0beh,0aah,0abh,0f5h	; 370d
; localidad 16: 
	defb 0f5h	; 3719
; localidad 17: PARADISO es famoso por sus cúpulas. Estás frente a una de ellas. De una abertura superior salen unos bellos seres alados que te contemplan
; fijamente
	defb 0afh,0beh,0adh,0beh,0bbh,0b6h,0ach,0b0h,0dfh,074h,099h,051h,054h,06eh,08fh,062h	; 371a
	defb 0dfh,036h,05bh,09ch,0e6h,04dh,093h,065h,03ah,047h,042h,05bh,099h,08dh,072h,06dh	; 372a
	defb 06fh,039h,07eh,05fh,093h,065h,03ah,0bbh,06dh,039h,06fh,046h,06ah,08bh,055h,06fh	; 373a
	defb 036h,08fh,06ah,096h,062h,025h,066h,067h,0dfh,039h,075h,09dh,05fh,093h,075h,08ch	; 374a
	defb 06ah,074h,066h,05ch,075h,059h,09ah,079h,00fh,05dh,09ah,040h,093h,069h,0dfh,005h	; 375a
	defb 095h,051h,072h,09ah,0f5h	; 376a
; localidad 18: 
	defb 0f5h	; 376f
; localidad 19: Humeantes charcos excavados en inertes rocas sirven de habitat a los seres de ésta civilización. Del pútrido légamo salen a curiosear unos
; grandes saurios
	defb 0b7h,034h,09ah,069h,08bh,074h,050h,06ch,09ch,075h,09ah,087h,09ch,03ch,05ch,075h	; 3770
	defb 067h,0dfh,04ah,06ah,08bh,074h,049h,09ch,077h,08ch,03bh,089h,067h,076h,0dfh,097h	; 3780
	defb 046h,01bh,043h,0dfh,06fh,093h,075h,08ch,06ah,09ah,07ch,0e9h,08ch,08bh,06fh,05eh	; 3790
	defb 019h,02ah,085h,09eh,05eh,04ch,03ah,0bbh,05fh,00ch,0e6h,031h,060h,06eh,093h,0e9h	; 37a0
	defb 098h,051h,06eh,08ch,066h,067h,0dfh,06fh,09ch,055h,096h,054h,09ah,06ch,0dfh,039h	; 37b0
	defb 075h,098h,08dh,069h,09bh,074h,08ch,09eh,055h,096h,054h,0f5h	; 37c0
; localidad 20: 
	defb 0f5h	; 37cc

; ===== LAS LOCALIDADES: donde esta cada texto =====
DATA_localidades:
; donde empieza cada uno
	defw 0336ah,03580h,03581h,03582h,03583h,03584h,03585h,03586h	; 37cd
	defw 03587h,03588h,03589h,035f2h,035f3h,0366eh,036dch,036ddh	; 37dd
	defw 03719h,0371ah,0376fh,03770h,037cch	; 37ed
; desde 0: nada
	defb 0ffh	; 37f7
; desde 1: nada
	defb 0ffh	; 37f8
; desde 2: nada
	defb 0ffh	; 37f9
; desde 3: nada
	defb 0ffh	; 37fa
; desde 4: nada
	defb 0ffh	; 37fb
; desde 5: nada
	defb 0ffh	; 37fc
; desde 6: nada
	defb 0ffh	; 37fd
; desde 7: nada
	defb 0ffh	; 37fe
; desde 8: nada
	defb 0ffh	; 37ff
; desde 9: nada
	defb 0ffh	; 3800
; desde 10: SUBIR a 11
	defb 005h,00bh,0ffh	; 3801
; desde 11: nada
	defb 0ffh	; 3804
; desde 12: CARLI a 11
	defb 003h,00bh,0ffh	; 3805
; desde 13: SUBIR a 11
	defb 005h,00bh,0ffh	; 3808
; desde 14: nada
	defb 0ffh	; 380b
; desde 15: SUBIR a 11
	defb 005h,00bh,0ffh	; 380c
; desde 16: nada
	defb 0ffh	; 380f
; desde 17: SUBIR a 11
	defb 005h,00bh,0ffh	; 3810
; desde 18: nada
	defb 0ffh	; 3813
; desde 19: SUBIR a 11
	defb 005h,00bh,0ffh	; 3814
; desde 20: nada
	defb 0ffh	; 3817

; ===== LAS CONEXIONES: palabra y localidad =====
DATA_conexiones:
; donde empieza la de cada localidad
	defw 037f7h,037f8h,037f9h,037fah,037fbh,037fch,037fdh,037feh	; 3818
	defw 037ffh,03800h,03801h,03804h,03805h,03808h,0380bh,0380ch	; 3828
	defw 0380fh,03810h,03813h,03814h,03817h	; 3838

; ===== EL NOMBRE Y EL ADJETIVO DE CADA OBJETO =====
DATA_palabras_de_objetos:
	defb 03ch,0ffh	; 3842
	defb 03dh,0ffh	; 3844
	defb 03eh,0ffh	; 3846
	defb 03fh,0ffh	; 3848
	defb 040h,0ffh	; 384a
	defb 041h,0ffh	; 384c
	defb 042h,0ffh	; 384e
	defb 043h,0ffh	; 3850
	defb 044h,0ffh	; 3852
	defb 045h,0ffh	; 3854
	defb 046h,0ffh	; 3856
	defb 047h,0ffh	; 3858
	defb 048h,0ffh	; 385a
	defb 049h,0ffh	; 385c
	defb 04ah,0ffh	; 385e
	defb 04bh,0ffh	; 3860
	defb 04ch,0ffh	; 3862
	defb 04dh,0ffh	; 3864
	defb 04eh,0ffh	; 3866
	defb 04fh,0ffh	; 3868
	defb 050h,0ffh	; 386a
	defb 051h,0ffh	; 386c

; ===== LO QUE PESA: bit 6, guarda cosas; bit 7, se puede poner =====
DATA_pesos:
	defb 001h,041h,0f0h,096h,041h,086h,041h,041h,041h,001h,001h,002h,01eh,032h,08ch,001h	; 386e
	defb 032h,003h,003h,032h,003h,094h	; 387e

; ===== LAS DIECISEIS CLASES DE CADA OBJETO, que pone el autor y mira HASAT (solo en la version 2) =====
DATA_clases_de_objetos:
; 0: la 10, la 11
; 1: la 10, la 11
; 2: la 8, la 12
; 4: la 8, la 9
; 5: la 9
; 9: la 10
; 10: la 10, la 11
; 11: la 9
; 14: la 11
; 15: la 9
; 17: la 9, la 11
; 18: la 9
	defb 00ch,000h	; 3884
	defb 00ch,000h	; 3886
	defb 011h,000h	; 3888
	defb 000h,000h	; 388a
	defb 003h,000h	; 388c
	defb 002h,000h	; 388e
	defb 000h,000h	; 3890
	defb 000h,000h	; 3892
	defb 000h,000h	; 3894
	defb 004h,000h	; 3896
	defb 00ch,000h	; 3898
	defb 002h,000h	; 389a
	defb 000h,000h	; 389c
	defb 000h,000h	; 389e
	defb 008h,000h	; 38a0
	defb 002h,000h	; 38a2
	defb 000h,000h	; 38a4
	defb 00ah,000h	; 38a6
	defb 002h,000h	; 38a8
	defb 000h,000h	; 38aa
	defb 000h,000h	; 38ac
	defb 000h,000h	; 38ae

; ===== DONDE EMPIEZA CADA OBJETO: 252 en ninguna parte, 253 puesto, 254 encima =====
DATA_donde_empiezan:
; 0 : en ninguna parte
; 1 un brillante CAFU central: 12
; 2 una UPM-CO: puesto
; 3 una UPS-CO: puesto
; 4 Un ZOCHA: en ninguna parte
; 5 unas UPP-MN: puesto
; 6 : en ninguna parte
; 7 : en ninguna parte
; 8 : en ninguna parte
; 9 un COSASU: 12
; 10 : en ninguna parte
; 11 una TIGA: encima
; 12 un DIPAS: 1
; 13 un ELSON: 1
; 14 una UVIR: puesto
; 15 una MAGOLLA: en ninguna parte
; 16 un MAPUL: 1
; 17 un PD-AA: 2
; 18 un CHAPO: 2
; 19 un PRILU: 1
; 20 un HODOSE: en ninguna parte
; 21 unas UPI-CO: puesto
	defb 0fch,00ch,0fdh,0fdh,0fch,0fdh,0fch,0fch,0fch,00ch,0fch,0feh,001h,001h,0fdh,0fch	; 38b0
	defb 001h,002h,002h,001h,0fch,0fdh,0ffh	; 38c0
; 0, _ _: DESTROY 0; DESTROY 4; DESTROY 10; NOTZERO 69; PROCESS @69
	defb 02bh,000h,02bh,004h,02bh,00ah,00ch,045h,0cbh,045h,0ffh	; 38c7
; 0, _ _: AT 0; PROCESS 6; LET 148,16; ABILITY 8,200; SET 102; DESC 0; ANYKEY; CLS; GOTO 10; RESTART
	defb 000h,000h,04bh,006h,033h,094h,010h,05dh,008h,0c8h,02fh,066h,013h,000h,018h,01dh	; 38d2
	defb 025h,00ah,075h,0ffh	; 38e2
; 0, _ _: CLEAR 28; NOTZERO 0; SET 28
	defb 030h,01ch,00ch,000h,02fh,01ch,0ffh	; 38e6
; 0, _ _: NOTAT 11; NOTEQ 60,105; PICTURE @38; WINDOW 0; PAUSE 1; DISPLAY @28; PROCESS 19
	defb 001h,00bh,04fh,03ch,069h,0d4h,026h,04eh,000h,023h,001h,09ch,01ch,04bh,013h,0ffh	; 38ed
; 0, _ _: NOTAT 11; WINDOW 1; WINAT 15,14; WINSIZE 8,25; MODE 0; CLS; ZERO 28; DESC @38; SYSMESS 20; PROCESS 3
	defb 001h,00bh,04eh,001h,052h,00fh,00eh,06bh,008h,019h,051h,000h,01dh,00bh,01ch,093h	; 38fd
	defb 026h,036h,014h,04bh,003h,0ffh	; 390d
; 0, _ _: PROCESS 1; REDO
	defb 04bh,001h,06ch,0ffh	; 3913

; ----- proceso 0: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_0:
; _ _
	defb 0ffh,0ffh,0c7h,038h	; 3917
; _ _
	defb 0ffh,0ffh,0d2h,038h	; 391b
; _ _
	defb 0ffh,0ffh,0e6h,038h	; 391f
; _ _
	defb 0ffh,0ffh,0edh,038h	; 3923
; _ _
	defb 0ffh,0ffh,0fdh,038h	; 3927
; _ _
	defb 0ffh,0ffh,013h,039h	; 392b
; fin del proceso 0
	defb 000h,000h	; 392f
; 1, _ _: PROCESS 2; NOTZERO 71; SKIP 2
	defb 04bh,002h,00ch,047h,074h,002h,0ffh	; 3931
; 1, _ _: EQ 31,255; PLUS 32,1; CLEAR 31; SKIP 1
	defb 00dh,01fh,0ffh,031h,020h,001h,030h,01fh,074h,001h,0ffh	; 3938
; 1, _ _: PLUS 31,1
	defb 031h,01fh,001h,0ffh	; 3943
; 1, _ _: CLEAR 71; AT 11; CLS; SET 126; PROCESS 25; REDO
	defb 030h,047h,000h,00bh,01dh,02fh,07eh,04bh,019h,06ch,0ffh	; 3947
; 1, _ _: PROCESS 4; PROCESS 20; CARRIED 18; NOTWORN 5; ZERO 118; SET 118; MESSAGE 38
	defb 04bh,004h,04bh,014h,008h,012h,007h,005h,00bh,076h,02fh,076h,026h,026h,0ffh	; 3952
; 1, _ _: REDO
	defb 06ch,0ffh	; 3961

; ----- proceso 1: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_1:
; _ _
	defb 0ffh,0ffh,031h,039h	; 3963
; _ _
	defb 0ffh,0ffh,038h,039h	; 3967
; _ _
	defb 0ffh,0ffh,043h,039h	; 396b
; _ _
	defb 0ffh,0ffh,047h,039h	; 396f
; _ _
	defb 0ffh,0ffh,052h,039h	; 3973
; _ _
	defb 0ffh,0ffh,061h,039h	; 3977
; fin del proceso 1
	defb 000h,000h	; 397b
; 2, _ _: DESTROY 0; DESTROY 10; DESTROY 4
	defb 02bh,000h,02bh,00ah,02bh,004h,0ffh	; 397d
; 2, _ _: AT 15; PROCESS 34
	defb 000h,00fh,04bh,022h,0ffh	; 3984
; 2, _ _: PRESENT 20; ZERO 119; DESTROY 20; MESSAGE 41
	defb 004h,014h,00bh,077h,02bh,014h,026h,029h,0ffh	; 3989
; 2, _ _: NOTZERO 119; CLEAR 119
	defb 00ch,077h,030h,077h,0ffh	; 3992

; ----- proceso 2: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_2:
; _ _
	defb 0ffh,0ffh,07dh,039h	; 3997
; _ _
	defb 0ffh,0ffh,084h,039h	; 399b
; _ _
	defb 0ffh,0ffh,089h,039h	; 399f
; _ _
	defb 0ffh,0ffh,092h,039h	; 39a3
; fin del proceso 2
	defb 000h,000h	; 39a7
; 3, _ _: LISTOBJ
	defb 03ch,0ffh	; 39a9
; 3, _ _: SET 72; NOTAT 10; NOTAT 13; NOTAT 15; NOTAT 17; NOTAT 19; CLEAR 72
	defb 02fh,048h,001h,00ah,001h,00dh,001h,00fh,001h,011h,001h,013h,030h,048h,0ffh	; 39ab
; 3, _ _: PROCESS 36; NOTAT 12; NOTAT 11; PROCESS 29
	defb 04bh,024h,001h,00ch,001h,00bh,04bh,01dh,0ffh	; 39ba
; 3, _ _: AT 10; NOTZERO 128; ANYKEY; CLS; MESSAGE 66; PROCESS 17
	defb 000h,00ah,00ch,080h,018h,01dh,026h,042h,04bh,011h,0ffh	; 39c3

; ----- proceso 3: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_3:
; _ _
	defb 0ffh,0ffh,0a9h,039h	; 39ce
; _ _
	defb 0ffh,0ffh,0abh,039h	; 39d2
; _ _
	defb 0ffh,0ffh,0bah,039h	; 39d6
; _ _
	defb 0ffh,0ffh,0c3h,039h	; 39da
; fin del proceso 3
	defb 000h,000h	; 39de
; 4, _ _: LET 111,51; LET 112,70; LET 3,85; LET 94,1; CLEAR 83; PROCESS 8; SYSMESS 2
	defb 033h,06fh,033h,033h,070h,046h,033h,003h,055h,033h,05eh,001h,030h,053h,04bh,008h	; 39e0
	defb 036h,002h,0ffh	; 39f0
; 4, _ _: PROCESS 13; COPYFF 86,33; GT 33,66; SET 71
	defb 04bh,00dh,07dh,056h,021h,00eh,021h,042h,02fh,047h,0ffh	; 39f3

; ----- proceso 4: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_4:
; _ _
	defb 0ffh,0ffh,0e0h,039h	; 39fe
; _ _
	defb 0ffh,0ffh,0f3h,039h	; 3a02
; fin del proceso 4
	defb 000h,000h	; 3a06
; 5, _ _: CLEAR 105; CLEAR 106; ZERO 81; LET 2,167
	defb 030h,069h,030h,06ah,00bh,051h,033h,002h,0a7h,0ffh	; 3a08
; 5, _ _: COPYOF @105,3; EQ 3,255; SKIP 4
	defb 0f7h,069h,003h,00dh,003h,0ffh,074h,004h,0ffh	; 3a12
; 5, _ _: SETCO @105; NOTEQ 102,255; HASNAT @102; SKIP 2
	defb 0b8h,069h,04fh,066h,0ffh,0bbh,066h,074h,002h,0ffh	; 3a1b
; 5, _ _: SAME 3,97; PROCESS 7; SKIP 1
	defb 04ch,003h,061h,04bh,007h,074h,001h,0ffh	; 3a25
; 5, _ _: EQ 97,249; PRESENT @105; PROCESS 7
	defb 00dh,061h,0f9h,084h,069h,04bh,007h,0ffh	; 3a2d
; 5, _ _: PLUS 105,1; SKIP 251
	defb 031h,069h,001h,074h,0fbh,0ffh	; 3a35
; 5, _ _: SET 102; ZERO 106; ZERO 81; PROCESS 11; CLEAR 104; NOTDONE
	defb 02fh,066h,00bh,06ah,00bh,051h,04bh,00bh,030h,068h,067h,0ffh	; 3a3b
; 5, _ _: NOTZERO 104; GT 106,1; LET @2,106; PLUS 2,1; SET @2; PLUS 2,1; PLUS 106,1
	defb 00ch,068h,00eh,06ah,001h,0b3h,002h,06ah,031h,002h,001h,0afh,002h,031h,002h,001h	; 3a47
	defb 031h,06ah,001h,0ffh	; 3a57
; 5, _ _: SET @2; ADD 106,81; LET 94,1; SET 83; CLEAR 104; PROCESS 13; CLEAR 81; SET 35; LT 86,22; SYNONYM 255,60; ADD 86,34; SETCO @86; DONE
	defb 0afh,002h,047h,06ah,051h,033h,05eh,001h,02fh,053h,030h,068h,04bh,00dh,030h,051h	; 3a5b
	defb 02fh,023h,00fh,056h,016h,024h,0ffh,03ch,047h,056h,022h,0b8h,056h,016h,0ffh	; 3a6b
; 5, _ _: EQ 86,255; SYNONYM 255,49
	defb 00dh,056h,0ffh,024h,0ffh,031h,0ffh	; 3a7a

; ----- proceso 5: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_5:
; _ _
	defb 0ffh,0ffh,008h,03ah	; 3a81
; _ _
	defb 0ffh,0ffh,012h,03ah	; 3a85
; _ _
	defb 0ffh,0ffh,01bh,03ah	; 3a89
; _ _
	defb 0ffh,0ffh,025h,03ah	; 3a8d
; _ _
	defb 0ffh,0ffh,02dh,03ah	; 3a91
; _ _
	defb 0ffh,0ffh,035h,03ah	; 3a95
; _ _
	defb 0ffh,0ffh,03bh,03ah	; 3a99
; _ _
	defb 0ffh,0ffh,047h,03ah	; 3a9d
; _ _
	defb 0ffh,0ffh,05bh,03ah	; 3aa1
; _ _
	defb 0ffh,0ffh,07ah,03ah	; 3aa5
; fin del proceso 5
	defb 000h,000h	; 3aa9
; 6, _ _: LET 254,254; NOTZERO 255; LET 254,253; CLEAR 255
	defb 033h,0feh,0feh,00ch,0ffh,033h,0feh,0fdh,030h,0ffh,0ffh	; 3aab
; 6, _ _: NOTEQ 255,29; CLEAR @255
	defb 04fh,0ffh,01dh,0b0h,0ffh,0ffh	; 3ab6
; 6, _ _: PLUS 255,1; SMALLER 255,254; SKIP 254
	defb 031h,0ffh,001h,071h,0ffh,0feh,074h,0feh,0ffh	; 3abc
; 6, _ _: LET 53,64; LET 42,2; RESET; WINDOW 2; WINAT 15,2; WINSIZE 8,10; MODE 2; WINDOW 4; WINAT 15,16; WINSIZE 8,24; MODE 2; WINDOW 5; WINAT 2,24;
; WINSIZE 9,16; MODE 2; WINDOW 6; WINAT 2,4; WINSIZE 9,13; MODE 2; WINDOW 7; WINAT 0,0; WINSIZE 100,100; CLS
	defb 033h,035h,040h,033h,02ah,002h,07fh,04eh,002h,052h,00fh,002h,06bh,008h,00ah,051h	; 3ac5
	defb 002h,04eh,004h,052h,00fh,010h,06bh,008h,018h,051h,002h,04eh,005h,052h,002h,018h	; 3ad5
	defb 06bh,009h,010h,051h,002h,04eh,006h,052h,002h,004h,06bh,009h,00dh,051h,002h,04eh	; 3ae5
	defb 007h,052h,000h,000h,06bh,064h,064h,01dh,0ffh	; 3af5

; ----- proceso 6: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_6:
; _ _
	defb 0ffh,0ffh,0abh,03ah	; 3afe
; _ _
	defb 0ffh,0ffh,0b6h,03ah	; 3b02
; _ _
	defb 0ffh,0ffh,0bch,03ah	; 3b06
; _ _
	defb 0ffh,0ffh,0c5h,03ah	; 3b0a
; fin del proceso 6
	defb 000h,000h	; 3b0e
; 7, _ _: LET 80,114; ADD 105,80; COPYBF @2,80; PLUS 2,1; COPYBF @2,105; PLUS 2,1; PLUS 106,1
	defb 033h,050h,072h,047h,069h,050h,0feh,002h,050h,031h,002h,001h,0feh,002h,069h,031h	; 3b10
	defb 002h,001h,031h,06ah,001h,0ffh	; 3b20

; ----- proceso 7: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_7:
; _ _
	defb 0ffh,0ffh,010h,03bh	; 3b26
; fin del proceso 7
	defb 000h,000h	; 3b2a
; 8, _ _: LET 2,167; CLEAR 81; ZERO 83
	defb 033h,002h,0a7h,030h,051h,00bh,053h,0ffh	; 3b2c
; 8, _ _: COPYBF @2,3; PLUS 2,1; PLUS 3,1; COPYBF @2,111; PLUS 2,1; PLUS 81,1; BIGGER 112,111; PLUS 111,1; SKIP 255
	defb 0feh,002h,003h,031h,002h,001h,031h,003h,001h,0feh,002h,06fh,031h,002h,001h,031h	; 3b34
	defb 051h,001h,070h,070h,06fh,031h,06fh,001h,074h,0ffh,0ffh	; 3b44
; 8, _ _: SET @2
	defb 0afh,002h,0ffh	; 3b4f

; ----- proceso 8: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_8:
; _ _
	defb 0ffh,0ffh,02ch,03bh	; 3b52
; _ _
	defb 0ffh,0ffh,034h,03bh	; 3b56
; _ _
	defb 0ffh,0ffh,04fh,03bh	; 3b5a
; fin del proceso 8
	defb 000h,000h	; 3b5e
; 9, _ _: LT 87,10
	defb 00fh,057h,00ah,0ffh	; 3b60
; 9, _ _: PRINT 87
	defb 035h,057h,0ffh	; 3b64

; ----- proceso 9: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_9:
; _ _
	defb 0ffh,0ffh,060h,03bh	; 3b67
; _ _
	defb 0ffh,0ffh,064h,03bh	; 3b6b
; fin del proceso 9
	defb 000h,000h	; 3b6f
; 10, _ _: WINDOW 3; WINAT @94,2; WINSIZE 1,10; PAPER 0; INK 4; NOTZERO 90; INK 1
	defb 04eh,003h,0d2h,05eh,002h,06bh,001h,00ah,041h,000h,042h,004h,00ch,05ah,042h,001h	; 3b71
	defb 0ffh	; 3b81
; 10, _ _: CLS; COPYFF 94,2; MINUS 2,15; ADD 2,2; ADD 88,2; COPYFF @2,3
	defb 01dh,07dh,05eh,002h,032h,002h,00fh,047h,002h,002h,047h,058h,002h,0fdh,002h,003h	; 3b82
	defb 0ffh	; 3b92
; 10, _ _: SYSMESS @3; SAVEAT
	defb 0b6h,003h,061h,0ffh	; 3b93

; ----- proceso 10: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_10:
; _ _
	defb 0ffh,0ffh,071h,03bh	; 3b97
; _ _
	defb 0ffh,0ffh,082h,03bh	; 3b9b
; _ _
	defb 0ffh,0ffh,093h,03bh	; 3b9f
; fin del proceso 10
	defb 000h,000h	; 3ba3
; 11, _ _: WINDOW 2; PRINTAT 7,0; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; NEWLINE; WINDOW 1; DONE
	defb 04eh,002h,063h,007h,000h,034h,034h,034h,034h,034h,034h,034h,034h,04eh,001h,016h	; 3ba5
	defb 0ffh	; 3bb5

; ----- proceso 11: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_11:
; _ _
	defb 0ffh,0ffh,0a5h,03bh	; 3bb6
; fin del proceso 11
	defb 000h,000h	; 3bba
; 12, _ _: WINDOW 3; PLUS 82,1; WINAT 23,8; WINSIZE 1,3; PAPER 0; INK 5; SAVEAT; SYSMESS 77; EQ 80,105; BACKAT; SYSMESS 78; MINUS 82,1
	defb 04eh,003h,031h,052h,001h,052h,017h,008h,06bh,001h,003h,041h,000h,042h,005h,061h	; 3bbc
	defb 036h,04dh,00dh,050h,069h,062h,036h,04eh,032h,052h,001h,0ffh	; 3bcc
; 12, _ _: BACKAT; EQ 80,105; PLUS 89,1; WINDOW 1; DONE
	defb 062h,00dh,050h,069h,031h,059h,001h,04eh,001h,016h,0ffh	; 3bd8
; 12, _ _: WINAT @82,2; WINSIZE 1,10; PAPER 0; INK 4; CLS; PLUS 87,1; SYSMESS @80; SAVEAT
	defb 0d2h,052h,002h,06bh,001h,00ah,041h,000h,042h,004h,01dh,031h,057h,001h,0b6h,050h	; 3be3
	defb 061h,0ffh	; 3bf3
; 12, _ _: PLUS 89,1; PLUS 80,1; WINDOW 1; EQ 33,58; PLUS 80,1
	defb 031h,059h,001h,031h,050h,001h,04eh,001h,00dh,021h,03ah,031h,050h,001h,0ffh	; 3bf5

; ----- proceso 12: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_12:
; _ _
	defb 0ffh,0ffh,0bch,03bh	; 3c04
; _ _
	defb 0ffh,0ffh,0d8h,03bh	; 3c08
; _ _
	defb 0ffh,0ffh,0e3h,03bh	; 3c0c
; _ _
	defb 0ffh,0ffh,0f5h,03bh	; 3c10
; fin del proceso 12
	defb 000h,000h	; 3c14
; 13, _ _: LET 85,167; COPYFF 81,84; ZERO 83; WINDOW 1
	defb 033h,055h,0a7h,07dh,051h,054h,00bh,053h,04eh,001h,0ffh	; 3c16
; 13, _ _: CLEAR 89; LET 82,14; COPYFF 85,88; CLEAR 87; GT 81,8; LET 84,8
	defb 030h,059h,033h,052h,00eh,07dh,055h,058h,030h,057h,00eh,051h,008h,033h,054h,008h	; 3c21
	defb 0ffh	; 3c31
; 13, _ _: LT @85,255; COPYFF @85,80; PLUS 85,2; PROCESS 12; MINUS 84,1; NOTZERO 84; SKIP 255
	defb 08fh,055h,0ffh,0fdh,055h,050h,031h,055h,002h,04bh,00ch,032h,054h,001h,00ch,054h	; 3c32
	defb 074h,0ffh,0ffh	; 3c42
; 13, _ _: GT 81,8; LET 80,105; PROCESS 12
	defb 00eh,051h,008h,033h,050h,069h,04bh,00ch,0ffh	; 3c45
; 13, _ _: PROCESS 14; SAME 86,89; PROCESS 11; GT 81,8; SKIP 1
	defb 04bh,00eh,04ch,056h,059h,04bh,00bh,00eh,051h,008h,074h,001h,0ffh	; 3c4e
; 13, _ _: ADD 86,86; ADD 88,86; MINUS 86,1; COPYFF @86,86; WINDOW 1; EXTERN 4,0; PROCESS 11; DONE
	defb 047h,056h,056h,047h,058h,056h,032h,056h,001h,0fdh,056h,056h,04eh,001h,03dh,004h	; 3c5b
	defb 000h,04bh,00bh,016h,0ffh	; 3c6b
; 13, _ _: PROCESS 11; LET 94,1; NOTEQ @85,255; SKIP 250
	defb 04bh,00bh,033h,05eh,001h,0cfh,055h,0ffh,074h,0fah,0ffh	; 3c70
; 13, _ _: REDO
	defb 06ch,0ffh	; 3c7b

; ----- proceso 13: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_13:
; _ _
	defb 0ffh,0ffh,016h,03ch	; 3c7d
; _ _
	defb 0ffh,0ffh,021h,03ch	; 3c81
; _ _
	defb 0ffh,0ffh,032h,03ch	; 3c85
; _ _
	defb 0ffh,0ffh,045h,03ch	; 3c89
; _ _
	defb 0ffh,0ffh,04eh,03ch	; 3c8d
; _ _
	defb 0ffh,0ffh,05bh,03ch	; 3c91
; _ _
	defb 0ffh,0ffh,070h,03ch	; 3c95
; _ _
	defb 0ffh,0ffh,07bh,03ch	; 3c99
; fin del proceso 13
	defb 000h,000h	; 3c9d
; 14, _ _: PLUS 94,14
	defb 031h,05eh,00eh,0ffh	; 3c9f
; 14, _ _: NOTAT 11; SET 90; PROCESS 10
	defb 001h,00bh,02fh,05ah,04bh,00ah,0ffh	; 3ca3
; 14, _ _: PROCESS 15; ISNDONE; SKIP 255
	defb 04bh,00fh,073h,074h,0ffh,0ffh	; 3caa
; 14, _ _: AT 11; SKIP 8
	defb 000h,00bh,074h,008h,0ffh	; 3cb0
; 14, _ _: CLEAR 90; PROCESS 10; WINDOW 1
	defb 030h,05ah,04bh,00ah,04eh,001h,0ffh	; 3cb5
; 14, _ _: EQ 60,113; GT 94,15; MINUS 94,1; SKIP 251
	defb 00dh,03ch,071h,00eh,05eh,00fh,032h,05eh,001h,074h,0fbh,0ffh	; 3cbc
; 14, _ _: EQ 60,113; COPYFF 82,94; SKIP 250
	defb 00dh,03ch,071h,07dh,052h,05eh,074h,0fah,0ffh	; 3cc8
; 14, _ _: EQ 60,97; SMALLER 94,82; PLUS 94,1; SKIP 249
	defb 00dh,03ch,061h,071h,05eh,052h,031h,05eh,001h,074h,0f9h,0ffh	; 3cd1
; 14, _ _: EQ 60,97; LET 94,15; SKIP 248
	defb 00dh,03ch,061h,033h,05eh,00fh,074h,0f8h,0ffh	; 3cdd
; 14, _ _: EQ 60,13; MINUS 94,14; COPYFF 94,86; SKIP 7
	defb 00dh,03ch,00dh,032h,05eh,00eh,07dh,05eh,056h,074h,007h,0ffh	; 3ce6
; 14, _ _: ZERO 93; EQ 60,105; WINDOW 1; TAB 1; SYSMESS 76; SYSMESS 76; SYSMESS 76; SYSMESS 76; PROCESS 11; SET 71; RESTART
	defb 00bh,05dh,00dh,03ch,069h,04eh,001h,076h,001h,036h,04ch,036h,04ch,036h,04ch,036h	; 3cf2
	defb 04ch,04bh,00bh,02fh,047h,075h,0ffh	; 3d02
; 14, _ _: EQ 60,112; GT 81,8; COPYFF 89,86; SKIP 6
	defb 00dh,03ch,070h,00eh,051h,008h,07dh,059h,056h,074h,006h,0ffh	; 3d09
; 14, _ _: GT 60,47; LT 60,58; COPYFF 60,61; CLEAR 60; PLUS 61,10; EQ 61,58; LET 61,68
	defb 00eh,03ch,02fh,00fh,03ch,03ah,07dh,03ch,03dh,030h,03ch,031h,03dh,00ah,00dh,03dh	; 3d15
	defb 03ah,033h,03dh,044h,0ffh	; 3d25
; 14, _ _: NOTZERO 60; SKIP 243
	defb 00ch,03ch,074h,0f3h,0ffh	; 3d2a
; 14, _ _: LT 61,59; SKIP 242
	defb 00fh,03dh,03bh,074h,0f2h,0ffh	; 3d2f
; 14, _ _: GT 61,68; SKIP 241
	defb 00eh,03dh,044h,074h,0f1h,0ffh	; 3d35
; 14, _ _: COPYFF 61,86; MINUS 86,58
	defb 07dh,03dh,056h,032h,056h,03ah,0ffh	; 3d3b
; 14, _ _: BIGGER 86,89; SKIP 239
	defb 070h,056h,059h,074h,0efh,0ffh	; 3d42
; 14, _ _: COPYFF 86,94; PLUS 94,14; SET 90
	defb 07dh,056h,05eh,031h,05eh,00eh,02fh,05ah,0ffh	; 3d48
; 14, _ _: SAME 86,89; GT 81,8; DONE
	defb 04ch,056h,059h,00eh,051h,008h,016h,0ffh	; 3d51
; 14, _ _: AT 11; DONE
	defb 000h,00bh,016h,0ffh	; 3d59
; 14, _ _: PROCESS 10; CLEAR 95; CLEAR 93; WINDOW 1; ZERO 83; SYSMESS @3; SPACE
	defb 04bh,00ah,030h,05fh,030h,05dh,04eh,001h,00bh,053h,0b6h,003h,039h,0ffh	; 3d5d
; 14, SACAR _: SET 95
	defb 02fh,05fh,0ffh	; 3d6b
; 14, METER _: SET 95
	defb 02fh,05fh,0ffh	; 3d6e
; 14, USAR _: EQ 3,132; AT 15; SET 95
	defb 00dh,003h,084h,000h,00fh,02fh,05fh,0ffh	; 3d71
; 14, _ _: GT 3,162; LT 3,181; SET 95
	defb 00eh,003h,0a2h,00fh,003h,0b5h,02fh,05fh,0ffh	; 3d79
; 14, _ _: NOTZERO 83; SYSMESS @3; NOTZERO 95; CLEAR 95; SPACE; DONE
	defb 00ch,053h,0b6h,003h,00ch,05fh,030h,05fh,039h,016h,0ffh	; 3d82
; 14, _ _: NOTZERO 83; NEWLINE
	defb 00ch,053h,034h,0ffh	; 3d8d

; ----- proceso 14: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_14:
; _ _
	defb 0ffh,0ffh,09fh,03ch	; 3d91
; _ _
	defb 0ffh,0ffh,0a3h,03ch	; 3d95
; _ _
	defb 0ffh,0ffh,0aah,03ch	; 3d99
; _ _
	defb 0ffh,0ffh,0b0h,03ch	; 3d9d
; _ _
	defb 0ffh,0ffh,0b5h,03ch	; 3da1
; _ _
	defb 0ffh,0ffh,0bch,03ch	; 3da5
; _ _
	defb 0ffh,0ffh,0c8h,03ch	; 3da9
; _ _
	defb 0ffh,0ffh,0d1h,03ch	; 3dad
; _ _
	defb 0ffh,0ffh,0ddh,03ch	; 3db1
; _ _
	defb 0ffh,0ffh,0e6h,03ch	; 3db5
; _ _
	defb 0ffh,0ffh,0f2h,03ch	; 3db9
; _ _
	defb 0ffh,0ffh,009h,03dh	; 3dbd
; _ _
	defb 0ffh,0ffh,015h,03dh	; 3dc1
; _ _
	defb 0ffh,0ffh,02ah,03dh	; 3dc5
; _ _
	defb 0ffh,0ffh,02fh,03dh	; 3dc9
; _ _
	defb 0ffh,0ffh,035h,03dh	; 3dcd
; _ _
	defb 0ffh,0ffh,03bh,03dh	; 3dd1
; _ _
	defb 0ffh,0ffh,042h,03dh	; 3dd5
; _ _
	defb 0ffh,0ffh,048h,03dh	; 3dd9
; _ _
	defb 0ffh,0ffh,051h,03dh	; 3ddd
; _ _
	defb 0ffh,0ffh,059h,03dh	; 3de1
; _ _
	defb 0ffh,0ffh,05dh,03dh	; 3de5
; SACAR _
	defb 042h,0ffh,06bh,03dh	; 3de9
; METER _
	defb 041h,0ffh,06eh,03dh	; 3ded
; USAR _
	defb 039h,0ffh,071h,03dh	; 3df1
; _ _
	defb 0ffh,0ffh,079h,03dh	; 3df5
; _ _
	defb 0ffh,0ffh,082h,03dh	; 3df9
; _ _
	defb 0ffh,0ffh,08dh,03dh	; 3dfd
; fin del proceso 14
	defb 000h,000h	; 3e01
; 15, _ _: INKEY; SKIP 2
	defb 06fh,074h,002h,0ffh	; 3e03
; 15, _ _: AT 11; NOTZERO 136; CHANCE 1; CHANCE 18; EXTERN 0,0; MINUS 148,1; ZERO 148; WINDOW 3; WINAT 14,0; WINSIZE 11,60; PAPER 0; CLS; PROCESS 19;
; WINDOW 1; CLS; MESSAGE 34; SYSMESS 75; GOTO 0; PROCESS 17
	defb 000h,00bh,00ch,088h,00ah,001h,00ah,012h,03dh,000h,000h,032h,094h,001h,00bh,094h	; 3e07
	defb 04eh,003h,052h,00eh,000h,06bh,00bh,03ch,041h,000h,01dh,04bh,013h,04eh,001h,01dh	; 3e17
	defb 026h,022h,036h,04bh,025h,000h,04bh,011h,0ffh	; 3e27
; 15, _ _: NOTDONE
	defb 067h,0ffh	; 3e30
; 15, _ _: BORDER 0
	defb 043h,000h,0ffh	; 3e32
; 15, _ _: EQ 60,81; LET 60,113; DONE
	defb 00dh,03ch,051h,033h,03ch,071h,016h,0ffh	; 3e35
; 15, _ _: EQ 60,65; LET 60,97; DONE
	defb 00dh,03ch,041h,033h,03ch,061h,016h,0ffh	; 3e3d
; 15, _ _: EQ 60,73; LET 60,105; DONE
	defb 00dh,03ch,049h,033h,03ch,069h,016h,0ffh	; 3e45
; 15, _ _: EQ 60,79; LET 60,111; DONE
	defb 00dh,03ch,04fh,033h,03ch,06fh,016h,0ffh	; 3e4d
; 15, _ _: EQ 60,80; LET 60,112
	defb 00dh,03ch,050h,033h,03ch,070h,0ffh	; 3e55
; 15, _ _: EQ 60,109; LET 60,13
	defb 00dh,03ch,06dh,033h,03ch,00dh,0ffh	; 3e5c
; 15, _ _: EQ 60,77; LET 60,13
	defb 00dh,03ch,04dh,033h,03ch,00dh,0ffh	; 3e63
; 15, _ _: EQ 60,32; LET 60,13
	defb 00dh,03ch,020h,033h,03ch,00dh,0ffh	; 3e6a

; ----- proceso 15: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_15:
; _ _
	defb 0ffh,0ffh,003h,03eh	; 3e71
; _ _
	defb 0ffh,0ffh,007h,03eh	; 3e75
; _ _
	defb 0ffh,0ffh,030h,03eh	; 3e79
; _ _
	defb 0ffh,0ffh,032h,03eh	; 3e7d
; _ _
	defb 0ffh,0ffh,035h,03eh	; 3e81
; _ _
	defb 0ffh,0ffh,03dh,03eh	; 3e85
; _ _
	defb 0ffh,0ffh,045h,03eh	; 3e89
; _ _
	defb 0ffh,0ffh,04dh,03eh	; 3e8d
; _ _
	defb 0ffh,0ffh,055h,03eh	; 3e91
; _ _
	defb 0ffh,0ffh,05ch,03eh	; 3e95
; _ _
	defb 0ffh,0ffh,063h,03eh	; 3e99
; _ _
	defb 0ffh,0ffh,06ah,03eh	; 3e9d
; fin del proceso 15
	defb 000h,000h	; 3ea1
; 16, _ _: CLEAR 103; DOALL @97; WHATO; NOTEQ 102,255; HASNAT 102; DONE
	defb 030h,067h,0d5h,061h,064h,04fh,066h,0ffh,03bh,066h,016h,0ffh	; 3ea3
; 16, _ _: PLUS 103,1
	defb 031h,067h,001h,0ffh	; 3eaf

; ----- proceso 16: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_16:
; _ _
	defb 0ffh,0ffh,0a3h,03eh	; 3eb3
; _ _
	defb 0ffh,0ffh,0afh,03eh	; 3eb7
; fin del proceso 16
	defb 000h,000h	; 3ebb
; 17, _ _: SYSMESS 17; DPRINT 31; SYSMESS 20; ANYKEY; CLS; NEWLINE; SYSMESS 2; LET 3,108; CLEAR 111; LET 112,1; CLEAR 83; PROCESS 8; LET 94,1; SET 93;
; PROCESS 13; NOTZERO 86; NEWLINE; QUIT; EXIT 0
	defb 036h,011h,01bh,01fh,036h,014h,018h,01dh,034h,036h,002h,033h,003h,06ch,030h,06fh	; 3ebd
	defb 033h,070h,001h,030h,053h,04bh,008h,033h,05eh,001h,02fh,05dh,04bh,00dh,00ch,056h	; 3ecd
	defb 034h,014h,06eh,000h,0ffh	; 3edd
; 17, _ _: GOTO 0; RESTART
	defb 025h,000h,075h,0ffh	; 3ee2

; ----- proceso 17: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_17:
; _ _
	defb 0ffh,0ffh,0bdh,03eh	; 3ee6
; _ _
	defb 0ffh,0ffh,0e2h,03eh	; 3eea
; fin del proceso 17
	defb 000h,000h	; 3eee
; 18, _ _: RANDOM 166; MINUS 166,1
	defb 05fh,0a6h,032h,0a6h,001h,0ffh	; 3ef0
; 18, _ _: BIGGER 166,2; SUB 2,166; SKIP 255
	defb 070h,0a6h,002h,048h,002h,0a6h,074h,0ffh,0ffh	; 3ef6

; ----- proceso 18: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_18:
; _ _
	defb 0ffh,0ffh,0f0h,03eh	; 3eff
; _ _
	defb 0ffh,0ffh,0f6h,03eh	; 3f03
; fin del proceso 18
	defb 000h,000h	; 3f07
; 19, _ _: WINDOW 3; PAPER 0; WINAT 14,0; WINSIZE 10,42; MODE 2; INK 5; PRINTAT 0,1; PAUSE 1; SYSMESS 79; SYSMESS 79; SYSMESS 79; SYSMESS 79; SYSMESS
; 79; PRINTAT 9,1; SYSMESS 79; SYSMESS 79; SYSMESS 79; SYSMESS 79; SYSMESS 79; TAB 8; SYSMESS 77; WINAT 14,41; WINSIZE 10,1; SYSMESS 22;
; SYSMESS 80; SYSMESS 82; WINAT 14,12; SYSMESS 25; SYSMESS 80; SYSMESS 25; WINAT 14,0; SYSMESS 21; SYSMESS 80; SYSMESS 81; SAVEAT; INK 1
	defb 04eh,003h,041h,000h,052h,00eh,000h,06bh,00ah,02ah,051h,002h,042h,005h,063h,000h	; 3f09
	defb 001h,023h,001h,036h,04fh,036h,04fh,036h,04fh,036h,04fh,036h,04fh,063h,009h,001h	; 3f19
	defb 036h,04fh,036h,04fh,036h,04fh,036h,04fh,036h,04fh,076h,008h,036h,04dh,052h,00eh	; 3f29
	defb 029h,06bh,00ah,001h,036h,016h,036h,050h,036h,052h,052h,00eh,00ch,036h,019h,036h	; 3f39
	defb 050h,036h,019h,052h,00eh,000h,036h,015h,036h,050h,036h,051h,061h,042h,001h,0ffh	; 3f49

; ----- proceso 19: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_19:
; _ _
	defb 0ffh,0ffh,009h,03fh	; 3f59
; fin del proceso 19
	defb 000h,000h	; 3f5d
; 20, _ _: LET 94,1; CLEAR 81
	defb 033h,05eh,001h,030h,051h,0ffh	; 3f5f
; 20, COGER _: COPYFF 38,97; SET 104; PROCESS 5; ISNDONE; SYSMESS 55; SYSMESS 52; DONE
	defb 07dh,026h,061h,02fh,068h,04bh,005h,073h,036h,037h,036h,034h,016h,0ffh	; 3f65
; 20, COGER TODO: DOALL 255
	defb 055h,0ffh,0ffh	; 3f73
; 20, COGER _: HASAT 2; SYSMESS 8; SYSMESS 66; DONE
	defb 03ah,002h,036h,008h,036h,042h,016h,0ffh	; 3f76
; 20, COGER _: AUTOG; DONE
	defb 01fh,016h,0ffh	; 3f7e
; 20, DEJAR _: LET 97,254; SET 104; PROCESS 5; ISNDONE; SYSMESS 55; SYSMESS 53; DONE
	defb 033h,061h,0feh,02fh,068h,04bh,005h,073h,036h,037h,036h,035h,016h,0ffh	; 3f81
; 20, DEJAR TODO: DOALL 254
	defb 055h,0feh,0ffh	; 3f8f
; 20, DEJAR _: AUTOD; DONE
	defb 020h,016h,0ffh	; 3f92
; 20, PONER _: LET 97,254; SET 104; PROCESS 5; ISNDONE; SYSMESS 55; SYSMESS 28; DONE
	defb 033h,061h,0feh,02fh,068h,04bh,005h,073h,036h,037h,036h,01ch,016h,0ffh	; 3f95
; 20, PONER TODO: DOALL 254
	defb 055h,0feh,0ffh	; 3fa3
; 20, PONER _: AUTOW; DONE
	defb 021h,016h,0ffh	; 3fa6
; 20, QUITA _: LET 97,253; SET 104; PROCESS 5; ISNDONE; SYSMESS 55; SYSMESS 29; DONE
	defb 033h,061h,0fdh,02fh,068h,04bh,005h,073h,036h,037h,036h,01dh,016h,0ffh	; 3fa9
; 20, QUITA TODO: DOALL 253
	defb 055h,0fdh,0ffh	; 3fb7
; 20, QUITA _: AUTOR; NOTAT 12; PROCESS 29
	defb 022h,001h,00ch,04bh,01dh,0ffh	; 3fba
; 20, QUITA _: DONE
	defb 016h,0ffh	; 3fc0
; 20, SACAR _: AT 15; ISAT 18,4; CREATE 4
	defb 000h,00fh,037h,012h,004h,02ch,004h,0ffh	; 3fc2
; 20, SACAR _: LET 97,249; LET 102,31; PROCESS 5; ISNDONE; NEWLINE; SYSMESS 64; DONE
	defb 033h,061h,0f9h,033h,066h,01fh,04bh,005h,073h,034h,036h,040h,016h,0ffh	; 3fca
; 20, SACAR _: COPYFF 51,109; COPYFF 51,97; EQ 51,1; ZERO 117; NEWLINE; SYSMESS 63; DONE
	defb 07dh,033h,06dh,07dh,033h,061h,00dh,033h,001h,00bh,075h,034h,036h,03fh,016h,0ffh	; 3fd8
; 20, SACAR _: PROCESS 16; NOTZERO 103; SET 104; PROCESS 5; NEWLINE
	defb 04bh,010h,00ch,067h,02fh,068h,04bh,005h,034h,0ffh	; 3fe8
; 20, SACAR _: ZERO 103; SYSMESS 55; SYSMESS 45; DONE
	defb 00bh,067h,036h,037h,036h,02dh,016h,0ffh	; 3ff2
; 20, SACAR TODO: DOALL @109
	defb 0d5h,06dh,0ffh	; 3ffa
; 20, SACAR CHIP: ZERO 118; EQ 115,2; MESSAGE 76; DONE
	defb 00bh,076h,00dh,073h,002h,026h,04ch,016h,0ffh	; 3ffd
; 20, SACAR CHIP: EQ 109,4; CLEAR 76; CLEAR 115; DESTROY 4; ZERO 118; MESSAGE 72
	defb 00dh,06dh,004h,030h,04ch,030h,073h,02bh,004h,00bh,076h,026h,048h,0ffh	; 4006
; 20, SACAR _: AUTOT @109; DONE
	defb 0e9h,06dh,016h,0ffh	; 4014
; 20, USAR _: LET 97,254; PROCESS 5; ISNDONE; NEWLINE; SYSMESS 70; DONE
	defb 033h,061h,0feh,04bh,005h,073h,034h,036h,046h,016h,0ffh	; 4018
; 20, USAR PRISM: AT 13; ZERO 75; PROCESS 30
	defb 000h,00dh,00bh,04bh,04bh,01eh,0ffh	; 4023
; 20, USAR DIAPA: AT 17; ZERO 77; PROCESS 33; DONE
	defb 000h,011h,00bh,04dh,04bh,021h,016h,0ffh	; 402a
; 20, USAR PULVE: AT 19; ZERO 78; PROCESS 31
	defb 000h,013h,00bh,04eh,04bh,01fh,0ffh	; 4032
; 20, USAR CHIP: AT 15; SYNONYM 65,78; LET 109,4; SKIP 12
	defb 000h,00fh,024h,041h,04eh,033h,06dh,004h,074h,00ch,0ffh	; 4039
; 20, USAR NUCLE: NOTZERO 73; COPYFF 73,2; COPYFF 73,3; PLUS 2,74; EQ @2,1; SET @2; MES 44; PLUS 3,141; MES @3; MESSAGE 45; DONE
	defb 00ch,049h,07dh,049h,002h,07dh,049h,003h,031h,002h,04ah,08dh,002h,001h,0afh,002h	; 4044
	defb 04dh,02ch,031h,003h,08dh,0cdh,003h,026h,02dh,016h,0ffh	; 4054
; 20, USAR TARJE: NOTZERO 72; ZERO 116; SET 116; MESSAGE 37; DONE
	defb 00ch,048h,00bh,074h,02fh,074h,026h,025h,016h,0ffh	; 405f
; 20, USAR _: SYSMESS 18; DONE
	defb 036h,012h,016h,0ffh	; 4069
; 20, METER _: AT 15; CREATE 4
	defb 000h,00fh,02ch,004h,0ffh	; 406d
; 20, METER _: LET 97,249; LET 102,31; PROCESS 5; ISNDONE; NEWLINE; SYSMESS 5; DONE
	defb 033h,061h,0f9h,033h,066h,01fh,04bh,005h,073h,034h,036h,005h,016h,0ffh	; 4072
; 20, METER CAMPO: ZERO 117; NEWLINE; SYSMESS 63; DONE
	defb 00bh,075h,034h,036h,03fh,016h,0ffh	; 4080
; 20, METER _: CLEAR 110; HASAT 0; SET 110
	defb 030h,06eh,03ah,000h,02fh,06eh,0ffh	; 4087
; 20, METER _: COPYFF 51,109; DESTROY 4; LET 97,254; PROCESS 16; NOTZERO 103; SET 104; PROCESS 5
	defb 07dh,033h,06dh,02bh,004h,033h,061h,0feh,04bh,010h,00ch,067h,02fh,068h,04bh,005h	; 408e
	defb 0ffh	; 409e
; 20, METER _: ZERO 103; NEWLINE; SYSMESS 65; DONE
	defb 00bh,067h,034h,036h,041h,016h,0ffh	; 409f
; 20, METER TODO: DOALL 254
	defb 055h,0feh,0ffh	; 40a6
; 20, METER _: HASNAT 1; NOTZERO 110; NEWLINE; SYSMESS 72; SETCO @109; SYSMESS 73; DONE
	defb 03bh,001h,00ch,06eh,034h,036h,048h,0b8h,06dh,036h,049h,016h,0ffh	; 40a9
; 20, METER _: SAME 51,109; NEWLINE; SYSMESS 8; SYSMESS 54; DONE
	defb 04ch,033h,06dh,034h,036h,008h,036h,036h,016h,0ffh	; 40b6
; 20, METER CHIP: EQ 109,4; LET 167,181; LET 168,1; LET 169,182; LET 170,2; LET 171,183; LET 172,3; SET 173; LET 81,3; LET 94,1; SET 83; PROCESS 13; NEWLINE;
; COPYFF 86,115; PUTIN 18,4; ZERO 118; LET 2,72; ADD 115,2; MESSAGE @2; EQ 115,1; PROCESS 17
	defb 00dh,06dh,004h,033h,0a7h,0b5h,033h,0a8h,001h,033h,0a9h,0b6h,033h,0aah,002h,033h	; 40c0
	defb 0abh,0b7h,033h,0ach,003h,02fh,0adh,033h,051h,003h,033h,05eh,001h,02fh,053h,04bh	; 40d0
	defb 00dh,034h,07dh,056h,073h,05ah,012h,004h,00bh,076h,033h,002h,048h,047h,073h,002h	; 40e0
	defb 0a6h,002h,00dh,073h,001h,04bh,011h,0ffh	; 40f0
; 20, METER CHIP: EQ 115,2; ZERO 118; LET 76,1; DONE
	defb 00dh,073h,002h,00bh,076h,033h,04ch,001h,016h,0ffh	; 40f8
; 20, METER CHIP: EQ 109,4; DONE
	defb 00dh,06dh,004h,016h,0ffh	; 4102
; 20, METER _: NEWLINE; EQ 109,4; MESSAGE 71; PROCESS 17
	defb 034h,00dh,06dh,004h,026h,047h,04bh,011h,0ffh	; 4107
; 20, METER _: AUTOP @109; DONE
	defb 0e8h,06dh,016h,0ffh	; 4110
; 20, ABRIR _: LET 97,249; LET 102,3; NOTZERO 72; CREATE 0
	defb 033h,061h,0f9h,033h,066h,003h,00ch,048h,02ch,000h,0ffh	; 4114
; 20, ABRIR _: PROCESS 5; ISNDONE; NEWLINE; SYSMESS 8; SYSMESS 34; DONE
	defb 04bh,005h,073h,034h,036h,008h,036h,022h,016h,0ffh	; 411f
; 20, ABRIR CAMPO: ZERO 117; SET 117; SYSMESS 35; DONE
	defb 00bh,075h,02fh,075h,036h,023h,016h,0ffh	; 4129
; 20, ABRIR COMPU: NOTCARR 11; SYSMESS 8; SYSMESS 54; DONE
	defb 009h,00bh,036h,008h,036h,036h,016h,0ffh	; 4131
; 20, ABRIR COMPU: ZERO 116; SET 116; MESSAGE 37; DONE
	defb 00bh,074h,02fh,074h,026h,025h,016h,0ffh	; 4139
; 20, ABRIR BURBU: MESSAGE 42; PROCESS 17
	defb 026h,02ah,04bh,011h,0ffh	; 4141
; 20, ABRIR SOBRE: DESTROY 17; NOTAT 10; MESSAGE 39; DONE
	defb 02bh,011h,001h,00ah,026h,027h,016h,0ffh	; 4146
; 20, ABRIR SOBRE: PLACE 20,254; MESSAGE 40; SET 119; DONE
	defb 02eh,014h,0feh,026h,028h,02fh,077h,016h,0ffh	; 414e
; 20, ABRIR _: SYSMESS 62; DONE
	defb 036h,03eh,016h,0ffh	; 4157
; 20, CERRA _: LET 97,249; LET 102,3; NOTZERO 72; CREATE 0
	defb 033h,061h,0f9h,033h,066h,003h,00ch,048h,02ch,000h,0ffh	; 415b
; 20, CERRA _: PROCESS 5; ISNDONE; NEWLINE; SYSMESS 8; SYSMESS 67; DONE
	defb 04bh,005h,073h,034h,036h,008h,036h,043h,016h,0ffh	; 4166
; 20, CERRA CAMPO: NOTZERO 117; CLEAR 117; SYSMESS 63; DONE
	defb 00ch,075h,030h,075h,036h,03fh,016h,0ffh	; 4170
; 20, CERRA COMPU: NOTZERO 116; CLEAR 116; OK
	defb 00ch,074h,030h,074h,017h,0ffh	; 4178
; 20, CERRA _: SYSMESS 62; DONE
	defb 036h,03eh,016h,0ffh	; 417e
; 20, EXAMI _: PROCESS 21; DONE
	defb 04bh,015h,016h,0ffh	; 4182
; 20, ALMAC _: LET 111,50; LET 112,52; LET 3,110; NOTZERO 253; LET 112,53
	defb 033h,06fh,032h,033h,070h,034h,033h,003h,06eh,00ch,0fdh,033h,070h,035h,0ffh	; 4186
; 20, ALMAC _: SET 83; PROCESS 8; LET 94,2; PROCESS 13; COPYFF 86,34
	defb 02fh,053h,04bh,008h,033h,05eh,002h,04bh,00dh,07dh,056h,022h,0ffh	; 4195
; 20, ALMAC RAMSA: RAMSAVE; SET 253; SYSMESS 15; ANYKEY; LET 60,105; RESTART
	defb 03eh,02fh,0fdh,036h,00fh,018h,033h,03ch,069h,075h,0ffh	; 41a2
; 20, ALMAC SAVEC: SAVE 1; LET 60,105; RESTART
	defb 019h,001h,033h,03ch,069h,075h,0ffh	; 41ad
; 20, ALMAC LOADC: ZERO 253; LOAD 1; CLEAR 253
	defb 00bh,0fdh,01ah,001h,030h,0fdh,0ffh	; 41b4
; 20, ALMAC LOADC: NOTZERO 253; LOAD 1; SET 253
	defb 00ch,0fdh,01ah,001h,02fh,0fdh,0ffh	; 41bb
; 20, ALMAC RAMLO: RAMLOAD 252
	defb 03fh,0fch,0ffh	; 41c2
; 20, ALMAC _: RESTART
	defb 075h,0ffh	; 41c5
; 20, SALID _: PROCESS 22; DONE
	defb 04bh,016h,016h,0ffh	; 41c7
; 20, FIN _: LET 3,107; CLEAR 111; LET 112,2; SET 83; PROCESS 8; LET 94,1; PROCESS 13; EQ 86,1; GOTO 0; RESTART
	defb 033h,003h,06bh,030h,06fh,033h,070h,002h,02fh,053h,04bh,008h,033h,05eh,001h,04bh	; 41cb
	defb 00dh,00dh,056h,001h,025h,000h,075h,0ffh	; 41db
; 20, FIN _: NOTZERO 86; QUIT; EXIT 0
	defb 00ch,056h,014h,06eh,000h,0ffh	; 41e3
; 20, FIN _: LET 60,105; RESTART
	defb 033h,03ch,069h,075h,0ffh	; 41e9
; 20, JUGAD _: SYSMESS 17; DPRINT 31; SYSMESS 20; DONE
	defb 036h,011h,01bh,01fh,036h,014h,016h,0ffh	; 41ee
; 20, _ _: CLEAR 83; PROCESS 11; NEWLINE
	defb 030h,053h,04bh,00bh,034h,0ffh	; 41f6
; 20, INVEN _: PROCESS 11; ZERO 1; NOTWORN 5; NOTWORN 2; NOTWORN 3; NOTWORN 21; NOTWORN 14; SYSMESS 10; DONE
	defb 04bh,00bh,00bh,001h,007h,005h,007h,002h,007h,003h,007h,015h,007h,00eh,036h,00ah	; 41fc
	defb 016h,0ffh	; 420c
; 20, INVEN _: NOTZERO 1; SYSMESS 9; LISTAT 254
	defb 00ch,001h,036h,009h,04ah,0feh,0ffh	; 420e
; 20, INVEN _: NOTWORN 5; NOTWORN 2; NOTWORN 3; NOTWORN 21; NOTWORN 14; DONE
	defb 007h,005h,007h,002h,007h,003h,007h,015h,007h,00eh,016h,0ffh	; 4215
; 20, INVEN _: SYSMESS 11; LISTAT 253; DONE
	defb 036h,00bh,04ah,0fdh,016h,0ffh	; 4221
; 20, MIRAR _: LET 60,105; RESTART
	defb 033h,03ch,069h,075h,0ffh	; 4227
; 20, LEGIO _: MESSAGE 0; DONE
	defb 026h,000h,016h,0ffh	; 422c
; 20, ESPER _: SYSMESS 6; DONE
	defb 036h,006h,016h,0ffh	; 4230
; 20, ESCUC _: EQ 73,2; EQ 115,3; ZERO 118; MESSAGE 69; LET 120,1; DONE
	defb 00dh,049h,002h,00dh,073h,003h,00bh,076h,026h,045h,033h,078h,001h,016h,0ffh	; 4234
; 20, ESCUC _: AT 10; MESSAGE 70; DONE
	defb 000h,00ah,026h,046h,016h,0ffh	; 4243
; 20, ESCUC _: SYSMESS 68; DONE
	defb 036h,044h,016h,0ffh	; 4249
; 20, HABLA _: SYSMESS 69; DONE
	defb 036h,045h,016h,0ffh	; 424d
; 20, _ _: SYSMESS 8; SYSMESS 54
	defb 036h,008h,036h,036h,0ffh	; 4251

; ----- proceso 20: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_20:
; _ _
	defb 0ffh,0ffh,05fh,03fh	; 4256
; COGER _
	defb 03bh,0ffh,065h,03fh	; 425a
; COGER TODO
	defb 03bh,031h,073h,03fh	; 425e
; COGER _
	defb 03bh,0ffh,076h,03fh	; 4262
; COGER _
	defb 03bh,0ffh,07eh,03fh	; 4266
; DEJAR _
	defb 03ch,0ffh,081h,03fh	; 426a
; DEJAR TODO
	defb 03ch,031h,08fh,03fh	; 426e
; DEJAR _
	defb 03ch,0ffh,092h,03fh	; 4272
; PONER _
	defb 03fh,0ffh,095h,03fh	; 4276
; PONER TODO
	defb 03fh,031h,0a3h,03fh	; 427a
; PONER _
	defb 03fh,0ffh,0a6h,03fh	; 427e
; QUITA _
	defb 040h,0ffh,0a9h,03fh	; 4282
; QUITA TODO
	defb 040h,031h,0b7h,03fh	; 4286
; QUITA _
	defb 040h,0ffh,0bah,03fh	; 428a
; QUITA _
	defb 040h,0ffh,0c0h,03fh	; 428e
; SACAR _
	defb 042h,0ffh,0c2h,03fh	; 4292
; SACAR _
	defb 042h,0ffh,0cah,03fh	; 4296
; SACAR _
	defb 042h,0ffh,0d8h,03fh	; 429a
; SACAR _
	defb 042h,0ffh,0e8h,03fh	; 429e
; SACAR _
	defb 042h,0ffh,0f2h,03fh	; 42a2
; SACAR TODO
	defb 042h,031h,0fah,03fh	; 42a6
; SACAR CHIP
	defb 042h,04eh,0fdh,03fh	; 42aa
; SACAR CHIP
	defb 042h,04eh,006h,040h	; 42ae
; SACAR _
	defb 042h,0ffh,014h,040h	; 42b2
; USAR _
	defb 039h,0ffh,018h,040h	; 42b6
; USAR PRISM
	defb 039h,04fh,023h,040h	; 42ba
; USAR DIAPA
	defb 039h,049h,02ah,040h	; 42be
; USAR PULVE
	defb 039h,04ch,032h,040h	; 42c2
; USAR CHIP
	defb 039h,04eh,039h,040h	; 42c6
; USAR NUCLE
	defb 039h,048h,044h,040h	; 42ca
; USAR TARJE
	defb 039h,047h,05fh,040h	; 42ce
; USAR _
	defb 039h,0ffh,069h,040h	; 42d2
; METER _
	defb 041h,0ffh,06dh,040h	; 42d6
; METER _
	defb 041h,0ffh,072h,040h	; 42da
; METER CAMPO
	defb 041h,03dh,080h,040h	; 42de
; METER _
	defb 041h,0ffh,087h,040h	; 42e2
; METER _
	defb 041h,0ffh,08eh,040h	; 42e6
; METER _
	defb 041h,0ffh,09fh,040h	; 42ea
; METER TODO
	defb 041h,031h,0a6h,040h	; 42ee
; METER _
	defb 041h,0ffh,0a9h,040h	; 42f2
; METER _
	defb 041h,0ffh,0b6h,040h	; 42f6
; METER CHIP
	defb 041h,04eh,0c0h,040h	; 42fa
; METER CHIP
	defb 041h,04eh,0f8h,040h	; 42fe
; METER CHIP
	defb 041h,04eh,002h,041h	; 4302
; METER _
	defb 041h,0ffh,007h,041h	; 4306
; METER _
	defb 041h,0ffh,010h,041h	; 430a
; ABRIR _
	defb 03dh,0ffh,014h,041h	; 430e
; ABRIR _
	defb 03dh,0ffh,01fh,041h	; 4312
; ABRIR CAMPO
	defb 03dh,03dh,029h,041h	; 4316
; ABRIR COMPU
	defb 03dh,03ch,031h,041h	; 431a
; ABRIR COMPU
	defb 03dh,03ch,039h,041h	; 431e
; ABRIR BURBU
	defb 03dh,04ah,041h,041h	; 4322
; ABRIR SOBRE
	defb 03dh,04dh,046h,041h	; 4326
; ABRIR SOBRE
	defb 03dh,04dh,04eh,041h	; 432a
; ABRIR _
	defb 03dh,0ffh,057h,041h	; 432e
; CERRA _
	defb 03eh,0ffh,05bh,041h	; 4332
; CERRA _
	defb 03eh,0ffh,066h,041h	; 4336
; CERRA CAMPO
	defb 03eh,03dh,070h,041h	; 433a
; CERRA COMPU
	defb 03eh,03ch,078h,041h	; 433e
; CERRA _
	defb 03eh,0ffh,07eh,041h	; 4342
; EXAMI _
	defb 03ah,0ffh,082h,041h	; 4346
; ALMAC _
	defb 043h,0ffh,086h,041h	; 434a
; ALMAC _
	defb 043h,0ffh,095h,041h	; 434e
; ALMAC RAMSA
	defb 043h,033h,0a2h,041h	; 4352
; ALMAC SAVEC
	defb 043h,032h,0adh,041h	; 4356
; ALMAC LOADC
	defb 043h,034h,0b4h,041h	; 435a
; ALMAC LOADC
	defb 043h,034h,0bbh,041h	; 435e
; ALMAC RAMLO
	defb 043h,035h,0c2h,041h	; 4362
; ALMAC _
	defb 043h,0ffh,0c5h,041h	; 4366
; SALID _
	defb 033h,0ffh,0c7h,041h	; 436a
; FIN _
	defb 046h,0ffh,0cbh,041h	; 436e
; FIN _
	defb 046h,0ffh,0e3h,041h	; 4372
; FIN _
	defb 046h,0ffh,0e9h,041h	; 4376
; JUGAD _
	defb 044h,0ffh,0eeh,041h	; 437a
; _ _
	defb 0ffh,0ffh,0f6h,041h	; 437e
; INVEN _
	defb 034h,0ffh,0fch,041h	; 4382
; INVEN _
	defb 034h,0ffh,00eh,042h	; 4386
; INVEN _
	defb 034h,0ffh,015h,042h	; 438a
; INVEN _
	defb 034h,0ffh,021h,042h	; 438e
; MIRAR _
	defb 036h,0ffh,027h,042h	; 4392
; LEGIO _
	defb 045h,0ffh,02ch,042h	; 4396
; ESPER _
	defb 035h,0ffh,030h,042h	; 439a
; ESCUC _
	defb 037h,0ffh,034h,042h	; 439e
; ESCUC _
	defb 037h,0ffh,043h,042h	; 43a2
; ESCUC _
	defb 037h,0ffh,049h,042h	; 43a6
; HABLA _
	defb 038h,0ffh,04dh,042h	; 43aa
; _ _
	defb 0ffh,0ffh,051h,042h	; 43ae
; fin del proceso 20
	defb 000h,000h	; 43b2
; 21, _ _: LET 2,167; COPYFF 38,111; ADD 111,111; COPYFF 111,112; PLUS 111,121; PLUS 112,72
	defb 033h,002h,0a7h,07dh,026h,06fh,047h,06fh,06fh,07dh,06fh,070h,031h,06fh,079h,031h	; 43b4
	defb 070h,048h,0ffh	; 43c4
; 21, _ _: COPYBF @2,111; PLUS 2,1; COPYBF @2,112; PLUS 2,1; PLUS 111,1; PLUS 112,1; LT 2,171; SKIP 255
	defb 0feh,002h,06fh,031h,002h,001h,0feh,002h,070h,031h,002h,001h,031h,06fh,001h,031h	; 43c7
	defb 070h,001h,00fh,002h,0abh,074h,0ffh,0ffh	; 43d7
; 21, _ _: LET 81,2; EQ 73,2; LET 111,181; LET 112,113; EQ 76,1; AT 15; LET @2,182; PLUS 2,1; COPYFF 115,112; PLUS 112,112; COPYBF @2,112; PLUS 2,1;
; SKIP 2
	defb 033h,051h,002h,00dh,049h,002h,033h,06fh,0b5h,033h,070h,071h,00dh,04ch,001h,000h	; 43df
	defb 00fh,0b3h,002h,0b6h,031h,002h,001h,07dh,073h,070h,031h,070h,070h,0feh,002h,070h	; 43ef
	defb 031h,002h,001h,074h,002h,0ffh	; 43ff
; 21, _ _: AT 15; COPYBF @2,111; PLUS 2,1; COPYBF @2,112; PLUS 2,1; PLUS 111,1; PLUS 112,1; GT 76,1; EQ 111,182; PLUS 111,1; PLUS 112,1
	defb 000h,00fh,0feh,002h,06fh,031h,002h,001h,0feh,002h,070h,031h,002h,001h,031h,06fh	; 4405
	defb 001h,031h,070h,001h,00eh,04ch,001h,00dh,06fh,0b6h,031h,06fh,001h,031h,070h,001h	; 4415
	defb 0ffh	; 4425
; 21, _ _: AT 15; LT 111,184; SKIP 254
	defb 000h,00fh,00fh,06fh,0b8h,074h,0feh,0ffh	; 4426
; 21, _ _: NOTZERO 72; CREATE 0
	defb 00ch,048h,02ch,000h,0ffh	; 442e
; 21, _ _: NOTZERO 73; NOTEQ 73,2; COPYFF 73,111; PLUS 111,74; EQ @111,1; LET @2,186; PLUS 2,1; LET @2,118; PLUS 2,1; COPYFF 73,111; COPYFF 73,112; ATGT
; 13; PLUS 111,181; PLUS 112,113; MINUS 2,2; COPYBF @2,111; PLUS 2,1; COPYBF @2,112; PLUS 2,1
	defb 00ch,049h,04fh,049h,002h,07dh,049h,06fh,031h,06fh,04ah,08dh,06fh,001h,0b3h,002h	; 4433
	defb 0bah,031h,002h,001h,0b3h,002h,076h,031h,002h,001h,07dh,049h,06fh,07dh,049h,070h	; 4443
	defb 002h,00dh,031h,06fh,0b5h,031h,070h,071h,032h,002h,002h,0feh,002h,06fh,031h,002h	; 4453
	defb 001h,0feh,002h,070h,031h,002h,001h,0ffh	; 4463
; 21, _ _: SET @2; LET 97,249; PROCESS 5; DESTROY 0; LT 86,22; SKIP 2
	defb 0afh,002h,033h,061h,0f9h,04bh,005h,02bh,000h,00fh,056h,016h,074h,002h,0ffh	; 446b
; 21, _ _: MES @86; SPACE; EQ 73,2; GT 86,112; LT 86,116; MES 77; MINUS 86,112; SAME 86,115; MESSAGE 78; DONE
	defb 0cdh,056h,039h,00dh,049h,002h,00eh,056h,070h,00fh,056h,074h,04dh,04dh,032h,056h	; 447a
	defb 070h,04ch,056h,073h,026h,04eh,016h,0ffh	; 448a
; 21, _ _: NEWLINE; DONE
	defb 034h,016h,0ffh	; 4492
; 21, _ _: COPYFF 86,111; PLUS 111,119; MESSAGE @111; WHATO; SET 113; LET 114,50; HASNAT 4; LET 114,49
	defb 07dh,056h,06fh,031h,06fh,077h,0a6h,06fh,064h,02fh,071h,033h,072h,032h,03bh,004h	; 4495
	defb 033h,072h,031h,0ffh	; 44a5
; 21, _ HIBER: LET 2,1
	defb 033h,002h,001h,0ffh	; 44a9
; 21, _ HIBER: MES 146; PRINT 2; COPYFF 2,3; PLUS 3,74; LET 70,147; EQ @3,255; LET 70,148
	defb 04dh,092h,035h,002h,07dh,002h,003h,031h,003h,04ah,033h,046h,093h,08dh,003h,0ffh	; 44ad
	defb 033h,046h,094h,0ffh	; 44bd
; 21, _ HIBER: MESSAGE @70; LT 2,4; PLUS 2,1; SKIP 254
	defb 0a6h,046h,00fh,002h,004h,031h,002h,001h,074h,0feh,0ffh	; 44c1
; 21, _ CAMPO: ZERO 117; SYSMESS 63; CLEAR 113
	defb 00bh,075h,036h,03fh,030h,071h,0ffh	; 44cc
; 21, _ CAMPO: NOTZERO 117; SYSMESS 35
	defb 00ch,075h,036h,023h,0ffh	; 44d3
; 21, _ COMPU: ZERO 116; SYSMESS 13; CLEAR 113
	defb 00bh,074h,036h,00dh,030h,071h,0ffh	; 44d8
; 21, _ COMPU: NOTZERO 116; SYSMESS 71
	defb 00ch,074h,036h,047h,0ffh	; 44df
; 21, _ _: NOTWORN @51; HASAT 23; SYSMESS 23
	defb 087h,033h,03ah,017h,036h,017h,0ffh	; 44e4
; 21, _ _: HASAT 31; NOTZERO 113; COPYFF 51,97; PROCESS 16; NOTZERO 103; SYSMESS @114; LISTAT @97
	defb 03ah,01fh,00ch,071h,07dh,033h,061h,04bh,010h,00ch,067h,0b6h,072h,0cah,061h,0ffh	; 44eb

; ----- proceso 21: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_21:
; _ _
	defb 0ffh,0ffh,0b4h,043h	; 44fb
; _ _
	defb 0ffh,0ffh,0c7h,043h	; 44ff
; _ _
	defb 0ffh,0ffh,0dfh,043h	; 4503
; _ _
	defb 0ffh,0ffh,005h,044h	; 4507
; _ _
	defb 0ffh,0ffh,026h,044h	; 450b
; _ _
	defb 0ffh,0ffh,02eh,044h	; 450f
; _ _
	defb 0ffh,0ffh,033h,044h	; 4513
; _ _
	defb 0ffh,0ffh,06bh,044h	; 4517
; _ _
	defb 0ffh,0ffh,07ah,044h	; 451b
; _ _
	defb 0ffh,0ffh,092h,044h	; 451f
; _ _
	defb 0ffh,0ffh,095h,044h	; 4523
; _ HIBER
	defb 0ffh,045h,0a9h,044h	; 4527
; _ HIBER
	defb 0ffh,045h,0adh,044h	; 452b
; _ HIBER
	defb 0ffh,045h,0c1h,044h	; 452f
; _ CAMPO
	defb 0ffh,03dh,0cch,044h	; 4533
; _ CAMPO
	defb 0ffh,03dh,0d3h,044h	; 4537
; _ COMPU
	defb 0ffh,03ch,0d8h,044h	; 453b
; _ COMPU
	defb 0ffh,03ch,0dfh,044h	; 453f
; _ _
	defb 0ffh,0ffh,0e4h,044h	; 4543
; _ _
	defb 0ffh,0ffh,0ebh,044h	; 4547
; fin del proceso 21
	defb 000h,000h	; 454b
; 22, _ _: LET 33,1; LET 3,0; LET 2,167
	defb 033h,021h,001h,033h,003h,000h,033h,002h,0a7h,0ffh	; 454d
; 22, _ _: COPYFF 38,99; PROCESS 23; ISNDONE; MOVE 99; LET 80,135; ADD 33,80; COPYBF @2,80; PLUS 2,1; COPYBF @2,33; PLUS 2,1; PLUS 3,1
	defb 07dh,026h,063h,04bh,017h,073h,06ah,063h,033h,050h,087h,047h,021h,050h,0feh,002h	; 4557
	defb 050h,031h,002h,001h,0feh,002h,021h,031h,002h,001h,031h,003h,001h,0ffh	; 4567
; 22, _ _: PLUS 33,1; LT 33,6; SKIP 254
	defb 031h,021h,001h,00fh,021h,006h,074h,0feh,0ffh	; 4575
; 22, _ _: ZERO 3; PROCESS 11; NEWLINE; SYSMESS 7; DONE
	defb 00bh,003h,04bh,00bh,034h,036h,007h,016h,0ffh	; 457e
; 22, _ _: SET @2; SET 83; COPYFF 3,81; LET 94,1; PROCESS 13; COPYFF 86,33
	defb 0afh,002h,02fh,053h,07dh,003h,051h,033h,05eh,001h,04bh,00dh,07dh,056h,021h,0ffh	; 4587
; 22, _ _: MOVE 38; PRESENT 20; DESTROY 20; MESSAGE 41; ANYKEY
	defb 06ah,026h,004h,014h,02bh,014h,026h,029h,018h,0ffh	; 4597
; 22, _ _: RESTART
	defb 075h,0ffh	; 45a1

; ----- proceso 22: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_22:
; _ _
	defb 0ffh,0ffh,04dh,045h	; 45a3
; _ _
	defb 0ffh,0ffh,057h,045h	; 45a7
; _ _
	defb 0ffh,0ffh,075h,045h	; 45ab
; _ _
	defb 0ffh,0ffh,07eh,045h	; 45af
; _ _
	defb 0ffh,0ffh,087h,045h	; 45b3
; _ _
	defb 0ffh,0ffh,097h,045h	; 45b7
; _ _
	defb 0ffh,0ffh,0a1h,045h	; 45bb
; fin del proceso 22
	defb 000h,000h	; 45bf
; 23, SUBIR _: NOTZERO 72; ZERO 116; DONE
	defb 00ch,048h,00bh,074h,016h,0ffh	; 45c1

; ----- proceso 23: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_23:
; SUBIR _
	defb 005h,0ffh,0c1h,045h	; 45c7
; fin del proceso 23
	defb 000h,000h	; 45cb
; 24, _ _: WINDOW 3; WINAT 22,1; WINSIZE 2,40; LET 2,8; MODE 2; PAPER 0; INK 3; CLS; NOTZERO 136
	defb 04eh,003h,052h,016h,001h,06bh,002h,028h,033h,002h,008h,051h,002h,041h,000h,042h	; 45cd
	defb 003h,01dh,00ch,088h,0ffh	; 45dd
; 24, _ _: NOTEQ 123,13; NEWLINE; NOTZERO 122; MES @122; SPACE; EXTERN 5,0; PAUSE 3; CLS; PAUSE 1; MINUS 2,1; NOTZERO 2; SKIP 255
	defb 04fh,07bh,00dh,034h,00ch,07ah,0cdh,07ah,039h,03dh,005h,000h,023h,003h,01dh,023h	; 45e2
	defb 001h,032h,002h,001h,00ch,002h,074h,0ffh,0ffh	; 45f2
; 24, _ _: NOTZERO 123; MES @123; SPACE; NOTZERO 124; MES @124; SPACE
	defb 00ch,07bh,0cdh,07bh,039h,00ch,07ch,0cdh,07ch,039h,0ffh	; 45fb
; 24, _ _: CLEAR 122; CLEAR 123; CLEAR 124
	defb 030h,07ah,030h,07bh,030h,07ch,0ffh	; 4606

; ----- proceso 24: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_24:
; _ _
	defb 0ffh,0ffh,0cdh,045h	; 460d
; _ _
	defb 0ffh,0ffh,0e2h,045h	; 4611
; _ _
	defb 0ffh,0ffh,0fbh,045h	; 4615
; _ _
	defb 0ffh,0ffh,006h,046h	; 4619
; fin del proceso 24
	defb 000h,000h	; 461d
; 25, _ _: NOTSAME 125,126; WINDOW 7; WINAT 0,0; WINSIZE 100,100; CLS; WINSIZE 14,99; COPYFF 125,2; PLUS 2,21; PICTURE @2; DISPLAY 0; NOTZERO 127; CLEAR
; 127; LET 122,10; PROCESS 24
	defb 050h,07dh,07eh,04eh,007h,052h,000h,000h,06bh,064h,064h,01dh,06bh,00eh,063h,07dh	; 461f
	defb 07dh,002h,031h,002h,015h,0d4h,002h,01ch,000h,00ch,07fh,030h,07fh,033h,07ah,00ah	; 462f
	defb 04bh,018h,0ffh	; 463f
; 25, _ _: NOTSAME 125,126; COPYFF 125,126; EQ 86,4; EXTERN 3,0
	defb 050h,07dh,07eh,07dh,07dh,07eh,00dh,056h,004h,03dh,003h,000h,0ffh	; 4642
; 25, _ _: NOTZERO 116; LET 122,6; PROCESS 24; CLEAR 116
	defb 00ch,074h,033h,07ah,006h,04bh,018h,030h,074h,0ffh	; 464f
; 25, _ _: LT 125,5; NOTZERO 125; LET 123,11; COPYFF 125,124; PLUS 124,61; PROCESS 24
	defb 00fh,07dh,005h,00ch,07dh,033h,07bh,00bh,07dh,07dh,07ch,031h,07ch,03dh,04bh,018h	; 4659
	defb 0ffh	; 4669
; 25, _ _: EQ 120,2; SET 120; PAUSE 50; LET 122,18; PROCESS 24; WINDOW 3; WINAT 1,0; WINSIZE 10,30; CENTRE; CLS; MESSAGE 46; ANYKEY; SET 126; CLEAR 86;
; REDO
	defb 00dh,078h,002h,02fh,078h,023h,032h,033h,07ah,012h,04bh,018h,04eh,003h,052h,001h	; 466a
	defb 000h,06bh,00ah,01eh,06dh,01dh,026h,02eh,018h,02fh,07eh,030h,056h,06ch,0ffh	; 467a
; 25, _ _: ZERO 125; LET 123,12; PROCESS 24; NOTZERO 128; PAUSE 150; LET 122,16; LET 123,17; PROCESS 24; SET 129
	defb 00bh,07dh,033h,07bh,00ch,04bh,018h,00ch,080h,023h,096h,033h,07ah,010h,033h,07bh	; 4689
	defb 011h,04bh,018h,02fh,081h,0ffh	; 4699
; 25, _ _: EQ 120,255; PLUS 74,5
	defb 00dh,078h,0ffh,031h,04ah,005h,0ffh	; 469f
; 25, _ _: EQ 125,10; PLUS 74,5
	defb 00dh,07dh,00ah,031h,04ah,005h,0ffh	; 46a6
; 25, _ _: GT 125,4; PROCESS 26; GT 125,5; NOTEQ 120,2; CHANCE @74; CLEAR 74; SET 136
	defb 00eh,07dh,004h,04bh,01ah,00eh,07dh,005h,04fh,078h,002h,08ah,04ah,030h,04ah,02fh	; 46ad
	defb 088h,0ffh	; 46bd
; 25, _ _: NOTZERO 136; LET 122,19; PROCESS 24; PROCESS 26
	defb 00ch,088h,033h,07ah,013h,04bh,018h,04bh,01ah,0ffh	; 46bf
; 25, _ _: LET 89,8; PROCESS 14; EXTERN 4,0; EQ 86,8; GT 125,4; LET 122,3; PROCESS 24; REDO
	defb 033h,059h,008h,04bh,00eh,03dh,004h,000h,00dh,056h,008h,00eh,07dh,004h,033h,07ah	; 46c9
	defb 003h,04bh,018h,06ch,0ffh	; 46d9
; 25, _ _: EQ 86,1; LT 125,5; ZERO 129; LET 122,7; PROCESS 24; PLUS 125,5; SET 128; REDO
	defb 00dh,056h,001h,00fh,07dh,005h,00bh,081h,033h,07ah,007h,04bh,018h,031h,07dh,005h	; 46de
	defb 02fh,080h,06ch,0ffh	; 46ee
; 25, _ _: EQ 86,3; GT 125,4; PRINTAT 0,25; PROCESS 43; COPYFF 157,133; PRINTAT 0,30; PROCESS 43; COPYFF 157,134; PRINTAT 0,35; PROCESS 43; COPYFF
; 157,135; REDO
	defb 00dh,056h,003h,00eh,07dh,004h,063h,000h,019h,04bh,02bh,07dh,09dh,085h,063h,000h	; 46f2
	defb 01eh,04bh,02bh,07dh,09dh,086h,063h,000h,023h,04bh,02bh,07dh,09dh,087h,06ch,0ffh	; 4702
; 25, _ _: SAME 130,133; SAME 131,134; SAME 132,135; SKIP 1
	defb 04ch,082h,085h,04ch,083h,086h,04ch,084h,087h,074h,001h,0ffh	; 4712
; 25, _ _: EQ 86,4; GT 125,4; ZERO 136; PROCESS 27; REDO
	defb 00dh,056h,004h,00eh,07dh,004h,00bh,088h,04bh,01bh,06ch,0ffh	; 471e
; 25, _ _: EQ 86,8; LET 122,4; PROCESS 24; ZERO 125; GOTO 10; PROCESS 28
	defb 00dh,056h,008h,033h,07ah,004h,04bh,018h,00bh,07dh,025h,00ah,04bh,01ch,0ffh	; 472a
; 25, _ _: EQ 86,8; COPYFF 125,2; MINUS 2,1; COPYFF 2,3; ADD 2,2; PLUS 2,13; GOTO @2; PROCESS 28; GOTO @2; PROCESS 28
	defb 00dh,056h,008h,07dh,07dh,002h,032h,002h,001h,07dh,002h,003h,047h,002h,002h,031h	; 4739
	defb 002h,00dh,0a5h,002h,04bh,01ch,0a5h,002h,04bh,01ch,0ffh	; 4749
; 25, _ _: ZERO 136; PLUS 74,7; EQ 86,7; LET 122,5; PROCESS 24; GOTO 12; PROCESS 28
	defb 00bh,088h,031h,04ah,007h,00dh,056h,007h,033h,07ah,005h,04bh,018h,025h,00ch,04bh	; 4754
	defb 01ch,0ffh	; 4764
; 25, _ _: EQ 86,5; NOTZERO 136; CLEAR 136; PROCESS 37; SET 126; REDO
	defb 00dh,056h,005h,00ch,088h,030h,088h,04bh,025h,02fh,07eh,06ch,0ffh	; 4766
; 25, _ _: EQ 86,6; LT 125,5; LET 148,16; LET 122,24; PROCESS 24; LET 122,25; PROCESS 24; REDO
	defb 00dh,056h,006h,00fh,07dh,005h,033h,094h,010h,033h,07ah,018h,04bh,018h,033h,07ah	; 4773
	defb 019h,04bh,018h,06ch,0ffh	; 4783
; 25, _ _: EQ 86,2; EQ 125,10; LET 122,8; PROCESS 24; PAUSE 50; WINDOW 3; WINAT 14,0; WINSIZE 11,60; PAPER 0; CLS; PROCESS 19; WINDOW 1; CLS; MESSAGE
; 35; GOTO 0; PROCESS 17
	defb 00dh,056h,002h,00dh,07dh,00ah,033h,07ah,008h,04bh,018h,023h,032h,04eh,003h,052h	; 4788
	defb 00eh,000h,06bh,00bh,03ch,041h,000h,01dh,04bh,013h,04eh,001h,01dh,026h,023h,025h	; 4798
	defb 000h,04bh,011h,0ffh	; 47a8
; 25, _ _: EQ 86,2; GT 125,4; LT 125,10; ZERO 136; MINUS 125,5; LET 122,8; PROCESS 24; LET 122,9; PROCESS 24; LET 121,16; SET 127; REDO
	defb 00dh,056h,002h,00eh,07dh,004h,00fh,07dh,00ah,00bh,088h,032h,07dh,005h,033h,07ah	; 47ac
	defb 008h,04bh,018h,033h,07ah,009h,04bh,018h,033h,079h,010h,02fh,07fh,06ch,0ffh	; 47bc
; 25, _ _: LET 122,3; PROCESS 24; REDO
	defb 033h,07ah,003h,04bh,018h,06ch,0ffh	; 47cb

; ----- proceso 25: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_25:
; _ _
	defb 0ffh,0ffh,01fh,046h	; 47d2
; _ _
	defb 0ffh,0ffh,042h,046h	; 47d6
; _ _
	defb 0ffh,0ffh,04fh,046h	; 47da
; _ _
	defb 0ffh,0ffh,059h,046h	; 47de
; _ _
	defb 0ffh,0ffh,06ah,046h	; 47e2
; _ _
	defb 0ffh,0ffh,089h,046h	; 47e6
; _ _
	defb 0ffh,0ffh,09fh,046h	; 47ea
; _ _
	defb 0ffh,0ffh,0a6h,046h	; 47ee
; _ _
	defb 0ffh,0ffh,0adh,046h	; 47f2
; _ _
	defb 0ffh,0ffh,0bfh,046h	; 47f6
; _ _
	defb 0ffh,0ffh,0c9h,046h	; 47fa
; _ _
	defb 0ffh,0ffh,0deh,046h	; 47fe
; _ _
	defb 0ffh,0ffh,0f2h,046h	; 4802
; _ _
	defb 0ffh,0ffh,012h,047h	; 4806
; _ _
	defb 0ffh,0ffh,01eh,047h	; 480a
; _ _
	defb 0ffh,0ffh,02ah,047h	; 480e
; _ _
	defb 0ffh,0ffh,039h,047h	; 4812
; _ _
	defb 0ffh,0ffh,054h,047h	; 4816
; _ _
	defb 0ffh,0ffh,066h,047h	; 481a
; _ _
	defb 0ffh,0ffh,073h,047h	; 481e
; _ _
	defb 0ffh,0ffh,088h,047h	; 4822
; _ _
	defb 0ffh,0ffh,0ach,047h	; 4826
; _ _
	defb 0ffh,0ffh,0cbh,047h	; 482a
; fin del proceso 25
	defb 000h,000h	; 482e
; 26, _ _: LET 123,13; PROCESS 24; PRINTAT 0,3; LET 2,130
	defb 033h,07bh,00dh,04bh,018h,063h,000h,003h,033h,002h,082h,0ffh	; 4830
; 26, _ _: LT @2,100; MES 2; LT @2,10; MES 2
	defb 08fh,002h,064h,04dh,002h,08fh,002h,00ah,04dh,002h,0ffh	; 483c
; 26, _ _: PRINT @2; SPACE; SPACE; PLUS 2,1; EQ 2,133; PRINTAT 0,25
	defb 0b5h,002h,039h,039h,031h,002h,001h,00dh,002h,085h,063h,000h,019h,0ffh	; 4847
; 26, _ _: NOTEQ 2,136; SKIP 253
	defb 04fh,002h,088h,074h,0fdh,0ffh	; 4855

; ----- proceso 26: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_26:
; _ _
	defb 0ffh,0ffh,030h,048h	; 485b
; _ _
	defb 0ffh,0ffh,03ch,048h	; 485f
; _ _
	defb 0ffh,0ffh,047h,048h	; 4863
; _ _
	defb 0ffh,0ffh,055h,048h	; 4867
; fin del proceso 26
	defb 000h,000h	; 486b
; 27, _ _: LET 125,18; EQ 133,0; EQ 134,0; EQ 135,0; LET 125,5
	defb 033h,07dh,012h,00dh,085h,000h,00dh,086h,000h,00dh,087h,000h,033h,07dh,005h,0ffh	; 486d
; 27, _ _: EQ 133,145; EQ 134,196; EQ 135,6; LET 125,6
	defb 00dh,085h,091h,00dh,086h,0c4h,00dh,087h,006h,033h,07dh,006h,0ffh	; 487d
; 27, _ _: EQ 133,93; EQ 134,107; EQ 135,134; LET 125,7
	defb 00dh,085h,05dh,00dh,086h,06bh,00dh,087h,086h,033h,07dh,007h,0ffh	; 488a
; 27, _ _: EQ 133,112; EQ 134,85; EQ 135,137; LET 125,8
	defb 00dh,085h,070h,00dh,086h,055h,00dh,087h,089h,033h,07dh,008h,0ffh	; 4897
; 27, _ _: EQ 133,140; EQ 134,3; EQ 135,61; LET 125,9
	defb 00dh,085h,08ch,00dh,086h,003h,00dh,087h,03dh,033h,07dh,009h,0ffh	; 48a4
; 27, _ _: EQ 133,170; EQ 134,193; EQ 135,184; EQ 120,255; LET 125,10; SET 136
	defb 00dh,085h,0aah,00dh,086h,0c1h,00dh,087h,0b8h,00dh,078h,0ffh,033h,07dh,00ah,02fh	; 48b1
	defb 088h,0ffh	; 48c1
; 27, _ _: EQ 133,164; EQ 134,14; EQ 135,76; EQ 75,255; EQ 76,255; EQ 77,255; EQ 78,255; EQ 120,1; LET 120,2
	defb 00dh,085h,0a4h,00dh,086h,00eh,00dh,087h,04ch,00dh,04bh,0ffh,00dh,04ch,0ffh,00dh	; 48c3
	defb 04dh,0ffh,00dh,04eh,0ffh,00dh,078h,001h,033h,078h,002h,0ffh	; 48d3
; 27, _ _: EQ 125,18; CLEAR 126
	defb 00dh,07dh,012h,030h,07eh,0ffh	; 48df
; 27, _ _: COPYFF 133,130; COPYFF 134,131; COPYFF 135,132; LET 122,15; PROCESS 24; EXTERN 3,0; PAUSE 100
	defb 07dh,085h,082h,07dh,086h,083h,07dh,087h,084h,033h,07ah,00fh,04bh,018h,03dh,003h	; 48e5
	defb 000h,023h,064h,0ffh	; 48f5

; ----- proceso 27: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_27:
; _ _
	defb 0ffh,0ffh,06dh,048h	; 48f9
; _ _
	defb 0ffh,0ffh,07dh,048h	; 48fd
; _ _
	defb 0ffh,0ffh,08ah,048h	; 4901
; _ _
	defb 0ffh,0ffh,097h,048h	; 4905
; _ _
	defb 0ffh,0ffh,0a4h,048h	; 4909
; _ _
	defb 0ffh,0ffh,0b1h,048h	; 490d
; _ _
	defb 0ffh,0ffh,0c3h,048h	; 4911
; _ _
	defb 0ffh,0ffh,0dfh,048h	; 4915
; _ _
	defb 0ffh,0ffh,0e5h,048h	; 4919
; fin del proceso 27
	defb 000h,000h	; 491d
; 28, _ _: WINDOW 7; CLS; RESTART
	defb 04eh,007h,01dh,075h,0ffh	; 491f

; ----- proceso 28: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_28:
; _ _
	defb 0ffh,0ffh,01fh,049h	; 4924
; fin del proceso 28
	defb 000h,000h	; 4928
; 29, _ _: WORN 3; WORN 5; WORN 14; WORN 2; WORN 21; SKIP 1
	defb 006h,003h,006h,005h,006h,00eh,006h,002h,006h,015h,074h,001h,0ffh	; 492a
; 29, _ _: MESSAGE 43; SYSMESS 75; PROCESS 17
	defb 026h,02bh,036h,04bh,04bh,011h,0ffh	; 4937
; 29, _ _: AT 10; DONE
	defb 000h,00ah,016h,0ffh	; 493e
; 29, _ _: COPYFF 73,2; PLUS 2,74; EQ @2,1; MES 141; PLUS 2,67; MES @2; SYSMESS 20; DONE
	defb 07dh,049h,002h,031h,002h,04ah,08dh,002h,001h,04dh,08dh,031h,002h,043h,0cdh,002h	; 4942
	defb 036h,014h,016h,0ffh	; 4952
; 29, _ _: AT 15; PROCESS 35
	defb 000h,00fh,04bh,023h,0ffh	; 4956
; 29, _ _: NOTZERO @2; DONE
	defb 08ch,002h,016h,0ffh	; 495b

; ----- proceso 29: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_29:
; _ _
	defb 0ffh,0ffh,02ah,049h	; 495f
; _ _
	defb 0ffh,0ffh,037h,049h	; 4963
; _ _
	defb 0ffh,0ffh,03eh,049h	; 4967
; _ _
	defb 0ffh,0ffh,042h,049h	; 496b
; _ _
	defb 0ffh,0ffh,056h,049h	; 496f
; _ _
	defb 0ffh,0ffh,05bh,049h	; 4973
; fin del proceso 29
	defb 000h,000h	; 4977
; 30, _ _: LET 158,241; LET 159,3
	defb 033h,09eh,0f1h,033h,09fh,003h,0ffh	; 4979
; 30, _ _: LET 2,8; PROCESS 18; COPYBF @158,166; MINUS 159,1; NOTZERO 159; PLUS 158,1; SKIP 255
	defb 033h,002h,008h,04bh,012h,0feh,09eh,0a6h,032h,09fh,001h,00ch,09fh,031h,09eh,001h	; 4980
	defb 074h,0ffh,0ffh	; 4990
; 30, _ _: PROCESS 32
	defb 04bh,020h,0ffh	; 4993

; ----- proceso 30: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_30:
; _ _
	defb 0ffh,0ffh,079h,049h	; 4996
; _ _
	defb 0ffh,0ffh,080h,049h	; 499a
; _ _
	defb 0ffh,0ffh,093h,049h	; 499e
; fin del proceso 30
	defb 000h,000h	; 49a2
; 31, _ _: LET 158,241; LET 159,2
	defb 033h,09eh,0f1h,033h,09fh,002h,0ffh	; 49a4
; 31, _ _: LET 2,8; PROCESS 18; COPYBF @158,166; PLUS 158,1; LET @158,3; MINUS 159,1; NOTZERO 159; SKIP 255
	defb 033h,002h,008h,04bh,012h,0feh,09eh,0a6h,031h,09eh,001h,0b3h,09eh,003h,032h,09fh	; 49ab
	defb 001h,00ch,09fh,074h,0ffh,0ffh	; 49bb
; 31, _ _: PROCESS 32
	defb 04bh,020h,0ffh	; 49c1

; ----- proceso 31: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_31:
; _ _
	defb 0ffh,0ffh,0a4h,049h	; 49c4
; _ _
	defb 0ffh,0ffh,0abh,049h	; 49c8
; _ _
	defb 0ffh,0ffh,0c1h,049h	; 49cc
; fin del proceso 31
	defb 000h,000h	; 49d0
; 32, _ _: ZERO 69; LET 69,32; RESTART
	defb 00bh,045h,033h,045h,020h,075h,0ffh	; 49d2
; 32, _ _: CLEAR 69; LET 163,56; LET 164,172; LET 165,78; AT 13; LET 163,47; LET 164,163; LET 165,75
	defb 030h,045h,033h,0a3h,038h,033h,0a4h,0ach,033h,0a5h,04eh,000h,00dh,033h,0a3h,02fh	; 49d9
	defb 033h,0a4h,0a3h,033h,0a5h,04bh,0ffh	; 49e9
; 32, _ _: PROCESS 11; MODE 2; PROCESS 34; MESSAGE @163; LET 238,244; LET 162,3
	defb 04bh,00bh,051h,002h,04bh,022h,0a6h,0a3h,033h,0eeh,0f4h,033h,0a2h,003h,0ffh	; 49f0
; 32, _ _: COPYFF 164,3; CLEAR 111; LET 112,8; PROCESS 8; LET 94,1; SET 83; PROCESS 13; COPYBF @238,86; COPYFF 86,2; PLUS 238,1; MINUS 162,1; NOTZERO
; 162; SKIP 255
	defb 07dh,0a4h,003h,030h,06fh,033h,070h,008h,04bh,008h,033h,05eh,001h,02fh,053h,04bh	; 49ff
	defb 00dh,0feh,0eeh,056h,07dh,056h,002h,031h,0eeh,001h,032h,0a2h,001h,00ch,0a2h,074h	; 4a0f
	defb 0ffh,0ffh	; 4a1f
; 32, _ _: LET 238,244; LET 2,241; LET 162,3; COPYFF 162,161
	defb 033h,0eeh,0f4h,033h,002h,0f1h,033h,0a2h,003h,07dh,0a2h,0a1h,0ffh	; 4a21
; 32, _ _: COPYFF @2,3; SAME @238,3; MINUS 161,1
	defb 0fdh,002h,003h,0cch,0eeh,003h,032h,0a1h,001h,0ffh	; 4a2e
; 32, _ _: MINUS 162,1; NOTZERO 162; PLUS 2,1; PLUS 238,1; SKIP 254
	defb 032h,0a2h,001h,00ch,0a2h,031h,002h,001h,031h,0eeh,001h,074h,0feh,0ffh	; 4a38
; 32, _ _: NOTZERO 161; PLUS 163,1; NEWLINE; NEWLINE; MES @163; ADD 163,161; MESSAGE @161; NEWLINE; MINUS 163,1; REDO
	defb 00ch,0a1h,031h,0a3h,001h,034h,034h,0cdh,0a3h,047h,0a3h,0a1h,0a6h,0a1h,034h,032h	; 4a46
	defb 0a3h,001h,06ch,0ffh	; 4a56
; 32, _ _: PLUS 163,5; MESSAGE @163; LET @165,1; ANYKEY; LET 60,105; RESTART
	defb 031h,0a3h,005h,0a6h,0a3h,0b3h,0a5h,001h,018h,033h,03ch,069h,075h,0ffh	; 4a5a

; ----- proceso 32: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_32:
; _ _
	defb 0ffh,0ffh,0d2h,049h	; 4a68
; _ _
	defb 0ffh,0ffh,0d9h,049h	; 4a6c
; _ _
	defb 0ffh,0ffh,0f0h,049h	; 4a70
; _ _
	defb 0ffh,0ffh,0ffh,049h	; 4a74
; _ _
	defb 0ffh,0ffh,021h,04ah	; 4a78
; _ _
	defb 0ffh,0ffh,02eh,04ah	; 4a7c
; _ _
	defb 0ffh,0ffh,038h,04ah	; 4a80
; _ _
	defb 0ffh,0ffh,046h,04ah	; 4a84
; _ _
	defb 0ffh,0ffh,05ah,04ah	; 4a88
; fin del proceso 32
	defb 000h,000h	; 4a8c
; 33, _ _: LET 158,233; LET 159,4; WINDOW 1; CLS; WINDOW 3; WINAT 14,0; WINSIZE 10,12; MODE 2; INK 4; CLS; PAUSE 1; MES 112; BACKAT; WINAT 14,12;
; WINSIZE 10,1; PAPER 0; MODE 2; INK 5; SYSMESS 21; SYSMESS 80; SYSMESS 81; SAVEAT; INK 1
	defb 033h,09eh,0e9h,033h,09fh,004h,04eh,001h,01dh,04eh,003h,052h,00eh,000h,06bh,00ah	; 4a8e
	defb 00ch,051h,002h,042h,004h,01dh,023h,001h,04dh,070h,062h,052h,00eh,00ch,06bh,00ah	; 4a9e
	defb 001h,041h,000h,051h,002h,042h,005h,036h,015h,036h,050h,036h,051h,061h,042h,001h	; 4aae
	defb 0ffh	; 4abe
; 33, _ _: LET 2,1; PROCESS 18; COPYBF @158,166; PLUS 158,1
	defb 033h,002h,001h,04bh,012h,0feh,09eh,0a6h,031h,09eh,001h,0ffh	; 4abf
; 33, _ _: LET 2,9; PROCESS 18; COPYBF @158,166; MINUS 159,1; NOTZERO 159; PLUS 158,1; SKIP 255
	defb 033h,002h,009h,04bh,012h,0feh,09eh,0a6h,032h,09fh,001h,00ch,09fh,031h,09eh,001h	; 4acb
	defb 074h,0ffh,0ffh	; 4adb
; 33, _ _: CLEAR 228; CLEAR 229; CLEAR 230; CLEAR 231; CLEAR 232; LET 159,228; WINDOW 4
	defb 030h,0e4h,030h,0e5h,030h,0e6h,030h,0e7h,030h,0e8h,033h,09fh,0e4h,04eh,004h,0ffh	; 4ade
; 33, _ _: MODE 0; PROCESS 34; MODE 2; WINDOW 3; INK 6; WINAT 21,2; WINSIZE 2,7; CLS
	defb 051h,000h,04bh,022h,051h,002h,04eh,003h,042h,006h,052h,015h,002h,06bh,002h,007h	; 4aee
	defb 01dh,0ffh	; 4afe
; 33, _ _: LET 158,228; LET 2,228; PRINTAT 1,1
	defb 033h,09eh,0e4h,033h,002h,0e4h,063h,001h,001h,0ffh	; 4b00
; 33, _ _: SAME 158,159; MES 79; SKIP 1
	defb 04ch,09eh,09fh,04dh,04fh,074h,001h,0ffh	; 4b0a
; 33, _ _: SPACE
	defb 039h,0ffh	; 4b12
; 33, _ _: LT 158,232; PLUS 158,1; SKIP 253
	defb 00fh,09eh,0e8h,031h,09eh,001h,074h,0fdh,0ffh	; 4b14
; 33, _ _: PRINTAT 0,0; SPACE; PRINTAT 0,1
	defb 063h,000h,000h,039h,063h,000h,001h,0ffh	; 4b1d
; 33, _ _: PRINT @2; LT 2,232; PLUS 2,1; SKIP 255
	defb 0b5h,002h,00fh,002h,0e8h,031h,002h,001h,074h,0ffh,0ffh	; 4b25
; 33, _ _: PRINTAT 0,0; SPACE
	defb 063h,000h,000h,039h,0ffh	; 4b30
; 33, _ _: PROCESS 15; ISNDONE; SKIP 255
	defb 04bh,00fh,073h,074h,0ffh,0ffh	; 4b35
; 33, _ _: EQ 60,113; LT @159,9; PLUS @159,1
	defb 00dh,03ch,071h,08fh,09fh,009h,0b1h,09fh,001h,0ffh	; 4b3b
; 33, _ _: EQ 60,97; NOTZERO @159; MINUS @159,1
	defb 00dh,03ch,061h,08ch,09fh,0b2h,09fh,001h,0ffh	; 4b45
; 33, _ _: EQ 60,112; PLUS 159,1; GT 159,232; LET 159,228
	defb 00dh,03ch,070h,031h,09fh,001h,00eh,09fh,0e8h,033h,09fh,0e4h,0ffh	; 4b4e
; 33, _ _: EQ 60,111; MINUS 159,1; LT 159,228; LET 159,232
	defb 00dh,03ch,06fh,032h,09fh,001h,00fh,09fh,0e4h,033h,09fh,0e8h,0ffh	; 4b5b
; 33, _ _: EQ 60,105; WINDOW 3; WINAT 14,0; WINSIZE 10,12; PAPER 0; CLS; PROCESS 19; RESTART
	defb 00dh,03ch,069h,04eh,003h,052h,00eh,000h,06bh,00ah,00ch,041h,000h,01dh,04bh,013h	; 4b68
	defb 075h,0ffh	; 4b78
; 33, _ _: NOTEQ 60,13; SKIP 242
	defb 04fh,03ch,00dh,074h,0f2h,0ffh	; 4b7a
; 33, _ _: LET 2,228; LET 158,233; LET 160,5
	defb 033h,002h,0e4h,033h,09eh,0e9h,033h,0a0h,005h,0ffh	; 4b80
; 33, _ _: COPYFF @2,3; SAME @158,3; MINUS 160,1; NOTZERO 160; PLUS 2,1; PLUS 158,1; SKIP 255
	defb 0fdh,002h,003h,0cch,09eh,003h,032h,0a0h,001h,00ch,0a0h,031h,002h,001h,031h,09eh	; 4b8a
	defb 001h,074h,0ffh,0ffh	; 4b9a
; 33, _ _: WINDOW 4; ZERO 160; CLS; MESSAGE 55; LET 77,1; ANYKEY; CLS; LET 60,105; WINDOW 3; WINAT 14,0; WINSIZE 10,12; PAPER 0; CLS; PROCESS 19;
; RESTART
	defb 04eh,004h,00bh,0a0h,01dh,026h,037h,033h,04dh,001h,018h,01dh,033h,03ch,069h,04eh	; 4b9e
	defb 003h,052h,00eh,000h,06bh,00ah,00ch,041h,000h,01dh,04bh,013h,075h,0ffh	; 4bae
; 33, _ _: NEWLINE; BIGGER @158,3; MESSAGE 54; SKIP 237
	defb 034h,0f0h,09eh,003h,026h,036h,074h,0edh,0ffh	; 4bbc
; 33, _ _: MESSAGE 53; SKIP 236
	defb 026h,035h,074h,0ech,0ffh	; 4bc5

; ----- proceso 33: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_33:
; _ _
	defb 0ffh,0ffh,08eh,04ah	; 4bca
; _ _
	defb 0ffh,0ffh,0bfh,04ah	; 4bce
; _ _
	defb 0ffh,0ffh,0cbh,04ah	; 4bd2
; _ _
	defb 0ffh,0ffh,0deh,04ah	; 4bd6
; _ _
	defb 0ffh,0ffh,0eeh,04ah	; 4bda
; _ _
	defb 0ffh,0ffh,000h,04bh	; 4bde
; _ _
	defb 0ffh,0ffh,00ah,04bh	; 4be2
; _ _
	defb 0ffh,0ffh,012h,04bh	; 4be6
; _ _
	defb 0ffh,0ffh,014h,04bh	; 4bea
; _ _
	defb 0ffh,0ffh,01dh,04bh	; 4bee
; _ _
	defb 0ffh,0ffh,025h,04bh	; 4bf2
; _ _
	defb 0ffh,0ffh,030h,04bh	; 4bf6
; _ _
	defb 0ffh,0ffh,035h,04bh	; 4bfa
; _ _
	defb 0ffh,0ffh,03bh,04bh	; 4bfe
; _ _
	defb 0ffh,0ffh,045h,04bh	; 4c02
; _ _
	defb 0ffh,0ffh,04eh,04bh	; 4c06
; _ _
	defb 0ffh,0ffh,05bh,04bh	; 4c0a
; _ _
	defb 0ffh,0ffh,068h,04bh	; 4c0e
; _ _
	defb 0ffh,0ffh,07ah,04bh	; 4c12
; _ _
	defb 0ffh,0ffh,080h,04bh	; 4c16
; _ _
	defb 0ffh,0ffh,08ah,04bh	; 4c1a
; _ _
	defb 0ffh,0ffh,09eh,04bh	; 4c1e
; _ _
	defb 0ffh,0ffh,0bch,04bh	; 4c22
; _ _
	defb 0ffh,0ffh,0c5h,04bh	; 4c26
; fin del proceso 33
	defb 000h,000h	; 4c2a
; 34, _ _: MINUS 121,1; COPYFF 73,2; PLUS 2,79; EQ 121,8; MESSAGE @2; NOTAT 17; NOTAT 15; ANYKEY
	defb 032h,079h,001h,07dh,049h,002h,031h,002h,04fh,00dh,079h,008h,0a6h,002h,001h,011h	; 4c2c
	defb 001h,00fh,018h,0ffh	; 4c3c
; 34, _ _: EQ 121,4; PLUS 2,4; MESSAGE @2; NOTAT 17; NOTAT 15; ANYKEY
	defb 00dh,079h,004h,031h,002h,004h,0a6h,002h,001h,011h,001h,00fh,018h,0ffh	; 4c40
; 34, _ _: ZERO 121; PLUS 2,8; MESSAGE @2; SYSMESS 75; ANYKEY; WINDOW 3; WINAT 14,0; WINSIZE 10,12; PAPER 0; CLS; PROCESS 19; WINDOW 1; CLS; PROCESS 17
	defb 00bh,079h,031h,002h,008h,0a6h,002h,036h,04bh,018h,04eh,003h,052h,00eh,000h,06bh	; 4c4e
	defb 00ah,00ch,041h,000h,01dh,04bh,013h,04eh,001h,01dh,04bh,011h,0ffh	; 4c5e

; ----- proceso 34: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_34:
; _ _
	defb 0ffh,0ffh,02ch,04ch	; 4c6b
; _ _
	defb 0ffh,0ffh,040h,04ch	; 4c6f
; _ _
	defb 0ffh,0ffh,04eh,04ch	; 4c73
; fin del proceso 34
	defb 000h,000h	; 4c77
; 35, _ _: ZERO 76; MESSAGE 67
	defb 00bh,04ch,026h,043h,0ffh	; 4c79
; 35, _ _: EQ 76,255; DONE
	defb 00dh,04ch,0ffh,016h,0ffh	; 4c7e
; 35, _ _: ZERO 115; MESSAGE 68; DONE
	defb 00bh,073h,026h,044h,016h,0ffh	; 4c83

; ----- proceso 35: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_35:
; _ _
	defb 0ffh,0ffh,079h,04ch	; 4c89
; _ _
	defb 0ffh,0ffh,07eh,04ch	; 4c8d
; _ _
	defb 0ffh,0ffh,083h,04ch	; 4c91
; fin del proceso 35
	defb 000h,000h	; 4c95
; 36, _ _: CLEAR 73; ATGT 12; ATLT 14; LET 73,1
	defb 030h,049h,002h,00ch,003h,00eh,033h,049h,001h,0ffh	; 4c97
; 36, _ _: ATGT 14; ATLT 16; LET 73,2
	defb 002h,00eh,003h,010h,033h,049h,002h,0ffh	; 4ca1
; 36, _ _: ATGT 16; ATLT 18; LET 73,3
	defb 002h,010h,003h,012h,033h,049h,003h,0ffh	; 4ca9
; 36, _ _: ATGT 18; LET 73,4
	defb 002h,012h,033h,049h,004h,0ffh	; 4cb1

; ----- proceso 36: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_36:
; _ _
	defb 0ffh,0ffh,097h,04ch	; 4cb7
; _ _
	defb 0ffh,0ffh,0a1h,04ch	; 4cbb
; _ _
	defb 0ffh,0ffh,0a9h,04ch	; 4cbf
; _ _
	defb 0ffh,0ffh,0b1h,04ch	; 4cc3
; fin del proceso 36
	defb 000h,000h	; 4cc7
; 37, _ _: WINDOW 3; WINAT 0,0; WINSIZE 14,50; CLS; PICTURE 40; DISPLAY 0
	defb 04eh,003h,052h,000h,000h,06bh,00eh,032h,01dh,054h,028h,01ch,000h,0ffh	; 4cc9
; 37, _ _: WINDOW 5; PAPER 0; INK 4; CLS; NEWLINE; MESSAGE 26; INK 6; LET 151,1; CLEAR 150; LET 2,99; PROCESS 18; COPYFF 166,137; LET 2,180; PROCESS 18;
; COPYFF 166,138; EQ 125,10; LET 151,3
	defb 04eh,005h,041h,000h,042h,004h,01dh,034h,026h,01ah,042h,006h,033h,097h,001h,030h	; 4cd7
	defb 096h,033h,002h,063h,04bh,012h,07dh,0a6h,089h,033h,002h,0b4h,04bh,012h,07dh,0a6h	; 4ce7
	defb 08ah,00dh,07dh,00ah,033h,097h,003h,0ffh	; 4cf7
; 37, _ _: PROCESS 42; LET 2,99; PROCESS 18; COPYFF 166,139; LET 2,180; PROCESS 18; COPYFF 166,140
	defb 04bh,02ah,033h,002h,063h,04bh,012h,07dh,0a6h,08bh,033h,002h,0b4h,04bh,012h,07dh	; 4cff
	defb 0a6h,08ch,0ffh	; 4d0f
; 37, _ _: PROCESS 40; PROCESS 41; WINDOW 5; COPYFF 137,2; COPYFF 138,3; LET 155,1; PROCESS 38; COPYFF 139,2; COPYFF 140,3; LET 155,4; PROCESS 38;
; PRINTAT 8,0; CLEAR 3; CLEAR 152; PROCESS 24; ZERO 143; ZERO 145; SET 152; LET 123,20; PROCESS 24
	defb 04bh,028h,04bh,029h,04eh,005h,07dh,089h,002h,07dh,08ah,003h,033h,09bh,001h,04bh	; 4d12
	defb 026h,07dh,08bh,002h,07dh,08ch,003h,033h,09bh,004h,04bh,026h,063h,008h,000h,030h	; 4d22
	defb 003h,030h,098h,04bh,018h,00bh,08fh,00bh,091h,02fh,098h,033h,07bh,014h,04bh,018h	; 4d32
	defb 0ffh	; 4d42
; 37, _ _: WINDOW 5; PLUS 3,1; NOTSAME 3,148; MES 29; SKIP 255
	defb 04eh,005h,031h,003h,001h,050h,003h,094h,04dh,01dh,074h,0ffh,0ffh	; 4d43
; 37, _ _: SPACE; CLEAR 60; PROCESS 15
	defb 039h,030h,03ch,04bh,00fh,0ffh	; 4d50
; 37, _ _: EQ 60,13; EXTERN 2,0; NOTZERO 152; PLUS 149,1; PLUS 150,1; EXTERN 1,0; PAUSE 30; SMALLER 150,151; SKIP 251
	defb 00dh,03ch,00dh,03dh,002h,000h,00ch,098h,031h,095h,001h,031h,096h,001h,03dh,001h	; 4d56
	defb 000h,023h,01eh,071h,096h,097h,074h,0fbh,0ffh	; 4d66
; 37, _ _: EQ 60,13; NOTZERO 152; DONE
	defb 00dh,03ch,00dh,00ch,098h,016h,0ffh	; 4d6f
; 37, _ _: EQ 60,112; PLUS 137,1; EQ 137,100; CLEAR 137; SKIP 4
	defb 00dh,03ch,070h,031h,089h,001h,00dh,089h,064h,030h,089h,074h,004h,0ffh	; 4d76
; 37, _ _: ZERO 137; EQ 60,111; LET 137,99; SKIP 3
	defb 00bh,089h,00dh,03ch,06fh,033h,089h,063h,074h,003h,0ffh	; 4d84
; 37, _ _: EQ 60,111; MINUS 137,1; SKIP 2
	defb 00dh,03ch,06fh,032h,089h,001h,074h,002h,0ffh	; 4d8f
; 37, _ _: EQ 60,113; LT 138,180; PLUS 138,1; SKIP 1
	defb 00dh,03ch,071h,00fh,08ah,0b4h,031h,08ah,001h,074h,001h,0ffh	; 4d98
; 37, _ _: EQ 60,97; NOTZERO 138; MINUS 138,1
	defb 00dh,03ch,061h,00ch,08ah,032h,08ah,001h,0ffh	; 4da4
; 37, _ _: PROCESS 39; SKIP 245
	defb 04bh,027h,074h,0f5h,0ffh	; 4dad

; ----- proceso 37: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_37:
; _ _
	defb 0ffh,0ffh,0c9h,04ch	; 4db2
; _ _
	defb 0ffh,0ffh,0d7h,04ch	; 4db6
; _ _
	defb 0ffh,0ffh,0ffh,04ch	; 4dba
; _ _
	defb 0ffh,0ffh,012h,04dh	; 4dbe
; _ _
	defb 0ffh,0ffh,043h,04dh	; 4dc2
; _ _
	defb 0ffh,0ffh,050h,04dh	; 4dc6
; _ _
	defb 0ffh,0ffh,056h,04dh	; 4dca
; _ _
	defb 0ffh,0ffh,06fh,04dh	; 4dce
; _ _
	defb 0ffh,0ffh,076h,04dh	; 4dd2
; _ _
	defb 0ffh,0ffh,084h,04dh	; 4dd6
; _ _
	defb 0ffh,0ffh,08fh,04dh	; 4dda
; _ _
	defb 0ffh,0ffh,098h,04dh	; 4dde
; _ _
	defb 0ffh,0ffh,0a4h,04dh	; 4de2
; _ _
	defb 0ffh,0ffh,0adh,04dh	; 4de6
; fin del proceso 37
	defb 000h,000h	; 4dea
; 38, _ _: PRINTAT @155,14; LT 2,10; SPACE
	defb 0e3h,09bh,00eh,00fh,002h,00ah,039h,0ffh	; 4dec
; 38, _ _: PRINT 2; PLUS 155,1; PRINTAT @155,13
	defb 035h,002h,031h,09bh,001h,0e3h,09bh,00dh,0ffh	; 4df4
; 38, _ _: EQ 3,90; CLEAR 3; SPACE; SKIP 2
	defb 00dh,003h,05ah,030h,003h,039h,074h,002h,0ffh	; 4dfd
; 38, _ _: LT 3,90; LET 2,90; SUB 3,2; COPYFF 2,3; MES 28
	defb 00fh,003h,05ah,033h,002h,05ah,048h,003h,002h,07dh,002h,003h,04dh,01ch,0ffh	; 4e06
; 38, _ _: GT 3,90; MINUS 3,90; MES 27
	defb 00eh,003h,05ah,032h,003h,05ah,04dh,01bh,0ffh	; 4e15
; 38, _ _: LT 3,10; SPACE
	defb 00fh,003h,00ah,039h,0ffh	; 4e1e
; 38, _ _: PRINT 3
	defb 035h,003h,0ffh	; 4e23

; ----- proceso 38: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_38:
; _ _
	defb 0ffh,0ffh,0ech,04dh	; 4e26
; _ _
	defb 0ffh,0ffh,0f4h,04dh	; 4e2a
; _ _
	defb 0ffh,0ffh,0fdh,04dh	; 4e2e
; _ _
	defb 0ffh,0ffh,006h,04eh	; 4e32
; _ _
	defb 0ffh,0ffh,015h,04eh	; 4e36
; _ _
	defb 0ffh,0ffh,01eh,04eh	; 4e3a
; _ _
	defb 0ffh,0ffh,023h,04eh	; 4e3e
; fin del proceso 38
	defb 000h,000h	; 4e42
; 39, _ _: PLUS 147,1; ZERO 141; ZERO 142; SKIP 1
	defb 031h,093h,001h,00bh,08dh,00bh,08eh,074h,001h,0ffh	; 4e44
; 39, _ _: LT 147,6; DONE
	defb 00fh,093h,006h,016h,0ffh	; 4e4e
; 39, _ _: CLEAR 147; COPYFF 149,3; PLUS 3,1; ADD 3,3; ADD 3,3; ADD 3,3; CHANCE @3; LET 2,3; PROCESS 18; COPYFF 166,141; PROCESS 18; COPYFF 166,142
	defb 030h,093h,07dh,095h,003h,031h,003h,001h,047h,003h,003h,047h,003h,003h,047h,003h	; 4e53
	defb 003h,08ah,003h,033h,002h,003h,04bh,012h,07dh,0a6h,08dh,04bh,012h,07dh,0a6h,08eh	; 4e63
	defb 0ffh	; 4e73
; 39, _ _: EQ 141,2; PLUS 139,1; EQ 139,100; CLEAR 139
	defb 00dh,08dh,002h,031h,08bh,001h,00dh,08bh,064h,030h,08bh,0ffh	; 4e74
; 39, _ _: EQ 141,3; ZERO 139; LET 139,100
	defb 00dh,08dh,003h,00bh,08bh,033h,08bh,064h,0ffh	; 4e80
; 39, _ _: EQ 141,3; MINUS 139,1
	defb 00dh,08dh,003h,032h,08bh,001h,0ffh	; 4e89
; 39, _ _: EQ 142,2; PLUS 140,1; EQ 140,181; PROCESS 42; LET 140,179; LET 142,3; PLUS 139,50; GT 139,99; MINUS 139,100
	defb 00dh,08eh,002h,031h,08ch,001h,00dh,08ch,0b5h,04bh,02ah,033h,08ch,0b3h,033h,08eh	; 4e90
	defb 003h,031h,08bh,032h,00eh,08bh,063h,032h,08bh,064h,0ffh	; 4ea0
; 39, _ _: EQ 142,3; NOTZERO 140; MINUS 140,1; SKIP 1
	defb 00dh,08eh,003h,00ch,08ch,032h,08ch,001h,074h,001h,0ffh	; 4eab
; 39, _ _: EQ 142,3; ZERO 140; PROCESS 42; LET 140,1; LET 142,2; PLUS 139,50; GT 139,99; MINUS 139,100
	defb 00dh,08eh,003h,00bh,08ch,04bh,02ah,033h,08ch,001h,033h,08eh,002h,031h,08bh,032h	; 4eb6
	defb 00eh,08bh,063h,032h,08bh,064h,0ffh	; 4ec6
; 39, _ _: PROCESS 40; PROCESS 41; CHANCE @3; CHANCE 42; EXTERN 0,0; MINUS 148,1; ZERO 148; WINDOW 3; WINAT 14,0; WINSIZE 11,60; PAPER 0; CLS; PROCESS
; 19; WINDOW 1; CLS; MESSAGE 34
	defb 04bh,028h,04bh,029h,08ah,003h,00ah,02ah,03dh,000h,000h,032h,094h,001h,00bh,094h	; 4ecd
	defb 04eh,003h,052h,00eh,000h,06bh,00bh,03ch,041h,000h,01dh,04bh,013h,04eh,001h,01dh	; 4edd
	defb 026h,022h,0ffh	; 4eed
; 39, _ _: ZERO 148; SET 2; CLEAR 60; INKEY; SKIP 255
	defb 00bh,094h,02fh,002h,030h,03ch,06fh,074h,0ffh,0ffh	; 4ef0
; 39, _ _: MINUS 2,1; NOTZERO 2; SKIP 255
	defb 032h,002h,001h,00ch,002h,074h,0ffh,0ffh	; 4efa
; 39, _ _: ZERO 148; SYSMESS 75; GOTO 0; PROCESS 17
	defb 00bh,094h,036h,04bh,025h,000h,04bh,011h,0ffh	; 4f02

; ----- proceso 39: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_39:
; _ _
	defb 0ffh,0ffh,044h,04eh	; 4f0b
; _ _
	defb 0ffh,0ffh,04eh,04eh	; 4f0f
; _ _
	defb 0ffh,0ffh,053h,04eh	; 4f13
; _ _
	defb 0ffh,0ffh,074h,04eh	; 4f17
; _ _
	defb 0ffh,0ffh,080h,04eh	; 4f1b
; _ _
	defb 0ffh,0ffh,089h,04eh	; 4f1f
; _ _
	defb 0ffh,0ffh,090h,04eh	; 4f23
; _ _
	defb 0ffh,0ffh,0abh,04eh	; 4f27
; _ _
	defb 0ffh,0ffh,0b6h,04eh	; 4f2b
; _ _
	defb 0ffh,0ffh,0cdh,04eh	; 4f2f
; _ _
	defb 0ffh,0ffh,0f0h,04eh	; 4f33
; _ _
	defb 0ffh,0ffh,0fah,04eh	; 4f37
; _ _
	defb 0ffh,0ffh,002h,04fh	; 4f3b
; fin del proceso 39
	defb 000h,000h	; 4f3f
; 40, _ _: BIGGER 137,139; COPYFF 137,143; SUB 139,143; SET 144; SKIP 1
	defb 070h,089h,08bh,07dh,089h,08fh,048h,08bh,08fh,02fh,090h,074h,001h,0ffh	; 4f41
; 40, _ _: COPYFF 139,143; SUB 137,143; CLEAR 144
	defb 07dh,08bh,08fh,048h,089h,08fh,030h,090h,0ffh	; 4f4f
; 40, _ _: GT 143,50; LET 2,100; SUB 143,2; COPYFF 2,143; COPYFF 144,2; CLEAR 144; ZERO 2; SET 144
	defb 00eh,08fh,032h,033h,002h,064h,048h,08fh,002h,07dh,002h,08fh,07dh,090h,002h,030h	; 4f58
	defb 090h,00bh,002h,02fh,090h,0ffh	; 4f68
; 40, _ _: LET 2,180; COPYFF 138,3; GT 143,25; SUB 3,2; COPYFF 2,3
	defb 033h,002h,0b4h,07dh,08ah,003h,00eh,08fh,019h,048h,003h,002h,07dh,002h,003h,0ffh	; 4f6e
; 40, _ _: BIGGER 3,140; COPYFF 3,145; SUB 140,145; SET 146; SKIP 1
	defb 070h,003h,08ch,07dh,003h,091h,048h,08ch,091h,02fh,092h,074h,001h,0ffh	; 4f7e
; 40, _ _: COPYFF 140,145; SUB 3,145; CLEAR 146
	defb 07dh,08ch,091h,048h,003h,091h,030h,092h,0ffh	; 4f8c
; 40, _ _: GT 143,25; LET 2,180; SUB 145,2; COPYFF 2,145
	defb 00eh,08fh,019h,033h,002h,0b4h,048h,091h,002h,07dh,002h,091h,0ffh	; 4f95

; ----- proceso 40: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_40:
; _ _
	defb 0ffh,0ffh,041h,04fh	; 4fa2
; _ _
	defb 0ffh,0ffh,04fh,04fh	; 4fa6
; _ _
	defb 0ffh,0ffh,058h,04fh	; 4faa
; _ _
	defb 0ffh,0ffh,06eh,04fh	; 4fae
; _ _
	defb 0ffh,0ffh,07eh,04fh	; 4fb2
; _ _
	defb 0ffh,0ffh,08ch,04fh	; 4fb6
; _ _
	defb 0ffh,0ffh,095h,04fh	; 4fba
; fin del proceso 40
	defb 000h,000h	; 4fbe
; 41, _ _: WINDOW 6; NOTSAME 2,153; NOTSAME 3,154; MINUS 154,1; PRINTAT @154,0; PLUS 154,1; TAB @153; MES 32; SAVEAT; EQ 153,6; EQ 154,5; PRINTAT 4,6;
; MES 33; SAVEAT
	defb 04eh,006h,050h,002h,099h,050h,003h,09ah,032h,09ah,001h,0e3h,09ah,000h,031h,09ah	; 4fc0
	defb 001h,0f6h,099h,04dh,020h,061h,00dh,099h,006h,00dh,09ah,005h,063h,004h,006h,04dh	; 4fd0
	defb 021h,061h,0ffh	; 4fe0
; 41, _ _: LT 143,8; LT 145,6; SKIP 1
	defb 00fh,08fh,008h,00fh,091h,006h,074h,001h,0ffh	; 4fe3
; 41, _ _: DONE
	defb 016h,0ffh	; 4fec
; 41, _ _: LET 2,7; LET 3,5; ADD 143,2; NOTZERO 144; SUB 143,2; SUB 143,2
	defb 033h,002h,007h,033h,003h,005h,047h,08fh,002h,00ch,090h,048h,08fh,002h,048h,08fh	; 4fee
	defb 002h,0ffh	; 4ffe
; 41, _ _: ADD 145,3; ZERO 146; SUB 145,3; SUB 145,3
	defb 047h,091h,003h,00bh,092h,048h,091h,003h,048h,091h,003h,0ffh	; 5000
; 41, _ _: SAME 2,153; SAME 3,154; DONE
	defb 04ch,002h,099h,04ch,003h,09ah,016h,0ffh	; 500c
; 41, _ _: MINUS 154,1; MINUS 153,1; PRINTAT @154,0; TAB @153; MES 32; PRINTAT 4,6; MES 33; SAVEAT; COPYFF 2,153; COPYFF 3,154; LT 143,7; LT 145,5;
; MINUS 3,1; MINUS 2,1; PRINTAT @3,0; TAB @2; SAVEAT; MES 31; BACKAT
	defb 032h,09ah,001h,032h,099h,001h,0e3h,09ah,000h,0f6h,099h,04dh,020h,063h,004h,006h	; 5014
	defb 04dh,021h,061h,07dh,002h,099h,07dh,003h,09ah,00fh,08fh,007h,00fh,091h,005h,032h	; 5024
	defb 003h,001h,032h,002h,001h,0e3h,003h,000h,0f6h,002h,061h,04dh,01fh,062h,0ffh	; 5034

; ----- proceso 41: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_41:
; _ _
	defb 0ffh,0ffh,0c0h,04fh	; 5043
; _ _
	defb 0ffh,0ffh,0e3h,04fh	; 5047
; _ _
	defb 0ffh,0ffh,0ech,04fh	; 504b
; _ _
	defb 0ffh,0ffh,0eeh,04fh	; 504f
; _ _
	defb 0ffh,0ffh,000h,050h	; 5053
; _ _
	defb 0ffh,0ffh,00ch,050h	; 5057
; _ _
	defb 0ffh,0ffh,014h,050h	; 505b
; fin del proceso 41
	defb 000h,000h	; 505f
; 42, _ _: WINDOW 6; PAPER 7; INK 1; PRINTAT 0,0; LET 121,9
	defb 04eh,006h,041h,007h,042h,001h,063h,000h,000h,033h,079h,009h,0ffh	; 5061
; 42, _ _: MES 30; SAVEAT; MINUS 121,1; NOTZERO 121; SKIP 255
	defb 04dh,01eh,061h,032h,079h,001h,00ch,079h,074h,0ffh,0ffh	; 506e
; 42, _ _: PRINTAT 4,6; MES 33
	defb 063h,004h,006h,04dh,021h,0ffh	; 5079

; ----- proceso 42: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_42:
; _ _
	defb 0ffh,0ffh,061h,050h	; 507f
; _ _
	defb 0ffh,0ffh,06eh,050h	; 5083
; _ _
	defb 0ffh,0ffh,079h,050h	; 5087
; fin del proceso 42
	defb 000h,000h	; 508b
; 43, _ _: SAVEAT; LET 2,3; MES 1; MES 1; MES 1; BACKAT
	defb 061h,033h,002h,003h,04dh,001h,04dh,001h,04dh,001h,062h,0ffh	; 508d
; 43, _ _: PROCESS 45; GT 60,9; SKIP 255
	defb 04bh,02dh,00eh,03ch,009h,074h,0ffh,0ffh	; 5099
; 43, _ _: COPYFF 60,157; PRINT 157; ZERO 157; SAVEAT
	defb 07dh,03ch,09dh,035h,09dh,00bh,09dh,061h,0ffh	; 50a1
; 43, _ _: BACKAT
	defb 062h,0ffh	; 50aa
; 43, _ _: PROCESS 45; EQ 60,13; SKIP 6
	defb 04bh,02dh,00dh,03ch,00dh,074h,006h,0ffh	; 50ac
; 43, _ _: GT 60,9; SKIP 254
	defb 00eh,03ch,009h,074h,0feh,0ffh	; 50b4
; 43, _ _: PROCESS 44; ADD 60,157; PRINT 157; ZERO 157; SAVEAT
	defb 04bh,02ch,047h,03ch,09dh,035h,09dh,00bh,09dh,061h,0ffh	; 50ba
; 43, _ _: BACKAT
	defb 062h,0ffh	; 50c5
; 43, _ _: PROCESS 45; EQ 60,13; SKIP 2
	defb 04bh,02dh,00dh,03ch,00dh,074h,002h,0ffh	; 50c7
; 43, _ _: GT 60,9; SKIP 254
	defb 00eh,03ch,009h,074h,0feh,0ffh	; 50cf
; 43, _ _: PROCESS 44; ADD 60,157
	defb 04bh,02ch,047h,03ch,09dh,0ffh	; 50d5
; 43, _ _: GT 157,200; MES 14; EXTERN 6,0; PAUSE 17; BACKAT; SPACE; SPACE; SPACE; PAUSE 17; BACKAT; MINUS 2,1; NOTZERO 2; SKIP 255
	defb 00eh,09dh,0c8h,04dh,00eh,03dh,006h,000h,023h,011h,062h,039h,039h,039h,023h,011h	; 50db
	defb 062h,032h,002h,001h,00ch,002h,074h,0ffh,0ffh	; 50eb
; 43, _ _: GT 157,200; REDO
	defb 00eh,09dh,0c8h,06ch,0ffh	; 50f4
; 43, _ _: NOTZERO 157; PRINT 157
	defb 00ch,09dh,035h,09dh,0ffh	; 50f9
; 43, _ _: SPACE; SPACE; EXTERN 7,0
	defb 039h,039h,03dh,007h,000h,0ffh	; 50fe

; ----- proceso 43: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_43:
; _ _
	defb 0ffh,0ffh,08dh,050h	; 5104
; _ _
	defb 0ffh,0ffh,099h,050h	; 5108
; _ _
	defb 0ffh,0ffh,0a1h,050h	; 510c
; _ _
	defb 0ffh,0ffh,0aah,050h	; 5110
; _ _
	defb 0ffh,0ffh,0ach,050h	; 5114
; _ _
	defb 0ffh,0ffh,0b4h,050h	; 5118
; _ _
	defb 0ffh,0ffh,0bah,050h	; 511c
; _ _
	defb 0ffh,0ffh,0c5h,050h	; 5120
; _ _
	defb 0ffh,0ffh,0c7h,050h	; 5124
; _ _
	defb 0ffh,0ffh,0cfh,050h	; 5128
; _ _
	defb 0ffh,0ffh,0d5h,050h	; 512c
; _ _
	defb 0ffh,0ffh,0dbh,050h	; 5130
; _ _
	defb 0ffh,0ffh,0f4h,050h	; 5134
; _ _
	defb 0ffh,0ffh,0f9h,050h	; 5138
; _ _
	defb 0ffh,0ffh,0feh,050h	; 513c
; fin del proceso 43
	defb 000h,000h	; 5140
; 44, _ _: COPYFF 157,61; ADD 157,157; ADD 157,157; ADD 157,157; ADD 61,157; ADD 61,157
	defb 07dh,09dh,03dh,047h,09dh,09dh,047h,09dh,09dh,047h,09dh,09dh,047h,03dh,09dh,047h	; 5142
	defb 03dh,09dh,0ffh	; 5152

; ----- proceso 44: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_44:
; _ _
	defb 0ffh,0ffh,042h,051h	; 5155
; fin del proceso 44
	defb 000h,000h	; 5159
; 45, _ _: CLEAR 60; INKEY
	defb 030h,03ch,06fh,0ffh	; 515b
; 45, _ _: EQ 60,13; DONE
	defb 00dh,03ch,00dh,016h,0ffh	; 515f
; 45, _ _: GT 60,47; LT 60,58; MINUS 60,48; DONE
	defb 00eh,03ch,02fh,00fh,03ch,03ah,032h,03ch,030h,016h,0ffh	; 5164
; 45, _ _: REDO
	defb 06ch,0ffh	; 516f

; ----- proceso 45: verbo, nombre y donde estan sus ordenes -----
DATA_proceso_45:
; _ _
	defb 0ffh,0ffh,05bh,051h	; 5171
; _ _
	defb 0ffh,0ffh,05fh,051h	; 5175
; _ _
	defb 0ffh,0ffh,064h,051h	; 5179
; _ _
	defb 0ffh,0ffh,06fh,051h	; 517d
; fin del proceso 45
	defb 000h,000h	; 5181

; ===== LOS PROCESOS =====
DATA_procesos:
; donde empieza cada uno
	defw 03917h,03963h,03997h,039ceh,039feh,03a81h,03afeh,03b26h	; 5183
	defw 03b52h,03b67h,03b97h,03bb6h,03c04h,03c7dh,03d91h,03e71h	; 5193
	defw 03eb3h,03ee6h,03effh,03f59h,04256h,044fbh,045a3h,045c7h	; 51a3
	defw 0460dh,047d2h,0485bh,048f9h,04924h,0495fh,04996h,049c4h	; 51b3
	defw 04a68h,04bcah,04c6bh,04c89h,04cb7h,04db2h,04e26h,04f0bh	; 51c3
	defw 04fa2h,05043h,0507fh,05104h,05155h,05171h	; 51d3
