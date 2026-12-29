; ==========================================================================
; DESPERADO - MSX (Topo Soft) - la fase 4, el rio
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0acf8


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
lb453h:	equ 0x0b453

; ======================================================================
; CODIGO 0xacf8..0xad0d  (21 bytes)
; ======================================================================


enemigo_1:		; Tipo 1
	jp anda_y_dispara		;acf8   ; va en linea recta, se para, tira cinco veces y se marcha
enemigo_2:		; Tipo 2
	jp baja_sin_parar		;acfb   ; dos puntos hacia abajo en cada imagen, sin tirar
enemigo_3:		; Tipo 3
	jp cambia_de_idea		;acfe   ; cada siete imagenes elige que hace
entrada_azar:		; Con el jefe fuera, salen al azar
	jp sale_uno_al_azar		;ad01   ; con el jefe en pantalla siguen saliendo enemigos
entrada_lista:		; La lista de los que salen
	jp sale_el_de_la_lista		;ad04   ; cuando pasan las imagenes que dice, mete el siguiente
entrada_muertos:		; Los muertos
	jp pinta_los_muertos		;ad07   ; los cuatro huecos, cinco imagenes cada uno
entrada_jefe:		; El jefe
	jp mueve_al_jefe		;ad0a   ; quince imagenes cada cosa que hace, al azar

; ----------------------------------------------------------------------
; DATOS ret_suelto_1: Un RET que no se usa
;   0xad0d..0xad0e  (1 bytes)
DATA_ret_suelto_1:
	defb 0c9h	; ad0d

; ======================================================================
; CODIGO 0xad0e..0xadec  (222 bytes)
; ======================================================================


anda_y_dispara:		; Va en linea recta, se para, tira cinco veces y se marcha
	ld a,(ix+001h)		;ad0e   ; X
	ld (0901ch),a		;ad11   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;ad14   ; Y
	ld (0901dh),a		;ad17   ; guarda la Y de lo que se pinta
	ld a,(ix+00ah)		;ad1a   ; si esta andando
	and a			;ad1d   ; es cero? (si esta andando)
	jr z,esta_parado		;ad1e   ; si: cuenta hasta el tiro siguiente
	ld a,(ix+009h)		;ad20   ; lo que tarda en pararse
	cp 0ffh		;ad23   ; es 0xFF? (lo que tarda en pararse)
	jr z,sigue_andando		;ad25   ; si: un paso mas
	dec a			;ad27   ; lo que tarda en pararse - 1
	ld (ix+009h),a		;ad28   ; guarda lo que tarda en pararse
	jr z,se_para		;ad2b   ; si: coge la velocidad con la que se ira
sigue_andando:		; Un paso mas
	ld a,(ix+001h)		;ad2d   ; X
	add a,(ix+003h)		;ad30   ; velocidad en X
	ld (ix+001h),a		;ad33   ; guarda X
	ld a,(ix+002h)		;ad36   ; Y
	add a,(ix+004h)		;ad39   ; velocidad en Y
	ld (ix+002h),a		;ad3c   ; guarda Y
	jr coloca_y_pinta_A		;ad3f   ; choques, limites y el dibujo que toca
se_para:		; Coge la velocidad con la que se ira
	ld (ix+00ah),000h		;ad41   ; si esta andando, a cero
	ld a,(ix+005h)		;ad45   ; velocidad en X para irse
	ld (ix+003h),a		;ad48   ; guarda velocidad en X
	ld a,(ix+006h)		;ad4b   ; velocidad en Y para irse
	ld (ix+004h),a		;ad4e   ; guarda velocidad en Y
	jr coloca_y_pinta_A		;ad51   ; choques, limites y el dibujo que toca
esta_parado:		; Cuenta hasta el tiro siguiente
	ld a,(ix+00bh)		;ad53   ; lo que falta para tirar
	dec a			;ad56   ; lo que falta para tirar - 1
	ld (ix+00bh),a		;ad57   ; guarda lo que falta para tirar
	jr nz,coloca_y_pinta_A		;ad5a   ; no: choques, limites y el dibujo que toca
	ld a,(ix+00ch)		;ad5c   ; cada cuanto tira
	ld (ix+00bh),a		;ad5f   ; guarda lo que falta para tirar
	ld h,004h		;ad62
	ld l,004h		;ad64
	ld (09021h),hl		;ad66   ; guarda la velocidad del disparo
	ld a,014h		;ad69   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;ad6b   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,005h		;ad6e
	push ix		;ad70   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;ad72   ; busca un hueco y pone un disparo de la clase A
	ld (ix+004h),004h		;ad75   ; velocidad en Y: 4
	pop ix		;ad79   ; IX otra vez: los tiros que le quedan
	ld a,(ix+007h)		;ad7b   ; los tiros que le quedan
	dec a			;ad7e   ; los tiros que le quedan - 1
	ld (ix+007h),a		;ad7f   ; guarda los tiros que le quedan
	jr nz,coloca_y_pinta_A		;ad82   ; no: choques, limites y el dibujo que toca
	ld (ix+00ah),001h		;ad84   ; si esta andando: 1
	ld (ix+009h),0ffh		;ad88   ; lo que tarda en pararse: 0xFF
	jr coloca_y_pinta_A		;ad8c   ; choques, limites y el dibujo que toca
coloca_y_pinta_A:		; Choques, limites y el dibujo que toca
	ld a,(ix+001h)		;ad8e   ; X
	ld (09018h),a		;ad91   ; guarda la X nueva
	ld a,(ix+002h)		;ad94   ; Y
	ld (09019h),a		;ad97   ; guarda la Y nueva
	call 09eb0h		;ad9a   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;ad9d   ; tipo
	and a			;ada0   ; es cero? (tipo)
	ret z			;ada1   ; sale de coloca_y_pinta_A si es cero: tipo
	call 092d6h		;ada2   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;ada5   ; la X nueva
	ld (ix+001h),l		;ada8   ; guarda X
	ld (ix+002h),h		;adab   ; guarda Y
	ld a,l			;adae   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;adaf   ; guarda la X de lo que se pinta
	ld a,h			;adb2   ; la X nueva, byte alto, a A
	ld (0901dh),a		;adb3   ; guarda la Y de lo que se pinta
	ld a,(ix+008h)		;adb6   ; que dibujo lleva
	inc a			;adb9   ; que dibujo lleva + 1
	and 003h		;adba   ; que dibujo lleva: solo los bits de 3
	ld (ix+008h),a		;adbc   ; guarda que dibujo lleva
	inc a			;adbf   ; que dibujo lleva + 1
	ld hl,0adeah		;adc0
coloca_y_pinta_A_1:
	inc hl			;adc3   ; HL al byte siguiente, para la proxima
	inc hl			;adc4   ; HL al byte siguiente, que es el que toca
	dec a			;adc5   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_A_1		;adc6   ; no: atras, a 0xADC3
	ld a,(hl)			;adc8   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;adc9   ; guarda el dibujo que toca
	inc hl			;adcc   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;adcd   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;adce   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;add1   ; sus sprites
	ld (09023h),a		;add4   ; guarda el primer sprite de la figura
	ld a,006h		;add7   ; 6, para el primer color
	ld (09024h),a		;add9   ; guarda el primer color
	ld a,001h		;addc   ; 1, para el segundo color
	ld (09025h),a		;adde   ; guarda el segundo color
	ld a,007h		;ade1   ; 7, para el tercer color
	ld (09026h),a		;ade3   ; guarda el tercer color
	ld (09027h),a		;ade6   ; guarda el cuarto color
	jp 09c04h		;ade9   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_2: Donde esta cada dibujo, y sus colores si los lleva
;   0xadec..0xadf4  (8 bytes)
DATA_dibujos_2:
	defb 0e5h,0efh,065h,0f0h,0e5h,0f0h,065h,0f0h	; adec  ..e...e.

; ======================================================================
; CODIGO 0xadf4..0xae6f  (123 bytes)
; ======================================================================


baja_sin_parar:		; Dos puntos hacia abajo en cada imagen, sin tirar
	ld a,(ix+001h)		;adf4   ; X
	ld (0901ch),a		;adf7   ; guarda la X de lo que se pinta
	ld l,a			;adfa   ; X, a L
	ld a,(ix+002h)		;adfb   ; Y
	ld (0901dh),a		;adfe   ; guarda la Y de lo que se pinta
	add a,002h		;ae01   ; Y + 2
	ld (ix+002h),a		;ae03   ; guarda Y
	ld (09019h),a		;ae06   ; guarda la Y nueva
	ld a,l			;ae09   ; X, a A
	ld (09018h),a		;ae0a   ; guarda la X nueva
	call 09eb0h		;ae0d   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;ae10   ; tipo
	and a			;ae13   ; es cero? (tipo)
	ret z			;ae14   ; sale de baja_sin_parar si es cero: tipo
	call 092d6h		;ae15   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;ae18   ; la X nueva
	ld (ix+001h),l		;ae1b   ; guarda X
	ld (ix+002h),h		;ae1e   ; guarda Y
	ld a,l			;ae21   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;ae22   ; guarda la X de lo que se pinta
	ld a,h			;ae25   ; la X nueva, byte alto, a A
	ld (0901dh),a		;ae26   ; guarda la Y de lo que se pinta
	ld a,(09017h)		;ae29   ; la Y del protagonista
	sub 028h		;ae2c   ; la Y del protagonista - 0x28
	cp h			;ae2e   ; la Y del protagonista, contra la X nueva, byte alto
	jr nc,canoa_lejos		;ae2f   ; no: un dibujo cuando esta mas arriba o mas abajo
	add a,03ch		;ae31   ; la Y del protagonista + 0x3C
	cp h			;ae33   ; la Y del protagonista, contra la X nueva, byte alto
	jr c,canoa_lejos		;ae34   ; si: un dibujo cuando esta mas arriba o mas abajo
	ld hl,0ae71h		;ae36
	jr canoa_cerca		;ae39   ; otro cuando esta a la altura del protagonista
canoa_lejos:		; Un dibujo cuando esta mas arriba o mas abajo
	ld hl,0ae6dh		;ae3b
canoa_cerca:		; Otro cuando esta a la altura del protagonista
	ld a,(ix+008h)		;ae3e   ; que dibujo lleva
	inc a			;ae41   ; que dibujo lleva + 1
	and 001h		;ae42   ; que dibujo lleva: solo los bits de 1
	ld (ix+008h),a		;ae44   ; guarda que dibujo lleva
	inc a			;ae47   ; que dibujo lleva + 1
canoa_cerca_1:
	inc hl			;ae48   ; HL al byte siguiente, para la proxima
	inc hl			;ae49   ; HL al byte siguiente, que es el que toca
	dec a			;ae4a   ; que dibujo lleva - 1
	jr nz,canoa_cerca_1		;ae4b   ; no: atras, a 0xAE48
	ld a,(hl)			;ae4d   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;ae4e   ; guarda el dibujo que toca
	inc hl			;ae51   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;ae52   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;ae53   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;ae56   ; sus sprites
	ld (09023h),a		;ae59   ; guarda el primer sprite de la figura
	ld a,001h		;ae5c   ; 1, para el primer color
	ld (09024h),a		;ae5e   ; guarda el primer color
	ld (09025h),a		;ae61   ; guarda el segundo color
	ld a,007h		;ae64   ; 7, para el tercer color
	ld (09026h),a		;ae66   ; guarda el tercer color
	ld (09027h),a		;ae69   ; guarda el cuarto color
	jp 09c04h		;ae6c   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_3: Donde esta cada dibujo, y sus colores si los lleva
;   0xae6f..0xae77  (8 bytes)
DATA_dibujos_3:
	defb 0e5h,0ech,065h,0edh,0e5h,0edh,065h,0eeh	; ae6f  ..e...e.

; ======================================================================
; CODIGO 0xae77..0xb287  (1040 bytes)
; ======================================================================


sale_uno_al_azar:		; Con el jefe en pantalla siguen saliendo enemigos
	ld hl,(09010h)		;ae77   ; la lista de los enemigos que salen
	ld a,(hl)			;ae7a   ; lee la lista de los enemigos que salen
	inc a			;ae7b   ; la lista de los enemigos que salen + 1
	ret nz			;ae7c   ; sale de sale_uno_al_azar si no es cero
	ld a,(09013h)		;ae7d   ; la cuenta hasta el enemigo siguiente
	inc a			;ae80   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;ae81   ; guarda la cuenta hasta el enemigo siguiente
	cp 00ah		;ae84   ; la cuenta hasta el enemigo siguiente: 0x0A?
	ret c			;ae86   ; sale de sale_uno_al_azar si es menor
	xor a			;ae87   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;ae88   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;ae8b   ; los enemigos
	ld b,006h		;ae8f   ; 6 vueltas
sale_uno_al_azar_1:
	ld a,(ix+000h)		;ae91   ; tipo
	and a			;ae94   ; es cero? (tipo)
	jr z,elige_su_tipo		;ae95   ; si: de tres
	ld de,0000eh		;ae97   ; 14: para sumarlo
	add ix,de		;ae9a   ; IX, 14 mas: a lo que sigue
	djnz sale_uno_al_azar_1		;ae9c   ; repite desde 0xAE91, 6 vueltas: tipo
	ret			;ae9e   ; fin de sale_uno_al_azar
elige_su_tipo:		; De tres
	ld a,r		;ae9f   ; un numero al azar: el registro R
	and 003h		;aea1   ; un numero al azar: solo los bits de 3
	ld (ix+000h),a		;aea3   ; guarda tipo
	cp 001h		;aea6   ; un numero al azar: 1?
	jr z,nace_A		;aea8   ; si: ficha del que se para y tira
	cp 002h		;aeaa   ; un numero al azar: 2?
	jr z,nace_C		;aeac   ; si: ficha del tercero
	cp 003h		;aeae   ; un numero al azar: 3?
	jr z,nace_B		;aeb0   ; si: ficha del que cambia de idea
	ret			;aeb2   ; fin de elige_su_tipo
nace_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;aeb3   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;aeb7   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;aebb   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;aebf   ; si esta andando: 1
	ld (ix+00bh),00ah		;aec3   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;aec7   ; cada cuanto tira: 0x0A
	call sitio_al_azar		;aecb   ; de cuatro sitios
	ld (ix+001h),b		;aece   ; guarda X
	ld (ix+002h),c		;aed1   ; guarda Y
	ld (ix+003h),d		;aed4   ; guarda velocidad en X
	ld (ix+004h),e		;aed7   ; guarda velocidad en Y
	ld (ix+005h),h		;aeda   ; guarda velocidad en X para irse
	ld (ix+006h),l		;aedd   ; guarda velocidad en Y para irse
	jp 095beh		;aee0   ; uno de los cuatro grupos libres
nace_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;aee3   ; lo que hace: 1
	ld (ix+004h),00fh		;aee7   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;aeeb   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;aeef   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;aef3
	ld (ix+00ch),000h		;aef7   ; hacia donde mira, a cero
	call sitio_al_azar		;aefb   ; de cuatro sitios
	ld (ix+001h),b		;aefe   ; guarda X
	ld (ix+002h),c		;af01   ; guarda Y
	ld (ix+006h),h		;af04   ; guarda velocidad en X para irse
	ld (ix+007h),l		;af07   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;af0a   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;af0d   ; guarda velocidad en Y al entrar
	jp 095beh		;af10   ; uno de los cuatro grupos libres
nace_C:		; Ficha del tercero
	ld (ix+007h),001h		;af13   ; dato 7 de la ficha, segun el tipo: 1
	ld (ix+008h),014h		;af17   ; dato 8 de la ficha, segun el tipo: 0x14
	ld (ix+009h),005h		;af1b   ; dato 9 de la ficha, segun el tipo: 5
	ld (ix+00ah),00ah		;af1f   ; dato 10 de la ficha, segun el tipo: 0x0A
	ld (ix+00bh),000h		;af23   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;af27   ; dato 12 de la ficha, segun el tipo, a cero
	call sitio_al_azar		;af2b   ; de cuatro sitios
	ld (ix+001h),b		;af2e   ; guarda X
	ld (ix+002h),c		;af31   ; guarda Y
	ld (ix+003h),d		;af34   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;af37   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;af3a   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;af3d   ; guarda dato 6 de la ficha, segun el tipo
	jp 095beh		;af40   ; uno de los cuatro grupos libres
sitio_al_azar:		; De cuatro sitios
	ld a,r		;af43   ; un numero al azar: el registro R
	and 006h		;af45   ; un numero al azar: solo los bits de 6
	ld h,000h		;af47
	ld l,a			;af49   ; un numero al azar, a L
	ld de,0b2a7h		;af4a   ; 19801 menos, al sumarlo
	add hl,de			;af4d   ; HL + 19801 menos, al sumarlo
	inc hl			;af4e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;af4f   ; lee el byte que toca
	dec hl			;af50   ; HL, al byte de antes de 19801 menos, al sumarlo
	cp 001h		;af51   ; 19801 menos, al sumarlo: 1?
	jr z,sale_por_la_derecha		;af53   ; si: B, C el sitio
	cp 002h		;af55   ; 19801 menos, al sumarlo: 2?
	jr z,sale_por_la_izquierda		;af57   ; si: B, C el sitio
	cp 003h		;af59   ; 19801 menos, al sumarlo: 3?
	jr z,sale_por_abajo		;af5b   ; si: B, C el sitio
	cp 004h		;af5d   ; 19801 menos, al sumarlo: 4?
	jr z,sale_por_arriba		;af5f   ; si: B, C el sitio
	ret			;af61   ; fin de sitio_al_azar
sale_por_la_derecha:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;af62   ; lee el byte que toca: 162 vueltas
	ld b,0a2h		;af63   ; 162 vueltas
	ld c,a			;af65   ; 19801 menos, al sumarlo, a C
	ld d,0feh		;af66
	ld e,000h		;af68
	ld h,002h		;af6a
	ld l,000h		;af6c
	ret			;af6e   ; fin de sale_por_la_derecha
sale_por_la_izquierda:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;af6f   ; lee el byte que toca: 236 vueltas
	ld b,0ech		;af70   ; 236 vueltas
	ld c,a			;af72   ; 19801 menos, al sumarlo, a C
	ld d,002h		;af73
	ld e,000h		;af75
	ld h,0feh		;af77
	ld l,000h		;af79
	ret			;af7b   ; fin de sale_por_la_izquierda
sale_por_abajo:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;af7c   ; lee el byte que toca
	ld b,a			;af7d   ; 19801 menos, al sumarlo, a B
	ld c,0ech		;af7e
	ld d,000h		;af80
	ld e,002h		;af82
	ld h,000h		;af84
	ld l,0feh		;af86
	ret			;af88   ; fin de sale_por_abajo
sale_por_arriba:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;af89   ; lee el byte que toca
	ld b,a			;af8a   ; 19801 menos, al sumarlo, a B
	ld c,0c0h		;af8b
	ld d,000h		;af8d
	ld e,0feh		;af8f
	ld h,000h		;af91
	ld l,002h		;af93
	ret			;af95   ; fin de sale_por_arriba
sale_el_de_la_lista:		; Cuando pasan las imagenes que dice, mete el siguiente
	ld hl,(09010h)		;af96   ; la lista de los enemigos que salen
	ld a,(hl)			;af99   ; lee la lista de los enemigos que salen
	cp 0ffh		;af9a   ; es 0xFF?
	jp z,avisa_al_jefe		;af9c   ; si: se acabo la lista
	ld a,(09013h)		;af9f   ; la cuenta hasta el enemigo siguiente
	cp (hl)			;afa2   ; la cuenta hasta el enemigo siguiente, contra la lista de los enemigos que salen
	jr z,sale_el_de_la_lista_1		;afa3   ; si: adelante, a 0xAFAA: la cuenta hasta el enemigo siguiente
	inc a			;afa5   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;afa6   ; guarda la cuenta hasta el enemigo siguiente
	ret			;afa9   ; fin de sale_el_de_la_lista
sale_el_de_la_lista_1:
	xor a			;afaa   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;afab   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;afae   ; los enemigos
	ld b,006h		;afb2   ; 6 vueltas
busca_ficha_libre:		; Si no hay, se lo salta
	ld a,(ix+000h)		;afb4   ; tipo
	and a			;afb7   ; es cero? (tipo)
	jr z,mete_al_de_la_lista		;afb8   ; si: los dos bits de abajo dicen que es
	ld de,0000eh		;afba   ; 14: para sumarlo
	add ix,de		;afbd   ; IX, 14 mas: a lo que sigue
	djnz busca_ficha_libre		;afbf   ; repite desde 0xAFB4, 6 vueltas: tipo
	ld de,00003h		;afc1   ; 3: para sumarlo
	add hl,de			;afc4   ; HL + 3: para sumarlo
	ld (09010h),hl		;afc5   ; guarda la lista de los enemigos que salen
	ret			;afc8   ; fin de busca_ficha_libre
mete_al_de_la_lista:		; Los dos bits de abajo dicen que es
	inc hl			;afc9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;afca   ; lee el byte que toca
	and 003h		;afcb   ; A: solo los bits de 3
	inc a			;afcd
	ld (ix+000h),a		;afce   ; guarda tipo
	cp 001h		;afd1   ; 1?
	jp z,nace_de_la_lista_A		;afd3   ; si: ficha del que se para y tira
	cp 002h		;afd6   ; 2?
	jp z,nace_de_la_lista_C		;afd8   ; si: ficha del tercero
	cp 003h		;afdb   ; 3?
	jp z,nace_de_la_lista_B		;afdd   ; si: ficha del que cambia de idea
	cp 004h		;afe0   ; 4?
	jr z,suelta_una_estrella		;afe2   ; si: el tipo 4 es el objeto
	ret			;afe4   ; fin de mete_al_de_la_lista
suelta_una_estrella:		; El tipo 4 es el objeto
	xor a			;afe5   ; A a cero, para tipo
	ld (ix+000h),a		;afe6   ; guarda tipo
	ld a,004h		;afe9   ; 4, para que objeto hay
	ld (0902dh),a		;afeb   ; guarda que objeto hay
	inc hl			;afee   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;afef   ; lee el byte que toca: la X del objeto
	ld (0902eh),a		;aff0   ; guarda la X del objeto
	ld a,0f5h		;aff3   ; 0xF5, para la Y del objeto
	ld (0902fh),a		;aff5   ; guarda la Y del objeto
	inc hl			;aff8   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;aff9   ; guarda la lista de los enemigos que salen
	ret			;affc   ; fin de suelta_una_estrella
nace_de_la_lista_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;affd   ; lo que hace: 1
	ld (ix+004h),00fh		;b001   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;b005   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;b009   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;b00d
	ld (ix+00ch),000h		;b011   ; hacia donde mira, a cero
	push hl			;b015   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;b016   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;b019   ; guarda X
	ld (ix+002h),c		;b01c   ; guarda Y
	ld (ix+006h),h		;b01f   ; guarda velocidad en X para irse
	ld (ix+007h),l		;b022   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;b025   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;b028   ; guarda velocidad en Y al entrar
	pop hl			;b02b   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;b02c   ; HL al byte siguiente, para la proxima
	inc hl			;b02d   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;b02e   ; guarda la lista de los enemigos que salen
	jp 095beh		;b031   ; uno de los cuatro grupos libres
nace_de_la_lista_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;b034   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;b038   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;b03c   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;b040   ; si esta andando: 1
	ld (ix+00bh),00ah		;b044   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;b048   ; cada cuanto tira: 0x0A
guarda_su_ficha:		; Sitio, entrada y salida
	push hl			;b04c   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;b04d   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;b050   ; guarda X
	ld (ix+002h),c		;b053   ; guarda Y
	ld (ix+003h),d		;b056   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;b059   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;b05c   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;b05f   ; guarda dato 6 de la ficha, segun el tipo
	pop hl			;b062   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;b063   ; HL al byte siguiente, para la proxima
	inc hl			;b064   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;b065   ; guarda la lista de los enemigos que salen
	jp 095beh		;b068   ; uno de los cuatro grupos libres
nace_de_la_lista_C:		; Ficha del tercero
	ld (ix+007h),000h		;b06b   ; dato 7 de la ficha, segun el tipo, a cero
	ld (ix+008h),000h		;b06f   ; dato 8 de la ficha, segun el tipo, a cero
	ld (ix+009h),000h		;b073   ; dato 9 de la ficha, segun el tipo, a cero
	ld (ix+00ah),000h		;b077   ; dato 10 de la ficha, segun el tipo, a cero
	ld (ix+00bh),000h		;b07b   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;b07f   ; dato 12 de la ficha, segun el tipo, a cero
	jr guarda_su_ficha		;b083   ; sitio, entrada y salida
por_donde_sale:		; Los bits 4 a 6 dicen por que lado
	ld a,(hl)			;b085   ; lee el byte que toca
	bit 4,a		;b086   ; bit 4 de A?
	jr nz,por_donde_sale_4		;b088   ; si: adelante, a 0xB0BA
	bit 5,a		;b08a   ; bit 5 de A?
	jr nz,por_donde_sale_6		;b08c   ; si: adelante, a 0xB0CE
	bit 6,a		;b08e   ; bit 6 de A?
	jr nz,por_donde_sale_2		;b090   ; si: adelante, a 0xB0A6
	ld c,0c0h		;b092
	inc hl			;b094   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;b095
	ld d,000h		;b096
	ld e,0feh		;b098
	ld h,000h		;b09a
	bit 3,a		;b09c   ; bit 3 de A?
	jr z,por_donde_sale_1		;b09e   ; no: adelante, a 0xB0A3
	ld l,002h		;b0a0
	ret			;b0a2   ; fin de por_donde_sale
por_donde_sale_1:
	ld l,0feh		;b0a3
	ret			;b0a5   ; fin de por_donde_sale
por_donde_sale_2:
	ld c,0ech		;b0a6
	inc hl			;b0a8   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;b0a9
	ld d,000h		;b0aa
	ld e,002h		;b0ac
	ld h,000h		;b0ae
	bit 3,a		;b0b0   ; bit 3 de A?
	jr z,por_donde_sale_3		;b0b2   ; no: adelante, a 0xB0B7
	ld l,0feh		;b0b4
	ret			;b0b6   ; fin de por_donde_sale
por_donde_sale_3:
	ld l,002h		;b0b7
	ret			;b0b9   ; fin de por_donde_sale
por_donde_sale_4:
	ld b,0ech		;b0ba
	inc hl			;b0bc   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b0bd
	ld d,002h		;b0be
	ld e,000h		;b0c0
	ld l,000h		;b0c2
	bit 2,a		;b0c4   ; bit 2 de A?
	jr z,por_donde_sale_5		;b0c6   ; no: adelante, a 0xB0CB
	ld h,0feh		;b0c8
	ret			;b0ca   ; fin de por_donde_sale
por_donde_sale_5:
	ld h,002h		;b0cb
	ret			;b0cd   ; fin de por_donde_sale
por_donde_sale_6:
	ld b,0a2h		;b0ce
	inc hl			;b0d0   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b0d1
	ld d,0feh		;b0d2
	ld e,000h		;b0d4
	ld l,000h		;b0d6
	bit 2,a		;b0d8   ; bit 2 de A?
	jr z,por_donde_sale_7		;b0da   ; no: adelante, a 0xB0DF
	ld h,002h		;b0dc
	ret			;b0de   ; fin de por_donde_sale
por_donde_sale_7:
	ld h,0feh		;b0df
	ret			;b0e1   ; fin de por_donde_sale
avisa_al_jefe:		; Se acabo la lista: sale el jefe
	ld a,001h		;b0e2   ; 1, para si ha salido el jefe
	ld (0fd68h),a		;b0e4   ; guarda si ha salido el jefe
	ret			;b0e7   ; fin de avisa_al_jefe
mueve_al_jefe:		; Quince imagenes cada cosa que hace, al azar
	call balas_contra_el_jefe		;b0e8   ; las doce, con su caja
	ld ix,0fd68h		;b0eb   ; si ha salido el jefe
	ld a,(0fd6fh)		;b0ef   ; lo que le queda de hacerlo
	dec a			;b0f2   ; lo que le queda de hacerlo - 1
	ld (0fd6fh),a		;b0f3   ; guarda lo que le queda de hacerlo
	jr z,elige_otra_cosa		;b0f6   ; si: un numero al azar
	ld a,(0fd6eh)		;b0f8   ; lo que hace el jefe
	and a			;b0fb   ; es cero? (lo que hace el jefe)
	jp z,el_jefe_entra		;b0fc   ; si: con la velocidad que trae
	dec a			;b0ff
	jp z,el_jefe_a_la_derecha		;b100   ; si: dos puntos
	dec a			;b103
	jp z,el_jefe_a_la_derecha_1		;b104   ; si: adelante, a 0xB1CE: la X del jefe
	dec a			;b107
	jp z,el_jefe_a_la_izquierda		;b108   ; si: dos puntos
	dec a			;b10b
	jp z,el_jefe_a_la_izquierda_1		;b10c   ; si: adelante, a 0xB1EE: la X del jefe
	dec a			;b10f
	jp z,el_jefe_de_frente_a_la_derecha		;b110   ; si: dos puntos
	dec a			;b113
	jp z,el_jefe_de_frente_a_la_izquierda		;b114   ; si: dos puntos
	dec a			;b117
	jp z,el_jefe_se_para		;b118   ; si: quieto
	jp el_jefe_dispara		;b11b   ; dos balas, una de cada mano
elige_otra_cosa:		; Un numero al azar
	ld a,r		;b11e   ; un numero al azar: el registro R
	and 00fh		;b120   ; un numero al azar: solo los bits de 0x0F
	inc a			;b122   ; un numero al azar + 1
	ld (0fd6eh),a		;b123   ; guarda lo que hace el jefe
	ld a,00fh		;b126   ; 0x0F, para lo que le queda de hacerlo
	ld (0fd6fh),a		;b128   ; guarda lo que le queda de hacerlo
	ld hl,0b287h		;b12b   ; donde esta cada dibujo, y sus colores si los lleva
	jp coloca_al_jefe		;b12e   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_entra:		; Con la velocidad que trae
	ld a,(0fd6bh)		;b131   ; como entra el jefe, de lado
	ld c,a			;b134   ; como entra el jefe, de lado, a C
	ld a,(0fd69h)		;b135   ; la X del jefe
	add a,c			;b138   ; la X del jefe + como entra el jefe, de lado
	ld (0fd69h),a		;b139   ; guarda la X del jefe
	ld a,(0fd6ch)		;b13c   ; como entra el jefe, a lo alto
	ld c,a			;b13f   ; como entra el jefe, a lo alto, a C
	ld a,(0fd6ah)		;b140   ; la Y del jefe
	add a,c			;b143   ; la Y del jefe + como entra el jefe, a lo alto
	ld (0fd6ah),a		;b144   ; guarda la Y del jefe
	ld hl,0b287h		;b147   ; donde esta cada dibujo, y sus colores si los lleva
	jp dibujo_del_jefe		;b14a   ; de cuatro, el que toca
el_jefe_dispara:		; Dos balas, una de cada mano
	ld a,(0fd6fh)		;b14d   ; lo que le queda de hacerlo
	cp 001h		;b150   ; lo que le queda de hacerlo: 1?
	jr z,jefe_apunta		;b152   ; si: un dibujo
	cp 002h		;b154   ; lo que le queda de hacerlo: 2?
	jr z,jefe_se_prepara		;b156   ; si: otro dibujo
	cp 00eh		;b158   ; lo que le queda de hacerlo: 0x0E?
	jr z,jefe_se_prepara		;b15a   ; si: otro dibujo
	cp 00dh		;b15c   ; lo que le queda de hacerlo: 0x0D?
	jr z,jefe_apunta		;b15e   ; si: un dibujo
	srl a		;b160   ; lo que le queda de hacerlo: entre 2
	jr c,jefe_se_prepara		;b162   ; si: otro dibujo
	ld hl,(0901ch)		;b164   ; la X de lo que se pinta
	push hl			;b167   ; guarda HL: hace falta para otra cosa (la X de lo que se pinta)
	ld a,l			;b168   ; la X de lo que se pinta, byte bajo, a A
	sub 008h		;b169   ; la X de lo que se pinta, byte bajo - 8
	ld (0901ch),a		;b16b   ; guarda la X de lo que se pinta
	ld hl,00505h		;b16e
	ld (09021h),hl		;b171   ; guarda la velocidad del disparo
	ld a,028h		;b174   ; 0x28, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b176   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,001h		;b179
	call 09536h		;b17b   ; busca un hueco y pone un disparo de la clase A
	ld a,(0901ch)		;b17e   ; la X de lo que se pinta
	add a,010h		;b181   ; la X de lo que se pinta + 0x10
	ld (0901ch),a		;b183   ; guarda la X de lo que se pinta
	ld a,001h		;b186
	call 09536h		;b188   ; busca un hueco y pone un disparo de la clase A
	pop hl			;b18b   ; HL otra vez: la X de lo que se pinta
	ld (0901ch),hl		;b18c   ; guarda la X de lo que se pinta
	ld hl,0fca5h		;b18f
	jr pinta_al_jefe_tirando		;b192   ; solo pisa el agua
jefe_apunta:		; Un dibujo
	ld hl,0fb25h		;b194
	jr pinta_al_jefe_tirando		;b197   ; solo pisa el agua
jefe_se_prepara:		; Otro dibujo
	ld hl,0fbe5h		;b199
pinta_al_jefe_tirando:		; Solo pisa el agua
	ld (0901fh),hl		;b19c   ; guarda el dibujo que toca
	ld hl,(0901ch)		;b19f   ; la X de lo que se pinta
	ld (09018h),hl		;b1a2   ; guarda la X nueva
	ld a,01ch		;b1a5   ; 0x1C, para el color del suelo
	ld (0fd67h),a		;b1a7   ; guarda el color del suelo
	call 09b7ch		;b1aa   ; prueba el sitio nuevo
	ld a,017h		;b1ad   ; 0x17, para el color del suelo
	ld (0fd67h),a		;b1af   ; guarda el color del suelo
	ld hl,(09018h)		;b1b2   ; la X nueva
	ld (0901ch),hl		;b1b5   ; guarda la X de lo que se pinta
	ld (0fd69h),hl		;b1b8   ; guarda la X del jefe
	jp dibujo_del_jefe_2		;b1bb   ; adelante, a 0xB262: parpadea cuatro imagenes
el_jefe_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b1be   ; la X del jefe
	inc a			;b1c1   ; la X del jefe + 1
	inc a			;b1c2   ; la X del jefe + 1
	ld (0fd69h),a		;b1c3   ; guarda la X del jefe
	ld a,(0fd6ah)		;b1c6   ; la Y del jefe
	ld hl,0b295h		;b1c9
	jr coloca_al_jefe		;b1cc   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_a_la_derecha_1:
	ld a,(0fd69h)		;b1ce   ; la X del jefe
	inc a			;b1d1   ; la X del jefe + 1
	inc a			;b1d2   ; la X del jefe + 1
	ld (0fd69h),a		;b1d3   ; guarda la X del jefe
	ld a,(0fd6ah)		;b1d6   ; la Y del jefe
	ld hl,0b297h		;b1d9
	jr coloca_al_jefe		;b1dc   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b1de   ; la X del jefe
	dec a			;b1e1   ; la X del jefe - 1
	dec a			;b1e2   ; la X del jefe - 1
	ld (0fd69h),a		;b1e3   ; guarda la X del jefe
	ld a,(0fd6ah)		;b1e6   ; la Y del jefe
	ld hl,0b28fh		;b1e9
	jr coloca_al_jefe		;b1ec   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_a_la_izquierda_1:
	ld a,(0fd69h)		;b1ee   ; la X del jefe
	dec a			;b1f1   ; la X del jefe - 1
	dec a			;b1f2   ; la X del jefe - 1
	ld (0fd69h),a		;b1f3   ; guarda la X del jefe
	ld a,(0fd6ah)		;b1f6   ; la Y del jefe
	ld hl,0b28fh		;b1f9
	jr coloca_al_jefe		;b1fc   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_de_frente_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b1fe   ; la X del jefe
	inc a			;b201   ; la X del jefe + 1
	inc a			;b202   ; la X del jefe + 1
	ld (0fd69h),a		;b203   ; guarda la X del jefe
	ld hl,0b287h		;b206   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b209   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_de_frente_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b20b   ; la X del jefe
	dec a			;b20e   ; la X del jefe - 1
	dec a			;b20f   ; la X del jefe - 1
	ld (0fd69h),a		;b210   ; guarda la X del jefe
	ld hl,0b287h		;b213   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b216   ; solo pisa el agua, y sin pasar de la linea 120
el_jefe_se_para:		; Quieto
	ld hl,0b287h		;b218   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b21b   ; solo pisa el agua, y sin pasar de la linea 120
coloca_al_jefe:		; Solo pisa el agua, y sin pasar de la linea 120
	push hl			;b21d   ; guarda HL: hace falta para otra cosa (la X del jefe)
	ld hl,(0fd69h)		;b21e   ; la X del jefe
	ld (09018h),hl		;b221   ; guarda la X nueva
	ld a,078h		;b224   ; 0x78, para el limite de abajo
	ld (09b47h),a		;b226   ; guarda el limite de abajo
	ld a,01ch		;b229   ; 0x1C, para el color del suelo
	ld (0fd67h),a		;b22b   ; guarda el color del suelo
	call 09b38h		;b22e   ; recorta X e Y
	call 09b7ch		;b231   ; prueba el sitio nuevo
	ld a,017h		;b234   ; 0x17, para el color del suelo
	ld (0fd67h),a		;b236   ; guarda el color del suelo
	ld a,0a8h		;b239   ; 0xA8, para el limite de abajo
	ld (09b47h),a		;b23b   ; guarda el limite de abajo
	ld hl,(09018h)		;b23e   ; la X nueva
	ld (0fd69h),hl		;b241   ; guarda la X del jefe
	ld (0901ch),hl		;b244   ; guarda la X de lo que se pinta
	pop hl			;b247   ; HL otra vez: el paso del jefe
dibujo_del_jefe:		; De cuatro, el que toca
	dec hl			;b248   ; HL, al byte de antes de donde esta cada dibujo, y sus colores si los lleva
	dec hl			;b249   ; HL, al byte de antes de donde esta cada dibujo, y sus colores si los lleva
	ld a,(0fd6dh)		;b24a   ; el paso del jefe
	inc a			;b24d   ; el paso del jefe + 1
	and 003h		;b24e   ; el paso del jefe: solo los bits de 3
	ld (0fd6dh),a		;b250   ; guarda el paso del jefe
	inc a			;b253   ; el paso del jefe + 1
dibujo_del_jefe_1:
	inc hl			;b254   ; HL al byte siguiente, para la proxima
	inc hl			;b255   ; HL al byte siguiente, que es el que toca
	dec a			;b256   ; el paso del jefe - 1
	jr nz,dibujo_del_jefe_1		;b257   ; no: atras, a 0xB254
	ld a,(hl)			;b259   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b25a   ; guarda el dibujo que toca
	inc hl			;b25d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b25e   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b25f   ; guarda el dibujo que toca, byte alto
dibujo_del_jefe_2:
	call le_dan_al_jefe		;b262   ; parpadea cuatro imagenes
	ld b,004h		;b265
	ld c,020h		;b267
	jp 09d81h		;b269   ; con mascara, en el bufer
le_dan_al_jefe:		; Parpadea cuatro imagenes; al acabar, un golpe menos. Si le dan antes, vuelve a empezar
	ld a,(0fd73h)		;b26c   ; lo que le queda de parpadear
	and a			;b26f   ; es cero? (lo que le queda de parpadear)
	ret z			;b270   ; sale de le_dan_al_jefe si es cero: lo que le queda de parpadear
	dec a			;b271
	ld (0fd73h),a		;b272   ; guarda lo que le queda de parpadear
	call z,un_golpe_menos		;b275   ; con el quinto, muere
	rra			;b278   ; A: a la derecha: el bit 0 sale al acarreo
	ret nc			;b279   ; sale de le_dan_al_jefe si no hay acarreo: con el quinto, muere
	pop bc			;b27a   ; saca BC, que se guardo antes de llegar aqui
	ret			;b27b   ; fin de le_dan_al_jefe
un_golpe_menos:		; Con el quinto, muere
	ld a,(0fd75h)		;b27c   ; los golpes que aguanta
	dec a			;b27f   ; los golpes que aguanta - 1
	ld (0fd75h),a		;b280   ; guarda los golpes que aguanta
	jp z,0a075h		;b283   ; si: cuarenta imagenes, el cartel con sus tiros, la recompensa y la fase siguiente
	ret			;b286   ; fin de un_golpe_menos

; ----------------------------------------------------------------------
; DATOS dibujos_4: Donde esta cada dibujo, y sus colores si los lleva
;   0xb287..0xb2af  (40 bytes)
DATA_dibujos_4:
	defb 065h,0f4h,025h,0f5h,0e5h,0f5h,025h,0f5h,0a5h,0f6h,065h,0f7h,025h,0f8h,065h,0f7h	; b287  e.%...%...e.%.e.
	defb 0e5h,0f8h,0a5h,0f9h,065h,0fah,0a5h,0f9h,025h,0fbh,0e5h,0fbh,0a5h,0fch,0e5h,0fbh	; b297  ....e...%.......
	defb 088h,003h,088h,003h,060h,004h,080h,004h	; b2a7  ....`...

; ======================================================================
; CODIGO 0xb2af..0xb455  (422 bytes)
; ======================================================================


cambia_de_idea:		; Cada siete imagenes elige que hace: seguir, acercarse, huir o quedarse
	ld a,(ix+001h)		;b2af   ; X
	ld (0901ch),a		;b2b2   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b2b5   ; Y
	ld (0901dh),a		;b2b8   ; guarda la Y de lo que se pinta
	ld a,(ix+003h)		;b2bb   ; lo que hace
	cp 001h		;b2be   ; lo que hace: 1?
	jr z,entra_en_la_pantalla		;b2c0   ; si: con su velocidad de entrada, veinte pasos
	ld a,(ix+004h)		;b2c2   ; lo que le queda de hacerlo
	dec a			;b2c5   ; lo que le queda de hacerlo - 1
	ld (ix+004h),a		;b2c6   ; guarda lo que le queda de hacerlo
	jr z,elige_y_dispara		;b2c9   ; si: si venia de acercarse, tira antes
	ld a,(ix+003h)		;b2cb   ; lo que hace
	cp 000h		;b2ce   ; lo que hace: 0?
	jr z,camina_a_su_salida		;b2d0   ; si: con su velocidad de salida
	cp 001h		;b2d2   ; lo que hace: 1?
	jr z,entra_en_la_pantalla		;b2d4   ; si: con su velocidad de entrada, veinte pasos
	cp 002h		;b2d6   ; lo que hace: 2?
	jp z,se_acerca		;b2d8   ; si: hacia el protagonista
	cp 003h		;b2db   ; lo que hace: 3?
	jp z,se_aleja		;b2dd   ; si: al contrario
	cp 004h		;b2e0   ; lo que hace: 4?
	jp z,se_acerca_bajando		;b2e2   ; si: de lado hacia el, y hacia abajo
	cp 005h		;b2e5   ; lo que hace: 5?
	jp z,se_acerca_subiendo		;b2e7   ; si: de lado hacia el, y hacia arriba
	cp 006h		;b2ea   ; lo que hace: 6?
	jp z,sigue_igual		;b2ec   ; si: como al entrar
	cp 007h		;b2ef   ; lo que hace: 7?
	jp z,sube		;b2f1   ; si: dos puntos por imagen
	cp 008h		;b2f4   ; lo que hace: 8?
	jp z,no_se_mueve		;b2f6   ; si: se queda
	ret			;b2f9   ; fin de cambia_de_idea
elige_y_dispara:		; Si venia de acercarse, tira antes
	ld a,(ix+003h)		;b2fa   ; lo que hace
	cp 002h		;b2fd   ; lo que hace: 2?
	call z,tira_un_disparo		;b2ff   ; si hay hueco
	ld (ix+004h),007h		;b302   ; lo que le queda de hacerlo: 7
	ld a,(ix+005h)		;b306   ; las ideas que le quedan
	dec a			;b309   ; las ideas que le quedan - 1
	ld (ix+005h),a		;b30a   ; guarda las ideas que le quedan
	jr z,se_va_de_la_pantalla		;b30d   ; si: se le acaban las ideas
una_idea_al_azar:		; De 1 a 7
	ld a,r		;b30f   ; un numero al azar: el registro R
	and 007h		;b311   ; un numero al azar: solo los bits de 7
	jr z,una_idea_al_azar		;b313   ; si: de 1 a 7
	inc a			;b315   ; un numero al azar + 1
	ld (ix+003h),a		;b316   ; guarda lo que hace
	jp coloca_y_pinta_B		;b319   ; choques, y el dibujo segun hacia donde va
se_va_de_la_pantalla:		; Se le acaban las ideas: camina hasta salir
	ld (ix+003h),000h		;b31c   ; lo que hace, a cero
	ld (ix+004h),050h		;b320   ; lo que le queda de hacerlo: 0x50
	ld (ix+005h),005h		;b324   ; las ideas que le quedan: 5
	jp coloca_y_pinta_B		;b328   ; choques, y el dibujo segun hacia donde va
camina_a_su_salida:		; Con su velocidad de salida
	ld a,(ix+001h)		;b32b   ; X
	add a,(ix+006h)		;b32e   ; velocidad en X para irse
	ld (ix+001h),a		;b331   ; guarda X
	ld a,(ix+002h)		;b334   ; Y
	add a,(ix+007h)		;b337   ; velocidad en Y para irse
	ld (ix+002h),a		;b33a   ; guarda Y
	jp coloca_y_pinta_B		;b33d   ; choques, y el dibujo segun hacia donde va
entra_en_la_pantalla:		; Con su velocidad de entrada, veinte pasos
	ld a,(ix+001h)		;b340   ; X
	add a,(ix+008h)		;b343   ; velocidad en X al entrar, y luego el dibujo
	ld (ix+001h),a		;b346   ; guarda X
	ld a,(ix+002h)		;b349   ; Y
	add a,(ix+009h)		;b34c   ; velocidad en Y al entrar
	ld (ix+002h),a		;b34f   ; guarda Y
	ld a,(ix+00ah)		;b352   ; los pasos que le quedan para entrar
	dec a			;b355   ; los pasos que le quedan para entrar - 1
	ld (ix+00ah),a		;b356   ; guarda los pasos que le quedan para entrar
	jr z,ya_esta_dentro		;b359   ; si: Y empieza a acercarse
	jp coloca_y_pinta_B		;b35b   ; choques, y el dibujo segun hacia donde va
ya_esta_dentro:		; Y empieza a acercarse
	ld (ix+003h),002h		;b35e   ; lo que hace: 2
	jp coloca_y_pinta_B		;b362   ; choques, y el dibujo segun hacia donde va
se_acerca:		; Hacia el protagonista
	call 0924ah		;b365   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b368   ; X
	add a,d			;b36b   ; X + D
	ld (ix+001h),a		;b36c   ; guarda X
	ld a,(ix+002h)		;b36f   ; Y
	add a,e			;b372   ; Y + E
	ld (ix+002h),a		;b373   ; guarda Y
	jp coloca_y_pinta_B		;b376   ; choques, y el dibujo segun hacia donde va
se_aleja:		; Al contrario
	call 09290h		;b379   ; D y E, el paso que lo aleja
	ld a,(ix+001h)		;b37c   ; X
	add a,d			;b37f   ; X + D
	ld (ix+001h),a		;b380   ; guarda X
	ld a,(ix+002h)		;b383   ; Y
	add a,e			;b386   ; Y + E
	ld (ix+002h),a		;b387   ; guarda Y
	jr coloca_y_pinta_B		;b38a   ; choques, y el dibujo segun hacia donde va
se_acerca_bajando:		; De lado hacia el, y hacia abajo
	call 0924ah		;b38c   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b38f   ; X
	add a,d			;b392   ; X + D
	ld (ix+001h),a		;b393   ; guarda X
	ld a,(ix+002h)		;b396   ; Y
	inc a			;b399   ; Y + 1
	inc a			;b39a   ; Y + 1
	ld (ix+002h),a		;b39b   ; guarda Y
	jr coloca_y_pinta_B		;b39e   ; choques, y el dibujo segun hacia donde va
se_acerca_subiendo:		; De lado hacia el, y hacia arriba
	call 0924ah		;b3a0   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b3a3   ; X
	add a,d			;b3a6   ; X + D
	ld (ix+001h),a		;b3a7   ; guarda X
	ld a,(ix+002h)		;b3aa   ; Y
	dec a			;b3ad   ; Y - 1
	dec a			;b3ae   ; Y - 1
	ld (ix+002h),a		;b3af   ; guarda Y
	jr coloca_y_pinta_B		;b3b2   ; choques, y el dibujo segun hacia donde va
sigue_igual:		; Como al entrar
	jr entra_en_la_pantalla		;b3b4   ; con su velocidad de entrada, veinte pasos
sube:		; Dos puntos por imagen
	ld a,(ix+002h)		;b3b6   ; Y
	dec a			;b3b9   ; Y - 1
	dec a			;b3ba   ; Y - 1
	ld (ix+002h),a		;b3bb   ; guarda Y
no_se_mueve:		; Se queda
	jr coloca_y_pinta_B		;b3be   ; choques, y el dibujo segun hacia donde va
tira_un_disparo:		; Si hay hueco
	ld h,003h		;b3c0
	ld l,003h		;b3c2
	ld (09021h),hl		;b3c4   ; guarda la velocidad del disparo
	ld a,028h		;b3c7   ; 0x28, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b3c9   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,001h		;b3cc
	push ix		;b3ce   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;b3d0   ; busca un hueco y pone un disparo de la clase A
	pop ix		;b3d3   ; IX otra vez, como en 0xB3CE
	ret			;b3d5   ; fin de tira_un_disparo
coloca_y_pinta_B:		; Choques, y el dibujo segun hacia donde va
	ld a,(ix+001h)		;b3d6   ; X
	ld (09018h),a		;b3d9   ; guarda la X nueva
	ld a,(ix+002h)		;b3dc   ; Y
	ld (09019h),a		;b3df   ; guarda la Y nueva
	call 09eb0h		;b3e2   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;b3e5   ; tipo
	and a			;b3e8   ; es cero? (tipo)
	ret z			;b3e9   ; sale de coloca_y_pinta_B si es cero: tipo
	call 092d6h		;b3ea   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;b3ed   ; la X nueva
	ld (ix+001h),l		;b3f0   ; guarda X
	ld (ix+002h),h		;b3f3   ; guarda Y
	ld a,l			;b3f6   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;b3f7   ; guarda la X de lo que se pinta
	ld a,h			;b3fa   ; la X nueva, byte alto, a A
	ld (0901dh),a		;b3fb   ; guarda la Y de lo que se pinta
	call 0924ah		;b3fe   ; D y E, el paso que acerca al enemigo
	ld a,(ix+00ch)		;b401   ; hacia donde mira
	cp 001h		;b404   ; hacia donde mira: 1?
	jr z,coloca_y_pinta_B_3		;b406   ; si: adelante, a 0xB446
	cp 002h		;b408   ; hacia donde mira: 2?
	jr z,coloca_y_pinta_B_4		;b40a   ; si: adelante, a 0xB44B
	cp 003h		;b40c   ; hacia donde mira: 3?
	jr z,coloca_y_pinta_B_5		;b40e   ; si: adelante, a 0xB450
	ld hl,lb453h		;b410
coloca_y_pinta_B_1:
	ld a,(ix+008h)		;b413   ; velocidad en X al entrar, y luego el dibujo
	inc a			;b416   ; velocidad en X al entrar, y luego el dibujo + 1
	and 003h		;b417   ; velocidad en X al entrar, y luego el dibujo: solo los bits de 3
	ld (ix+008h),a		;b419   ; guarda velocidad en X al entrar, y luego el dibujo
	inc a			;b41c   ; velocidad en X al entrar, y luego el dibujo + 1
coloca_y_pinta_B_2:
	inc hl			;b41d   ; HL al byte siguiente, para la proxima
	inc hl			;b41e   ; HL al byte siguiente, que es el que toca
	dec a			;b41f   ; velocidad en X al entrar, y luego el dibujo - 1
	jr nz,coloca_y_pinta_B_2		;b420   ; no: atras, a 0xB41D
	ld a,(hl)			;b422   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b423   ; guarda el dibujo que toca
	inc hl			;b426   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b427   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b428   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;b42b   ; sus sprites
	ld (09023h),a		;b42e   ; guarda el primer sprite de la figura
	ld a,001h		;b431   ; 1, para el primer color
	ld (09024h),a		;b433   ; guarda el primer color
	ld a,001h		;b436   ; 1, para el segundo color
	ld (09025h),a		;b438   ; guarda el segundo color
	ld a,007h		;b43b   ; 7, para el tercer color
	ld (09026h),a		;b43d   ; guarda el tercer color
	ld (09027h),a		;b440   ; guarda el cuarto color
	jp 09c04h		;b443   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
coloca_y_pinta_B_3:
	ld hl,0b45bh		;b446
	jr coloca_y_pinta_B_1		;b449   ; atras, a 0xB413: velocidad en X al entrar, y luego el dibujo
coloca_y_pinta_B_4:
	ld hl,0b463h		;b44b
	jr coloca_y_pinta_B_1		;b44e   ; atras, a 0xB413: velocidad en X al entrar, y luego el dibujo
coloca_y_pinta_B_5:
	ld hl,0b46bh		;b450
L_B453:
	jr coloca_y_pinta_B_1		;b453   ; atras, a 0xB413: velocidad en X al entrar, y luego el dibujo

; ----------------------------------------------------------------------
; DATOS dibujos_5: Donde esta cada dibujo, y sus colores si los lleva
;   0xb455..0xb475  (32 bytes)
DATA_dibujos_5:
	defb 0e5h,0e6h,065h,0e7h,0e5h,0e7h,065h,0e7h,065h,0e8h,0e5h,0e8h,065h,0e9h,0e5h,0e8h	; b455  ..e...e.e...e...
	defb 0e5h,0e9h,065h,0eah,0e5h,0eah,065h,0eah,065h,0ebh,0e5h,0ebh,065h,0ech,0e5h,0ebh	; b465  ..e...e.e...e...

; ======================================================================
; CODIGO 0xb475..0xb544  (207 bytes)
; ======================================================================


pinta_los_muertos:		; Los cuatro huecos, cinco imagenes cada uno
	ld ix,07323h		;b475   ; los muertos que hay que pintar
	ld b,004h		;b479   ; 4 vueltas
pinta_los_muertos_1:
	ld a,(ix+000h)		;b47b   ; lo que le queda al muerto
	and a			;b47e   ; es cero? (lo que le queda al muerto)
	jr z,pinta_los_muertos_2		;b47f   ; si: adelante, a 0xB49D
	dec a			;b481
	ld (ix+000h),a		;b482   ; guarda lo que le queda al muerto
	ld a,(ix+001h)		;b485   ; X del muerto
	ld (0901ch),a		;b488   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b48b   ; Y del muerto
	ld (0901dh),a		;b48e   ; guarda la Y de lo que se pinta
	call pinta_los_muertos_3		;b491   ; adelante, a 0xB4A5: lo que le queda al muerto
	push ix		;b494   ; guarda IX: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	push bc			;b496   ; guarda BC: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	call 09c04h		;b497   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
	pop bc			;b49a   ; BC otra vez, como en 0xB496
	pop ix		;b49b   ; IX otra vez, como en 0xB494
pinta_los_muertos_2:
	ld de,00005h		;b49d   ; 5: para sumarlo
	add ix,de		;b4a0   ; IX, 5 mas: a lo que sigue
	djnz pinta_los_muertos_1		;b4a2   ; repite desde 0xB47B, 4 vueltas: lo que le queda al muerto
	ret			;b4a4   ; fin de pinta_los_muertos
pinta_los_muertos_3:
	ld a,(ix+000h)		;b4a5   ; lo que le queda al muerto
	and a			;b4a8   ; es cero? (lo que le queda al muerto)
	jr nz,dibujo_del_muerto		;b4a9   ; no: parpadea
quita_el_muerto:		; Suelta sus sprites
	ld (ix+000h),000h		;b4ab   ; lo que le queda al muerto, a cero
	ld l,(ix+004h)		;b4af   ; sus sprites
	ld h,069h		;b4b2
	call quita_el_muerto_1		;b4b4   ; adelante, a 0xB4C1
	ld de,00021h		;b4b7   ; 33: para sumarlo
	add hl,de			;b4ba   ; HL + 33: para sumarlo
	call quita_el_muerto_1		;b4bb   ; adelante, a 0xB4C1
	pop de			;b4be   ; saca DE, que se guardo antes de llegar aqui
	jr pinta_los_muertos_2		;b4bf   ; atras, a 0xB49D
quita_el_muerto_1:
	ld d,h			;b4c1
	ld e,l			;b4c2
	inc e			;b4c3
	push bc			;b4c4   ; guarda BC: el bucle lo gasta
	ld bc,00007h		;b4c5   ; 7 bytes
	ld (hl),0d1h		;b4c8
	ldir		;b4ca   ; copia BC bytes de HL a DE
	pop bc			;b4cc   ; BC otra vez, como en 0xB4C4
	ret			;b4cd   ; fin de quita_el_muerto
dibujo_del_muerto:		; Parpadea: una imagen en negro y otra en color
	ld a,(ix+003h)		;b4ce   ; de que tipo era
	cp 003h		;b4d1   ; de que tipo era: 3?
	jr nz,quita_el_muerto		;b4d3   ; no: suelta sus sprites
	push af			;b4d5   ; guarda A y banderas: hace falta para otra cosa (sus sprites)
	ld a,(ix+004h)		;b4d6   ; sus sprites
	ld (09023h),a		;b4d9   ; guarda el primer sprite de la figura
	pop af			;b4dc   ; A y banderas otra vez: el dibujo que toca
	ld hl,0e765h		;b4dd
	ld (0901fh),hl		;b4e0   ; guarda el dibujo que toca
	ld a,(ix+000h)		;b4e3   ; lo que le queda al muerto
	and 001h		;b4e6   ; lo que le queda al muerto: solo los bits de 1
	jr nz,dibujo_del_muerto_1		;b4e8   ; no: adelante, a 0xB4F8: el primer color
	xor a			;b4ea   ; A a cero, para el primer color
	ld (09024h),a		;b4eb   ; guarda el primer color
	ld (09025h),a		;b4ee   ; guarda el segundo color
	ld (09026h),a		;b4f1   ; guarda el tercer color
	ld (09027h),a		;b4f4   ; guarda el cuarto color
	ret			;b4f7   ; fin de dibujo_del_muerto
dibujo_del_muerto_1:
	ld a,001h		;b4f8   ; 1, para el primer color
	ld (09024h),a		;b4fa   ; guarda el primer color
	ld (09025h),a		;b4fd   ; guarda el segundo color
	ld a,007h		;b500   ; 7, para el tercer color
	ld (09026h),a		;b502   ; guarda el tercer color
	ld (09027h),a		;b505   ; guarda el cuarto color
	ret			;b508   ; fin de dibujo_del_muerto
balas_contra_el_jefe:		; Las doce, con su caja
	ld hl,(0fd69h)		;b509   ; la X del jefe
	ld e,h			;b50c   ; la X del jefe, byte alto, a E
	ld d,l			;b50d   ; la X del jefe, byte bajo, a D
	ld a,004h		;b50e
	add a,d			;b510   ; A + la X del jefe, byte bajo
	ld d,a			;b511
	ld a,008h		;b512
	add a,e			;b514   ; A + la X del jefe, byte alto
	ld e,a			;b515
	ld hl,09032h		;b516   ; las balas del protagonista
	ld b,00ch		;b519   ; 12 vueltas
balas_contra_el_jefe_1:
	push bc			;b51b   ; guarda BC mientras llama a jefe_alcanzado
	ld a,(hl)			;b51c   ; lee las balas del protagonista
	and a			;b51d   ; mira si A es cero
	jr z,balas_contra_el_jefe_2		;b51e   ; si: adelante, a 0xB536
	inc hl			;b520   ; HL al byte siguiente de las balas del protagonista
	ld b,(hl)			;b521   ; B, de las balas del protagonista
	inc hl			;b522   ; HL al byte siguiente de las balas del protagonista
	ld c,(hl)			;b523   ; C, de las balas del protagonista
	push hl			;b524   ; guarda HL mientras llama a jefe_alcanzado
	ld hl,00204h		;b525
	ld ix,01010h		;b528
	call 09575h		;b52c   ; A=1 si dos cajas se tocan
	and a			;b52f   ; es cero? (A=1 si dos cajas se tocan)
	call nz,jefe_alcanzado		;b530   ; empieza a parpadear
	pop hl			;b533   ; HL otra vez, como en 0xB524
	dec hl			;b534   ; HL, al byte de antes
	dec hl			;b535   ; HL, al byte de antes
balas_contra_el_jefe_2:
	ld de,00005h		;b536   ; 5: para sumarlo
	add hl,de			;b539   ; HL + 5: para sumarlo
	pop bc			;b53a   ; BC otra vez, como en 0xB51B
	djnz balas_contra_el_jefe_1		;b53b   ; repite desde 0xB51B, 12 vueltas
	ret			;b53d   ; fin de balas_contra_el_jefe
jefe_alcanzado:		; Empieza a parpadear
	ld a,005h		;b53e   ; 5, para lo que le queda de parpadear
	ld (0fd73h),a		;b540   ; guarda lo que le queda de parpadear
	ret			;b543   ; fin de jefe_alcanzado

; ----------------------------------------------------------------------
; DATOS resto_de_otro_uso: Lo que habia en la memoria al grabar la cinta
;   0xb544..0xb734  (496 bytes)
DATA_resto_de_otro_uso:
	defb 000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,004h,0ffh,000h	; b544  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b554  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b564  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,004h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b574  ................
	defb 0ffh,000h,073h,073h,0cfh,0cfh,03ch,03ch,080h,080h,09eh,09eh,079h,079h,0e6h,0e6h	; b584  ..ss..<<....yy..
	defb 080h,080h,0cdh,0cdh,035h,035h,0d7h,0d7h,080h,080h,09eh,09eh,0fbh,0fbh,0cfh,0cfh	; b594  ....55..........
	defb 080h,080h,08dh,08dh,032h,032h,0c7h,0c7h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h	; b5a4  ....22......qq..
	defb 080h,080h,08ch,08ch,030h,030h,0c7h,0c7h,080h,080h,09ch,09ch,073h,073h,0c7h,0c7h	; b5b4  ....00......ss..
	defb 080h,080h,08ch,08ch,038h,038h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b5c4  ....88......qq..
	defb 080h,080h,08ch,08ch,031h,031h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b5d4  ....11......qq..
	defb 080h,080h,08ch,08ch,038h,038h,0d3h,0d3h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h	; b5e4  ....88......qq..
	defb 080h,080h,08ch,08ch,031h,031h,0c7h,0c7h,080h,080h,09dh,09dh,071h,071h,0c7h,0c7h	; b5f4  ....11......qq..
	defb 080h,080h,08ch,08ch,030h,030h,0c3h,0c3h,080h,080h,0dch,0dch,079h,079h,0c7h,0c7h	; b604  ....00......yy..
	defb 080h,080h,08ch,08ch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b614  ....00......qq..
	defb 080h,080h,08ch,08ch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b624  ....00......qq..
	defb 080h,080h,08dh,08dh,030h,030h,0d3h,0d3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b634  ....00......qq..
	defb 080h,080h,0cch,0cch,038h,038h,0c3h,0c3h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h	; b644  ....88......qq..
	defb 080h,080h,08ch,08ch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,073h,073h,0c7h,0c7h	; b654  ....00......ss..
	defb 080h,080h,08ch,08ch,030h,030h,0c7h,0c7h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h	; b664  ....00......qq..
	defb 080h,080h,08ch,08ch,030h,030h,0c7h,0c7h,080h,080h,09ch,09ch,071h,071h,0cfh,0cfh	; b674  ....00......qq..
	defb 080h,080h,08ch,08ch,030h,030h,0c3h,0c3h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h	; b684  ....00......qq..
	defb 080h,080h,08dh,08dh,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b694  ....00......qq..
	defb 080h,080h,0cch,0cch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b6a4  ....00......qq..
	defb 080h,080h,08ch,08ch,038h,038h,0c7h,0c7h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h	; b6b4  ....88......qq..
	defb 080h,080h,08dh,08dh,030h,030h,0d3h,0d3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h	; b6c4  ....00......qq..
	defb 080h,080h,08ch,08ch,031h,031h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0d7h,0d7h	; b6d4  ....11......qq..
	defb 080h,080h,0aeh,0aeh,03ah,03ah,0cbh,0cbh,080h,080h,0fdh,0fdh,0f7h,0f7h,0dfh,0dfh	; b6e4  ....::..........
	defb 080h,080h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,07bh,07bh,0efh,0efh,0beh,0beh	; b6f4  ..........{{....
	defb 080h,080h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b704  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b714  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h,0ffh,000h,0bfh,000h,0ffh	; b724  ................

; ----------------------------------------------------------------------
; DATOS colores_del_cartel: Los del cartel grande, 20 casillas por 24 filas
;   0xb734..0xb914  (480 bytes)
DATA_colores_del_cartel:
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h	; b734  1111111111111111
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h	; b744  1111111111111111
	defb 031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,031h,0f1h,0f1h,0f1h,0f1h	; b754  111111111111....
	defb 0f1h,0f1h,0b1h,0b1h,0b1h,0f1h,031h,031h,031h,031h,031h,031h,031h,031h,031h,0f1h	; b764  ......111111111.
	defb 0f1h,0b1h,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,0b1h,0f1h,0f1h,031h,031h,031h,031h,031h	; b774  ...........11111
	defb 031h,031h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0f1h,0f1h,0f1h	; b784  11..............
	defb 0a1h,0a1h,031h,031h,031h,031h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b794  ..1111..........
	defb 0b1h,0b1h,0f1h,0a1h,0a1h,0a1h,031h,031h,0a1h,031h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7a4  ......11.1......
	defb 0b1h,0b1h,0b1h,0f1h,0f1h,0b1h,0e1h,0a1h,0a1h,0a1h,031h,031h,0a1h,0a1h,0b1h,0b1h	; b7b4  ..........11....
	defb 0f1h,0b1h,0b1h,0b1h,0a1h,0b1h,0f1h,0f1h,0f1h,0b1h,0e1h,0a1h,0a1h,0a1h,031h,031h	; b7c4  ..............11
	defb 0a1h,0a1h,0b1h,0b1h,0f1h,0f1h,0b1h,0a1h,0a1h,0f1h,0f1h,0f1h,0f1h,0b1h,0e1h,0e1h	; b7d4  ................
	defb 0a1h,0a1h,031h,031h,0a1h,0a1h,0b1h,0b1h,0f1h,0f1h,0f1h,0a1h,0a1h,0f1h,0f1h,0f1h	; b7e4  ..11............
	defb 0b1h,0b1h,0e1h,0e1h,0e1h,031h,031h,031h,0a1h,0a1h,0b1h,0b1h,0b1h,0a1h,0a1h,0a1h	; b7f4  .....111........
	defb 0a1h,0a1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,0f1h,031h,0e1h,0e1h,0e1h,0b1h	; b804  .........1.1....
	defb 0b1h,0e1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h	; b814  ................
	defb 0f1h,0e1h,0e1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h,0e1h	; b824  ................
	defb 0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h	; b834  ................
	defb 0f1h,0f1h,0f1h,0e1h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b844  ................
	defb 0e1h,0e1h,0e1h,0f1h,0f1h,0f1h,0f1h,0f1h,0e1h,0e1h,0f1h,091h,0e1h,0e1h,0e1h,0e1h	; b854  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0f1h,0e1h,0e1h,0f1h,091h,091h	; b864  ................
	defb 0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b874  ................
	defb 0e1h,091h,091h,091h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b884  ................
	defb 0e1h,0e1h,0e1h,0e1h,0f1h,091h,091h,091h,071h,091h,091h,0e1h,0e1h,0e1h,0e1h,0e1h	; b894  ........q.......
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,091h,091h,091h,091h,091h,091h,091h,0e1h	; b8a4  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,091h,091h,091h,091h	; b8b4  ................
	defb 091h,091h,091h,071h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,091h	; b8c4  ...q............
	defb 091h,091h,091h,091h,091h,091h,091h,071h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b8d4  .......q........
	defb 0e1h,0e1h,071h,091h,091h,091h,091h,091h,091h,091h,091h,091h,071h,0e1h,0e1h,0e1h	; b8e4  ..q.........q...
	defb 0e1h,0e1h,0e1h,0e1h,071h,071h,091h,091h,091h,091h,0f1h,0f1h,091h,091h,091h,091h	; b8f4  ....qq..........
	defb 071h,071h,071h,071h,071h,071h,071h,071h,091h,091h,091h,091h,091h,091h,0f1h,0f1h	; b904  qqqqqqqq........

; ----------------------------------------------------------------------
; DATOS retrato: El buscado de esta fase, 48 por 48 puntos
;   0xb914..0xba34  (288 bytes)
DATA_retrato:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,007h,0ffh,0ffh,0ffh,080h,000h,001h	; b914  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,000h,000h,030h,07fh,0ffh,0feh,000h	; b924  ...........0....
	defb 000h,0f8h,03fh,0ffh,0feh,001h,001h,0fch,01fh,0ffh,0fch,002h,003h,0ech,01fh,0ffh	; b934  ..?.............
	defb 0f9h,006h,037h,0dch,000h,0ffh,0f2h,01fh,077h,0bch,00fh,07fh,0feh,037h,07fh,035h	; b944  ..7.....w....7.5
	defb 03fh,07fh,07eh,023h,0feh,06fh,03fh,07fh,022h,0b9h,0f8h,056h,07bh,07eh,01ch,0e8h	; b954  ?.~#.o?."..V{~..
	defb 058h,0bbh,0f6h,07eh,03eh,0f4h,059h,07bh,0f6h,0fch,037h,0eah,02eh,07bh,0eah,0fch	; b964  X..~>.Y{..7..{..
	defb 037h,0e9h,0edh,079h,0dch,0f8h,01bh,0eah,0dch,073h,0edh,0e0h,015h,0e8h,0beh,06fh	; b974  7..y.....s.....o
	defb 0f3h,0e0h,01fh,06fh,08dh,09fh,03bh,000h,00eh,0f5h,07eh,070h,0fah,000h,006h,0cbh	; b984  ...o..;...~p....
	defb 0fah,08fh,0bch,000h,001h,0b8h,0f1h,0ffh,0deh,000h,001h,0f9h,00fh,0f0h,07eh,000h	; b994  ..............~.
	defb 003h,0f7h,0ffh,0cfh,0beh,000h,003h,0efh,0ffh,036h,0deh,000h,007h,0efh,000h,0c4h	; b9a4  .........6......
	defb 09eh,000h,007h,0dch,0feh,076h,0ceh,000h,007h,0dbh,0ffh,0bfh,0eeh,000h,007h,0b7h	; b9b4  .....v..........
	defb 0ffh,0cfh,0eeh,038h,003h,0b7h,0ffh,0f3h,0dch,03ch,003h,0bfh,0feh,0fch,03ch,064h	; b9c4  ...8.....<....<d
	defb 001h,0bfh,0feh,07fh,0f8h,0d4h,001h,0ffh,0ffh,03fh,0f9h,0e8h,000h,0ffh,0ffh,08fh	; b9d4  .........?......
	defb 0f3h,0a8h,000h,0dfh,0ffh,0e7h,0f3h,05ch,001h,01fh,0ffh,0f1h,0e6h,0d4h,03bh,09fh	; b9e4  .......\......;.
	defb 07fh,0ffh,0e6h,0a6h,0c7h,09fh,0ffh,0feh,0ceh,0aeh,007h,01fh,0fbh,0ffh,0cdh,0aeh	; b9f4  ................
	defb 00fh,0afh,0ffh,0f7h,09dh,0b6h,00fh,02dh,0ffh,0ffh,05bh,0d5h,01fh,0b7h,0cfh,0deh	; ba04  .......-..[.....
	defb 0b9h,09dh,00bh,097h,0c6h,0fdh,0b5h,08dh,00dh,0dah,0f7h,0e3h,073h,005h,00dh,0cdh	; ba14  ............s...
	defb 0e8h,01eh,0ffh,005h,004h,0eeh,01fh,0b9h,0feh,001h,00eh,0f7h,07fh,0e7h,0fch,001h	; ba24  ................

; ----------------------------------------------------------------------
; DATOS losetas: Sesenta y cuatro, de 32 por 32 puntos
;   0xba34..0xda34  (8192 bytes)
DATA_losetas:
	defb 001h,005h,024h,004h,001h,006h,0bah,007h,003h,007h,055h,002h,033h,002h,0bah,003h	; ba34  ..$.......U.3...
	defb 003h,003h,04dh,001h,003h,003h,0aah,081h,019h,085h,009h,001h,001h,086h,08eh,080h	; ba44  ..M.............
	defb 001h,085h,005h,040h,001h,006h,086h,080h,003h,007h,047h,040h,003h,002h,0a2h,0a0h	; ba54  ...@......G@....
	defb 01bh,003h,043h,050h,003h,003h,0a3h,0a0h,000h,082h,081h,050h,000h,083h,041h,0a8h	; ba64  ..CP.......P..A.
	defb 0c0h,082h,081h,0d4h,006h,083h,040h,0aah,000h,043h,0a0h,0d4h,000h,0c1h,050h,0eah	; ba74  ......@..C....P.
	defb 000h,0c1h,028h,055h,060h,041h,0d4h,06ah,000h,0c0h,0a8h,075h,006h,040h,0d4h,02ah	; ba84  ..(U`A.j...u.@.*
	defb 000h,080h,06ah,035h,003h,000h,075h,03ah,007h,040h,02ah,015h,00fh,0a0h,035h,012h	; ba94  ..j5..u:.@*...5.
	defb 037h,0d0h,01ah,09dh,03fh,0e8h,015h,01ah,07fh,0d0h,01bh,08dh,07fh,0a8h,01fh,04eh	; baa4  7...?..........N
	defb 037h,0f4h,007h,085h,02fh,0fah,001h,046h,01fh,075h,001h,0a7h,00bh,0fah,000h,0d2h	; bab4  7.../..F.u......
	defb 00fh,075h,000h,0a3h,006h,0aah,0a0h,0d1h,083h,0fdh,050h,0a9h,019h,0fah,0aah,0d1h	; bac4  .u........P.....
	defb 000h,0b7h,055h,068h,001h,0deh,0aah,074h,000h,0fdh,055h,02ah,001h,0deh,0aah,034h	; bad4  ..Uh...t..U*...4
	defb 018h,0efh,055h,01ah,001h,0dah,0aah,014h,003h,0bbh,055h,019h,0c7h,075h,0aah,05fh	; bae4  ..U.......U..u._
	defb 003h,069h,054h,087h,001h,0d5h,0abh,041h,000h,0a9h,0d5h,040h,019h,050h,0aah,0a0h	; baf4  .iT....A...@.P..
	defb 001h,0a8h,0d5h,050h,003h,050h,0eah,0a0h,003h,0a0h,055h,050h,001h,050h,06ah,0aah	; bb04  ...P.P....UP.Pj.
	defb 001h,020h,075h,055h,00ch,0d0h,06ah,0aah,000h,0a0h,035h,055h,001h,0d0h,02ah,0aah	; bb14  . uU..j...5U..*.
	defb 0c1h,0e0h,035h,055h,000h,0d0h,01ah,0aah,000h,0a8h,015h,055h,000h,0d0h,01ah,0aah	; bb24  ..5U.......U....
	defb 000h,0e8h,00dh,054h,0c6h,0f0h,00eh,0afh,000h,0a8h,00dh,05ah,000h,070h,006h,0b7h	; bb34  ...T.......Z.p..
	defb 060h,0e8h,003h,07ah,000h,054h,003h,0f5h,000h,0e8h,001h,0aah,000h,0b4h,000h,0ddh	; bb44  `..z.T..........
	defb 006h,0aah,000h,0eah,000h,094h,000h,077h,001h,0dah,000h,02ah,001h,0ddh,000h,035h	; bb54  .......w...*...5
	defb 031h,04ah,000h,03eh,001h,08dh,000h,015h,001h,08eh,0a0h,01ah,001h,0c5h,050h,01fh	; bb64  1J.>..........P.
	defb 000h,086h,0a8h,00ah,001h,0c7h,054h,00dh,001h,0a2h,0aah,00fh,00dh,053h,054h,005h	; bb74  ......T......ST.
	defb 001h,0a3h,0aah,006h,003h,051h,055h,007h,0c2h,0a1h,0aah,002h,001h,051h,0d5h,003h	; bb84  .....QU......Q..
	defb 001h,0a0h,0aah,003h,001h,050h,0d5h,001h,061h,0a8h,0eah,001h,000h,0d4h,055h,000h	; bb94  .....P..a.....U.
	defb 000h,0aah,06ah,000h,006h,0d4h,075h,000h,000h,0a8h,02ah,080h,001h,054h,035h,040h	; bba4  ..j...u...*..T5@
	defb 001h,0aah,03ah,080h,001h,054h,01dh,040h,031h,0a8h,00eh,0a0h,003h,054h,00fh,050h	; bbb4  ..:..T.@1....T.P
	defb 003h,0aah,003h,0aah,003h,054h,003h,055h,003h,0aah,001h,0aah,0c1h,0d5h,000h,0d5h	; bbc4  .....T.U........
	defb 001h,0aah,000h,0aah,00dh,0d5h,000h,0d5h,001h,0aah,080h,0eah,000h,0d5h,000h,055h	; bbd4  ...............U
	defb 000h,0aah,000h,06ah,000h,0d4h,040h,075h,030h,0eah,000h,02ah,000h,0d5h,000h,035h	; bbe4  ...j..@u0..*...5
	defb 000h,0eah,080h,03ah,000h,0d5h,000h,015h,006h,0eah,000h,01ah,080h,0f5h,000h,01dh	; bbf4  ...:............
	defb 000h,06ah,000h,01bh,000h,0d5h,000h,00fh,018h,0aah,080h,00dh,001h,0d5h,000h,00eh	; bc04  .j..............
	defb 001h,0aah,080h,005h,001h,0d5h,000h,006h,003h,02ah,000h,007h,003h,055h,000h,002h	; bc14  .........*...U..
	defb 065h,0aah,080h,003h,003h,0d5h,000h,003h,001h,0aah,080h,001h,000h,0d5h,040h,001h	; bc24  e.............@.
	defb 000h,0eah,0a0h,001h,000h,0f5h,040h,000h,030h,0dah,0a0h,000h,000h,09dh,050h,000h	; bc34  ......@.0.....P.
	defb 006h,08eh,0a0h,000h,001h,08dh,050h,000h,061h,006h,0a8h,000h,001h,017h,050h,000h	; bc44  ......P.a.....P.
	defb 001h,023h,0a8h,000h,001h,091h,0d4h,000h,006h,049h,0aah,000h,001h,0d0h,0d4h,000h	; bc54  .#.......I......
	defb 001h,048h,0eah,000h,031h,0c4h,055h,000h,001h,02ah,06ah,080h,001h,025h,035h,040h	; bc64  .H..1.U..*j..%5@
	defb 0c1h,032h,0bah,080h,001h,091h,05dh,040h,001h,092h,08eh,0a0h,00ch,0d9h,047h,040h	; bc74  .2....]@......G@
	defb 002h,0c8h,0a2h,0a0h,000h,0c8h,043h,050h,001h,0cch,021h,0a8h,001h,084h,051h,050h	; bc84  ......CP..!...QP
	defb 031h,0c4h,028h,0a8h,000h,0c6h,050h,0d4h,000h,0c2h,028h,0a8h,000h,0e2h,014h,0d4h	; bc94  1.(...P...(.....
	defb 00ch,0c3h,02ah,0eah,000h,0e1h,015h,055h,000h,051h,00ah,06ah,000h,0e1h,085h,035h	; bca4  ..*....U.Q.j...5
	defb 030h,050h,08ah,0bah,000h,0e0h,085h,05dh,001h,0f0h,0cah,08eh,00dh,0a8h,0c5h,047h	; bcb4  0P.....].......G
	defb 0c1h,070h,042h,0a2h,001h,0e8h,061h,043h,001h,050h,020h,021h,003h,0e8h,030h,051h	; bcc4  .pB...aC.P !..0Q
	defb 003h,050h,010h,028h,003h,0c8h,018h,050h,001h,0d4h,018h,028h,019h,0e8h,00ch,014h	; bcd4  .P.(...P...(....
	defb 000h,0d4h,00eh,02ah,000h,0eah,006h,015h,000h,0f5h,007h,00ah,061h,02ah,003h,005h	; bce4  ...*........a*..
	defb 001h,034h,003h,08ah,001h,03ah,001h,085h,002h,015h,000h,0cah,003h,01ah,080h,0c5h	; bcf4  .4...:..........
	defb 002h,01dh,000h,042h,001h,00ah,080h,061h,031h,00dh,040h,020h,001h,00eh,080h,030h	; bd04  ...B...a1.@ ...0
	defb 001h,005h,040h,010h,001h,006h,080h,018h,002h,007h,040h,018h,003h,003h,0a0h,00ch	; bd14  ..@.......@.....
	defb 01ah,003h,050h,00ah,003h,003h,0a8h,00ch,031h,005h,0c4h,00eh,001h,006h,0e8h,005h	; bd24  ..P.....1.......
	defb 080h,0aah,0eah,03fh,050h,015h,03ch,07fh,0a8h,00ah,08eh,0ebh,054h,005h,047h,0d5h	; bd34  ...?P.<.....T.G.
	defb 0aah,000h,023h,0aeh,055h,040h,001h,0c5h,0aah,0a0h,001h,0e3h,0d5h,054h,000h,0ffh	; bd44  ..#.U@.......T..
	defb 0aah,0aah,080h,03fh,0d5h,055h,054h,00fh,04ah,0aah,0aah,086h,055h,055h,055h,00dh	; bd54  ...?.UT.J...UUU.
	defb 06ah,0aah,0a8h,01ah,035h,055h,041h,0fdh,02ah,0aah,003h,0eah,035h,054h,03fh,0d7h	; bd64  j...5UA.*...5T?.
	defb 012h,0aah,0ffh,0ffh,015h,054h,0ffh,0ffh,01ah,0a3h,0ffh,0ffh,09eh,047h,0ffh,0ffh	; bd74  .....T.......G..
	defb 05fh,08fh,0ffh,0ffh,09bh,0cdh,0ffh,0ffh,04dh,04eh,0ffh,0ffh,0aeh,0fdh,0ffh,0ffh	; bd84  _.......MN......
	defb 05dh,078h,0ffh,0fah,0aeh,0b1h,0f7h,07dh,057h,07bh,0feh,0e8h,0a6h,07fh,0d7h,070h	; bd94  ]x.....}W{.....p
	defb 052h,0cbh,0fah,022h,0aah,0cfh,0f0h,000h,053h,08fh,0aah,028h,0afh,08dh,0d1h,000h	; bda4  R.."....S..(....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h	; bdb4  ................
	defb 020h,080h,000h,000h,000h,000h,000h,000h,040h,000h,000h,000h,000h,000h,000h,000h	; bdc4   .......@.......
	defb 000h,000h,000h,000h,004h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bdd4  ................
	defb 000h,004h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bde4  .... ...........
	defb 004h,000h,000h,000h,08ch,000h,000h,000h,040h,000h,000h,080h,0c0h,000h,000h,000h	; bdf4  ........@.......
	defb 039h,000h,000h,000h,04ch,000h,000h,000h,07ch,008h,000h,000h,000h,000h,000h,000h	; be04  9...L...|.......
	defb 084h,000h,000h,000h,0f0h,000h,008h,000h,0c8h,040h,000h,000h,014h,040h,000h,000h	; be14  .........@...@..
	defb 0ach,000h,000h,004h,0dbh,000h,000h,000h,0fdh,008h,000h,000h,0c7h,000h,000h,000h	; be24  ................
	defb 0eah,041h,026h,0e8h,0d5h,081h,00fh,0c0h,0aah,081h,09bh,0e0h,055h,008h,0b7h,0d0h	; be34  .A&.........U...
	defb 0abh,014h,0bbh,0e2h,055h,008h,0d5h,051h,0efh,014h,06bh,0eah,055h,008h,05fh,0c0h	; be44  ....U..Q..k.U._.
	defb 0aah,014h,06ah,088h,055h,088h,037h,0c0h,0aah,084h,02eh,082h,05dh,04ah,035h,0c0h	; be54  ..j.U.7.....]J5.
	defb 0aah,0c4h,01fh,0e8h,057h,04ah,015h,0d1h,0aah,085h,01bh,0e0h,055h,042h,00fh,0d4h	; be64  ....WJ......UB..
	defb 0bah,0c1h,00eh,0f8h,055h,062h,087h,0f1h,0aah,0a1h,007h,0fah,055h,062h,087h,0d4h	; be74  ....Ub......Ub..
	defb 0aeh,0c1h,043h,0feh,055h,04ah,083h,0fdh,0aah,0c5h,042h,0feh,077h,082h,023h,0feh	; be84  ..C.UJ....B.w.#.
	defb 0aah,085h,041h,0ffh,055h,082h,0a1h,0ffh,0aah,045h,041h,0ffh,0f5h,0c8h,0a0h,0ffh	; be94  ..A.U....EA.....
	defb 0aah,045h,050h,0ffh,0d7h,08ah,0a8h,0ffh,06ah,085h,044h,0ffh,055h,08ah,0a8h,0ffh	; bea4  .EP.....j.D.U...
	defb 06ah,095h,054h,06ah,03dh,08ah,0a8h,03dh,02ah,085h,054h,02ah,035h,08ah,0a8h,035h	; beb4  j.Tj=..=*.T*5..5
	defb 01bh,015h,014h,01ah,016h,00ah,0a8h,015h,09ch,005h,054h,01eh,05dh,00ah,0aah,00dh	; bec4  ..........T.]...
	defb 08eh,085h,055h,00ah,04dh,042h,0aah,00dh,0a6h,085h,054h,006h,056h,0c2h,0aah,087h	; bed4  ..U.MB....T.V...
	defb 0afh,0a1h,055h,046h,056h,0d0h,0aah,085h,0abh,068h,055h,045h,056h,0f4h,00ah,087h	; bee4  ..UFV....hUEV...
	defb 0bdh,0eah,005h,006h,03bh,055h,000h,00dh,0f5h,06ah,0a0h,01eh,0eah,035h,054h,037h	; bef4  ....;U...j...5T7
	defb 056h,02ah,0aah,02eh,0aah,035h,055h,035h,05fh,01ah,0aah,09eh,0edh,01dh,055h,04fh	; bf04  V*...5U5_.....UO
	defb 059h,00eh,0aah,0a6h,0b1h,085h,055h,045h,060h,086h,0aah,0a6h,0c0h,0a3h,055h,047h	; bf14  Y.....UE`.....UG
	defb 000h,0c1h,0aah,08ch,000h,051h,0d5h,01bh,000h,068h,0abh,03ah,080h,074h,0d7h,0f5h	; bf24  .....Q...h.:.t..
	defb 083h,000h,000h,000h,077h,018h,000h,000h,0a9h,010h,000h,010h,0d7h,000h,000h,000h	; bf34  ....w...........
	defb 0f8h,082h,000h,000h,0c0h,000h,000h,000h,0f8h,020h,000h,000h,09ch,000h,000h,000h	; bf44  ......... ......
	defb 0c6h,000h,000h,000h,03ch,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf54  ....<...........
	defb 003h,004h,000h,000h,030h,000h,000h,000h,068h,000h,000h,000h,038h,000h,020h,000h	; bf64  ....0...h...8. .
	defb 000h,000h,000h,000h,000h,020h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h	; bf74  ..... ..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,004h,000h,000h,000h,000h,000h,000h	; bf84  ................
	defb 000h,000h,000h,000h,000h,000h,008h,000h,010h,000h,000h,000h,000h,000h,000h,000h	; bf94  ................
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h	; bfa4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h	; bfb4  ................
	defb 000h,000h,001h,004h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h	; bfc4  ................
	defb 000h,000h,000h,000h,000h,040h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h	; bfd4  .....@. ........
	defb 000h,000h,020h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h,000h	; bfe4  .. .............
	defb 000h,000h,000h,020h,000h,000h,000h,031h,001h,000h,000h,002h,000h,000h,000h,003h	; bff4  ... ...1........
	defb 000h,000h,000h,09ch,000h,000h,000h,032h,000h,000h,010h,03eh,000h,000h,000h,000h	; c004  .......2...>....
	defb 000h,000h,000h,021h,000h,010h,000h,00fh,000h,000h,002h,013h,000h,000h,002h,028h	; c014  ...!...........(
	defb 020h,000h,000h,035h,000h,000h,000h,0dbh,000h,000h,010h,0bfh,000h,000h,000h,0e3h	; c024   ..5............
	defb 06ah,095h,054h,06eh,03dh,08ah,0a8h,03fh,02ah,085h,054h,02eh,035h,08ah,0a8h,037h	; c034  j.Tn=..?*.T.5..7
	defb 01bh,015h,014h,01bh,016h,00ah,0a8h,00ch,09ch,005h,055h,006h,05dh,00ah,0aah,087h	; c044  ..........U.]...
	defb 08eh,085h,055h,043h,04dh,042h,0aah,0a1h,0a6h,085h,055h,054h,056h,0c2h,0aah,0aah	; c054  ..UCMB....UTV...
	defb 0afh,0a1h,055h,055h,056h,0d0h,0aah,0aah,0abh,068h,055h,055h,056h,0f4h,00ah,0aah	; c064  ..UUV....hUUV...
	defb 0bdh,0eah,005h,055h,03bh,055h,000h,0aah,0f5h,06ah,0a0h,055h,0eah,035h,054h,02ah	; c074  ...U;U...j.U.5T*
	defb 056h,02ah,0aah,011h,0aah,035h,055h,000h,05fh,01ah,0aah,080h,0edh,01dh,055h,041h	; c084  V*...5U._.....UA
	defb 059h,00eh,0aah,087h,0b1h,085h,055h,04fh,060h,086h,0aah,0bfh,0c0h,0a3h,055h,07fh	; c094  Y.....UO`.....U.
	defb 000h,0c1h,0abh,0fbh,000h,051h,0d5h,07fh,000h,068h,0abh,0afh,080h,074h,0d7h,0f5h	; c0a4  .....Q...h...t..
	defb 0ffh,0ffh,0a0h,020h,0ffh,0ffh,0d0h,000h,0ffh,0ffh,0e2h,000h,0ffh,0ffh,0f0h,014h	; c0b4  ... ............
	defb 0ffh,0ffh,0aah,080h,0ffh,0ffh,0fch,050h,0ffh,0ffh,0eah,080h,0ffh,0ffh,0fdh,004h	; c0c4  .......P........
	defb 0a0h,0ffh,0ffh,080h,0d4h,00fh,0ffh,014h,0fah,0a3h,0ffh,0a0h,01fh,051h,0ffh,0f5h	; c0d4  .............Q..
	defb 003h,0eah,0ffh,0f8h,080h,0f4h,0ffh,0fdh,050h,03ah,0ffh,0feh,0aah,08dh,0ffh,0fdh	; c0e4  ........P:......
	defb 055h,046h,02bh,0fah,0aah,0a3h,054h,070h,055h,055h,0a1h,0fah,0aah,0aah,0f7h,070h	; c0f4  UF+...TpUU.....p
	defb 055h,055h,03ah,0e8h,0aah,0aah,09dh,0d0h,014h,001h,05ah,0e8h,0c9h,09ch,03dh,0c1h	; c104  UU:.......Z...=.
	defb 0ffh,0ffh,0ffh,0e0h,0ffh,0ffh,0ffh,0c4h,0ffh,0ffh,0ffh,0eah,0ffh,0ffh,0ffh,0c0h	; c114  ................
	defb 0ffh,0ffh,0ffh,0a0h,0ffh,0ffh,0ffh,014h,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh,040h	; c124  ...............@
	defb 015h,08ah,0c2h,080h,02bh,085h,0c5h,080h,057h,00ah,0c2h,080h,02bh,014h,0c5h,08ch	; c134  ....+...W...+...
	defb 056h,00ah,0c3h,0c0h,08ch,015h,087h,040h,01ch,00bh,08bh,0c0h,0a8h,015h,085h,042h	; c144  V......@.......B
	defb 078h,00bh,08bh,0a0h,0b0h,015h,007h,0e0h,060h,06bh,00ah,0e0h,0e0h,057h,005h,0e0h	; c154  x.......`k...W..
	defb 0e0h,0ebh,00ah,0f0h,041h,0d6h,005h,05ch,0c3h,0aeh,00eh,0f0h,0c3h,054h,00dh,0d0h	; c164  ....A..\.....T..
	defb 0c2h,0ach,00ah,0a0h,081h,05ch,055h,0e0h,082h,0b8h,02ah,0e6h,005h,058h,055h,040h	; c174  .....\U...*..XU@
	defb 002h,0b0h,0abh,0c0h,00dh,051h,055h,0c0h,00ah,0b0h,08bh,0c0h,015h,061h,055h,080h	; c184  .....QU......aU.
	defb 02ah,0c2h,0abh,08ch,055h,085h,057h,000h,0abh,082h,0abh,0c0h,057h,015h,057h,000h	; c194  *...U.W.....W.W.
	defb 0aeh,00bh,0afh,000h,05ch,015h,057h,00ch,0b8h,00ah,0afh,000h,070h,015h,05dh,080h	; c1a4  ....\.W.....p.].
	defb 0b0h,0aah,0bbh,086h,061h,055h,059h,0e0h,0e0h,0aeh,0bah,0f0h,061h,055h,071h,078h	; c1b4  ....aUY.....aUqx
	defb 0e2h,0aah,0b2h,0e8h,041h,055h,066h,0f0h,0c2h,0aah,0e3h,0c0h,0c5h,055h,0c5h,0cch	; c1c4  ....AUf......U..
	defb 082h,0aah,0cbh,080h,085h,055h,0c5h,080h,08ah,0abh,08bh,080h,005h,055h,085h,000h	; c1d4  .....U.......U..
	defb 00ah,0abh,08bh,00ch,015h,055h,087h,080h,02ah,0abh,08bh,080h,015h,055h,097h,080h	; c1e4  .....U..*....U..
	defb 02ah,0abh,00bh,060h,055h,057h,007h,000h,0aah,0abh,00bh,006h,055h,056h,005h,000h	; c1f4  *..`UW......UV..
	defb 0aah,0aeh,00bh,000h,055h,056h,015h,00ch,0aah,0ach,02bh,000h,075h,05ch,017h,000h	; c204  ....UV....+.u\..
	defb 0a8h,0ach,02fh,060h,055h,058h,055h,080h,0aah,0b8h,0aeh,086h,055h,058h,05dh,080h	; c214  ../`UXU.....UX].
	defb 0aah,0b0h,0bbh,080h,055h,071h,057h,00ch,0aah,0b2h,0beh,000h,055h,061h,077h,000h	; c224  ....UqW.....Uaw.
	defb 0aah,062h,0fah,060h,055h,065h,06fh,000h,0aah,0c2h,0e7h,006h,055h,0c5h,0c3h,000h	; c234  .b.`Ueo.....U...
	defb 0abh,0cah,0d1h,000h,055h,095h,0c9h,08ch,0abh,08bh,095h,080h,057h,015h,089h,0a0h	; c244  ....U.......W...
	defb 0afh,02bh,097h,0c0h,056h,057h,02bh,000h,0ach,02bh,012h,006h,05ch,017h,02fh,000h	; c254  .+..VW+..+..\./.
	defb 0b8h,02bh,017h,000h,058h,017h,00dh,018h,0b0h,02eh,017h,080h,060h,056h,00fh,0e0h	; c264  .+..X.......`V..
	defb 0e0h,0a6h,01bh,0e0h,060h,05ch,005h,040h,0c0h,0ach,00bh,0c6h,0c1h,04ch,015h,080h	; c274  ....`\.@.....L..
	defb 082h,0b8h,00bh,080h,095h,058h,016h,00ch,02ah,0b8h,02bh,000h,055h,070h,017h,000h	; c284  .....X..*.+.Up..
	defb 022h,0f0h,02dh,060h,045h,070h,056h,000h,0aah,060h,0adh,006h,054h,0e0h,05fh,000h	; c294  ".-`EpV..`..T._.
	defb 0aah,0c0h,0afh,000h,055h,0c1h,05ah,00ch,0abh,082h,0bfh,000h,057h,001h,05bh,000h	; c2a4  ....U.Z.....W.[.
	defb 0a6h,002h,0b7h,060h,04eh,005h,07bh,000h,0ach,00bh,0b5h,00ch,048h,007h,06bh,080h	; c2b4  ...`N.{.....H.k.
	defb 0b8h,00ah,0f5h,080h,030h,017h,04bh,088h,0a0h,02eh,0f5h,080h,0e0h,015h,0eah,0e0h	; c2c4  ....0.K.........
	defb 0c0h,02ah,0b5h,0c0h,080h,05dh,0bah,0c0h,080h,0bbh,09dh,086h,085h,01dh,05ah,080h	; c2d4  .*...]........Z.
	defb 08ah,0bbh,03dh,080h,055h,077h,05bh,00ch,02ah,0eah,0afh,000h,051h,076h,04eh,000h	; c2e4  ..=.Uw[.*...QvN.
	defb 02ah,0eeh,0afh,0c0h,055h,0f4h,047h,003h,02bh,0ech,0a7h,000h,005h,01ch,053h,000h	; c2f4  *...U.G.+.....S.
	defb 00ah,0b8h,0a7h,080h,055h,070h,056h,08ch,0aah,0e0h,0a7h,080h,0d1h,060h,047h,0e0h	; c304  ....UpV......`G.
	defb 0eah,0e0h,0adh,0c0h,0d5h,0e0h,04eh,0c0h,06bh,0e0h,08fh,0c6h,005h,0c1h,05ah,080h	; c314  ......N.k.....Z.
	defb 00ah,0c0h,09dh,080h,055h,080h,05ah,08ch,0aah,080h,08dh,080h,0d1h,080h,04fh,000h	; c324  ....U.Z.......O.
	defb 0ebh,080h,0adh,060h,0d5h,081h,047h,000h,06bh,000h,0a7h,006h,0abh,000h,04fh,000h	; c334  ...`..G.k.....O.
	defb 076h,000h,08dh,000h,0aah,001h,01bh,00ch,0d6h,002h,0bdh,080h,0aeh,001h,03ah,080h	; c344  v.............:.
	defb 054h,002h,075h,0e0h,0ech,004h,06bh,000h,05ch,00ah,0f5h,006h,0a8h,004h,0dbh,000h	; c354  T.u...k.\.......
	defb 058h,008h,0d7h,000h,0b0h,015h,08bh,00ch,0f0h,009h,087h,000h,0e0h,011h,0a7h,080h	; c364  X...............
	defb 0c0h,02bh,013h,0e0h,0c0h,013h,022h,080h,080h,023h,011h,0cch,080h,056h,021h,0c0h	; c374  .+...."..#...V!.
	defb 000h,0a6h,051h,0e0h,000h,046h,0abh,0e0h,000h,0ach,053h,0e6h,001h,04ch,0a3h,0a0h	; c384  ..Q..F....S..L..
	defb 002h,08ch,047h,0c0h,005h,058h,0a6h,040h,00ah,099h,045h,0c6h,005h,018h,0a6h,080h	; c394  ..G..X.@..E.....
	defb 00ah,030h,057h,0e0h,015h,030h,0a3h,080h,00ah,030h,053h,000h,015h,060h,0a9h,000h	; c3a4  .0W..0...0S..`..
	defb 02ah,060h,057h,060h,014h,0e0h,0abh,000h,028h,0c1h,053h,006h,051h,080h,0abh,000h	; c3b4  *`W`....(.S.Q...
	defb 0a3h,001h,057h,000h,057h,000h,0a6h,00ch,0a6h,001h,047h,080h,04eh,002h,0afh,080h	; c3c4  ..W.W.....G.N...
	defb 08ch,005h,04dh,0e0h,058h,002h,08bh,082h,098h,005h,05dh,000h,010h,02ah,093h,000h	; c3d4  ..M.X.....]..*..
	defb 0b0h,055h,035h,000h,030h,02ah,02fh,00ch,060h,055h,075h,000h,060h,08ah,0ebh,000h	; c3e4  .U5.0*/.`Uu.`...
	defb 0c0h,054h,0d5h,060h,0c2h,0aah,0eah,000h,081h,055h,0d5h,006h,082h,02bh,0dah,000h	; c3f4  .T.`.....U...+..
	defb 081h,057h,0f4h,000h,000h,0adh,0bbh,08ch,001h,056h,0ceh,000h,000h,0adh,0d7h,000h	; c404  .W.......V......
	defb 041h,05ah,0cbh,0c0h,0a8h,0a9h,0c5h,000h,051h,05ah,06bh,006h,082h,0b1h,065h,000h	; c414  AZ......QZk...e.
	defb 005h,072h,0e3h,080h,08ah,0a5h,065h,080h,005h,062h,062h,098h,00ah,0c5h,065h,080h	; c424  .r....e..bb...e.
	defb 06ah,0aah,0a8h,0c0h,0c5h,055h,051h,080h,062h,0aah,0a9h,080h,0b5h,055h,057h,000h	; c434  j....UQ.b....UW.
	defb 0d2h,0aah,0a6h,000h,0a9h,055h,04ch,000h,0d4h,0aah,08ch,001h,0ech,055h,018h,002h	; c444  .....UL......U..
	defb 0d6h,0aah,070h,005h,0fah,054h,0e0h,008h,055h,028h,0c0h,015h,0eah,093h,080h,00ah	; c454  ..p..T..U(......
	defb 0f5h,0a7h,000h,011h,0aah,084h,000h,02ah,0f7h,04ch,000h,055h,0fah,0a8h,000h,0aah	; c464  .......*.L.U....
	defb 0ffh,050h,005h,055h,0ffh,0b0h,00ah,0abh,0ffh,060h,015h,057h,0ffh,080h,02ah,02bh	; c474  .P.U.....`.W..*+
	defb 0ffh,080h,055h,056h,0ffh,00ah,0aah,0ach,0ffh,015h,055h,05ch,0ffh,02ah,0aah,0a8h	; c484  ..UV......U\.*..
	defb 0f6h,055h,055h,078h,0ech,0aah,0a8h,0b0h,0d9h,055h,051h,060h,0eah,0aah,08ah,0c1h	; c494  .UUx.....UQ`....
	defb 051h,055h,055h,082h,0b2h,0aah,0a9h,001h,061h,055h,057h,002h,0f0h,0aah,0aeh,005h	; c4a4  QUU.....aUW.....
	defb 059h,055h,05eh,00ah,0e8h,0aah,0ach,005h,058h,055h,058h,00ah,0ech,0a2h,0b8h,015h	; c4b4  YU^.....XUX.....
	defb 0d4h,055h,070h,02ah,0fah,02ah,0b0h,015h,076h,055h,060h,02ah,0fah,02ah,0c0h,055h	; c4c4  .Up*.*..vU`*.*.U
	defb 0ffh,057h,080h,0aah,0ffh,02fh,000h,055h,0ffh,056h,000h,0abh,0ffh,02ch,001h,057h	; c4d4  .W.../.U.V...,.W
	defb 0ffh,058h,00ah,0aeh,0ffh,0b0h,015h,05ch,0ffh,060h,0aah,0b8h,0ffh,045h,055h,050h	; c4e4  .X.....\.`...EUP
	defb 0f6h,0eah,0aah,0b0h,0edh,0d5h,055h,060h,057h,0aah,0aah,0c0h,0efh,055h,055h,080h	; c4f4  ......U`W....UU.
	defb 0d2h,0aah,0abh,000h,0b5h,055h,057h,001h,05ah,0aah,0aah,000h,0edh,055h,056h,001h	; c504  .....UW.Z....UV.
	defb 0ffh,0aah,0aeh,002h,0ffh,055h,05ch,001h,0ffh,0aah,0a8h,002h,0ffh,095h,058h,005h	; c514  .....U\.......X.
	defb 0ffh,0cah,0b0h,00eh,0ffh,0a5h,0f0h,015h,0ffh,0f1h,0e0h,02ah,0ffh,0f1h,080h,055h	; c524  ...........*...U
	defb 03fh,053h,080h,0aah,05fh,0f7h,001h,055h,00fh,0deh,002h,0aah,02fh,0b8h,003h,055h	; c534  ?S.._..U..../..U
	defb 01fh,0d8h,00ah,0aah,0afh,0b0h,055h,055h,07fh,042h,0aah,0aah,07fh,045h,055h,055h	; c544  ......UU.B...EUU
	defb 0ffh,08ah,0aah,0a8h,0ffh,085h,0d5h,055h,0ffh,0cbh,0eah,0aah,0ffh,0c5h,055h,055h	; c554  .......U......UU
	defb 0ffh,082h,0aah,0aah,0ffh,085h,055h,055h,0ffh,00ah,0aah,0bah,0ffh,015h,055h,055h	; c564  ......UU......UU
	defb 0deh,02ah,0aah,0a2h,0fah,055h,055h,055h,054h,02ah,0aah,0aah,0ech,055h,055h,055h	; c574  .*...UUUT*...UUU
	defb 0d4h,08ah,0aah,0abh,0a8h,055h,055h,055h,058h,02ah,0aah,0abh,0ach,055h,055h,057h	; c584  .....UUUX*...UUW
	defb 056h,02ah,0aah,0afh,0abh,011h,055h,056h,054h,08ah,0aah,0ach,0aah,0c5h,055h,05ch	; c594  V*....UVT.....U\
	defb 05dh,04ah,0aah,0b8h,0aah,0c5h,055h,058h,055h,062h,0aah,0b0h,0aeh,095h,055h,060h	; c5a4  ]J....UXUb....U`
	defb 0ffh,0ffh,0aah,0e0h,0ffh,0ffh,055h,060h,0ffh,0ffh,0aah,0c0h,0ffh,0ffh,055h,0c1h	; c5b4  ......U`......U.
	defb 0ffh,0ffh,0abh,082h,0ffh,0ffh,0d5h,095h,0ffh,0ffh,0abh,02ah,0ffh,0ffh,057h,055h	; c5c4  ...........*..WU
	defb 037h,07fh,0eeh,022h,021h,0cfh,0fch,045h,010h,017h,0fch,0abh,042h,00fh,0f8h,055h	; c5d4  7.."!..E....B..U
	defb 000h,09fh,0b0h,0abh,000h,007h,0e1h,055h,000h,06fh,0e0h,0abh,004h,03fh,0e9h,057h	; c5e4  .......U.o...?.W
	defb 000h,0ffh,0d2h,0a6h,004h,0ffh,0a9h,04eh,021h,0ffh,092h,0ach,001h,0ffh,0a9h,048h	; c5f4  .......N!......H
	defb 00ah,0ffh,0d2h,0b8h,00fh,0ffh,025h,030h,003h,0ffh,04ah,0a0h,047h,0ffh,014h,0e0h	; c604  ......%0..J.G...
	defb 007h,0deh,02ah,0c0h,00fh,0ach,055h,080h,02fh,0cch,02bh,080h,017h,0bch,053h,005h	; c614  ..*...U./.+...S.
	defb 05fh,0d8h,0a3h,00ah,03fh,0b9h,046h,055h,03fh,0e2h,09fh,0aah,07fh,0e5h,03bh,0d1h	; c624  _...?.FU?.....;.
	defb 000h,000h,000h,0c1h,000h,000h,018h,0eeh,008h,000h,008h,095h,000h,000h,000h,0ebh	; c634  ................
	defb 000h,000h,041h,01fh,000h,000h,000h,003h,000h,000h,004h,01fh,000h,000h,000h,039h	; c644  ..A............9
	defb 000h,000h,000h,063h,000h,040h,000h,03ch,000h,000h,000h,000h,000h,000h,000h,000h	; c654  ...c.@.<........
	defb 000h,000h,020h,0c0h,000h,000h,000h,00ch,000h,000h,000h,016h,000h,004h,000h,01ch	; c664  .. .............
	defb 000h,000h,000h,000h,000h,000h,004h,000h,001h,000h,000h,001h,000h,000h,000h,000h	; c674  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,020h,000h,000h,000h,000h	; c684  ..........  ....
	defb 000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h	; c694  ................
	defb 020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h	; c6a4   ...............
	defb 0ffh,0d5h,001h,0c0h,0ffh,0aah,0aah,0c0h,0ffh,0d5h,054h,080h,0ffh,0eah,0abh,080h	; c6b4  ..........T.....
	defb 0ffh,0d5h,057h,000h,0ffh,0aah,0abh,000h,0ffh,0d5h,052h,000h,0ffh,0eah,0aeh,001h	; c6c4  ..W.......R.....
	defb 03fh,0d5h,05ch,002h,05fh,0cah,0ach,005h,00fh,0e5h,058h,002h,02fh,0f2h,0b8h,005h	; c6d4  ?.\._.....X./...
	defb 01fh,0fdh,070h,00ah,0afh,0fah,0e0h,015h,07fh,0d9h,040h,00ah,07fh,0feh,0c0h,014h	; c6e4  ..p.......@.....
	defb 0ffh,0d4h,080h,02ah,0ffh,0edh,080h,054h,0ffh,055h,000h,0a8h,0ffh,0abh,001h,051h	; c6f4  ...*...T.U.....Q
	defb 0ffh,0d6h,000h,0abh,0ffh,0aeh,001h,057h,0ffh,05ch,002h,0a6h,0ffh,0b8h,005h,04eh	; c704  .......W.\.....N
	defb 075h,060h,002h,08ch,0bah,0e0h,015h,058h,075h,080h,02ah,099h,0abh,000h,055h,012h	; c714  u`.....Xu.*...U.
	defb 056h,000h,0aah,0b1h,0ach,005h,055h,032h,05ch,00ah,0bah,061h,0b8h,055h,054h,060h	; c724  V.....U2\..a.UT`
	defb 0c4h,055h,056h,002h,0c8h,0aah,0bch,001h,096h,055h,038h,002h,02ch,02ah,0f0h,001h	; c734  .UV......U8.,*..
	defb 058h,055h,0c0h,002h,0b8h,0abh,000h,001h,071h,056h,000h,002h,0e0h,0ach,000h,004h	; c744  XU......qV......
	defb 0e1h,05ch,000h,002h,0cah,0b8h,000h,005h,0c5h,058h,000h,009h,082h,090h,000h,017h	; c754  .\.......X......
	defb 005h,070h,000h,02bh,00ah,0e0h,000h,056h,015h,060h,000h,02eh,02ah,0c0h,000h,05ch	; c764  .p.+...V.`..*..\
	defb 055h,0c0h,000h,0a8h,0abh,080h,001h,058h,057h,000h,002h,090h,0aeh,000h,005h,070h	; c774  U......XW......p
	defb 056h,000h,00ah,0e0h,0ach,000h,005h,041h,05ch,000h,00ah,0c0h,0b8h,000h,015h,081h	; c784  V......A\.......
	defb 070h,000h,009h,002h,0e0h,000h,057h,004h,0e0h,000h,0aeh,002h,0c0h,000h,056h,001h	; c794  p.....W.......V.
	defb 080h,000h,0aeh,002h,000h,001h,058h,005h,000h,002h,0b8h,002h,000h,005h,050h,005h	; c7a4  ......X.......P.
	defb 000h,002h,0b0h,00ah,000h,005h,060h,015h,000h,02ah,0e0h,00ah,000h,055h,0c0h,005h	; c7b4  ......`..*...U..
	defb 000h,0abh,080h,002h,001h,057h,000h,005h,000h,0abh,000h,00ah,001h,052h,000h,004h	; c7c4  .....W.......R..
	defb 002h,0aeh,000h,00ah,005h,056h,000h,015h,00ah,0ach,000h,02ah,005h,054h,000h,015h	; c7d4  .....V.....*.T..
	defb 00ah,0ach,000h,02ah,055h,05ch,000h,055h,0aah,0a8h,000h,0aah,055h,058h,000h,055h	; c7e4  ...*U\.U....UX.U
	defb 0aah,0b0h,000h,0aah,055h,070h,001h,055h,0aah,0b0h,002h,0aah,055h,060h,005h,055h	; c7f4  ....Up.U....U`.U
	defb 0aah,0c0h,00ah,0abh,055h,080h,005h,057h,0abh,080h,00ah,0aah,057h,000h,015h,056h	; c804  ....U..W....W..V
	defb 0aeh,000h,0aah,0aeh,0fch,000h,055h,05eh,05ch,00ah,0aah,0bch,0b8h,055h,055h,05ch	; c814  ......U^\....UU\
	defb 0d0h,0aah,0aah,0b8h,0feh,055h,055h,031h,05fh,02eh,0aah,0e2h,0fbh,0e7h,055h,065h	; c824  .....UU1_.....Ue
	defb 000h,004h,0ffh,0ffh,010h,011h,0ffh,0ffh,000h,005h,0ffh,0ffh,000h,036h,0ffh,0ffh	; c834  .............6..
	defb 002h,01fh,0ffh,0ffh,000h,03fh,0ffh,0ffh,001h,0afh,0ffh,0ffh,040h,07fh,0ffh,0ffh	; c844  .....?......@...
	defb 000h,0ffh,07dh,075h,004h,0ffh,0fbh,08ah,001h,0ffh,0dfh,095h,013h,0ffh,0bch,00bh	; c854  ..}u............
	defb 003h,0ffh,0c0h,057h,002h,0ffh,080h,0aeh,00bh,0ffh,005h,058h,007h,0ffh,02ah,0f0h	; c864  ...W.......X..*.
	defb 007h,0feh,055h,0e0h,027h,0fch,0abh,082h,00fh,0fdh,055h,005h,01fh,0fah,0abh,00ah	; c874  ..U.'.....U.....
	defb 02bh,0f5h,056h,015h,007h,0aah,0ach,02ah,002h,0d4h,058h,055h,003h,08ah,0b8h,02ah	; c884  +.V....*..XU...*
	defb 008h,0e1h,070h,055h,006h,0beh,0c0h,0aah,040h,0d7h,0c1h,055h,005h,0aah,08ah,0aah	; c894  ..pU....@..U....
	defb 00fh,055h,095h,055h,02bh,0bbh,00ah,0abh,04fh,0d6h,015h,056h,07fh,0aeh,02ah,0bch	; c8a4  .U.U+...O..V..*.
	defb 0ffh,0dch,055h,078h,0ffh,0b8h,0aah,0b0h,0ffh,050h,055h,060h,0ffh,0b0h,0aah,0c0h	; c8b4  ..Ux.....PU`....
	defb 0ffh,061h,054h,0c0h,0ffh,0c2h,0a9h,080h,0ffh,0c5h,057h,000h,0ffh,08ah,0aeh,000h	; c8c4  .aT.......W.....
	defb 07fh,015h,05ch,000h,0bah,02ah,0b8h,000h,07eh,051h,050h,000h,0bch,02ah,0b0h,000h	; c8d4  ..\..*..~QP..*..
	defb 07ch,055h,0e0h,000h,0b8h,02bh,0c0h,000h,07eh,006h,000h,000h,0afh,07ch,000h,005h	; c8e4  |U...+..~....|..
	defb 0ffh,0f4h,000h,02ah,0ffh,0a8h,001h,055h,0ffh,050h,002h,0aah,0ffh,0b0h,005h,055h	; c8f4  ...*...U.P.....U
	defb 0ffh,062h,00ah,0aah,0ffh,0a1h,055h,055h,0ffh,072h,0aah,0aah,0ffh,0bfh,0feh,075h	; c904  .b....UU.r.....u
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,037h,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh	; c914  ........7.......
	defb 095h,0ffh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,013h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; c924  ................
	defb 001h,001h,0ffh,0ffh,000h,042h,0ffh,0ffh,000h,000h,0bfh,0ffh,000h,009h,0ffh,0ffh	; c934  .....B..........
	defb 008h,000h,07dh,0ffh,000h,002h,02fh,0ffh,000h,020h,037h,0ffh,000h,000h,008h,0ffh	; c944  ..}.../.. 7.....
	defb 000h,000h,017h,077h,000h,000h,043h,0feh,020h,000h,004h,09fh,000h,000h,008h,03fh	; c954  ...w..C. ......?
	defb 000h,008h,000h,039h,000h,000h,002h,003h,008h,000h,020h,022h,000h,000h,000h,000h	; c964  ...9...... "....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; c974  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; c984  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; c994  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; c9a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h	; c9b4  ................
	defb 010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h	; c9c4  ...........@....
	defb 000h,000h,008h,000h,000h,000h,000h,080h,000h,000h,000h,002h,002h,002h,000h,000h	; c9d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,040h,008h,041h,000h,000h,080h,005h	; c9e4  ........@@.A....
	defb 000h,000h,000h,003h,000h,000h,080h,0adh,004h,004h,000h,0efh,000h,000h,000h,0f5h	; c9f4  ................
	defb 000h,000h,010h,07fh,000h,000h,000h,0ffh,010h,010h,001h,0ffh,000h,000h,005h,077h	; ca04  ...............w
	defb 008h,008h,001h,0ffh,000h,000h,087h,0ffh,000h,000h,003h,0ffh,000h,000h,007h,0ffh	; ca14  ................
	defb 000h,000h,01eh,0ffh,020h,020h,01fh,0ffh,000h,000h,077h,0ffh,080h,080h,03fh,0ffh	; ca24  ....  ....w...?.
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; ca34  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; ca44  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; ca54  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; ca64  ................
	defb 000h,000h,010h,000h,081h,001h,000h,000h,0e0h,040h,000h,000h,080h,000h,000h,040h	; ca74  .........@.....@
	defb 0eah,000h,000h,000h,0fch,000h,000h,000h,0beh,082h,010h,002h,0f7h,0a0h,001h,000h	; ca84  ................
	defb 0ffh,0c0h,000h,000h,0ffh,0b5h,001h,000h,0ffh,0f7h,000h,020h,0ffh,0afh,000h,000h	; ca94  ........... ....
	defb 0ffh,0feh,008h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,080h,008h,0ffh,0eeh,0a0h,000h	; caa4  ................
	defb 0ffh,0ffh,080h,080h,0ffh,0ffh,042h,000h,0ffh,0fdh,000h,000h,0ffh,0ffh,090h,000h	; cab4  ......B.........
	defb 0ffh,0beh,000h,010h,0ffh,0f4h,040h,000h,0ffh,0ech,004h,000h,0ffh,010h,000h,000h	; cac4  ......@.........
	defb 0eeh,0e8h,000h,000h,07fh,0c2h,000h,000h,0f9h,020h,000h,004h,0fch,010h,000h,000h	; cad4  ......... ......
	defb 09ch,000h,010h,000h,0c0h,040h,000h,000h,044h,004h,000h,010h,000h,000h,000h,000h	; cae4  .....@..D.......
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; caf4  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; cb04  ..........@.....
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; cb14  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; cb24  ..........@.....
	defb 001h,000h,004h,008h,000h,000h,000h,000h,022h,010h,010h,004h,082h,041h,041h,040h	; cb34  ........"....AA@
	defb 02ah,088h,088h,0edh,04bh,0d7h,0d7h,0fch,0dfh,08eh,08eh,0fbh,06dh,0dfh,0dfh,0ffh	; cb44  *...K.......m...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cb64  ................
	defb 0ffh,0fdh,06fh,0ffh,0ffh,0dfh,0bah,0ffh,0f6h,03bh,0f3h,06fh,078h,091h,028h,01eh	; cb74  ..o......;.ox.(.
	defb 0fah,082h,092h,05fh,0cch,000h,000h,033h,0aah,002h,040h,055h,020h,020h,004h,004h	; cb84  ..._...3..@U  ..
	defb 000h,000h,000h,000h,000h,000h,001h,000h,020h,000h,020h,000h,000h,000h,000h,000h	; cb94  ........ . .....
	defb 000h,008h,000h,008h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,000h,000h	; cba4  ................
	defb 010h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,040h	; cbb4  .............@.@
	defb 040h,000h,004h,000h,000h,000h,000h,000h,000h,002h,000h,002h,001h,000h,001h,000h	; cbc4  @...............
	defb 010h,001h,000h,008h,040h,000h,000h,002h,0e8h,022h,010h,017h,0c0h,082h,041h,003h	; cbd4  ....@...."....A.
	defb 0f6h,02ah,088h,06fh,0beh,04bh,0d7h,07dh,0ffh,0dfh,08eh,0ffh,0dfh,06fh,0dfh,0fbh	; cbe4  .*.o.K.}.....o..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cbf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cc04  ................
	defb 0fbh,0fdh,0fdh,0fbh,0bch,0dfh,0dfh,0bch,070h,03bh,03bh,070h,040h,091h,091h,040h	; cc14  ........p;;p@..@
	defb 014h,080h,082h,014h,020h,000h,000h,020h,000h,002h,000h,004h,000h,000h,008h,000h	; cc24  .... .. ........
	defb 001h,0bfh,0f9h,000h,040h,0ffh,0feh,000h,001h,0ffh,0fch,020h,00bh,0ffh,0ech,000h	; cc34  ....@...... ....
	defb 001h,0ffh,074h,000h,003h,0ffh,042h,000h,020h,0ffh,0e0h,008h,003h,0ffh,080h,000h	; cc44  ..t...B. .......
	defb 001h,0ffh,0e1h,010h,040h,0ffh,070h,000h,001h,0ffh,0c0h,000h,00bh,0ffh,0c8h,000h	; cc54  ....@.p.........
	defb 007h,0ffh,0b0h,000h,002h,0ffh,0e2h,000h,009h,0ffh,0f8h,000h,000h,0ffh,0feh,001h	; cc64  ................
	defb 001h,03fh,0ffh,001h,080h,05eh,0fdh,040h,000h,003h,0ffh,000h,008h,009h,0ffh,088h	; cc74  .?...^.@........
	defb 000h,003h,0ffh,0c0h,002h,003h,0ffh,002h,020h,024h,0feh,0a0h,000h,003h,0ffh,0e0h	; cc84  ........ $......
	defb 001h,003h,0ffh,081h,000h,04fh,0ffh,0c0h,000h,027h,0ffh,080h,008h,07bh,0ffh,088h	; cc94  .....O...'...{..
	defb 000h,09fh,0ffh,000h,002h,027h,0fch,002h,021h,0bfh,0ffh,020h,000h,0ffh,0ffh,000h	; cca4  .....'..!.. ....
	defb 001h,003h,0ffh,0e1h,000h,046h,0ffh,040h,000h,00fh,0ffh,0e0h,040h,00bh,0ffh,0c8h	; ccb4  .....F.@....@...
	defb 000h,001h,0ffh,050h,002h,007h,0ffh,0a2h,000h,023h,0ffh,0a8h,000h,006h,0ffh,080h	; ccc4  ...P.....#......
	defb 000h,00fh,0ffh,0d1h,000h,047h,0ffh,068h,000h,000h,0ffh,0f0h,010h,009h,0ffh,0e8h	; ccd4  .....G.h........
	defb 000h,000h,0ffh,0feh,000h,003h,0ffh,0fah,000h,02fh,0ffh,0f0h,000h,005h,0ffh,0dah	; cce4  ........./......
	defb 001h,001h,0ffh,0ffh,000h,042h,05fh,0ffh,000h,000h,0ffh,0feh,000h,008h,08fh,0ffh	; ccf4  .....B_.........
	defb 000h,000h,037h,0fdh,002h,002h,0afh,0fdh,000h,020h,07fh,0feh,000h,000h,0ffh,0ffh	; cd04  ..7...... ......
	defb 000h,003h,0ffh,0ddh,000h,041h,0ffh,078h,040h,002h,0ffh,0f0h,000h,009h,0ffh,0c8h	; cd14  .....A.x@.......
	defb 000h,000h,0ffh,0e0h,002h,003h,0ffh,0c2h,000h,02dh,0ffh,060h,000h,007h,0ffh,0c0h	; cd24  .........-.`....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; cd34  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; cd44  ................
	defb 000h,000h,010h,000h,081h,001h,000h,000h,0e0h,040h,000h,000h,080h,000h,000h,040h	; cd54  .........@.....@
	defb 0eah,000h,000h,000h,0fch,000h,000h,000h,0beh,082h,010h,002h,0f7h,0a0h,001h,000h	; cd64  ................
	defb 0ffh,0c0h,000h,000h,0ffh,0b5h,001h,000h,0ffh,0f7h,000h,020h,0ffh,0afh,000h,000h	; cd74  ........... ....
	defb 0ffh,0feh,008h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,080h,008h,0ffh,0eeh,0a0h,000h	; cd84  ................
	defb 07fh,0ffh,080h,010h,07bh,0ffh,0e1h,000h,04fh,0ffh,0c0h,000h,01fh,0ffh,0e0h,000h	; cd94  ....{...O.......
	defb 00ah,0ffh,078h,000h,001h,0ffh,0f8h,004h,002h,0ffh,0eeh,000h,020h,0ffh,0fch,001h	; cda4  ..x......... ...
	defb 001h,007h,0ffh,089h,000h,042h,0ffh,0d0h,000h,001h,0ffh,0c2h,008h,00ah,0ffh,0e8h	; cdb4  .....B..........
	defb 000h,003h,0ffh,0d8h,000h,003h,0ffh,0fah,000h,027h,0ffh,0fch,000h,006h,0ffh,0eeh	; cdc4  .........'......
	defb 001h,001h,0ffh,0ffh,000h,042h,0ffh,0ffh,000h,000h,0bfh,0ffh,000h,009h,0ffh,0ffh	; cdd4  .....B..........
	defb 008h,000h,07dh,0ffh,000h,002h,02fh,0ffh,000h,020h,037h,0ffh,000h,000h,008h,0ffh	; cde4  ..}.../.. 7.....
	defb 000h,000h,017h,077h,000h,000h,043h,0feh,020h,000h,004h,09fh,000h,000h,008h,03fh	; cdf4  ...w..C. ......?
	defb 000h,008h,000h,039h,000h,000h,002h,003h,008h,000h,020h,022h,000h,000h,000h,000h	; ce04  ...9...... "....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; ce14  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; ce24  ................
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; ce34  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; ce44  ..........@.....
	defb 000h,008h,000h,000h,000h,000h,080h,081h,000h,000h,002h,007h,002h,000h,000h,001h	; ce54  ................
	defb 000h,000h,000h,057h,000h,000h,000h,03fh,040h,008h,041h,07dh,000h,080h,005h,0efh	; ce64  ...W...?@.A}....
	defb 000h,000h,003h,0ffh,000h,080h,0adh,0ffh,004h,000h,0efh,0ffh,000h,000h,0f5h,0ffh	; ce74  ................
	defb 000h,010h,07fh,0ffh,000h,000h,0ffh,0ffh,010h,001h,0ffh,0ffh,000h,005h,077h,0ffh	; ce84  ..............w.
	defb 008h,001h,0ffh,0feh,000h,087h,0ffh,0deh,000h,003h,0ffh,0f2h,000h,007h,0ffh,0f8h	; ce94  ................
	defb 000h,01eh,0ffh,050h,020h,01fh,0ffh,080h,000h,077h,0ffh,040h,080h,03fh,0ffh,004h	; cea4  ...P ....w.@.?..
	defb 091h,0ffh,0e0h,080h,00bh,0ffh,042h,000h,043h,0ffh,080h,000h,017h,0ffh,050h,010h	; ceb4  ......B.C.....P.
	defb 01bh,0ffh,0c0h,000h,05fh,0ffh,0c0h,000h,03fh,0ffh,0e4h,000h,077h,0ffh,060h,000h	; cec4  ...._...?...w.`.
	defb 0ffh,0ffh,080h,080h,0ffh,0ffh,042h,000h,0ffh,0fdh,000h,000h,0ffh,0ffh,090h,000h	; ced4  ......B.........
	defb 0ffh,0beh,000h,010h,0ffh,0f4h,040h,000h,0ffh,0ech,004h,000h,0ffh,010h,000h,000h	; cee4  ......@.........
	defb 0eeh,0e8h,000h,000h,07fh,0c2h,000h,000h,0f9h,020h,000h,004h,0fch,010h,000h,000h	; cef4  ......... ......
	defb 09ch,000h,010h,000h,0c0h,040h,000h,000h,044h,004h,000h,010h,000h,000h,000h,000h	; cf04  .....@..D.......
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; cf14  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; cf24  ..........@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h	; cf34  ................
	defb 000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf44  ................
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf54  ................
	defb 000h,004h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf64  .... ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; cf74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; cf84  ................
	defb 000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf94  ................
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h	; cfa4  ................
	defb 000h,000h,002h,010h,000h,000h,000h,000h,080h,080h,000h,000h,008h,008h,040h,0c0h	; cfb4  ..............@.
	defb 000h,000h,000h,0c2h,000h,000h,000h,080h,04ch,040h,000h,000h,00ch,000h,000h,000h	; cfc4  ........L@......
	defb 004h,002h,002h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,040h,000h	; cfd4  .............@@.
	defb 000h,002h,000h,002h,000h,003h,000h,080h,040h,000h,000h,000h,002h,000h,000h,000h	; cfe4  ........@.......
	defb 000h,002h,010h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,000h,000h	; cff4  .............@..
	defb 000h,000h,002h,002h,000h,018h,080h,080h,040h,038h,000h,000h,002h,000h,000h,000h	; d004  ........@8......
	defb 000h,002h,010h,000h,000h,000h,000h,060h,080h,000h,000h,0a0h,008h,040h,000h,008h	; d014  .......`.....@..
	defb 000h,000h,002h,000h,000h,000h,080h,000h,041h,000h,000h,040h,000h,000h,000h,000h	; d024  ........A..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,002h,002h,00ch,008h,040h,010h	; d034  ........ .....@.
	defb 01eh,000h,000h,000h,01eh,000h,000h,000h,008h,000h,004h,000h,000h,000h,000h,0c0h	; d044  ................
	defb 000h,000h,000h,0e0h,000h,000h,080h,004h,000h,046h,000h,000h,040h,00fh,084h,000h	; d054  .........F..@...
	defb 000h,00fh,0c0h,000h,001h,00fh,0c0h,000h,000h,003h,0c0h,044h,000h,000h,000h,000h	; d064  ...........D....
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,008h,000h,008h,000h,000h	; d074  ................
	defb 000h,000h,010h,000h,000h,000h,000h,080h,026h,040h,000h,002h,007h,000h,000h,000h	; d084  ........&@......
	defb 003h,002h,030h,010h,000h,000h,078h,000h,000h,000h,07eh,000h,000h,040h,008h,000h	; d094  ..0...x...~..@..
	defb 040h,000h,000h,002h,008h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h,000h	; d0a4  @...............
	defb 0fbh,080h,0ffh,0ffh,0cfh,055h,0ffh,0ffh,083h,02bh,0ffh,0ffh,081h,0d7h,0ffh,0ffh	; d0b4  .....U...+......
	defb 080h,0eeh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0c0h,06fh,0ffh,0ffh,080h,07fh,0ffh,0ffh	; d0c4  .........o......
	defb 0c0h,0ffh,0fbh,0fch,0a0h,0ffh,0fbh,0ffh,040h,0ffh,0ffh,0b6h,0a0h,0ffh,06fh,0f5h	; d0d4  ........@.....o.
	defb 051h,0ffh,0fdh,098h,029h,0ffh,0deh,041h,053h,0ffh,0cah,000h,07fh,0ffh,0e0h,008h	; d0e4  Q...)..AS.......
	defb 07fh,0f7h,004h,000h,07fh,0ffh,080h,000h,07fh,0f8h,084h,000h,03fh,0f0h,080h,080h	; d0f4  ............?...
	defb 03fh,0fch,000h,000h,07fh,0f8h,020h,002h,07fh,0f2h,000h,000h,07fh,0b0h,000h,000h	; d104  ?..... .........
	defb 07fh,0ech,080h,010h,07fh,0f8h,000h,000h,0ffh,0f4h,001h,000h,0ffh,0feh,000h,000h	; d114  ................
	defb 0ffh,0fdh,020h,000h,0ffh,0beh,080h,020h,0ffh,0ffh,000h,000h,0ffh,0fah,090h,004h	; d124  .. .... ........
	defb 001h,051h,051h,0ffh,001h,0bah,0a1h,0ffh,001h,04fh,050h,0ffh,031h,0a7h,029h,0ffh	; d134  .QQ......OP.1.).
	defb 003h,0c3h,051h,0ffh,002h,0e1h,0abh,0ffh,003h,0d1h,0d7h,0ffh,042h,0a1h,0bfh,0ffh	; d144  ..Q.........B...
	defb 005h,0d1h,0ffh,0feh,007h,0e0h,0ffh,0ffh,007h,050h,0ffh,0e6h,007h,0a0h,0ffh,0ffh	; d154  .........P......
	defb 00fh,050h,0ffh,0ffh,03ah,0a0h,0ffh,0bah,00fh,070h,0ffh,0d2h,00bh,0b1h,0ffh,0e8h	; d164  .P..:....p......
	defb 005h,051h,0ffh,072h,007h,0abh,0ffh,0c0h,067h,055h,0ffh,0c0h,002h,0abh,0ffh,0a0h	; d174  .Q.r....gU......
	defb 003h,0d7h,0ffh,000h,003h,0afh,0ffh,080h,003h,0f7h,0ffh,010h,001h,0bfh,0ffh,000h	; d184  ................
	defb 031h,0ffh,0f7h,001h,001h,0ffh,0fdh,080h,003h,0ffh,07ch,000h,001h,0ffh,0e8h,080h	; d194  1.........|.....
	defb 003h,0ffh,0d0h,000h,01ah,0ffh,0e8h,000h,002h,0ffh,040h,010h,001h,0ffh,081h,000h	; d1a4  ..........@.....
	defb 0ffh,0ffh,001h,0c0h,0ffh,0ffh,0aah,0c0h,0ffh,0ffh,0d4h,080h,0ffh,0ffh,0ebh,080h	; d1b4  ................
	defb 0ffh,0ffh,077h,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0f6h,000h,0ffh,0ffh,0feh,001h	; d1c4  ..w.............
	defb 03fh,0dfh,0ffh,002h,0ffh,0dfh,0ffh,005h,06dh,0ffh,0ffh,002h,0afh,0f6h,0ffh,005h	; d1d4  ?.......m.......
	defb 019h,0bfh,0ffh,08ah,082h,07bh,0ffh,095h,000h,053h,0ffh,0cbh,010h,007h,0ffh,0ffh	; d1e4  .....{...S......
	defb 000h,020h,0efh,0ffh,000h,001h,0ffh,0ffh,000h,021h,01fh,0ffh,001h,001h,00fh,0ffh	; d1f4  . .......!......
	defb 000h,000h,03fh,0ffh,040h,004h,01fh,0ffh,000h,000h,04fh,0ffh,000h,000h,00dh,0ffh	; d204  ..?.@.....O.....
	defb 008h,001h,037h,0ffh,000h,000h,01fh,0ffh,000h,080h,02fh,0ffh,000h,000h,07fh,0ffh	; d214  ..7......./.....
	defb 000h,004h,0bfh,0ffh,004h,001h,07dh,0ffh,000h,000h,0ffh,0ffh,020h,009h,05fh,0ffh	; d224  ......}..... ._.
	defb 0ffh,08ah,0c2h,080h,0ffh,085h,0c5h,080h,0ffh,00ah,0c2h,080h,0ffh,094h,0c5h,08ch	; d234  ................
	defb 0ffh,08ah,0c3h,0c0h,0ffh,0d5h,087h,040h,0ffh,0ebh,08bh,0c0h,0ffh,0fdh,085h,042h	; d244  .......@.......B
	defb 07fh,0ffh,08bh,0a0h,0ffh,0ffh,007h,0e0h,067h,0ffh,00ah,0e0h,0ffh,0ffh,005h,0e0h	; d254  ........g.......
	defb 0ffh,0ffh,00ah,0f0h,05dh,0ffh,005h,05ch,04bh,0ffh,00eh,0f0h,017h,0ffh,08dh,0d0h	; d264  ....]..\K.......
	defb 04eh,0ffh,08ah,0a0h,003h,0ffh,0d5h,0e0h,003h,0ffh,0aah,0e6h,005h,0ffh,0d5h,040h	; d274  N..............@
	defb 000h,0ffh,0ebh,0c0h,001h,0ffh,0f5h,0c0h,008h,0ffh,0efh,0c0h,000h,0ffh,0fdh,080h	; d284  ................
	defb 080h,0efh,0ffh,08ch,001h,0bfh,0ffh,080h,000h,03eh,0ffh,0c0h,001h,017h,0ffh,080h	; d294  .........>......
	defb 000h,00bh,0ffh,0c0h,000h,017h,0ffh,058h,008h,002h,0ffh,040h,000h,081h,0ffh,080h	; d2a4  .......X...@....
	defb 005h,0ffh,064h,000h,001h,0ffh,0f0h,000h,003h,0ffh,0d1h,020h,037h,0ffh,0f8h,000h	; d2b4  ..d........ 7...
	defb 003h,0ffh,0fch,000h,003h,0ffh,0fah,080h,019h,0ffh,0fch,001h,001h,0ffh,0ffh,0c0h	; d2c4  ................
	defb 001h,07dh,0ffh,008h,001h,03eh,0ffh,080h,003h,017h,0ffh,020h,003h,017h,0ffh,080h	; d2d4  .}...>..... ....
	defb 01bh,01bh,0ffh,050h,003h,00bh,0ffh,094h,000h,08eh,0ffh,0f0h,000h,083h,0ffh,0ech	; d2e4  ...P............
	defb 0c0h,083h,0ffh,0ffh,006h,083h,0ffh,0ffh,000h,043h,0ffh,0ffh,000h,0c1h,0ffh,0ffh	; d2f4  .........C......
	defb 000h,0c1h,0ffh,0ffh,060h,041h,0ffh,0ffh,000h,0c0h,0ffh,0ffh,006h,040h,0ffh,0ffh	; d304  ....`A.......@..
	defb 000h,080h,06bh,0ffh,003h,000h,075h,07fh,007h,040h,02ah,01fh,00fh,0a0h,035h,017h	; d314  ..k...u..@*...5.
	defb 037h,0d0h,01ah,09fh,03fh,0e8h,015h,01bh,07fh,0d0h,01bh,08dh,07fh,0a8h,01fh,04eh	; d324  7...?..........N
	defb 07fh,0ffh,0b8h,020h,03fh,0ffh,0d4h,040h,07fh,0ffh,0a0h,000h,07fh,0ffh,0f4h,000h	; d334  ... ?..@........
	defb 06fh,0ffh,0e8h,000h,057h,0ffh,0fdh,020h,0efh,0ffh,0fah,000h,0d7h,0ffh,0fdh,044h	; d344  o...W.. .......D
	defb 0aah,09fh,0ffh,0a0h,0f5h,003h,0ffh,0c5h,0abh,023h,0ffh,0a8h,0ddh,051h,0ffh,0c8h	; d354  .........#...Q..
	defb 06bh,021h,0ffh,0e2h,0d5h,040h,0ffh,0d0h,0bbh,020h,0ffh,0f8h,055h,050h,0ffh,051h	; d364  k!...@... ..UP.Q
	defb 0abh,0a8h,03bh,0a0h,095h,054h,01fh,0c4h,0cbh,0aah,01eh,0a8h,055h,055h,00dh,0c0h	; d374  ..;..T......UU..
	defb 04bh,0aah,08eh,0e8h,077h,055h,04fh,0d2h,02ah,0eah,087h,0e0h,035h,0f5h,045h,0d0h	; d384  K...wUO.*...5.E.
	defb 01ah,0bah,0a6h,0bah,095h,05dh,053h,0d1h,01ah,0aeh,0a2h,0f8h,09dh,045h,053h,0fch	; d394  .....]S......ES.
	defb 04ah,09eh,0a9h,0eah,09dh,07ah,055h,0d0h,01ah,0b2h,0a9h,0a8h,037h,063h,051h,0f1h	; d3a4  J....zU.....7cQ.
	defb 000h,026h,0ffh,0a0h,000h,00fh,0ffh,080h,004h,08bh,0ffh,0c0h,000h,01fh,0ffh,0ech	; d3b4  .&..............
	defb 000h,03fh,0ffh,0c0h,001h,05fh,0ffh,0c0h,080h,03fh,0ffh,098h,003h,0ffh,0ffh,080h	; d3c4  .?..._...?......
	defb 010h,0ffh,0beh,080h,001h,0ffh,07ch,080h,004h,0ffh,0e8h,0c0h,001h,0ffh,0e8h,0c0h	; d3d4  ......|.........
	defb 00ah,0ffh,0d8h,0d8h,029h,0ffh,0d0h,0c0h,00fh,0ffh,071h,000h,037h,0ffh,0c1h,000h	; d3e4  ....).....q.7...
	defb 0ffh,0ffh,0c1h,003h,0ffh,0ffh,0c1h,060h,0ffh,0ffh,0c2h,000h,0ffh,0ffh,083h,000h	; d3f4  .......`........
	defb 0ffh,0ffh,083h,000h,0ffh,0ffh,082h,006h,0ffh,0ffh,007h,000h,0ffh,0ffh,006h,060h	; d404  ...............`
	defb 0ffh,0d6h,007h,000h,0feh,0aeh,003h,0c0h,0f8h,054h,003h,0e0h,0e8h,0ach,005h,0f0h	; d414  .........T......
	defb 0f9h,058h,00ah,0ech,0d8h,0a8h,015h,0fch,0b1h,0d8h,00ah,0f8h,072h,0f8h,015h,0c2h	; d424  .X..........r...
	defb 004h,01dh,0ffh,0feh,002h,02bh,0ffh,0fch,000h,005h,0ffh,0feh,000h,02fh,0ffh,0feh	; d434  .....+......./..
	defb 000h,017h,0ffh,0f6h,004h,0bfh,0ffh,0eah,000h,05fh,0ffh,0f7h,022h,0bfh,0ffh,0ebh	; d444  ........._.."...
	defb 005h,0ffh,0f9h,055h,0a3h,0ffh,0c0h,0afh,015h,0ffh,0c4h,0d5h,013h,0ffh,08ah,0bbh	; d454  ...U............
	defb 047h,0ffh,084h,0d6h,03bh,0ffh,002h,0abh,07fh,0ffh,004h,0ddh,0bah,0ffh,00ah,0aah	; d464  G...;...........
	defb 0ffh,0dch,015h,0d5h,0ffh,0f8h,02ah,0a9h,0ffh,078h,055h,0d3h,0ffh,0b0h,0aah,0aah	; d474  ......*..xU.....
	defb 0ffh,071h,055h,0d2h,0ffh,0f2h,0aah,0eeh,0ffh,0e1h,057h,054h,0ffh,0a2h,0afh,0ach	; d484  .qU.......WT....
	defb 0fdh,065h,05dh,058h,0ebh,0cah,0bah,0a9h,0ffh,045h,075h,058h,0ffh,0cah,0a2h,0b9h	; d494  .e]X.....EuX....
	defb 077h,095h,079h,052h,0ffh,0aah,05eh,0b9h,0f5h,095h,04dh,058h,0bfh,08ah,0c6h,0ech	; d4a4  w.yR..^...MX....
	defb 00dh,05dh,057h,05fh,007h,0aeh,0eah,0bfh,003h,0ddh,057h,07fh,000h,0ebh,0abh,0bfh	; d4b4  .]W_......W.....
	defb 000h,075h,0d5h,0d6h,000h,03ah,0fah,0beh,080h,00dh,05dh,0deh,000h,006h,0eeh,0eeh	; d4c4  .u...:....].....
	defb 000h,003h,075h,056h,008h,046h,0aeh,0eeh,018h,005h,057h,0deh,034h,007h,0bah,0aah	; d4d4  ..uV.F....W.4...
	defb 024h,00dh,057h,0deh,038h,00fh,0bah,0aah,000h,00dh,075h,0d7h,000h,01bh,0aeh,0bah	; d4e4  $.W.8.....u.....
	defb 000h,01dh,0f5h,056h,000h,01bh,0eeh,0aeh,000h,035h,0d7h,077h,000h,03ah,0aeh,0beh	; d4f4  ...V.....5.w.:..
	defb 004h,025h,0d7h,05eh,000h,02ah,0ebh,0aeh,000h,075h,055h,0deh,000h,06ah,0eah,0fch	; d504  .%.^.*...uU..j..
	defb 000h,055h,075h,0d9h,040h,06eh,0bbh,0b8h,0c0h,055h,05fh,078h,000h,06ah,0bah,0f6h	; d514  .Uu.@n...U_x.j..
	defb 000h,077h,05dh,0f2h,008h,02ah,0aah,0fch,080h,025h,05dh,06eh,080h,03bh,0aah,0efh	; d524  .w]..*...%]n.;..
	defb 080h,015h,05fh,077h,000h,01bh,0bah,0feh,000h,017h,055h,078h,008h,03ah,0bfh,0b1h	; d534  .._w......Ux.:..
	defb 000h,025h,075h,070h,000h,06eh,0eeh,0b8h,000h,055h,07dh,0deh,000h,0eah,0eah,0bfh	; d544  .%up.n...U}.....
	defb 001h,0ddh,055h,073h,0ffh,0aah,0eah,0f9h,0fdh,05dh,07fh,08fh,0aah,0aeh,0bfh,0a0h	; d554  ..Us.....]......
	defb 05fh,055h,05fh,0e4h,0aah,0aah,0bfh,0f3h,057h,057h,07eh,0f1h,0ebh,0aah,0bch,018h	; d564  _U_.....WW~.....
	defb 0f5h,0d5h,07fh,01ah,03eh,0aah,0feh,0a8h,00fh,0d5h,0e3h,0d8h,00fh,0eah,0c3h,07ch	; d574  ....>..........|
	defb 007h,07dh,0fdh,0bch,003h,0beh,0ffh,0e6h,080h,0d7h,0ffh,017h,044h,06bh,0ffh,0e9h	; d584  .}..........Dk..
	defb 086h,035h,0ffh,0f6h,000h,01ah,0bfh,0deh,040h,01dh,05fh,0eeh,000h,006h,0afh,0feh	; d594  .5......@._.....
	defb 01fh,087h,0d7h,0f7h,0beh,086h,0fbh,0fbh,03ch,087h,05dh,0ffh,010h,082h,0eah,0f9h	; d5a4  ........<.].....
	defb 019h,003h,075h,07dh,006h,003h,0bah,0bfh,000h,031h,055h,0fdh,0e0h,001h,0aah,0feh	; d5b4  ..u}.....1U.....
	defb 07ch,004h,0d5h,05ch,0bfh,00dh,0aeh,0aeh,05fh,0efh,075h,05eh,0aah,0feh,0bah,0aeh	; d5c4  |..\...._.u^....
	defb 0ddh,057h,055h,056h,0fah,0abh,0abh,0aeh,01fh,055h,0d5h,076h,002h,0aah,0abh,0bah	; d5d4  .WUV.....U.v....
	defb 001h,0d5h,0d5h,057h,000h,0fah,0ebh,0bbh,000h,03dh,0d5h,05dh,018h,00eh,0eah,0abh	; d5e4  ...W.....=.]....
	defb 006h,007h,075h,055h,041h,003h,0bah,0efh,000h,000h,0d5h,055h,0f0h,010h,0eah,0efh	; d5f4  ..uUA......U....
	defb 072h,000h,077h,0fdh,013h,000h,03bh,0bbh,038h,000h,01dh,055h,038h,000h,00fh,0bbh	; d604  r.w...;.8..U8...
	defb 06ch,00ch,005h,0d7h,0d4h,004h,006h,0abh,0ach,040h,003h,057h,0d6h,000h,022h,0ebh	; d614  l........@.W..".
	defb 0aah,000h,003h,057h,076h,000h,001h,0aeh,0dah,020h,001h,0d6h,08ch,023h,081h,0aeh	; d624  ...Wv.... ...#..
	defb 000h,000h,007h,0fch,000h,001h,03fh,087h,040h,040h,078h,005h,008h,00ah,0f0h,040h	; d634  ......?.@@x....@
	defb 000h,007h,0eah,08ah,000h,00ch,055h,055h,000h,028h,07ah,0aah,003h,03eh,01fh,055h	; d644  ......UU.(z..>.U
	defb 007h,0ffh,0ffh,0ffh,023h,0e7h,0ffh,0ffh,007h,095h,0ffh,0ffh,007h,02bh,0ffh,0ffh	; d654  ....#........+..
	defb 006h,03dh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,023h,0f3h,0ffh,0ffh,000h,0c4h,0ffh,0ffh	; d664  .=......#.......
	defb 000h,0ffh,0ffh,004h,001h,0ffh,0fch,000h,013h,0ffh,0e1h,000h,007h,0ffh,0f0h,000h	; d674  ................
	defb 03fh,0ffh,080h,000h,06fh,0ffh,000h,000h,047h,0ffh,002h,064h,07fh,0ffh,080h,0e0h	; d684  ?...o...G..d....
	defb 0ffh,0feh,0c0h,0c0h,0ffh,0fdh,0c0h,000h,0ffh,0feh,0f0h,000h,0ffh,0f5h,05ah,000h	; d694  ..............Z.
	defb 0ffh,0eah,0b0h,002h,0ffh,0d5h,0e0h,010h,0ffh,0ebh,0e0h,000h,0ffh,0d7h,060h,000h	; d6a4  ..............`.
	defb 0ffh,0aah,0bah,0b8h,0ffh,0d5h,055h,05bh,0ffh,0aah,0bah,0aeh,0ffh,0d5h,0fdh,057h	; d6b4  ......U[.......W
	defb 0ffh,0eah,0aeh,0aah,0ffh,0f5h,055h,057h,0ffh,0feh,0aeh,0aah,0ffh,0ffh,0d5h,05dh	; d6c4  ......UW.......]
	defb 06fh,0ffh,0ffh,0bah,047h,0ffh,0ffh,0d5h,0c1h,0ffh,0ffh,0aah,0abh,0ffh,0ffh,0d5h	; d6d4  o...G...........
	defb 0d4h,0ffh,0ffh,0fah,0efh,0ffh,0ffh,0f5h,03dh,0ffh,0ffh,0fah,008h,0ffh,0ffh,0ffh	; d6e4  ........=.......
	defb 007h,07bh,0c3h,0ffh,000h,038h,08bh,0ffh,021h,033h,094h,0ffh,000h,01eh,0ebh,0ffh	; d6f4  .{...8..!3......
	defb 008h,020h,03fh,0ffh,000h,000h,03dh,0ffh,000h,082h,031h,0ffh,008h,006h,01ah,0ffh	; d704  . ?...=...1.....
	defb 000h,000h,02fh,061h,000h,020h,00fh,0c0h,04ch,000h,09fh,000h,008h,000h,01eh,010h	; d714  ../a. ..L.......
	defb 000h,000h,00eh,02ah,000h,00ch,01dh,055h,002h,000h,04eh,0afh,040h,000h,007h,0ffh	; d724  ...*...U..N.@...
	defb 000h,000h,000h,007h,000h,000h,001h,03fh,001h,040h,040h,078h,010h,008h,00ah,0f0h	; d734  .......?.@@x....
	defb 000h,000h,007h,0eah,000h,000h,00ch,055h,032h,000h,028h,07ah,030h,003h,03eh,01fh	; d744  .......U2.(z0.>.
	defb 020h,007h,0ffh,0ffh,000h,023h,0e7h,0ffh,001h,007h,095h,0ffh,010h,007h,02bh,0ffh	; d754   ....#........+.
	defb 000h,006h,03dh,0ffh,000h,003h,0ffh,0ffh,002h,023h,0f3h,0ffh,040h,000h,0c4h,0ffh	; d764  ..=......#..@...
	defb 000h,000h,0ffh,0ffh,000h,001h,0ffh,0fch,001h,013h,0ffh,0e1h,010h,007h,0ffh,0f0h	; d774  ................
	defb 000h,03fh,0ffh,080h,000h,06fh,0ffh,000h,002h,047h,0ffh,002h,040h,07fh,0ffh,080h	; d784  .?...o...G..@...
	defb 000h,0ffh,0feh,0c0h,000h,0ffh,0fdh,0c0h,001h,0ffh,0feh,0f0h,010h,0ffh,0f5h,05ah	; d794  ...............Z
	defb 001h,0ffh,0eah,0b0h,001h,0ffh,0d5h,0e0h,083h,0ffh,0ebh,0e0h,001h,0ffh,0d7h,060h	; d7a4  ...............`
	defb 020h,0ffh,0aah,0bah,000h,0ffh,0d5h,055h,001h,0ffh,0aah,0bah,010h,0ffh,0d5h,0fdh	; d7b4   ......U........
	defb 000h,0ffh,0eah,0aeh,000h,0ffh,0f5h,055h,002h,0ffh,0feh,0aeh,040h,0ffh,0ffh,0d5h	; d7c4  .......U....@...
	defb 000h,06fh,0ffh,0ffh,000h,047h,0ffh,0ffh,001h,0c1h,0ffh,0ffh,010h,0abh,0ffh,0ffh	; d7d4  .o...G..........
	defb 000h,0d4h,0ffh,0ffh,000h,0efh,0ffh,0ffh,002h,03dh,0ffh,0ffh,040h,008h,0ffh,0ffh	; d7e4  .........=..@...
	defb 000h,007h,07bh,0c3h,000h,000h,038h,08bh,001h,021h,033h,094h,010h,000h,01eh,0ebh	; d7f4  ..{...8..!3.....
	defb 000h,008h,020h,03fh,000h,000h,000h,03dh,082h,000h,082h,031h,000h,008h,006h,01ah	; d804  .. ?...=...1....
	defb 000h,000h,000h,02fh,000h,000h,020h,00fh,001h,04ch,000h,09fh,010h,008h,000h,01eh	; d814  .../.. ..L......
	defb 000h,000h,000h,00eh,000h,000h,00ch,01dh,032h,002h,000h,04eh,030h,040h,000h,007h	; d824  ........2..N0@..
	defb 03fh,0e0h,000h,000h,0e1h,0fch,080h,000h,0a0h,01eh,002h,002h,002h,00fh,050h,010h	; d834  ?.............P.
	defb 051h,057h,0e0h,000h,0aah,0aah,030h,000h,055h,05eh,014h,000h,0aah,0f8h,07ch,0c0h	; d844  QW....0.U^....|.
	defb 0ffh,0ffh,0ffh,0e0h,0ffh,0ffh,0e7h,0c4h,0ffh,0ffh,0a9h,0e0h,0ffh,0ffh,0d4h,0e0h	; d854  ................
	defb 0ffh,0ffh,0bch,060h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0cfh,0c4h,0ffh,0ffh,023h,000h	; d864  ...`..........#.
	defb 020h,0ffh,0ffh,000h,000h,03fh,0ffh,080h,000h,087h,0ffh,0c8h,000h,00fh,0ffh,0e0h	; d874   ....?..........
	defb 000h,001h,0ffh,0fch,000h,000h,0ffh,0f6h,026h,040h,0ffh,0e2h,007h,001h,0ffh,0feh	; d884  ........&@......
	defb 003h,003h,07fh,0ffh,000h,003h,0bfh,0ffh,000h,00fh,07fh,0ffh,000h,05ah,0afh,0ffh	; d894  .............Z..
	defb 040h,00dh,057h,0ffh,008h,007h,0abh,0ffh,000h,007h,0d7h,0ffh,000h,006h,0ebh,0ffh	; d8a4  @.W.............
	defb 01dh,05dh,055h,0ffh,0dah,0aah,0abh,0ffh,075h,05dh,055h,0ffh,0eah,0bfh,0abh,0ffh	; d8b4  .]U.....u]U.....
	defb 055h,075h,057h,0ffh,0eah,0aah,0afh,0ffh,055h,075h,07fh,0ffh,0bah,0abh,0ffh,0ffh	; d8c4  UuW.....Uu......
	defb 05dh,0ffh,0ffh,0f6h,0abh,0ffh,0ffh,0e2h,055h,0ffh,0ffh,083h,0abh,0ffh,0ffh,0d5h	; d8d4  ].......U.......
	defb 05fh,0ffh,0ffh,02bh,0afh,0ffh,0ffh,0f7h,05fh,0ffh,0ffh,0bch,0ffh,0ffh,0ffh,010h	; d8e4  _..+...._.......
	defb 0ffh,0c3h,0deh,0e0h,0ffh,0d1h,01ch,000h,0ffh,029h,0cch,084h,0ffh,0d7h,078h,000h	; d8f4  .........)....x.
	defb 0ffh,0fch,004h,010h,0ffh,0bch,000h,000h,0ffh,08ch,041h,000h,0ffh,058h,060h,010h	; d904  ..........A..X`.
	defb 086h,0f4h,000h,000h,003h,0f0h,004h,000h,000h,0f9h,000h,032h,008h,078h,000h,010h	; d914  ...........2.x..
	defb 054h,070h,000h,000h,0aah,0b8h,030h,000h,0f5h,072h,000h,040h,0ffh,0e0h,000h,002h	; d924  Tp....0..r.@....
	defb 0e0h,000h,000h,000h,0fch,080h,000h,000h,01eh,002h,002h,080h,00fh,050h,010h,008h	; d934  .............P..
	defb 057h,0e0h,000h,000h,0aah,030h,000h,000h,05eh,014h,000h,04ch,0f8h,07ch,0c0h,00ch	; d944  W....0..^..L.|..
	defb 0ffh,0ffh,0e0h,004h,0ffh,0e7h,0c4h,000h,0ffh,0a9h,0e0h,080h,0ffh,0d4h,0e0h,008h	; d954  ................
	defb 0ffh,0bch,060h,000h,0ffh,0ffh,0c0h,000h,0ffh,0cfh,0c4h,040h,0ffh,023h,000h,002h	; d964  ..`........@.#..
	defb 0ffh,0ffh,000h,000h,03fh,0ffh,080h,000h,087h,0ffh,0c8h,080h,00fh,0ffh,0e0h,008h	; d974  ....?...........
	defb 001h,0ffh,0fch,000h,000h,0ffh,0f6h,000h,040h,0ffh,0e2h,040h,001h,0ffh,0feh,002h	; d984  ........@..@....
	defb 003h,07fh,0ffh,000h,003h,0bfh,0ffh,000h,00fh,07fh,0ffh,080h,05ah,0afh,0ffh,008h	; d994  ............Z...
	defb 00dh,057h,0ffh,080h,007h,0abh,0ffh,080h,007h,0d7h,0ffh,0c1h,006h,0ebh,0ffh,080h	; d9a4  .W..............
	defb 05dh,055h,0ffh,004h,0aah,0abh,0ffh,000h,05dh,055h,0ffh,080h,0bfh,0abh,0ffh,008h	; d9b4  ]U......]U......
	defb 075h,057h,0ffh,000h,0aah,0afh,0ffh,000h,075h,07fh,0ffh,040h,0abh,0ffh,0ffh,002h	; d9c4  uW......u..@....
	defb 0ffh,0ffh,0f6h,000h,0ffh,0ffh,0e2h,000h,0ffh,0ffh,083h,080h,0ffh,0ffh,0d5h,008h	; d9d4  ................
	defb 0ffh,0ffh,02bh,000h,0ffh,0ffh,0f7h,000h,0ffh,0ffh,0bch,040h,0ffh,0ffh,010h,002h	; d9e4  ..+........@....
	defb 0c3h,0deh,0e0h,000h,0d1h,01ch,000h,000h,029h,0cch,084h,080h,0d7h,078h,000h,008h	; d9f4  ........)....x..
	defb 0fch,004h,010h,000h,0bch,000h,000h,000h,08ch,041h,000h,041h,058h,060h,010h,000h	; da04  .........A.AX`..
	defb 0f4h,000h,000h,000h,0f0h,004h,000h,000h,0f9h,000h,032h,080h,078h,000h,010h,008h	; da14  ..........2.x...
	defb 070h,000h,000h,000h,0b8h,030h,000h,000h,072h,000h,040h,04ch,0e0h,000h,002h,00ch	; da24  p....0..r.@L....

; ----------------------------------------------------------------------
; DATOS colores_de_las_losetas: Dieciseis de cada una, al estilo del Spectrum
;   0xda34..0xde34  (1024 bytes)
DATA_colores_de_las_losetas:
	defb 018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h	; da34  .PPP.PPP.PPP.PPP
	defb 018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h	; da44  .PPP.PPP.PPP.PPP
	defb 018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h	; da54  .PPP.PPP.PPP.PPP
	defb 018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h	; da64  .PPP.PPP.PPP.PPP
	defb 018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h	; da74  .PPP.PPP.PPP.PPP
	defb 018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h	; da84  .PPP.PPP.PPP.PPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,008h,008h	; da94  PPPPPPPPPPPPPP..
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; daa4  ................
	defb 050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h	; dab4  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dac4  PPPPPPPPPPPPPPPP
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dad4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dae4  ................
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; daf4  PPPPPPPPPPPPPPPP
	defb 008h,008h,008h,008h,050h,050h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h	; db04  ....PP..PPP.PPP.
	defb 050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h	; db14  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h	; db24  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h	; db34  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h	; db44  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h	; db54  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h,050h,050h,050h,018h	; db64  PPP.PPP.PPP.PPP.
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; db74  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; db84  PPPPPPPPPPPPPPPP
	defb 008h,050h,050h,050h,008h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; db94  .PPP.PPPPPPPPPPP
	defb 050h,050h,050h,050h,008h,008h,050h,050h,008h,008h,050h,050h,008h,050h,050h,050h	; dba4  PPPP..PP..PP.PPP
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dbb4  ................
	defb 050h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,050h,050h,050h,050h	; dbc4  PPPP.PPP.PPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dbd4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dbe4  PPPPPPPPPPPPPPPP
	defb 008h,008h,008h,008h,008h,008h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h	; dbf4  ......PP.PPP.PPP
	defb 008h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,008h,050h,050h,050h	; dc04  .PPPPPPPPPPP.PPP
	defb 008h,008h,008h,010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc14  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc24  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc34  ................
	defb 010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc44  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; dc54  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h	; dc64  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h	; dc74  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,008h	; dc84  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,008h,008h,008h	; dc94  ................
	defb 010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; dca4  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,008h	; dcb4  ................
	defb 010h,010h,008h,008h,010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dcc4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dcd4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dce4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dcf4  ................
	defb 050h,050h,050h,050h,050h,050h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h	; dd04  PPPPPP..P...P...
	defb 018h,050h,050h,050h,018h,050h,050h,008h,018h,050h,050h,008h,018h,050h,008h,008h	; dd14  .PPP.PP..PP..P..
	defb 050h,050h,050h,050h,008h,008h,050h,050h,008h,008h,008h,050h,008h,008h,008h,050h	; dd24  PPPP..PP...P...P
	defb 050h,050h,050h,018h,008h,050h,050h,018h,008h,050h,050h,018h,008h,008h,050h,018h	; dd34  PPP..PP..PP...P.
	defb 018h,050h,008h,008h,018h,050h,008h,008h,018h,050h,008h,008h,018h,050h,050h,050h	; dd44  .P...P...P...PPP
	defb 050h,050h,008h,008h,050h,050h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h	; dd54  PP..PP..PPP.PPP.
	defb 008h,008h,050h,018h,008h,008h,050h,018h,008h,008h,050h,018h,050h,050h,050h,018h	; dd64  ..P...P...P.PPP.
	defb 008h,008h,008h,050h,008h,008h,050h,050h,008h,050h,050h,050h,050h,050h,050h,050h	; dd74  ...P..PP.PPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd84  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd94  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dda4  PPPPPPPPPPPPPPPP
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,050h,008h,050h,050h,050h	; ddb4  ..........PP.PPP
	defb 008h,050h,050h,050h,008h,050h,050h,050h,008h,008h,008h,050h,008h,008h,008h,008h	; ddc4  .PPP.PPP...P....
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,050h,050h	; ddd4  ...........P..PP
	defb 008h,008h,050h,050h,008h,008h,050h,050h,008h,008h,008h,008h,008h,008h,008h,008h	; dde4  ..PP..PP........
	defb 008h,008h,008h,008h,008h,008h,008h,008h,050h,050h,008h,008h,050h,050h,050h,008h	; ddf4  ........PP..PPP.
	defb 050h,050h,050h,050h,050h,050h,050h,008h,050h,008h,008h,008h,008h,008h,008h,008h	; de04  PPPPPPP.P.......
	defb 008h,008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h,050h,008h,008h	; de14  ........P...PP..
	defb 050h,050h,050h,008h,050h,050h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; de24  PPP.PP..........

; ----------------------------------------------------------------------
; DATOS mapa: Empieza por el 255 que para el avance. Cinco losetas por fila y
;   dos bytes por loseta: cual es y con que colores; se lee del final al
;   principio
;   0xde34..0xe2e5  (1201 bytes)
DATA_mapa:
	defb 0ffh,03ch,034h,007h,02ch,02ah,02ch,028h,025h,029h,025h,03dh,034h,00ah,02ch,02ah	; de34  .<4.,*,(%)%=4.,*
	defb 02ch,025h,025h,02ah,02dh,02bh,024h,028h,025h,023h,02ch,029h,025h,02ah,02dh,02ch	; de44  ,%%*-+$(%#,)%*-,
	defb 02ch,024h,025h,02ah,02dh,02ah,02dh,02ah,02dh,02bh,024h,027h,025h,026h,025h,02ah	; de54  ,$%*-*-*-+$'%&%*
	defb 02dh,02ah,02dh,02bh,024h,02bh,02ch,025h,025h,02ah,02dh,02ah,02dh,02bh,02ch,02ch	; de64  -*-+$+,%%*-*-+,,
	defb 02ch,024h,025h,02ah,02dh,02ah,02dh,02bh,02ch,028h,025h,029h,025h,02ah,02dh,02ah	; de74  ,$%*-*-+,(%)%*-*
	defb 02dh,02bh,02ch,025h,025h,02ah,02dh,02ah,02dh,02ah,02dh,02ch,034h,024h,025h,02ah	; de84  -+,%%*-*-*-,4$%*
	defb 02dh,028h,02ch,023h,025h,02bh,024h,025h,025h,02ah,02dh,027h,02ch,026h,02ch,02ch	; de94  -(,#%+$%%*-',&,,
	defb 034h,024h,025h,02ah,025h,02ah,02dh,027h,02ch,03ch,034h,027h,025h,026h,025h,02ah	; dea4  4$%*%*-',<4'%&%*
	defb 02dh,02ah,02dh,03dh,034h,00ah,02ch,031h,035h,020h,03dh,02ah,02dh,03eh,034h,02bh	; deb4  -*-=4.,15 =*->4+
	defb 024h,002h,035h,03ch,035h,007h,02dh,03fh,034h,02bh,024h,005h,035h,02dh,035h,00ah	; dec4  $.5<5.-?4+$.5-5.
	defb 02dh,02bh,034h,02ch,034h,02eh,035h,021h,035h,02ah,02dh,03ch,034h,007h,02ch,024h	; ded4  -+4,4.5!5*-<4.,$
	defb 025h,02ah,02dh,02ah,02dh,037h,034h,03eh,034h,027h,025h,026h,025h,02ah,02dh,036h	; dee4  %*-*-74>4'%&%*-6
	defb 034h,03fh,034h,02bh,024h,031h,035h,020h,03dh,03dh,034h,02bh,024h,02ch,034h,02eh	; def4  4?4+$15 ==4+$,4.
	defb 035h,021h,03dh,023h,02ch,022h,02ch,023h,02ch,029h,025h,02ah,02dh,026h,025h,02ah	; df04  5!=#,",#,)%*-&%*
	defb 02dh,02ah,02dh,02ah,02dh,02ah,02dh,031h,03dh,020h,03dh,02ah,02dh,02ah,02dh,02ah	; df14  -*-*-*-1= =*-*-*
	defb 02dh,02eh,03dh,021h,03dh,02ah,02dh,02ah,02dh,02ah,02dh,031h,03dh,007h,02dh,02ah	; df24  -.=!=*-*-*-1=.-*
	defb 02dh,02ah,02dh,01fh,03dh,003h,03dh,03eh,03dh,02ah,02dh,00bh,02dh,038h,03dh,004h	; df34  -*-.=.=>=*-.-8=.
	defb 03dh,008h,03dh,007h,02dh,018h,02dh,039h,03dh,005h,03dh,009h,03dh,03ch,03dh,007h	; df44  =.=.-.-9=.=.=<=.
	defb 02dh,018h,02dh,000h,03dh,00ch,03dh,03dh,03dh,00ah,02dh,01fh,03dh,002h,03dh,02dh	; df54  -.-.=.===.-.=.=-
	defb 03dh,00ah,02dh,01fh,03dh,034h,03dh,02eh,03dh,021h,03dh,02ah,02dh,01eh,03dh,02fh	; df64  =.-.=4=.=!=*-.=/
	defb 03dh,029h,025h,02ah,02dh,02ah,02dh,02ah,02dh,01ch,03dh,02ah,02dh,02ah,02dh,02ah	; df74  =)%*-*-*-.=*-*-*
	defb 02dh,018h,02dh,01dh,03dh,03ch,03dh,007h,02dh,02ah,02dh,02ah,02dh,01eh,03dh,036h	; df84  -.-.=<=.-*-*-.=6
	defb 03dh,03ch,03dh,007h,02dh,02ah,02dh,02ah,02dh,037h,03dh,035h,03dh,03ch,03dh,007h	; df94  =<=.-*-*-7=5=<=.
	defb 02dh,02ah,02dh,036h,03dh,036h,03dh,03dh,03dh,00ah,02dh,01fh,03dh,036h,03dh,037h	; dfa4  -*-6=6===.-.=6=7
	defb 03dh,007h,02dh,00bh,03dh,034h,03dh,035h,03dh,035h,03dh,03eh,03dh,018h,03dh,02fh	; dfb4  =.-.=4=5=5=>=.=/
	defb 03dh,036h,03dh,037h,03dh,03fh,03dh,02ah,02dh,01eh,03dh,037h,03dh,03dh,03dh,00ah	; dfc4  =6=7=?=*-.=7===.
	defb 03dh,02ah,02dh,02ah,02dh,03dh,03dh,00ah,02dh,02ah,02dh,02ah,02dh,02ah,02dh,03eh	; dfd4  =*-*-==.-*-*-*->
	defb 03dh,02ah,02dh,02ah,02dh,02ah,02dh,01fh,015h,03fh,03dh,02ah,02dh,02ah,02dh,01fh	; dfe4  =*-*-*-..?=*-*-.
	defb 015h,034h,015h,00ah,02dh,02ah,02dh,01fh,015h,034h,015h,014h,015h,02ah,02dh,02ah	; dff4  .4..-*-..4...*-*
	defb 02dh,01eh,015h,039h,015h,015h,015h,02ah,02dh,02ah,02dh,02ah,02dh,03ah,015h,016h	; e004  -..9...*-*-*-:..
	defb 015h,02ah,02dh,02ah,02dh,02ah,02dh,03bh,015h,014h,015h,02ah,02dh,02ah,02dh,02ah	; e014  .*-*-*-;...*-*-*
	defb 02dh,018h,02dh,017h,015h,02ah,02dh,02ah,02dh,02ah,02dh,03ah,015h,016h,015h,03ch	; e024  -.-..*-*-*-:...<
	defb 015h,007h,02dh,02ah,02dh,03bh,015h,014h,015h,03dh,015h,00ah,02dh,00bh,02dh,038h	; e034  ..-*-;...=..-.-8
	defb 015h,014h,015h,00ah,02dh,02ah,02dh,018h,02dh,039h,015h,014h,015h,03eh,015h,02ah	; e044  ....-*-.-9...>.*
	defb 02dh,02ah,02dh,018h,02dh,019h,015h,03fh,015h,02ah,02dh,02ah,02dh,01fh,015h,01ah	; e054  -*-.-..?.*-*-...
	defb 015h,00ah,02dh,02ah,02dh,01fh,06dh,034h,015h,01ah,015h,02ah,02dh,02ah,02dh,01eh	; e064  ..-*-.m4...*-*-.
	defb 06dh,01dh,015h,01bh,015h,02ah,02dh,02ah,02dh,02ah,02dh,025h,02ch,02fh,014h,02ah	; e074  m....*-*-*-%,/.*
	defb 02dh,02ah,02dh,01fh,015h,033h,015h,034h,014h,02ah,02dh,01fh,06dh,034h,015h,012h	; e084  -*-..3.4.*-.m4..
	defb 015h,02fh,014h,02ah,02dh,01eh,06dh,02fh,015h,013h,015h,01eh,014h,007h,02dh,02ah	; e094  ./.*-.m/......-*
	defb 02dh,01eh,015h,030h,015h,02ch,02ch,03ch,015h,007h,02dh,02ah,02dh,027h,02ch,022h	; e0a4  -..0.,,<..-*-',"
	defb 02ch,036h,015h,03eh,015h,02ah,02dh,00bh,015h,038h,015h,037h,015h,03fh,015h,02ah	; e0b4  ,6.>.*-..8.7.?.*
	defb 02dh,018h,015h,039h,015h,03dh,015h,00ah,02dh,02ah,02dh,02ah,02dh,03ah,015h,00ah	; e0c4  -..9.=..-*-*-:..
	defb 02dh,02ah,02dh,02ah,02dh,02ah,02dh,03bh,015h,02ah,02dh,02ah,02dh,028h,02ch,022h	; e0d4  -*-*-*-;.*-*-(,"
	defb 025h,026h,025h,02ah,02dh,028h,02ch,029h,02ch,028h,025h,029h,025h,007h,02dh,027h	; e0e4  %&%*-(,),(%)%.-'
	defb 02ch,026h,02ch,024h,025h,02ah,02dh,00ah,02dh,02ah,02dh,027h,02ch,029h,025h,02ah	; e0f4  ,&,$%*-.-*-',)%*
	defb 02dh,026h,025h,02ah,02dh,02ah,02dh,02ah,02dh,02ah,02dh,031h,015h,007h,02dh,02ah	; e104  -&%*-*-*-*-1..-*
	defb 02dh,02ah,02dh,00bh,02dh,002h,015h,03ch,015h,007h,02dh,02ah,02dh,03ah,015h,005h	; e114  -*-.-..<..-*-:..
	defb 015h,02dh,015h,00ah,02dh,02ah,02dh,03bh,015h,003h,015h,00dh,015h,007h,02dh,02ah	; e124  .-..-*-;......-*
	defb 02dh,01fh,015h,02eh,015h,021h,015h,02ah,02dh,02ah,02dh,01ch,015h,031h,015h,007h	; e134  -....!.*-*-..1..
	defb 02dh,02ah,015h,018h,02dh,01dh,015h,001h,015h,03eh,015h,02ah,02dh,00bh,02dh,038h	; e144  -*..-....>.*-.-8
	defb 015h,002h,015h,008h,015h,007h,02dh,018h,02dh,039h,015h,003h,015h,009h,015h,03ch	; e154  ......-.-9.....<
	defb 015h,007h,02dh,01fh,015h,004h,015h,00ch,015h,03dh,015h,00ah,02dh,01eh,015h,005h	; e164  ..-......=..-...
	defb 015h,02dh,015h,00ah,02dh,02ah,02dh,01fh,015h,02eh,015h,021h,015h,02ah,02dh,02ah	; e174  .-..-*-....!.*-*
	defb 02dh,01ch,015h,024h,025h,02ah,02dh,02ah,02dh,018h,015h,02fh,015h,027h,025h,026h	; e184  -..$%*-*-../.'%&
	defb 025h,02ah,02dh,02ah,02dh,01eh,015h,02bh,014h,031h,015h,020h,015h,02ah,02dh,02ah	; e194  %*-*-..+.1. .*-*
	defb 02dh,02ch,014h,02eh,015h,021h,015h,02ah,02dh,02ah,02dh,028h,025h,029h,025h,02ah	; e1a4  -,...!.*-*-(%)%*
	defb 02dh,02ah,02dh,028h,02ch,025h,025h,02ah,02dh,02ah,02dh,02ah,02dh,024h,02ch,024h	; e1b4  -*-(,%%*-*-*-$,$
	defb 025h,02ah,02dh,02ah,02dh,02ah,02dh,025h,02ch,025h,025h,02ah,02dh,02ah,02dh,02ah	; e1c4  %*-*-*-%,%%*-*-*
	defb 02dh,024h,02ch,029h,025h,02ah,02dh,02ah,02dh,02ah,02dh,027h,02ch,02ah,02dh,02ah	; e1d4  -$,)%*-*-*-',*-*
	defb 02dh,02ah,02dh,02ah,02dh,02ah,02dh,02ah,02dh,028h,02ch,022h,025h,023h,025h,026h	; e1e4  -*-*-*-*-(,"%#%&
	defb 025h,02ah,02dh,027h,02ch,026h,02ch,02ch,02ch,027h,025h,02ah,02dh,02ah,02dh,027h	; e1f4  %*-',&,,,'%*-*-'
	defb 02ch,022h,02ch,026h,02ch,02ah,02dh,02ah,02dh,02ah,02dh,02ah,02dh,024h,02ch,02ah	; e204  ,",&,*-*-*-*-$,*
	defb 02dh,028h,02ch,026h,025h,02ah,02dh,027h,02ch,02ah,02dh,024h,02ch,024h,025h,02ah	; e214  -(,&%*-',*-$,$%*
	defb 02dh,02ah,02dh,02ah,02dh,025h,02ch,027h,025h,026h,025h,02ah,02dh,02ah,02dh,024h	; e224  -*-*-%,'%&%*-*-$
	defb 02ch,02ch,03ch,024h,025h,02ah,02dh,02ah,02dh,027h,02ch,026h,02ch,025h,025h,02ah	; e234  ,,<$%*-*-',&,%%*
	defb 02dh,026h,035h,02ah,02dh,025h,02ch,025h,025h,02ah,02dh,024h,035h,02ah,02dh,024h	; e244  -&5*-%,%%*-$5*-$
	defb 02ch,024h,025h,02ah,02dh,024h,035h,02ah,02dh,024h,02ch,024h,025h,02ah,02dh,025h	; e254  ,$%*-$5*-$,$%*-%
	defb 035h,02ah,02dh,027h,02ch,029h,025h,02ah,02dh,025h,035h,02ah,02dh,02ah,02dh,02ah	; e264  5*-',)%*-%5*-*-*
	defb 02dh,028h,02ch,024h,035h,02ah,02dh,02ah,02dh,02ah,02dh,024h,02ch,025h,035h,02ah	; e274  -(,$5*-*-*-$,%5*
	defb 02dh,02ah,02dh,028h,02ch,029h,02ch,024h,035h,02ah,02dh,02ah,02dh,025h,02ch,03ah	; e284  -*-(,),$5*-*-%,:
	defb 034h,024h,035h,02ah,02dh,02ah,02dh,024h,02ch,03bh,034h,025h,035h,02ah,02dh,02ah	; e294  4$5*-*-$,;4%5*-*
	defb 02dh,027h,02ch,022h,02ch,027h,035h,026h,035h,02ah,02dh,02ah,02dh,02ah,02dh,03ch	; e2a4  -',",'5&5*-*-*-<
	defb 026h,025h,035h,02ah,02dh,02ah,02dh,02ah,02dh,03dh,026h,024h,035h,02ah,02dh,02ah	; e2b4  &%5*-*-*-=&$5*-*
	defb 02dh,02ah,02dh,02bh,026h,024h,035h,02ah,02dh,02ah,02dh,02ah,02dh,03eh,026h,025h	; e2c4  -*-+&$5*-*-*->&%
	defb 035h,02ah,02dh,02ah,02dh,02ah,02dh,03fh,026h,027h,035h,026h,035h,02ah,02dh,02ah	; e2d4  5*-*-*-?&'5&5*-*
	defb 000h	; e2e4

; ----------------------------------------------------------------------
; DATOS lista_de_enemigos: Tres bytes cada uno: cuantas imagenes despues,
;   quien y por donde, y en que punto
;   0xe2e5..0xe526  (577 bytes)
DATA_lista_de_enemigos:
	defb 028h,04eh,028h,009h,08eh,028h,001h,08eh,070h,012h,04ch,028h,009h,041h,030h,015h	; e2e5  (N(..(..p.L(.A0.
	defb 04eh,028h,009h,04eh,040h,00fh,04ch,028h,00ch,04fh,020h,00bh,04eh,020h,00dh,04eh	; e2f5  N(.N@.L(.O .N .N
	defb 050h,00ch,082h,038h,00fh,04eh,028h,001h,04eh,068h,001h,08eh,030h,01ah,04ch,028h	; e305  P..8.N(.Nh..0.L(
	defb 002h,04eh,068h,00bh,080h,030h,009h,04eh,060h,016h,04dh,070h,013h,04eh,020h,008h	; e315  .Nh..0.N`.Mp.N .
	defb 04eh,070h,007h,08eh,048h,001h,08eh,030h,018h,04eh,008h,011h,04eh,068h,014h,04dh	; e325  Np..H..0.N..Nh.M
	defb 018h,001h,04dh,068h,001h,082h,028h,001h,08eh,060h,013h,04eh,008h,00ch,04eh,060h	; e335  ..Mh..(..`.N..N`
	defb 012h,04ch,010h,005h,04ch,058h,012h,08eh,068h,001h,01eh,098h,010h,04dh,008h,00bh	; e345  .L..LX..h....M..
	defb 04eh,038h,01ch,080h,060h,001h,01ch,028h,00ch,04eh,010h,00dh,08eh,060h,001h,08eh	; e355  N8..`..(.N...`..
	defb 008h,00bh,01eh,028h,024h,04eh,008h,007h,04eh,050h,00eh,02eh,030h,001h,04fh,018h	; e365  ...($N..NP..0.O.
	defb 00dh,04eh,030h,002h,04eh,048h,007h,08ch,010h,018h,04eh,030h,001h,04eh,040h,017h	; e375  .N0.NH....N0.N@.
	defb 08eh,008h,001h,02eh,088h,042h,08eh,028h,002h,08eh,048h,008h,04dh,028h,001h,04dh	; e385  .....B.(..H.M(.M
	defb 040h,001h,04dh,058h,028h,04dh,038h,001h,04dh,058h,01ch,04dh,038h,001h,04dh,050h	; e395  @.MX(M8.MX.M8.MP
	defb 001h,04dh,068h,019h,08eh,038h,001h,082h,048h,001h,04ch,038h,00dh,04eh,028h,061h	; e3a5  .Mh..8..H.L8.N(a
	defb 04fh,060h,008h,04eh,038h,001h,04eh,060h,00bh,08eh,038h,001h,08eh,060h,00ah,04dh	; e3b5  O`.N8.N`..8..`.M
	defb 048h,027h,04eh,028h,001h,04eh,048h,001h,08eh,028h,001h,080h,068h,019h,04ch,030h	; e3c5  H'N(.NH..(..h.L0
	defb 001h,04ch,048h,024h,08eh,050h,01ch,08eh,048h,002h,04eh,038h,001h,04eh,050h,026h	; e3d5  .LH$.P..H.N8.NP&
	defb 04dh,038h,001h,04dh,050h,03dh,04eh,030h,001h,04eh,058h,0d0h,08eh,008h,001h,08eh	; e3e5  M8.MP=N0.NX.....
	defb 070h,00dh,04ch,048h,008h,04eh,030h,001h,04eh,058h,00ah,02eh,060h,001h,012h,080h	; e3f5  p.LH.N0.NX..`...
	defb 019h,04fh,020h,01fh,02eh,088h,007h,08eh,018h,066h,04eh,008h,007h,08eh,030h,010h	; e405  .O ......fN...0.
	defb 04eh,020h,011h,04dh,018h,01eh,08eh,030h,00eh,010h,028h,01ch,04eh,020h,006h,04eh	; e415  N .M...0..(.N .N
	defb 020h,012h,08eh,010h,011h,04dh,018h,001h,04fh,018h,008h,04eh,030h,001h,012h,080h	; e425   ....M..O..N0...
	defb 001h,08eh,020h,012h,04eh,018h,001h,04eh,020h,036h,04dh,028h,001h,04dh,028h,011h	; e435  .. .N..N 6M(.M(.
	defb 08eh,028h,018h,04eh,010h,00ah,08eh,040h,001h,08eh,028h,097h,04eh,018h,001h,04eh	; e445  .(.N...@..(.N..N
	defb 020h,003h,082h,008h,001h,08eh,028h,00bh,04ch,038h,019h,04fh,018h,008h,04eh,038h	; e455   .....(.L8.O..N8
	defb 009h,04eh,040h,00eh,082h,008h,001h,082h,028h,01fh,04dh,020h,00eh,04eh,060h,00ah	; e465  .N@.....(.M .N`.
	defb 080h,020h,019h,04dh,038h,00ch,04eh,058h,012h,04eh,028h,008h,082h,028h,01dh,04eh	; e475  . .M8.NX.N(..(.N
	defb 038h,029h,04ch,060h,00eh,08eh,058h,008h,08eh,038h,001h,08eh,060h,010h,04dh,040h	; e485  8)L`..X..8..`.M@
	defb 011h,042h,068h,001h,042h,028h,014h,08eh,030h,020h,04dh,040h,016h,011h,020h,00fh	; e495  .Bh.B(..0 M@.. .
	defb 082h,058h,01bh,04dh,030h,02bh,082h,020h,001h,082h,050h,010h,04fh,040h,009h,04eh	; e4a5  .X.M0+. ..P.O@.N
	defb 068h,00dh,082h,018h,014h,04dh,040h,022h,04ch,040h,013h,042h,038h,001h,04eh,050h	; e4b5  h....M@"L@.B8.NP
	defb 008h,082h,030h,01ah,04dh,038h,011h,04ch,030h,00bh,08eh,058h,098h,04eh,060h,001h	; e4c5  ..0.M8.L0..X.N`.
	defb 02eh,030h,001h,04dh,088h,008h,04fh,048h,008h,08eh,078h,001h,082h,020h,01bh,02ch	; e4d5  .0.M..OH..x.. .,
	defb 030h,014h,08eh,070h,010h,04ch,050h,020h,04dh,070h,016h,082h,090h,017h,04eh,050h	; e4e5  0..p.LP Mp....NP
	defb 00bh,04eh,070h,00dh,080h,060h,022h,04eh,020h,001h,04eh,050h,00ch,082h,068h,020h	; e4f5  .Np..`"N .NP..h 
	defb 04ch,028h,00ah,080h,070h,021h,04eh,028h,01ah,04eh,070h,001h,04fh,030h,008h,08eh	; e505  L(..p!N(.Np.O0..
	defb 048h,00ah,04eh,060h,02ch,04eh,048h,012h,04eh,078h,019h,082h,028h,090h,08eh,050h	; e515  H.N`,NH.Nx..(..P
	defb 0ffh	; e525

; ----------------------------------------------------------------------
; DATOS figuras: Enemigos, disparos y jefe
;   0xe526..0xfd65  (6207 bytes)
DATA_figuras:
	defb 04eh,048h,009h,01dh,088h,00eh,04eh,028h,00ah,04eh,050h,006h,04dh,030h,00ah,04dh	; e526  NH....N(.NP.M0.M
	defb 010h,008h,04eh,058h,03dh,04dh,030h,001h,04dh,058h,007h,08dh,038h,001h,08dh,058h	; e536  ..NX=M0.MX..8..X
	defb 00ah,04eh,070h,008h,04ch,030h,010h,04eh,058h,00eh,021h,028h,00ch,04eh,020h,006h	; e546  .Np.L0.NX.!(.N .
	defb 04eh,040h,007h,04eh,060h,007h,08ch,048h,00ch,04dh,020h,00ah,04eh,058h,009h,02dh	; e556  N@.N`..H.M .NX.-
	defb 070h,00fh,04eh,038h,00dh,04dh,010h,009h,012h,020h,00ch,02dh,008h,005h,04dh,050h	; e566  p.N8.M... .-..MP
	defb 008h,04eh,028h,005h,04eh,018h,008h,04fh,028h,008h,08dh,050h,008h,01dh,058h,007h	; e576  .N(.N..O(..P..X.
	defb 04eh,018h,008h,04ch,048h,010h,04dh,020h,013h,01eh,010h,012h,04eh,028h,00eh,08dh	; e586  N..LH.M ....N(..
	defb 050h,014h,04dh,030h,001h,010h,040h,00ah,04dh,020h,007h,08dh,048h,00ah,04dh,030h	; e596  P.M0..@.M ..H.M0
	defb 00ch,08eh,020h,00ah,01dh,078h,011h,04dh,028h,00dh,04dh,020h,011h,04dh,048h,00bh	; e5a6  .. ..x.M(.M .MH.
	defb 080h,028h,010h,04dh,060h,012h,04dh,038h,006h,08dh,010h,009h,04fh,020h,00dh,04dh	; e5b6  .(.M`.M8....O .M
	defb 058h,00eh,04dh,040h,05ch,04dh,020h,006h,04dh,040h,002h,08dh,058h,0d2h,04dh,020h	; e5c6  X.M@\M .M@..X.M 
	defb 001h,04ch,028h,001h,04ch,048h,004h,08dh,030h,001h,08dh,048h,0ffh,000h,000h,000h	; e5d6  .L(.LH..0..H....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5f6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e606  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e616  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e626  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e636  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e646  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e656  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e666  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e676  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e686  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e696  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6a6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6b6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,000h	; e6c6  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,000h	; e6d6  ................
	defb 000h,001h,001h,001h,001h,001h,006h,00eh,01eh,01eh,003h,018h,00fh,00fh,003h,000h	; e6e6  ................
	defb 000h,000h,080h,080h,080h,080h,080h,040h,060h,080h,020h,060h,0c0h,0c0h,0a0h,01ch	; e6f6  .......@`. `....
	defb 03fh,03fh,07fh,077h,037h,007h,003h,008h,045h,020h,008h,000h,000h,000h,000h,070h	; e706  ??.w7...E .....p
	defb 0f8h,0f8h,0d8h,0e8h,0f0h,0e0h,0e8h,010h,040h,008h,080h,010h,000h,000h,000h,000h	; e716  ........@.......
	defb 003h,002h,002h,002h,002h,00eh,019h,031h,021h,021h,03ch,027h,030h,010h,03ch,000h	; e726  .......1!!<'0.<.
	defb 080h,0c0h,040h,040h,040h,040h,060h,0b0h,090h,070h,0d0h,090h,030h,030h,058h,063h	; e736  ..@@@@`..p..00Xc
	defb 040h,0c0h,080h,088h,0c8h,078h,01ch,0f7h,0bah,0dfh,075h,01dh,000h,000h,000h,08ch	; e746  @....x....u.....
	defb 004h,004h,024h,014h,00ch,01ch,014h,0ech,0bch,0f4h,07ch,0e8h,038h,000h,000h,000h	; e756  ..$.......|.8...
	defb 000h,000h,000h,000h,000h,000h,003h,007h,00fh,00fh,001h,00ch,007h,007h,001h,000h	; e766  ................
	defb 000h,080h,0c0h,0c0h,0c0h,0c0h,040h,020h,030h,040h,090h,030h,0e0h,0e0h,0d8h,00eh	; e776  ......@ 0@.0....
	defb 01fh,01fh,01fh,01bh,03bh,01dh,001h,004h,012h,000h,018h,001h,000h,000h,000h,038h	; e786  ....;..........8
	defb 0fch,0ech,0f4h,0f0h,0f8h,0f0h,0eah,004h,090h,002h,024h,010h,000h,000h,000h,000h	; e796  ..........$.....
	defb 001h,001h,001h,001h,001h,007h,00ch,018h,010h,010h,01eh,013h,018h,008h,01eh,000h	; e7a6  ................
	defb 0c0h,060h,020h,020h,020h,020h,0b0h,0d8h,0c8h,0b8h,068h,0c8h,018h,01ch,024h,031h	; e7b6  .`    ....h...$1
	defb 020h,020h,020h,064h,044h,062h,03eh,03bh,02dh,03fh,027h,03eh,003h,000h,000h,0c6h	; e7c6     dDb>;-?'>....
	defb 002h,012h,00ah,00eh,004h,00fh,015h,0fbh,06fh,0fdh,0dbh,0eeh,0b8h,000h,000h,000h	; e7d6  ........o.......
	defb 000h,000h,000h,000h,000h,000h,001h,003h,007h,007h,000h,006h,003h,003h,000h,000h	; e7e6  ................
	defb 000h,040h,060h,060h,060h,060h,0a0h,090h,098h,0a0h,0c8h,018h,0f0h,0f0h,0ech,007h	; e7f6  .@````..........
	defb 00fh,00fh,00fh,015h,01dh,00eh,001h,000h,008h,002h,000h,012h,000h,000h,000h,01eh	; e806  ................
	defb 0feh,0feh,0fah,0f8h,0fch,0f8h,0e0h,004h,010h,041h,008h,080h,028h,000h,000h,000h	; e816  .........A..(...
	defb 000h,000h,000h,000h,000h,003h,006h,00ch,008h,008h,00fh,009h,00ch,004h,00fh,000h	; e826  ................
	defb 0e0h,0b0h,090h,090h,090h,090h,058h,06ch,064h,05ch,034h,0e4h,00ch,00eh,013h,018h	; e836  ......Xld\4.....
	defb 010h,010h,030h,02ah,022h,031h,01eh,01fh,017h,01dh,03fh,02dh,03fh,000h,000h,0e1h	; e846  ..0*"1....?-?...
	defb 001h,001h,005h,007h,002h,006h,01eh,0fah,0efh,0beh,0f7h,07ch,0d4h,07ch,000h,000h	; e856  ...........|.|..
	defb 000h,008h,00ch,00ch,00ch,00ch,007h,00fh,013h,01ch,01bh,01ah,00ah,008h,036h,000h	; e866  ..............6.
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0a0h,060h,0e0h,0a0h,0a0h,020h,050h,079h	; e876  .........`... Py
	defb 07eh,07fh,06fh,06fh,073h,03dh,01bh,020h,094h,003h,090h,001h,000h,000h,000h,0b8h	; e886  ~.oos=. ........
	defb 078h,0f8h,0e8h,0ech,0dch,0c4h,080h,008h,032h,080h,008h,030h,000h,000h,000h,000h	; e896  x.......2..0....
	defb 01ch,016h,012h,012h,012h,013h,018h,030h,02ch,023h,024h,025h,035h,077h,0c9h,000h	; e8a6  .......0,#$%5w..
	defb 000h,000h,000h,000h,000h,0c0h,060h,030h,050h,090h,010h,050h,050h,0d8h,0ach,086h	; e8b6  ......`0P..PP...
	defb 081h,080h,090h,090h,08ch,0c2h,064h,0dfh,06bh,0fch,06fh,0fah,003h,000h,000h,044h	; e8c6  ......d.k.o....D
	defb 084h,004h,016h,012h,022h,03ah,07eh,0f7h,0cdh,07fh,0f4h,0cch,0f8h,000h,000h,000h	; e8d6  ....":~.........
	defb 000h,004h,006h,006h,006h,006h,003h,007h,009h,00eh,00dh,00dh,005h,004h,00bh,000h	; e8e6  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,0e0h,0d0h,030h,0f0h,050h,050h,010h,028h,01ch	; e8f6  .........0.PP.(.
	defb 03fh,03fh,03bh,03bh,01ch,01fh,04eh,040h,011h,000h,004h,020h,001h,000h,000h,0d8h	; e906  ??;;..N@... ....
	defb 03ch,0fch,0f4h,0f6h,0ech,060h,0c0h,00ch,010h,082h,060h,004h,020h,000h,000h,000h	; e916  <....`....`. ...
	defb 00eh,00bh,009h,009h,009h,009h,00ch,018h,016h,011h,012h,012h,01ah,01bh,034h,000h	; e926  ..............4.
	defb 000h,000h,000h,000h,000h,0e0h,030h,018h,028h,0c8h,008h,0a8h,0a8h,0ech,0d4h,063h	; e936  ......0.(......c
	defb 040h,040h,044h,044h,063h,0e0h,0b1h,0bfh,0eah,03fh,07bh,05fh,072h,003h,000h,026h	; e946  @@DDc....?{_r..&
	defb 0c2h,002h,00bh,009h,013h,09eh,03eh,0f2h,0efh,07dh,09fh,0fah,0deh,0f0h,000h,000h	; e956  ......>..}......
	defb 000h,002h,003h,003h,003h,003h,001h,003h,004h,007h,006h,006h,002h,002h,005h,000h	; e966  ................
	defb 000h,000h,000h,000h,000h,000h,0e0h,0f0h,0e8h,018h,0f8h,0a8h,0a8h,008h,094h,00eh	; e976  ................
	defb 00fh,01fh,01dh,01dh,00eh,00fh,003h,010h,002h,000h,022h,000h,011h,000h,000h,06ch	; e986  .........."....l
	defb 09eh,0feh,0fah,0fah,070h,0b0h,0c4h,081h,008h,0d4h,040h,000h,002h,010h,000h,000h	; e996  ....p.....@.....
	defb 007h,005h,004h,004h,004h,004h,006h,00ch,00bh,008h,009h,009h,00dh,00dh,01ah,000h	; e9a6  ................
	defb 000h,080h,080h,080h,080h,0f0h,018h,00ch,014h,0e4h,004h,054h,054h,0f6h,06ah,011h	; e9b6  ...........TT.j.
	defb 030h,020h,022h,022h,031h,010h,03ch,02fh,03dh,077h,055h,07fh,02ah,03bh,000h,093h	; e9c6  0 ""1.</=wU.*;..
	defb 061h,001h,005h,005h,08fh,04eh,03bh,07eh,0f7h,02ah,0beh,0e7h,0bdh,0afh,038h,000h	; e9d6  a....N;~.*....8.
	defb 000h,002h,006h,006h,006h,006h,005h,009h,019h,005h,013h,018h,00fh,00fh,037h,000h	; e9e6  ..............7.
	defb 000h,000h,000h,000h,000h,000h,080h,0c0h,0e0h,0e0h,000h,060h,0c0h,0c0h,000h,078h	; e9f6  ...........`...x
	defb 07fh,07fh,05fh,01fh,03fh,01fh,007h,020h,008h,082h,010h,001h,014h,000h,000h,0e0h	; ea06  .._.?.. ........
	defb 0f0h,0f0h,0f0h,0a8h,0b8h,070h,080h,000h,010h,040h,000h,048h,000h,000h,000h,000h	; ea16  .....p...@.H....
	defb 007h,00dh,009h,009h,009h,009h,01ah,036h,026h,03ah,02ch,027h,030h,070h,0c8h,000h	; ea26  .......6&:,'0p..
	defb 000h,000h,000h,000h,000h,0c0h,060h,030h,010h,010h,0f0h,090h,030h,020h,0f0h,087h	; ea36  ......`0....0 ..
	defb 080h,080h,0a0h,0e0h,040h,060h,078h,05fh,0f7h,07dh,0efh,03eh,02bh,03eh,000h,018h	; ea46  ....@`x_.}.>+>..
	defb 008h,008h,00ch,054h,044h,08ch,078h,0f8h,0e8h,0b8h,0fch,0b4h,0fch,000h,000h,000h	; ea56  ...TD.x.........
	defb 000h,001h,003h,003h,003h,003h,002h,004h,00ch,002h,009h,00ch,007h,007h,01bh,000h	; ea66  ................
	defb 000h,000h,000h,000h,000h,000h,0c0h,0e0h,0f0h,0f0h,080h,030h,0e0h,0e0h,080h,01ch	; ea76  ...........0....
	defb 03fh,037h,02fh,00fh,01fh,00fh,057h,020h,009h,040h,024h,008h,000h,000h,000h,070h	; ea86  ?7/...W .@$....p
	defb 0f8h,0f8h,0f8h,0d8h,0dch,0b8h,080h,020h,048h,000h,018h,080h,000h,000h,000h,000h	; ea96  ....... H.......
	defb 003h,006h,004h,004h,004h,004h,00dh,01bh,013h,01dh,016h,013h,018h,038h,024h,000h	; eaa6  .............8$.
	defb 080h,080h,080h,080h,080h,0e0h,030h,018h,008h,008h,078h,0c8h,018h,010h,078h,063h	; eab6  ......0...x...xc
	defb 040h,048h,050h,070h,020h,0f0h,0a8h,0dfh,0f6h,0bfh,0dbh,077h,01dh,000h,000h,08ch	; eac6  @HPp ......w....
	defb 004h,004h,004h,026h,022h,046h,07ch,0dch,0b4h,0fch,0e4h,07ch,0c0h,000h,000h,000h	; ead6  ...&"F|....|....
	defb 000h,000h,001h,001h,001h,001h,001h,002h,006h,001h,004h,006h,003h,003h,005h,000h	; eae6  ................
	defb 000h,080h,080h,080h,080h,080h,060h,070h,078h,078h,0c0h,018h,0f0h,0f0h,0c0h,00eh	; eaf6  ......`pxx......
	defb 01fh,01fh,01bh,017h,00fh,007h,017h,008h,002h,010h,001h,008h,000h,000h,000h,038h	; eb06  ...............8
	defb 0fch,0fch,0feh,0eeh,0ech,0e0h,0c0h,010h,0a2h,004h,010h,000h,000h,000h,000h,000h	; eb16  ................
	defb 001h,003h,002h,002h,002h,002h,006h,00dh,009h,00eh,00bh,009h,00ch,00ch,01ah,000h	; eb26  ................
	defb 0c0h,040h,040h,040h,040h,070h,098h,08ch,084h,084h,03ch,0e4h,00ch,008h,03ch,031h	; eb36  .@@@@p....<...<1
	defb 020h,020h,024h,028h,030h,038h,028h,037h,03dh,02fh,03eh,017h,01ch,000h,000h,0c6h	; eb46    $(08(7=/>.....
	defb 002h,003h,001h,011h,013h,01eh,038h,0efh,05dh,0fbh,0aeh,0b8h,000h,000h,000h,000h	; eb56  ......8.].......
	defb 000h,000h,000h,000h,000h,000h,007h,00fh,017h,018h,01fh,015h,015h,010h,029h,000h	; eb66  ..............).
	defb 000h,040h,0c0h,0c0h,0c0h,0c0h,080h,0c0h,020h,0e0h,060h,060h,040h,040h,0a0h,036h	; eb76  .@...... .``@@.6
	defb 079h,07fh,05fh,05fh,00eh,00dh,023h,081h,010h,02bh,002h,000h,040h,008h,000h,070h	; eb86  y.__..#..+..@..p
	defb 0f0h,0f8h,0b8h,0b8h,070h,0f0h,0c0h,008h,040h,000h,044h,000h,088h,000h,000h,000h	; eb96  ....p...@.D.....
	defb 000h,001h,001h,001h,001h,00fh,018h,030h,028h,027h,020h,02ah,02ah,06fh,056h,000h	; eba6  .......0(' **oV.
	defb 0e0h,0a0h,020h,020h,020h,020h,060h,030h,0d0h,010h,090h,090h,0b0h,0b0h,058h,0c9h	; ebb6  ..    `0......X.
	defb 086h,080h,0a0h,0a0h,0f1h,072h,0dch,07eh,0efh,054h,07dh,0e7h,0bdh,0f5h,01ch,088h	; ebc6  .....r.~.T}.....
	defb 00ch,004h,044h,044h,08ch,008h,03ch,0f4h,0bch,0eeh,0aah,0feh,054h,0dch,000h,000h	; ebd6  ..DD..<.....T...
	defb 000h,000h,000h,000h,000h,000h,003h,007h,00bh,00ch,00fh,00ah,00ah,008h,014h,000h	; ebe6  ................
	defb 000h,020h,060h,060h,060h,060h,0c0h,0e0h,090h,070h,0b0h,0b0h,0a0h,020h,0d0h,01bh	; ebf6  . ````...p... ..
	defb 03ch,03fh,02fh,06fh,037h,006h,003h,030h,008h,041h,006h,020h,004h,000h,000h,038h	; ec06  <?/o7..0.A. ...8
	defb 0fch,0fch,0dch,0dch,038h,0f8h,072h,002h,088h,000h,020h,004h,080h,000h,000h,000h	; ec16  ....8.r... .....
	defb 000h,000h,000h,000h,000h,007h,00ch,018h,014h,013h,010h,015h,015h,037h,02bh,000h	; ec26  .............7+.
	defb 070h,0d0h,090h,090h,090h,090h,030h,018h,068h,088h,048h,048h,058h,0d8h,02ch,064h	; ec36  p.....0.h.HHX.,d
	defb 043h,040h,0d0h,090h,0c8h,079h,07ch,04fh,0f7h,0beh,0f9h,05fh,07bh,00fh,000h,0c6h	; ec46  C@...y|O..._{...
	defb 002h,002h,022h,022h,0c6h,007h,08dh,0fdh,057h,0fch,0deh,0fah,04eh,0c0h,000h,000h	; ec56  ..""....W...N...
	defb 000h,000h,000h,000h,000h,000h,001h,003h,005h,006h,007h,005h,005h,004h,00ah,000h	; ec66  ................
	defb 000h,010h,030h,030h,030h,030h,0e0h,0f0h,0c8h,038h,0d8h,058h,050h,010h,06ch,01dh	; ec76  ..0000...8.XP.l.
	defb 01eh,01fh,017h,037h,03bh,023h,001h,010h,04ch,001h,010h,00ch,000h,000h,000h,09eh	; ec86  ...7;#..L.......
	defb 07eh,0feh,0f6h,0f6h,0ceh,0bch,0d8h,004h,029h,0c0h,009h,080h,000h,000h,000h,000h	; ec96  ~.......).......
	defb 000h,000h,000h,000h,000h,003h,006h,00ch,00ah,009h,008h,00ah,00ah,01bh,035h,000h	; eca6  ..............5.
	defb 038h,068h,048h,048h,048h,0c8h,018h,00ch,034h,0c4h,024h,0a4h,0ach,0eeh,093h,022h	; ecb6  8hHHH...4.$...."
	defb 021h,020h,068h,048h,044h,05ch,07eh,0efh,0b3h,0feh,02fh,033h,01fh,000h,000h,061h	; ecc6  ! hHD\~.../3...a
	defb 081h,001h,009h,009h,031h,043h,026h,0fbh,0d6h,03fh,0f6h,05fh,0c0h,000h,000h,000h	; ecd6  ....1C&..?._....
	defb 002h,012h,002h,006h,004h,044h,009h,008h,009h,02bh,002h,017h,024h,007h,02ch,000h	; ece6  .....D...+..$.,.
	defb 094h,010h,009h,048h,044h,044h,004h,022h,0cah,0eah,0a9h,071h,095h,078h,099h,00bh	; ecf6  ...HDD."...q.x..
	defb 01fh,05dh,058h,05ah,05fh,02fh,02fh,027h,014h,012h,013h,009h,000h,002h,001h,069h	; ed06  .]XZ_//'.......i
	defb 0fch,0dch,08ch,0ach,0fch,0fch,0f8h,0f1h,092h,0a4h,0e4h,0c8h,030h,040h,000h,007h	; ed16  ............0@..
	defb 03dh,02dh,03dh,009h,0ebh,0bbh,0f6h,017h,076h,054h,07dh,068h,05bh,078h,053h,0feh	; ed26  =-=.....vT}h[xS.
	defb 06ah,0efh,0f6h,0b7h,0bah,0aah,0fbh,0ddh,035h,015h,056h,08eh,06ah,087h,066h,074h	; ed36  j.......5.V.j.ft
	defb 0e0h,0a2h,0a7h,0a5h,0a0h,0d0h,050h,058h,06bh,02dh,02ch,036h,01fh,005h,006h,096h	; ed46  ......PXk-,6....
	defb 003h,022h,072h,052h,002h,002h,007h,00eh,06dh,05bh,01ah,036h,0cch,0b8h,0e0h,000h	; ed56  ."rR....m[.6....
	defb 010h,001h,005h,009h,02ah,004h,005h,004h,029h,00bh,002h,017h,024h,037h,04ch,000h	; ed66  ....*...)...$7L.
	defb 001h,010h,04ah,048h,049h,004h,024h,002h,0cah,0e9h,0a1h,074h,090h,071h,099h,04bh	; ed76  ..JHI.$....t.q.K
	defb 01fh,05dh,018h,05ah,05fh,04fh,04fh,027h,024h,012h,013h,005h,004h,002h,000h,068h	; ed86  .].Z_OO'$......h
	defb 0fdh,0dch,08ch,0ach,0fch,0fch,0f8h,0f1h,091h,0a2h,0e4h,0c8h,020h,040h,000h,038h	; ed96  ............ @.8
	defb 02bh,03eh,01ah,076h,055h,07bh,00ah,07bh,056h,074h,03dh,068h,05bh,0c8h,0b3h,003h	; eda6  +>.vU{.{Vt=h[...
	defb 0bah,0efh,0b5h,0b7h,0b6h,0fbh,0dbh,0fdh,035h,016h,05eh,08bh,06fh,08eh,066h,0b4h	; edb6  ........5.^.o.f.
	defb 0e0h,0a2h,0e7h,0a5h,0a0h,0b0h,0b0h,0d8h,05bh,06dh,02ch,03ah,00bh,00dh,007h,097h	; edc6  ........[m,:....
	defb 002h,023h,072h,052h,002h,002h,007h,00eh,06eh,05dh,01bh,036h,0dch,0b0h,0e0h,000h	; edd6  .#rR....n].6....
	defb 022h,002h,002h,012h,004h,004h,049h,010h,011h,013h,022h,027h,024h,02fh,04ch,000h	; ede6  ".....I..."'$/L.
	defb 000h,040h,014h,010h,092h,088h,028h,028h,0c9h,0e4h,0a4h,074h,090h,079h,019h,043h	; edf6  .@....((...t.y.C
	defb 00eh,05bh,01fh,057h,05fh,04bh,00fh,045h,047h,026h,00ah,009h,004h,002h,000h,0e1h	; ee06  .[.W_K.EG&......
	defb 0b9h,0edh,0fch,0f4h,0fch,0e8h,0f8h,0d1h,0f1h,0b6h,0a8h,0d0h,020h,000h,000h,077h	; ee16  ............ ..w
	defb 055h,075h,03dh,02dh,03bh,0fbh,0b6h,0efh,02eh,06ch,05dh,058h,05bh,0d0h,0b3h,000h	; ee26  Uu=-;....l]X[...
	defb 0e0h,0beh,0eah,0efh,06dh,077h,0d4h,0d7h,036h,01bh,05ah,08ah,06fh,086h,0e6h,0bch	; ee36  ....mw..6.Z.o...
	defb 0f1h,0a4h,0e0h,0a8h,0a0h,0b4h,0f0h,0bah,0b8h,0d9h,075h,016h,01bh,00dh,007h,01eh	; ee46  ..........u.....
	defb 046h,012h,003h,00ah,002h,016h,007h,02eh,00eh,049h,057h,02ch,0d8h,070h,000h,010h	; ee56  F........IW,.p..
	defb 002h,00ah,002h,002h,004h,025h,009h,010h,011h,023h,022h,0a7h,024h,04fh,04ch,000h	; ee66  .....%...#".$OL.
	defb 044h,010h,010h,094h,0a0h,008h,02ah,028h,0c4h,0e4h,0a5h,074h,091h,079h,019h,003h	; ee76  D.....*(...t.y..
	defb 00eh,09bh,05fh,057h,05fh,00bh,04fh,045h,027h,026h,012h,011h,004h,002h,000h,0e1h	; ee86  .._W_.OE'&......
	defb 0b9h,0ech,0fch,0f5h,0fch,0e8h,0fah,0d1h,0f2h,0b2h,0a4h,0c8h,020h,000h,000h,02fh	; ee96  ............ ../
	defb 03dh,015h,01dh,00dh,07bh,05ah,076h,02fh,06eh,05ch,0ddh,058h,0dbh,0b0h,0b3h,0eeh	; eea6  =...{Zv/n\.X....
	defb 0bah,0eeh,0eeh,06ah,05eh,0f7h,0d5h,0d7h,03ah,01bh,05ah,08bh,06eh,086h,0e6h,0fch	; eeb6  ...j^...:.Z.n...
	defb 0f1h,064h,0a0h,0a8h,0a0h,0f4h,0b0h,0bah,0d8h,059h,06dh,02eh,03bh,00dh,007h,01eh	; eec6  .d.......Ym.;...
	defb 046h,013h,003h,00ah,003h,017h,005h,02eh,00dh,04dh,05bh,036h,0dch,070h,000h,000h	; eed6  F........M[6.p..
	defb 003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh,000h	; eee6  ....?;<.gX??3X?.
	defb 0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch,078h	; eef6  .`....<........x
	defb 060h,0c0h,040h,0a2h,066h,046h,0a7h,02dh,015h,015h,018h,00dh,01ch,018h,000h,03eh	; ef06  `.@.fF.-.......>
	defb 006h,003h,082h,084h,0c6h,0c2h,045h,0a4h,0a8h,0a8h,098h,030h,038h,018h,000h,007h	; ef16  ......E....08...
	defb 00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h,0e0h	; ef26  ..8l@DC....@....
	defb 030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h,087h	; ef36  0..6."..........
	defb 09fh,03fh,0bfh,05dh,099h,0b9h,058h,0d2h,06ah,02ah,027h,032h,023h,026h,03ch,0c1h	; ef46  .?.]..X.j*'2#&<.
	defb 0f9h,0fch,07dh,07bh,039h,03dh,0bah,05bh,056h,054h,064h,0cch,0c4h,064h,03ch,003h	; ef56  ..}{9=.[VTd..d<.
	defb 006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh,03fh,0c0h	; ef66  ...?;<.gX??3X??.
	defb 060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch,0fch,078h	; ef76  `....<.........x
	defb 0e0h,040h,080h,062h,046h,0a7h,025h,02dh,015h,014h,019h,018h,00ch,01ch,018h,03eh	; ef86  .@.bF.%-.......>
	defb 007h,002h,082h,086h,0c2h,043h,0a4h,0a4h,0a8h,0a8h,018h,018h,030h,038h,018h,00ch	; ef96  .....C......08..
	defb 009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h,0c0h,030h	; efa6  .8l@DC....@....0
	defb 090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h,003h,087h	; efb6  ..6."...........
	defb 01fh,0bfh,07fh,09dh,0b9h,058h,0dah,052h,06ah,02bh,026h,027h,032h,022h,026h,0c1h	; efc6  .....X.Rj+&'2"&.
	defb 0f8h,0fdh,07dh,079h,03dh,0bch,05bh,05ah,056h,054h,0e4h,0e4h,04ch,044h,064h,001h	; efd6  ..}y=.[ZVT..LDd.
	defb 002h,003h,004h,004h,009h,00ah,011h,015h,011h,028h,022h,02fh,01ch,03bh,035h,050h	; efe6  .........("/.;5P
	defb 068h,068h,064h,0fch,002h,0fah,025h,075h,08dh,089h,0f5h,00dh,0fdh,0f9h,0c7h,02ch	; eff6  hhd...%u.......,
	defb 01bh,034h,0e3h,0d6h,0ddh,01dh,0cbh,02bh,087h,097h,043h,013h,009h,048h,006h,03dh	; f006  .4.....+..C..H.=
	defb 0fbh,0e7h,01bh,0edh,0b7h,0b7h,0bah,0bah,0bdh,0bch,0b9h,0b9h,0f0h,0e6h,018h,006h	; f016  ................
	defb 005h,00ch,00bh,01bh,016h,035h,02eh,02ah,06eh,057h,05dh,050h,063h,044h,04ah,0ach	; f026  .....5.*nW]PcDJ.
	defb 094h,096h,09ah,003h,0fdh,005h,0dah,08ah,072h,076h,00ah,0f2h,002h,006h,038h,053h	; f036  ........rv....8S
	defb 064h,0cbh,01ch,029h,022h,0e2h,034h,0d4h,078h,068h,0bch,0ech,0f6h,0b7h,0f9h,0c2h	; f046  d..)".4.xh......
	defb 004h,018h,0e4h,012h,048h,048h,045h,045h,042h,043h,046h,046h,00fh,019h,0e7h,001h	; f056  ....HHEEBCFF....
	defb 002h,003h,004h,004h,009h,00ah,011h,015h,011h,026h,01eh,034h,02dh,01bh,031h,050h	; f066  .........&.4-.1P
	defb 068h,068h,064h,0fch,002h,0fah,025h,075h,08dh,089h,0f5h,00dh,0fdh,0f1h,08fh,0e6h	; f076  hhd...%u........
	defb 0dbh,0dch,01bh,056h,0ddh,01dh,04bh,02bh,087h,007h,023h,013h,091h,00ch,000h,07dh	; f086  ...V..K+..#....}
	defb 0fbh,0e7h,01bh,0edh,0b7h,0b7h,0bah,0bbh,0bch,0bdh,0b9h,0b8h,0f2h,0ech,040h,006h	; f096  ..............@.
	defb 005h,00ch,00bh,01bh,016h,035h,02eh,02ah,06eh,059h,061h,04bh,052h,064h,0ceh,0ach	; f0a6  .....5.*nYaKRd..
	defb 094h,096h,09ah,003h,0fdh,005h,0dah,08ah,072h,076h,00ah,0f2h,002h,00eh,070h,019h	; f0b6  ........rv....p.
	defb 024h,023h,0e4h,0a9h,022h,0e2h,0b4h,0d4h,078h,0f8h,05ch,0ech,06eh,0f3h,01fh,082h	; f0c6  $#.."...x.\.n...
	defb 004h,018h,0e4h,012h,048h,048h,045h,044h,043h,042h,046h,047h,00dh,013h,0beh,001h	; f0d6  ....HHEDCBFG....
	defb 002h,003h,004h,004h,009h,00ah,011h,00dh,01dh,032h,03dh,00ah,03fh,0f1h,0d6h,050h	; f0e6  .........2=.?..P
	defb 068h,068h,064h,0fch,002h,0fah,025h,075h,08dh,089h,0f5h,00dh,0f9h,0f5h,00fh,0d7h	; f0f6  hhd...%u........
	defb 01bh,09ch,05bh,056h,05dh,01dh,08bh,00bh,027h,027h,013h,093h,009h,040h,023h,0fdh	; f106  ..[V]...''...@#.
	defb 0fbh,0e7h,01bh,0edh,0b7h,0b7h,0bah,0bah,0bdh,0bdh,0bah,0bah,0f0h,0e4h,010h,006h	; f116  ................
	defb 005h,00ch,00bh,01bh,016h,035h,02eh,032h,062h,04dh,042h,075h,0c0h,00eh,029h,0ach	; f126  .....5.2bMBu..).
	defb 094h,096h,09ah,003h,0fdh,005h,0dah,08ah,072h,076h,00ah,0f2h,006h,00ah,0f0h,028h	; f136  ........rv.....(
	defb 0e4h,063h,0a4h,0a9h,0a2h,0e2h,074h,0f4h,058h,058h,0ech,06ch,0f6h,0bfh,0d4h,002h	; f146  .c....t.XX.l....
	defb 004h,018h,0e4h,012h,048h,048h,045h,045h,042h,042h,045h,045h,00fh,01ah,0eeh,073h	; f156  ....HHEEBBEE...s
	defb 073h,0cfh,0cfh,03ch,03ch,080h,080h,09eh,09eh,079h,079h,0e6h,0e6h,080h,080h,0cdh	; f166  s..<<....yy.....
	defb 0cdh,035h,035h,0d7h,0d7h,080h,080h,09eh,09eh,0fbh,0fbh,0cfh,0cfh,080h,080h,08dh	; f176  .55.............
	defb 08dh,032h,032h,0c7h,0c7h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f186  .22......qq.....
	defb 08ch,030h,030h,0c7h,0c7h,080h,080h,09ch,09ch,073h,073h,0c7h,0c7h,080h,080h,08ch	; f196  .00......ss.....
	defb 08ch,038h,038h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f1a6  .88......qq.....
	defb 08ch,031h,031h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f1b6  .11......qq.....
	defb 08ch,038h,038h,0d3h,0d3h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f1c6  .88......qq.....
	defb 08ch,031h,031h,0c7h,0c7h,080h,080h,09dh,09dh,071h,071h,0c7h,0c7h,080h,080h,08ch	; f1d6  .11......qq.....
	defb 08ch,030h,030h,0c3h,0c3h,080h,080h,0dch,0dch,079h,079h,0c7h,0c7h,080h,080h,08ch	; f1e6  .00......yy.....
	defb 08ch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f1f6  .00......qq.....
	defb 08ch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,08dh	; f206  .00......qq.....
	defb 08dh,030h,030h,0d3h,0d3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,0cch	; f216  .00......qq.....
	defb 0cch,038h,038h,0c3h,0c3h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f226  .88......qq.....
	defb 08ch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,073h,073h,0c7h,0c7h,080h,080h,08ch	; f236  .00......ss.....
	defb 08ch,030h,030h,0c7h,0c7h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f246  .00......qq.....
	defb 08ch,030h,030h,0c7h,0c7h,080h,080h,09ch,09ch,071h,071h,0cfh,0cfh,080h,080h,08ch	; f256  .00......qq.....
	defb 08ch,030h,030h,0c3h,0c3h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h,080h,080h,08dh	; f266  .00......qq.....
	defb 08dh,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,0cch	; f276  .00......qq.....
	defb 0cch,030h,030h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f286  .00......qq.....
	defb 08ch,038h,038h,0c7h,0c7h,080h,080h,0dch,0dch,071h,071h,0c7h,0c7h,080h,080h,08dh	; f296  .88......qq.....
	defb 08dh,030h,030h,0d3h,0d3h,080h,080h,09ch,09ch,071h,071h,0c7h,0c7h,080h,080h,08ch	; f2a6  .00......qq.....
	defb 08ch,031h,031h,0c3h,0c3h,080h,080h,09ch,09ch,071h,071h,0d7h,0d7h,080h,080h,0aeh	; f2b6  .11......qq.....
	defb 0aeh,03ah,03ah,0cbh,0cbh,080h,080h,0fdh,0fdh,0f7h,0f7h,0dfh,0dfh,080h,080h,0ffh	; f2c6  .::.............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,080h,080h,07bh,07bh,0efh,0efh,0beh,0beh,080h,080h,000h	; f2d6  .......{{.......
	defb 000h,001h,001h,001h,001h,007h,00dh,00eh,007h,003h,004h,00fh,00dh,01ah,01dh,000h	; f2e6  ................
	defb 0c0h,020h,0e0h,0e0h,0e0h,0f8h,0ech,01ch,0f8h,0f0h,00ch,0feh,0f6h,076h,08eh,00eh	; f2f6  . ...........v..
	defb 000h,001h,003h,007h,003h,000h,003h,007h,000h,000h,000h,000h,000h,000h,000h,0e4h	; f306  ................
	defb 038h,0ceh,0b0h,018h,098h,01ch,0b8h,000h,038h,01ch,000h,000h,000h,000h,000h,001h	; f316  8.......8.......
	defb 003h,002h,002h,002h,00eh,018h,012h,011h,018h,00ch,01bh,010h,032h,025h,022h,0e0h	; f326  ............2%".
	defb 030h,0d0h,010h,010h,01ch,006h,012h,0e2h,006h,00eh,0f3h,001h,009h,089h,071h,031h	; f336  0.............q1
	defb 01fh,006h,00ch,008h,00ch,007h,00ch,008h,00fh,000h,000h,000h,000h,000h,000h,01bh	; f346  ................
	defb 0c7h,031h,04fh,0e4h,066h,0e2h,046h,0fch,0c6h,062h,03eh,000h,000h,000h,000h,000h	; f356  .1O.f.F..b>.....
	defb 001h,002h,003h,003h,003h,00fh,01bh,01ch,00fh,007h,008h,01fh,01bh,034h,03bh,000h	; f366  .............4;.
	defb 080h,040h,0c0h,0c0h,0c0h,0f0h,0d8h,038h,0f0h,0e0h,018h,0fch,0ech,0ech,01ch,01dh	; f376  .@.....8........
	defb 000h,007h,00eh,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h,000h,000h,000h,0c8h	; f386  ................
	defb 070h,09ch,066h,030h,038h,070h,000h,070h,038h,000h,000h,000h,000h,000h,000h,003h	; f396  p.f08p.p8.......
	defb 006h,005h,004h,004h,01ch,030h,024h,023h,030h,018h,037h,020h,064h,04bh,044h,0c0h	; f3a6  .....0$#0.7 dKD.
	defb 060h,0a0h,020h,020h,038h,00ch,024h,0c4h,00ch,01ch,0e6h,002h,012h,012h,0e2h,062h	; f3b6  `.  8.$........b
	defb 03fh,018h,011h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h,000h,000h,000h,036h	; f3c6  ?..3#1.1#>.....6
	defb 08eh,063h,099h,0cfh,0c4h,08ch,0f8h,08ch,0c4h,07ch,000h,000h,000h,000h,000h,000h	; f3d6  .c.......|......
	defb 003h,004h,007h,007h,007h,01fh,037h,038h,01fh,00fh,010h,03fh,037h,069h,076h,000h	; f3e6  ......78...?7iv.
	defb 000h,080h,080h,080h,080h,0e0h,0b0h,070h,0e0h,0c0h,030h,0f8h,0d8h,0d8h,038h,03bh	; f3f6  .......p..0...8;
	defb 000h,007h,00eh,00ch,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h,000h,000h,090h	; f406  ................
	defb 0e0h,038h,0c0h,070h,0e0h,000h,0e0h,070h,000h,000h,000h,000h,000h,000h,000h,007h	; f416  .8.p...p........
	defb 00ch,00bh,008h,008h,038h,060h,048h,047h,060h,030h,06fh,040h,0c8h,096h,089h,080h	; f426  ....8`HG`0o@....
	defb 0c0h,040h,040h,040h,070h,018h,048h,088h,018h,038h,0cch,004h,024h,024h,0c4h,0c4h	; f436  .@@@p.H..8..$$..
	defb 07fh,018h,011h,013h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h,000h,000h,06ch	; f446  ....3#1.1#>....l
	defb 01ch,0c4h,03ch,088h,018h,0f0h,018h,088h,0f8h,000h,000h,000h,000h,000h,000h,0ffh	; f456  ..<.............
	defb 000h,000h,000h,0ffh,000h,0feh,000h,07eh,07eh,07fh,000h,0feh,000h,0d7h,0d7h,07fh	; f466  .......~~.......
	defb 000h,0feh,000h,0fdh,0fdh,07fh,000h,0feh,000h,0abh,0abh,07fh,000h,0feh,000h,0d9h	; f476  ................
	defb 0d9h,07fh,000h,0feh,000h,081h,081h,00fh,000h,0e0h,000h,081h,081h,067h,060h,0efh	; f486  .............g`.
	defb 00fh,000h,000h,0d3h,0d0h,0cbh,00bh,066h,066h,0a9h,0a8h,094h,014h,099h,099h,055h	; f496  .......ff......U
	defb 054h,02bh,02bh,042h,042h,0ach,0ach,075h,075h,05ah,05ah,0b2h,0b2h,04eh,04eh,0a5h	; f4a6  T++BB..uuZZ..NN.
	defb 0a5h,05ah,05ah,05bh,05bh,05ah,05ah,0d6h,0d6h,06ah,06ah,0c3h,0c3h,05bh,05bh,0dbh	; f4b6  .ZZ[[ZZ..jj..[[.
	defb 0dbh,05ah,05ah,0d5h,0d5h,0a9h,0a9h,0c3h,0c3h,08eh,08eh,071h,071h,05ah,05ah,08eh	; f4c6  .ZZ........qqZZ.
	defb 08eh,070h,070h,0ffh,0ffh,064h,064h,026h,026h,0ffh,0ffh,071h,070h,08dh,00dh,000h	; f4d6  .pp..dd&&..qp...
	defb 000h,0b7h,0b0h,0edh,00dh,000h,000h,0b7h,0b0h,0eah,00ah,018h,018h,057h,050h,0eah	; f4e6  .............WP.
	defb 00ah,024h,024h,047h,040h,0e2h,002h,043h,043h,09fh,080h,0fbh,003h,0d3h,0c3h,03fh	; f4f6  .$$G@..CC......?
	defb 000h,0fbh,003h,097h,087h,09fh,080h,0f9h,001h,093h,083h,0cfh,0c0h,0f3h,003h,0d9h	; f506  ................
	defb 0c1h,0efh,0e0h,0e7h,007h,09ch,080h,00fh,000h,0efh,00fh,03fh,000h,0ffh,000h,0feh	; f516  ...........?....
	defb 000h,07eh,07eh,07fh,000h,0feh,000h,0d7h,0d7h,07fh,000h,0feh,000h,0fdh,0fdh,07fh	; f526  .~~.............
	defb 000h,0feh,000h,0abh,0abh,07fh,000h,0feh,000h,0d9h,0d9h,07fh,000h,0f0h,000h,081h	; f536  ................
	defb 081h,00fh,000h,0e6h,006h,081h,081h,067h,060h,0cbh,00bh,000h,000h,0d3h,0d0h,095h	; f546  .......g`.......
	defb 015h,066h,066h,0a9h,0a8h,0aah,02ah,099h,099h,055h,054h,035h,035h,042h,042h,0ach	; f556  .ff...*..UT55BB.
	defb 0ach,04dh,04dh,05ah,05ah,0b2h,0b2h,05ah,05ah,0a5h,0a5h,05ah,05ah,06bh,06bh,05ah	; f566  .MMZZ..ZZ..ZZkkZ
	defb 05ah,0d6h,0d6h,0dah,0dah,0c3h,0c3h,05bh,05bh,0abh,0abh,05ah,05ah,0d5h,0d5h,071h	; f576  Z......[[..ZZ..q
	defb 071h,0c3h,0c3h,08eh,08eh,075h,071h,05ah,05ah,0aeh,08eh,020h,020h,0ffh,0ffh,004h	; f586  q....uqZZ..  ...
	defb 004h,086h,006h,0ffh,0ffh,061h,060h,0edh,00dh,000h,000h,0b7h,0b0h,0edh,00dh,000h	; f596  .....a`.........
	defb 000h,0b7h,0b0h,0eah,00ah,018h,018h,057h,050h,0eah,00ah,024h,024h,057h,050h,0e1h	; f5a6  .......WP..$$WP.
	defb 001h,0c3h,0c3h,087h,080h,0fdh,001h,0dbh,0c3h,0bfh,080h,0fch,000h,0c3h,0c3h,03fh	; f5b6  ...............?
	defb 000h,0f9h,001h,0e7h,0e7h,09fh,080h,0f3h,003h,0c3h,0c3h,0cfh,0c0h,0f7h,007h,099h	; f5c6  ................
	defb 081h,0efh,0e0h,0f0h,000h,03ch,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; f5d6  .....<..........
	defb 000h,000h,000h,0ffh,000h,0feh,000h,07eh,07eh,07fh,000h,0feh,000h,0d7h,0d7h,07fh	; f5e6  .......~~.......
	defb 000h,0feh,000h,0fdh,0fdh,07fh,000h,0feh,000h,0abh,0abh,07fh,000h,0feh,000h,0d9h	; f5f6  ................
	defb 0d9h,07fh,000h,0f0h,000h,081h,081h,07fh,000h,0e6h,006h,081h,081h,00fh,000h,0cbh	; f606  ................
	defb 00bh,000h,000h,0e7h,0e0h,095h,015h,066h,066h,0d3h,0d0h,0aah,02ah,099h,099h,029h	; f616  .......ff...*..)
	defb 028h,035h,035h,042h,042h,0d4h,0d4h,04dh,04dh,05ah,05ah,0aeh,0aeh,05ah,05ah,0a5h	; f626  (55BB..MMZZ..ZZ.
	defb 0a5h,072h,072h,06bh,06bh,05ah,05ah,0dah,0dah,0dah,0dah,0c3h,0c3h,056h,056h,0abh	; f636  .rrkkZZ......VV.
	defb 0abh,05ah,05ah,0dbh,0dbh,071h,071h,0c3h,0c3h,095h,095h,071h,071h,05ah,05ah,08eh	; f646  .ZZ..qq....qqZZ.
	defb 08eh,026h,026h,0ffh,0ffh,00eh,00eh,08eh,00eh,0ffh,0ffh,064h,064h,0edh,00dh,000h	; f656  .&&........dd...
	defb 000h,0b1h,0b0h,0edh,00dh,000h,000h,0b7h,0b0h,0eah,00ah,018h,018h,057h,050h,0e2h	; f666  .............WP.
	defb 002h,024h,024h,057h,050h,0f9h,001h,0c4h,0c4h,047h,040h,0fch,000h,0c3h,0c3h,0dfh	; f676  .$$WP....G@.....
	defb 0c0h,0f9h,001h,0e9h,0e1h,0dfh,0c0h,0f3h,003h,0c9h,0c1h,09fh,080h,0f7h,007h,09bh	; f686  ................
	defb 083h,0cfh,0c0h,0f0h,000h,039h,001h,0e7h,0e0h,0ffh,000h,0fch,000h,0f7h,0f0h,0ffh	; f696  .....9..........
	defb 000h,081h,000h,0ffh,000h,0ffh,000h,03ch,03ch,07fh,000h,0feh,000h,05fh,05fh,03fh	; f6a6  .......<<....__?
	defb 000h,0feh,000h,0f5h,0f5h,0bfh,080h,0feh,000h,0afh,0afh,0bfh,080h,0f8h,000h,089h	; f6b6  ................
	defb 089h,0bfh,080h,0f3h,003h,080h,080h,0bfh,080h,0f6h,006h,081h,081h,03fh,000h,0f5h	; f6c6  .............?..
	defb 005h,0a1h,0a1h,09fh,080h,0f6h,006h,004h,004h,0c7h,0c0h,0f5h,005h,091h,091h,0b7h	; f6d6  ................
	defb 0b0h,0f2h,002h,042h,042h,053h,050h,0fbh,003h,052h,052h,0abh,0a8h,0f2h,002h,0a5h	; f6e6  ...BBSP..RR.....
	defb 0a5h,05bh,058h,0f5h,005h,09ah,09ah,0abh,0a8h,0e7h,007h,045h,045h,0dbh,0d8h,0eeh	; f6f6  .[X........EE...
	defb 00eh,0aah,0aah,0abh,0a8h,0e3h,003h,0cdh,0cdh,0d3h,0d0h,0f8h,000h,0efh,0efh,0a7h	; f706  ................
	defb 0a0h,0feh,000h,0fbh,0fbh,04fh,040h,0feh,000h,09dh,09dh,09fh,080h,0feh,000h,082h	; f716  .....O@.........
	defb 082h,03fh,000h,0feh,000h,0a1h,0a1h,0bfh,080h,0feh,000h,078h,078h,0bfh,080h,0feh	; f726  .?.........xx...
	defb 000h,0e7h,0e7h,09fh,080h,0feh,000h,0e3h,0e3h,0dfh,0c0h,0fch,000h,0c8h,0c0h,0cfh	; f736  ................
	defb 0c0h,0f1h,001h,0e1h,0e1h,0efh,0e0h,0f7h,007h,0c7h,0c7h,0cfh,0c0h,0f3h,003h,013h	; f746  ................
	defb 003h,01fh,000h,0f8h,000h,078h,000h,07fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; f756  .....x..........
	defb 000h,03ch,03ch,07fh,000h,0feh,000h,05fh,05fh,03fh,000h,0feh,000h,0f5h,0f5h,0bfh	; f766  .<<....__?......
	defb 080h,0fch,000h,0afh,0afh,0bfh,080h,0f1h,001h,089h,089h,0bfh,080h,0e6h,006h,080h	; f776  ................
	defb 080h,0bfh,080h,0edh,00dh,081h,081h,03fh,000h,0eah,00ah,0a1h,0a1h,09fh,080h,0edh	; f786  .......?........
	defb 00dh,004h,004h,0c7h,0c0h,0eah,00ah,091h,091h,0b3h,0b0h,0e5h,005h,042h,042h,059h	; f796  .............BBY
	defb 058h,0f7h,007h,052h,052h,0adh,0ach,0f5h,005h,0a5h,0a5h,055h,054h,0e6h,006h,09ah	; f7a6  X..RR......UT...
	defb 09ah,0edh,0ech,0e9h,009h,044h,044h,0d5h,0d4h,0ceh,00eh,0abh,0abh,0a9h,0a8h,0dch	; f7b6  .....DD.........
	defb 01ch,0cbh,0cbh,05bh,058h,0c6h,006h,0e9h,0e9h,0b3h,0b0h,0f0h,000h,0fch,0fch,0c7h	; f7c6  ...[X...........
	defb 0c0h,0feh,000h,09fh,09fh,01fh,000h,0feh,000h,083h,083h,07fh,000h,0feh,000h,0a3h	; f7d6  ................
	defb 0a3h,03fh,000h,0feh,000h,078h,078h,0bfh,080h,0feh,000h,067h,067h,0bfh,080h,0f8h	; f7e6  .?...xx....gg...
	defb 000h,0f3h,0f3h,0bfh,080h,0fbh,003h,0e1h,0e1h,09fh,080h,0f9h,001h,083h,083h,0dfh	; f7f6  ................
	defb 0c0h,0fch,000h,02fh,00fh,09fh,080h,0ffh,000h,0e6h,006h,03fh,000h,0ffh,000h,0f0h	; f806  .../.......?....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; f816  ................
	defb 000h,081h,000h,0ffh,000h,0ffh,000h,03ch,03ch,07fh,000h,0feh,000h,05fh,05fh,03fh	; f826  .......<<....__?
	defb 000h,0feh,000h,0f5h,0f5h,0bfh,080h,0feh,000h,0afh,0afh,0bfh,080h,0feh,000h,089h	; f836  ................
	defb 089h,0bfh,080h,0f8h,000h,080h,080h,0bfh,080h,0f3h,003h,081h,081h,03fh,000h,0e5h	; f846  .............?..
	defb 005h,0a1h,0a1h,08fh,080h,0eah,00ah,004h,004h,0e3h,0e0h,0ech,00ch,091h,091h,0b9h	; f856  ................
	defb 0b8h,0ebh,00bh,042h,042h,055h,054h,0edh,00dh,052h,052h,0adh,0ach,0e7h,007h,0a5h	; f866  ...BBUT..RR.....
	defb 0a5h,055h,054h,0e6h,006h,09ah,09ah,0edh,0ech,0cbh,00bh,045h,045h,059h,058h,0d6h	; f876  .UT........EEYX.
	defb 016h,0aah,0aah,0ebh,0e8h,09ah,01ah,0cdh,0cdh,0d3h,0d0h,0bch,03ch,0eah,0eah,0b7h	; f886  ............<...
	defb 0b0h,088h,008h,0fch,0fch,0e7h,0e0h,0e2h,000h,09fh,09fh,00fh,000h,0feh,000h,083h	; f896  ................
	defb 083h,07fh,000h,0feh,000h,063h,063h,03fh,000h,0ffh,000h,078h,078h,0bfh,080h,0ffh	; f8a6  .....cc?...xx...
	defb 000h,037h,037h,0bfh,080h,0fch,000h,07bh,07bh,0bfh,080h,0fdh,001h,0f7h,0f7h,03fh	; f8b6  .77....{{......?
	defb 000h,0fch,000h,0c3h,0c3h,07fh,000h,0feh,000h,013h,003h,03fh,000h,0ffh,000h,0c7h	; f8c6  ...........?....
	defb 007h,0bfh,080h,0ffh,000h,0dfh,01fh,03fh,000h,0ffh,000h,0cch,00ch,07fh,000h,0ffh	; f8d6  .......?........
	defb 000h,081h,000h,0ffh,000h,0feh,000h,03ch,03ch,0ffh,000h,0fch,000h,0fah,0fah,07fh	; f8e6  .......<<.......
	defb 000h,0fdh,001h,0afh,0afh,07fh,000h,0fdh,001h,0f5h,0f5h,07fh,000h,0fdh,001h,091h	; f8f6  ................
	defb 091h,07fh,000h,0fdh,001h,001h,001h,01fh,000h,0fch,000h,081h,081h,0cfh,0c0h,0f1h	; f906  ................
	defb 001h,085h,085h,0a7h,0a0h,0c7h,007h,020h,020h,057h,050h,09dh,01dh,089h,089h,037h	; f916  .......  WP....7
	defb 030h,0aah,02ah,042h,042h,0d7h,0d0h,0b5h,035h,04ah,04ah,0b7h,0b0h,0aah,02ah,0a5h	; f926  0.*BB...5JJ...*.
	defb 0a5h,0e7h,0e0h,0b7h,037h,059h,059h,067h,060h,09ah,01ah,0a2h,0a2h,0d3h,0d0h,0d7h	; f936  ....7YYg`.......
	defb 017h,055h,055h,06bh,068h,0cbh,00bh,0b3h,0b3h,059h,058h,0edh,00dh,057h,057h,03dh	; f946  .UUkh....YX..WW=
	defb 03ch,0e7h,007h,03fh,03fh,011h,010h,0f0h,000h,0f9h,0f9h,047h,000h,0feh,000h,0c1h	; f956  <..??......G....
	defb 0c1h,07fh,000h,0fch,000h,0c6h,0c6h,07fh,000h,0fdh,001h,01eh,01eh,0ffh,000h,0fdh	; f966  ................
	defb 001h,0ech,0ech,0ffh,000h,0fdh,001h,0deh,0deh,03fh,000h,0fch,000h,0efh,0efh,0bfh	; f976  .........?......
	defb 080h,0feh,000h,0c3h,0c3h,03fh,000h,0fch,000h,0c8h,0c0h,07fh,000h,0fdh,001h,0e3h	; f986  .....?..........
	defb 0e0h,0ffh,000h,0fch,000h,0fbh,0f8h,0ffh,000h,0feh,000h,033h,030h,0ffh,000h,0feh	; f996  ...........30...
	defb 000h,03ch,03ch,0ffh,000h,0fch,000h,0fah,0fah,07fh,000h,0fdh,001h,0afh,0afh,07fh	; f9a6  .<<.............
	defb 000h,0fdh,001h,0f5h,0f5h,03fh,000h,0fdh,001h,091h,091h,08fh,080h,0fdh,001h,001h	; f9b6  .....?..........
	defb 001h,067h,060h,0fch,000h,081h,081h,0b7h,0b0h,0f9h,001h,085h,085h,057h,050h,0e3h	; f9c6  .g`..........WP.
	defb 003h,020h,020h,0b7h,0b0h,0cdh,00dh,089h,089h,057h,050h,09ah,01ah,042h,042h,0a7h	; f9d6  .  ......WP..BB.
	defb 0a0h,0b5h,035h,04ah,04ah,0efh,0e0h,0aah,02ah,0a5h,0a5h,0afh,0a0h,0b7h,037h,059h	; f9e6  ..5JJ...*.....7Y
	defb 059h,067h,060h,0abh,02bh,022h,022h,097h,090h,095h,015h,0d5h,0d5h,073h,070h,0dah	; f9f6  Yg`.+""......sp.
	defb 01ah,0d3h,0d3h,03bh,038h,0cdh,00dh,097h,097h,063h,060h,0e3h,003h,03fh,03fh,00fh	; fa06  ...;8....c`..??.
	defb 000h,0f8h,000h,0f9h,0f9h,07fh,000h,0feh,000h,0c1h,0c1h,07fh,000h,0fch,000h,0c5h	; fa16  ................
	defb 0c5h,07fh,000h,0fdh,001h,01eh,01eh,07fh,000h,0fdh,001h,0e6h,0e6h,07fh,000h,0fdh	; fa26  ................
	defb 001h,0cfh,0cfh,01fh,000h,0f9h,001h,087h,087h,0dfh,0c0h,0fbh,003h,0c1h,0c1h,09fh	; fa36  ................
	defb 080h,0f9h,001h,0f4h,0f0h,03fh,000h,0fch,000h,067h,060h,0ffh,000h,0ffh,000h,00fh	; fa46  .....?...g`.....
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; fa56  ................
	defb 000h,081h,000h,0ffh,000h,0feh,000h,03ch,03ch,0ffh,000h,0fch,000h,0fah,0fah,07fh	; fa66  .......<<.......
	defb 000h,0fdh,001h,0afh,0afh,07fh,000h,0fdh,001h,0f5h,0f5h,07fh,000h,0fdh,001h,091h	; fa76  ................
	defb 091h,01fh,000h,0fdh,001h,001h,001h,0cfh,0c0h,0fch,000h,081h,081h,06fh,060h,0f9h	; fa86  .............o`.
	defb 001h,085h,085h,0afh,0a0h,0e3h,003h,020h,020h,06fh,060h,0edh,00dh,089h,089h,0afh	; fa96  .......  o`.....
	defb 0a0h,0cah,00ah,042h,042h,04fh,040h,0d5h,015h,04ah,04ah,0dfh,0c0h,0dah,01ah,0a5h	; faa6  ...BBO@..JJ.....
	defb 0a5h,04fh,040h,0d5h,015h,059h,059h,0afh,0a0h,0dbh,01bh,0a2h,0a2h,0e7h,0e0h,0d5h	; fab6  .O@..YY.........
	defb 015h,055h,055h,077h,070h,0cbh,00bh,0b3h,0b3h,0c7h,0c0h,0e5h,005h,0f7h,0f7h,01fh	; fac6  .UUwp...........
	defb 000h,0f2h,002h,0dfh,0dfh,07fh,000h,0f9h,001h,0b9h,0b9h,07fh,000h,0fch,000h,041h	; fad6  ...............A
	defb 041h,07fh,000h,0fdh,001h,085h,085h,07fh,000h,0fdh,001h,01eh,01eh,07fh,000h,0f9h	; fae6  A...............
	defb 001h,0e7h,0e7h,07fh,000h,0fbh,003h,0c7h,0c7h,07fh,000h,0f3h,003h,013h,003h,03fh	; faf6  ...............?
	defb 000h,0f7h,007h,087h,087h,08fh,080h,0f3h,003h,0e3h,0e3h,0efh,0e0h,0f8h,000h,0c8h	; fb06  ................
	defb 0c0h,0cfh,0c0h,0feh,000h,01eh,000h,01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; fb16  ................
	defb 000h,000h,000h,0ffh,000h,0feh,000h,07eh,07eh,07fh,000h,0feh,000h,0d7h,0d7h,07fh	; fb26  .......~~.......
	defb 000h,0feh,000h,0fdh,0fdh,07fh,000h,0feh,000h,0abh,0abh,07fh,000h,0feh,000h,0d9h	; fb36  ................
	defb 0d9h,07fh,000h,0feh,000h,081h,081h,07fh,000h,0f0h,000h,081h,081h,00fh,000h,0e7h	; fb46  ................
	defb 007h,000h,000h,0e7h,0e0h,0cdh,00dh,066h,066h,0b3h,0b0h,09ah,01ah,099h,099h,059h	; fb56  .......ff......Y
	defb 058h,0b5h,035h,042h,042h,0adh,0ach,02dh,02dh,05ah,05ah,0b4h,0b4h,05ah,05ah,0a5h	; fb66  X.5BB..--ZZ..ZZ.
	defb 0a5h,05ah,05ah,06bh,06bh,05ah,05ah,0d6h,0d6h,05ah,05ah,0c3h,0c3h,05ah,05ah,06bh	; fb76  .ZZkkZZ..ZZ..ZZk
	defb 06bh,05ah,05ah,0d6h,0d6h,055h,055h,0c3h,0c3h,0aah,0aah,06dh,06dh,05ah,05ah,0b6h	; fb86  kZZ..UU....mmZZ.
	defb 0b6h,038h,038h,0ffh,0ffh,01ch,01ch,096h,016h,0ffh,0ffh,069h,068h,0cdh,00dh,000h	; fb96  .88........ih...
	defb 000h,0b3h,0b0h,0edh,00dh,000h,000h,0b7h,0b0h,0eah,00ah,018h,018h,057h,050h,0eah	; fba6  .............WP.
	defb 00ah,024h,024h,057h,050h,0e1h,001h,0c3h,0c3h,087h,080h,0fdh,001h,0dbh,0c3h,0bfh	; fbb6  .$$WP...........
	defb 080h,0fch,000h,0c3h,0c3h,03fh,000h,0f9h,001h,0e7h,0e7h,09fh,080h,0f3h,003h,0c3h	; fbc6  .....?..........
	defb 0c3h,0cfh,0c0h,0f7h,007h,099h,081h,0efh,0e0h,0f0h,000h,03ch,000h,00fh,000h,0ffh	; fbd6  ...........<....
	defb 000h,000h,000h,0ffh,000h,0feh,000h,07eh,07eh,07fh,000h,0feh,000h,0d7h,0d7h,07fh	; fbe6  .......~~.......
	defb 000h,0feh,000h,0fdh,0fdh,07fh,000h,0feh,000h,0abh,0abh,07fh,000h,0feh,000h,0d9h	; fbf6  ................
	defb 0d9h,07fh,000h,0f0h,000h,081h,081h,00fh,000h,0e6h,006h,081h,081h,067h,060h,0cbh	; fc06  .............g`.
	defb 00bh,000h,000h,0d3h,0d0h,095h,015h,066h,066h,0a9h,0a8h,0aah,02ah,099h,099h,055h	; fc16  .......ff...*..U
	defb 054h,035h,035h,042h,042h,0ach,0ach,04dh,04dh,05ah,05ah,0b2h,0b2h,05ah,05ah,0a5h	; fc26  T55BB..MMZZ..ZZ.
	defb 0a5h,05ah,05ah,06bh,06bh,05ah,05ah,0d6h,0d6h,0dah,0dah,0c3h,0c3h,05bh,05bh,0abh	; fc36  .ZZkkZZ......[[.
	defb 0abh,05ah,05ah,0d5h,0d5h,071h,071h,0c3h,0c3h,08eh,08eh,075h,071h,05ah,05ah,0aeh	; fc46  .ZZ..qq....uqZZ.
	defb 08eh,020h,020h,0ffh,0ffh,004h,004h,086h,006h,0ffh,0ffh,061h,060h,0edh,00dh,000h	; fc56  .  ........a`...
	defb 000h,0b7h,0b0h,0edh,00dh,000h,000h,0b7h,0b0h,0eah,00ah,018h,018h,057h,050h,0eah	; fc66  .............WP.
	defb 00ah,024h,024h,057h,050h,0e1h,001h,0c3h,0c3h,087h,080h,0fdh,001h,0dbh,0c3h,0bfh	; fc76  .$$WP...........
	defb 080h,0fch,000h,0c3h,0c3h,03fh,000h,0f9h,001h,0e7h,0e7h,09fh,080h,0f3h,003h,0c3h	; fc86  .....?..........
	defb 0c3h,0cfh,0c0h,0f7h,007h,099h,081h,0efh,0e0h,0f0h,000h,03ch,000h,00fh,000h,0ffh	; fc96  ...........<....
	defb 000h,000h,000h,0ffh,000h,0feh,000h,07eh,07eh,07fh,000h,0feh,000h,0d7h,0d7h,07fh	; fca6  .......~~.......
	defb 000h,0feh,000h,0fdh,0fdh,07fh,000h,0feh,000h,0abh,0abh,07fh,000h,0feh,000h,0d9h	; fcb6  ................
	defb 0d9h,07fh,000h,0e0h,000h,081h,081h,007h,000h,0ceh,00eh,081h,081h,073h,070h,09bh	; fcc6  .............sp.
	defb 01bh,000h,000h,0d9h,0d8h,0b5h,035h,066h,066h,0adh,0ach,02ah,02ah,099h,099h,054h	; fcd6  ......5ff..**..T
	defb 054h,055h,055h,042h,042h,0aah,0aah,06dh,06dh,05ah,05ah,0b6h,0b6h,05ah,05ah,0a5h	; fce6  TUUBB..mmZZ..ZZ.
	defb 0a5h,05ah,05ah,0fbh,0fbh,05ah,05ah,0d5h,0d5h,0dah,0dah,0c3h,0c3h,05fh,05fh,013h	; fcf6  .ZZ..ZZ......__.
	defb 013h,05ah,05ah,0f2h,0f2h,00dh,00dh,0c3h,0c3h,0b1h,0b1h,099h,099h,05ah,05ah,0a0h	; fd06  .ZZ..........ZZ.
	defb 0a0h,0b8h,0b8h,0ffh,0ffh,019h,019h,0d6h,0d6h,0ffh,0ffh,06fh,06fh,04dh,04dh,000h	; fd16  ...........ooMM.
	defb 000h,0b2h,0b2h,00dh,00dh,000h,000h,0b0h,0b0h,0eah,00ah,018h,018h,057h,050h,0eah	; fd26  .............WP.
	defb 00ah,024h,024h,057h,050h,0e1h,001h,0c3h,0c3h,087h,080h,0fdh,001h,0dbh,0c3h,0bfh	; fd36  .$$WP...........
	defb 080h,0fch,000h,0c3h,0c3h,03fh,000h,0f9h,001h,0e7h,0e7h,09fh,080h,0f3h,003h,0c3h	; fd46  .....?..........
	defb 0c3h,0cfh,0c0h,0f7h,007h,099h,081h,0efh,0e0h,0f0h,000h,03ch,000h,00fh,000h	; fd56  ...........<...

; ----------------------------------------------------------------------
; DATOS recompensa: En BCD
;   0xfd65..0xfd67  (2 bytes)
DATA_recompensa:
	defb 070h,000h	; fd65

; ----------------------------------------------------------------------
; DATOS color_del_suelo: Lo que se puede pisar
;   0xfd67..0xfd68  (1 bytes)
DATA_color_del_suelo:
	defb 017h	; fd67

; ----------------------------------------------------------------------
; DATOS ficha_del_jefe: Donde sale, como entra y lo que aguanta
;   0xfd68..0xfd78  (16 bytes)
DATA_ficha_del_jefe:
	defb 000h,040h,0ech,000h,002h,000h,000h,00fh,000h,000h,000h,000h,000h,005h,064h,0ech	; fd68  .@............d.

; ----------------------------------------------------------------------
; DATOS final_del_bloque: Hasta donde llega lo cargado
;   0xfd78..0xfd99  (33 bytes)
DATA_final_del_bloque:
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,0e1h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd78  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd88  ................
	defb 004h	; fd98
