; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - comprueba que hay RAM en la direccion 0
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x09000


; ======================================================================
; CODIGO 0x9000..0x9030  (48 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== HAY RAM EN LA DIRECCION 0? =====
; El tercer fichero. Pone toda la RAM como la ha dejado apuntada el primero, escribe un byte en la direccion 0 y lo lee. Deja un 11 en 0xE042 si esta
; ahi, y un 10 si no. Con un 10, el fichero siguiente le quita al interprete el IM 2, y con el las interrupciones propias y el sonido.
; ----------------------------------------------------------------------
prueba_ram:
	di			;9000
	ld a,(0e041h)		;9001   ; las subranuras, como estaban al encender el cargador
	ld (0ffffh),a		;9004
	ld a,(0e03fh)		;9007   ; toda la RAM
	out (0a8h),a		;900a
	ld a,0d6h		;900c   ; un byte cualquiera
	ld (00000h),a		;900e
	ld a,(00000h)		;9011   ; ha quedado?
	cp 0d6h		;9014
	jr z,si_hay		;9016
	ld a,00ah		;9018   ; no: un 10
	ld (0e042h),a		;901a
	ld a,(0e040h)		;901d   ; las ranuras del BASIC
	out (0a8h),a		;9020
	ei			;9022
	ret			;9023
si_hay:
	ld a,00bh		;9024   ; si: un 11
	ld (0e042h),a		;9026
	ld a,(0e040h)		;9029   ; las ranuras del BASIC
	out (0a8h),a		;902c
	ei			;902e
	ret			;902f

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0x9030..0x9031  (1 bytes)
DATA_sobra:
	defb 079h	; 9030
