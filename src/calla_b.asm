; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - dos rutinas para callar el sonido, dentro de la base de datos (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x03f51


; ======================================================================
; CODIGO 0x3f51..0x3f5c  (11 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Dos rutinas de cinco bytes, detras de la tabla de donde empieza cada objeto. Las llama la orden CALL en el proceso 29, el de la nieve de la pantallita.
; ----------------------------------------------------------------------
suena:		; Pone un nop en 0x013D: la rutina de sonido vuelve a funcionar
	xor a			;3f51
	ld (0013dh),a		;3f52
	ret			;3f55
calla:		; Pone un ret (0xC9): se queda callada, y el juego escribe en el PSG por su cuenta con SFX
	ld a,0c9h		;3f56
	ld (0013dh),a		;3f58
	ret			;3f5b
