; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - aparta el interprete detras de la base de datos (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a637


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xa637..0xa638  (1 bytes)
DATA_sobra_antes:
	defb 091h	; a637

; ======================================================================
; CODIGO 0xa638..0xa662  (42 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del fichero: BLOAD lo arranca. El interprete se ejecuta en 0xB000, pero alli va a cargar el fichero siguiente, asi que de momento se guarda
; detras de la base de datos.
; ----------------------------------------------------------------------
aparta_b:		; El interprete, a 0x57D4
	di			;a638
	ld a,(0e03fh)		;a639   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;a63c
	ld a,(0e03eh)		;a63e   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;a641
	ld a,(0e042h)		;a644   ; lo que ha dicho prueba_ram
	cp 00bh		;a647   ; hay RAM en la direccion 0?
	jr z,lo_copia		;a649
	ld hl,00000h		;a64b   ; no: dos nop
	ld (0a4f5h),hl		;a64e   ; en vez del IM 2 del interprete (0xD025), que aqui esta en 0xA4F5
lo_copia:
	ld hl,084d0h		;a651   ; donde ha cargado
	ld de,057d4h		;a654   ; donde se guarda
	ld bc,02167h		;a657   ; cuanto
	ldir		;a65a   ; copia 8551 bytes
	ld a,(0e040h)		;a65c   ; las ranuras del BASIC (0xE040)
	out (0a8h),a		;a65f
	ret			;a661

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xa662..0xa663  (1 bytes)
DATA_sobra:
	defb 003h	; a662
