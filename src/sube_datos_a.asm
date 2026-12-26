; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - lleva la base de datos a su sitio (primera parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d5af


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xd5af..0xd5b0  (1 bytes)
DATA_sobra_antes:
	defb 000h	; d5af

; ======================================================================
; CODIGO 0xd5b0..0xd5ce  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_a:		; La base de datos, a 0x0100
	di			;d5b0
	ld a,(0e03fh)		;d5b1   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;d5b4
	ld a,(0e03eh)		;d5b6   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;d5b9
	ld hl,084d0h		;d5bc   ; donde ha cargado
	ld de,00100h		;d5bf   ; donde va
	ld bc,050dfh		;d5c2   ; cuanto: llega justo al final que dice la cabecera (0x51DF)
	ldir		;d5c5   ; copia 20703 bytes
	ld a,(0e040h)		;d5c7   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;d5ca
	ei			;d5cc
	ret			;d5cd

; ----------------------------------------------------------------------
; DATOS sobra: Lo que sobra
;   0xd5ce..0xd5cf  (1 bytes)
DATA_sobra:
	defb 000h	; d5ce
