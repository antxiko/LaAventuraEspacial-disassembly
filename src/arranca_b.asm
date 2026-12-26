; ==========================================================================
; LA AVENTURA ESPACIAL - MSX (Dinamic) - lleva los dibujos y el interprete a su sitio y arranca (segunda parte)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0b87f


; ----------------------------------------------------------------------
; DATOS sobra_antes: Un byte que no se copia
;   0xb87f..0xb880  (1 bytes)
DATA_sobra_antes:
	defb 0beh	; b87f

; ======================================================================
; CODIGO 0xb880..0xb8c8  (72 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El final del ultimo fichero: BLOAD lo arranca, lleva los dibujos a su sitio y salta a un trozo suyo copiado en 0xF41F, fuera de lo que se va a pisar.
; ----------------------------------------------------------------------
arranca_b:
	di			;b880
	ld a,(0e03fh)		;b881   ; las ranuras con toda la RAM (0xE03F)
	out (0a8h),a		;b884
	ld a,(0e03eh)		;b886   ; y las subranuras (0xE03E)
	ld (0ffffh),a		;b889
	ld hl,084d0h		;b88c   ; donde ha cargado
	ld de,084a9h		;b88f   ; los dibujos acaban justo en 0xAFFF
	ld bc,02b57h		;b892   ; cuanto
	ldir		;b895   ; copia 11095 bytes
	ld hl,lo_ultimo		;b897   ; lo que queda por hacer
	ld de,0f41fh		;b89a   ; a la zona de trabajo del BASIC, que ya no hace falta
	ld bc,00023h		;b89d   ; treinta y cinco bytes
	ldir		;b8a0   ; copia 35 bytes
	jp 0f41fh		;b8a2   ; BIOS KBUF - Crunch buffer; translated into intermediate language from BUF.
lo_ultimo:		; Se ejecuta en 0xF41F: el interprete, a 0xB000
	ld hl,057d4h		;b8a5   ; donde lo dejo aparta_b
	ld de,0b000h		;b8a8
	ld bc,02167h		;b8ab   ; cuanto
	ldir		;b8ae   ; copia 8551 bytes
	ld a,(0e03fh)		;b8b0   ; la configuracion de toda la RAM
	ld (0b009h),a		;b8b3   ; para el interprete
	ld a,(0e040h)		;b8b6   ; la del BASIC
	ld (0b008h),a		;b8b9   ; tambien
	ld sp,0dc00h		;b8bc   ; la pila
	ld hl,00000h		;b8bf   ; hl a cero, y tres nop
	nop			;b8c2
	nop			;b8c3
	nop			;b8c4
	jp 0b000h		;b8c5   ; y a empezar

; ----------------------------------------------------------------------
; DATOS sobra: Un byte de mas
;   0xb8c8..0xb8c9  (1 bytes)
DATA_sobra:
	defb 013h	; b8c8
