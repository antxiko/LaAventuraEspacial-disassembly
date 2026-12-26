; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - lleva la base de datos a su sitio (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dba3


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xdba3..0xdba4  (1 bytes)
DATA_sobra_antes:
	defb 067h	; dba3

; ======================================================================
; CODIGO 0xdba4..0xdbc2  (30 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca, y lleva a su sitio lo que se acaba de cargar.
; ----------------------------------------------------------------------
sube_datos_b:		; La base de datos, a 0x0100
	di			;dba4
	ld a,(0e03fh)		;dba5   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;dba8
	ld a,(0e03eh)		;dbaa   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;dbad
	ld hl,084d0h		;dbb0   ; donde ha cargado
	ld de,00100h		;dbb3   ; donde va
	ld bc,056d3h		;dbb6   ; cuanto: llega justo al final que dice la cabecera (0x57D3)
	ldir		;dbb9   ; copia 22227 bytes
	ld a,(0e040h)		;dbbb   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;dbbe
	ei			;dbc0
	ret			;dbc1

; ----------------------------------------------------------------------
; DATOS sobra: Lo que sobra
;   0xdbc2..0xdbc4  (2 bytes)
DATA_sobra:
	defb 006h,0b5h	; dbc2
