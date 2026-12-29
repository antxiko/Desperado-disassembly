; ==========================================================================
; DESPERADO - MSX (Topo Soft) - la fase 1, el pueblo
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
lb22ah:	equ 0x0b22a

; ======================================================================
; CODIGO 0xacf8..0xad0d  (21 bytes)
; ======================================================================


enemigo_1:		; Tipo 1
	jp anda_y_dispara		;acf8   ; va en linea recta, se para, tira cinco veces y se marcha
enemigo_2:		; Tipo 2
	jp cambia_de_idea		;acfb   ; cada siete imagenes elige que hace
enemigo_3:		; Tipo 3
	jp salta_y_tira		;acfe   ; se mueve, salta y tira dinamita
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
; CODIGO 0xad0e..0xaf82  (628 bytes)
; ======================================================================


sale_uno_al_azar:		; Con el jefe en pantalla siguen saliendo enemigos
	ld hl,(09010h)		;ad0e   ; la lista de los enemigos que salen
	ld a,(hl)			;ad11   ; lee la lista de los enemigos que salen
	inc a			;ad12   ; la lista de los enemigos que salen + 1
	ret nz			;ad13   ; sale de sale_uno_al_azar si no es cero
	ld a,(09013h)		;ad14   ; la cuenta hasta el enemigo siguiente
	inc a			;ad17   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;ad18   ; guarda la cuenta hasta el enemigo siguiente
	cp 005h		;ad1b   ; la cuenta hasta el enemigo siguiente: 5?
	ret c			;ad1d   ; sale de sale_uno_al_azar si es menor
	xor a			;ad1e   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;ad1f   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;ad22   ; los enemigos
	ld b,004h		;ad26   ; 4 vueltas
sale_uno_al_azar_1:
	ld a,(ix+000h)		;ad28   ; tipo
	and a			;ad2b   ; es cero? (tipo)
	jr z,elige_su_tipo		;ad2c   ; si: de tres
	ld de,0000eh		;ad2e   ; 14: para sumarlo
	add ix,de		;ad31   ; IX, 14 mas: a lo que sigue
	djnz sale_uno_al_azar_1		;ad33   ; repite desde 0xAD28, 4 vueltas: tipo
	ret			;ad35   ; fin de sale_uno_al_azar
elige_su_tipo:		; De tres
	ld a,r		;ad36   ; un numero al azar: el registro R
	and 003h		;ad38   ; un numero al azar: solo los bits de 3
	inc a			;ad3a   ; un numero al azar + 1
	and 003h		;ad3b   ; un numero al azar: solo los bits de 3
	ld (ix+000h),a		;ad3d   ; guarda tipo
	cp 001h		;ad40   ; un numero al azar: 1?
	jr z,nace_A		;ad42   ; si: ficha del que se para y tira
	cp 002h		;ad44   ; un numero al azar: 2?
	jr z,nace_B		;ad46   ; si: ficha del que cambia de idea
	cp 003h		;ad48   ; un numero al azar: 3?
	jp z,nace_C		;ad4a   ; si: ficha del tercero
	ret			;ad4d   ; fin de elige_su_tipo
nace_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;ad4e   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;ad52   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;ad56   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;ad5a   ; si esta andando: 1
	ld (ix+00bh),00ah		;ad5e   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;ad62   ; cada cuanto tira: 0x0A
	call sitio_al_azar		;ad66   ; de cuatro sitios
	ld (ix+001h),b		;ad69   ; guarda X
	ld (ix+002h),c		;ad6c   ; guarda Y
	ld (ix+003h),d		;ad6f   ; guarda velocidad en X
	ld (ix+004h),e		;ad72   ; guarda velocidad en Y
	ld (ix+005h),h		;ad75   ; guarda velocidad en X para irse
	ld (ix+006h),l		;ad78   ; guarda velocidad en Y para irse
	jp 095beh		;ad7b   ; uno de los cuatro grupos libres
nace_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;ad7e   ; lo que hace: 1
	ld (ix+004h),00fh		;ad82   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;ad86   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;ad8a   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;ad8e
	ld (ix+00ch),000h		;ad92   ; hacia donde mira, a cero
	call sitio_al_azar		;ad96   ; de cuatro sitios
	ld (ix+001h),b		;ad99   ; guarda X
	ld (ix+002h),c		;ad9c   ; guarda Y
	ld (ix+006h),h		;ad9f   ; guarda velocidad en X para irse
	ld (ix+007h),l		;ada2   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;ada5   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;ada8   ; guarda velocidad en Y al entrar
	jp 095beh		;adab   ; uno de los cuatro grupos libres
nace_C:		; Ficha del tercero
	ld (ix+007h),001h		;adae   ; dato 7 de la ficha, segun el tipo: 1
	ld (ix+008h),014h		;adb2   ; dato 8 de la ficha, segun el tipo: 0x14
	ld (ix+009h),005h		;adb6   ; dato 9 de la ficha, segun el tipo: 5
	ld (ix+00ah),00ah		;adba   ; dato 10 de la ficha, segun el tipo: 0x0A
	ld (ix+00bh),000h		;adbe   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;adc2   ; dato 12 de la ficha, segun el tipo, a cero
	call sitio_al_azar		;adc6   ; de cuatro sitios
	ld (ix+001h),b		;adc9   ; guarda X
	ld (ix+002h),c		;adcc   ; guarda Y
	ld (ix+003h),d		;adcf   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;add2   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;add5   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;add8   ; guarda dato 6 de la ficha, segun el tipo
	jp 095beh		;addb   ; uno de los cuatro grupos libres
sitio_al_azar:		; De cuatro sitios
	ld a,r		;adde   ; un numero al azar: el registro R
	and 006h		;ade0   ; un numero al azar: solo los bits de 6
	ld h,000h		;ade2
	ld l,a			;ade4   ; un numero al azar, a L
	ld de,0af82h		;ade5   ; cuatro
	add hl,de			;ade8   ; HL + cuatro
	inc hl			;ade9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;adea   ; lee el byte que toca
	dec hl			;adeb   ; HL, al byte de antes de cuatro
	cp 001h		;adec   ; cuatro: 1?
	jr z,sale_por_la_derecha		;adee   ; si: B, C el sitio
	cp 002h		;adf0   ; cuatro: 2?
	jr z,sale_por_la_izquierda		;adf2   ; si: B, C el sitio
	cp 003h		;adf4   ; cuatro: 3?
	jr z,sale_por_abajo		;adf6   ; si: B, C el sitio
	cp 004h		;adf8   ; cuatro: 4?
	jr z,sale_por_arriba		;adfa   ; si: B, C el sitio
	ret			;adfc   ; fin de sitio_al_azar
sale_por_la_derecha:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;adfd   ; lee el byte que toca: 162 vueltas
	ld b,0a2h		;adfe   ; 162 vueltas
	ld c,a			;ae00   ; cuatro, a C
	ld d,0feh		;ae01
	ld e,000h		;ae03
	ld h,002h		;ae05
	ld l,000h		;ae07
	ret			;ae09   ; fin de sale_por_la_derecha
sale_por_la_izquierda:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;ae0a   ; lee el byte que toca: 204 vueltas
	ld b,0cch		;ae0b   ; 204 vueltas
	ld c,a			;ae0d   ; cuatro, a C
	ld d,002h		;ae0e
	ld e,000h		;ae10
	ld h,0feh		;ae12
	ld l,000h		;ae14
	ret			;ae16   ; fin de sale_por_la_izquierda
sale_por_abajo:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;ae17   ; lee el byte que toca
	ld b,a			;ae18   ; cuatro, a B
	ld c,0ech		;ae19
	ld d,000h		;ae1b
	ld e,002h		;ae1d
	ld h,000h		;ae1f
	ld l,0feh		;ae21
	ret			;ae23   ; fin de sale_por_abajo
sale_por_arriba:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;ae24   ; lee el byte que toca
	ld b,a			;ae25   ; cuatro, a B
	ld c,0c0h		;ae26
	ld d,000h		;ae28
	ld e,0feh		;ae2a
	ld h,000h		;ae2c
	ld l,002h		;ae2e
	ret			;ae30   ; fin de sale_por_arriba
sale_el_de_la_lista:		; Cuando pasan las imagenes que dice, mete el siguiente
	ld hl,(09010h)		;ae31   ; la lista de los enemigos que salen
	ld a,(hl)			;ae34   ; lee la lista de los enemigos que salen
	cp 0ffh		;ae35   ; es 0xFF?
	jp z,avisa_al_jefe		;ae37   ; si: se acabo la lista
	ld a,(09013h)		;ae3a   ; la cuenta hasta el enemigo siguiente
	cp (hl)			;ae3d   ; la cuenta hasta el enemigo siguiente, contra la lista de los enemigos que salen
	jr z,sale_el_de_la_lista_1		;ae3e   ; si: adelante, a 0xAE45: la cuenta hasta el enemigo siguiente
	inc a			;ae40   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;ae41   ; guarda la cuenta hasta el enemigo siguiente
	ret			;ae44   ; fin de sale_el_de_la_lista
sale_el_de_la_lista_1:
	xor a			;ae45   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;ae46   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;ae49   ; los enemigos
	ld b,006h		;ae4d   ; 6 vueltas
busca_ficha_libre:		; Si no hay, se lo salta
	ld a,(ix+000h)		;ae4f   ; tipo
	and a			;ae52   ; es cero? (tipo)
	jr z,mete_al_de_la_lista		;ae53   ; si: los dos bits de abajo dicen que es
	ld de,0000eh		;ae55   ; 14: para sumarlo
	add ix,de		;ae58   ; IX, 14 mas: a lo que sigue
	djnz busca_ficha_libre		;ae5a   ; repite desde 0xAE4F, 6 vueltas: tipo
	ld de,00003h		;ae5c   ; 3: para sumarlo
	add hl,de			;ae5f   ; HL + 3: para sumarlo
	ld (09010h),hl		;ae60   ; guarda la lista de los enemigos que salen
	ret			;ae63   ; fin de busca_ficha_libre
mete_al_de_la_lista:		; Los dos bits de abajo dicen que es
	inc hl			;ae64   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;ae65   ; lee el byte que toca
	and 003h		;ae66   ; A: solo los bits de 3
	inc a			;ae68
	ld (ix+000h),a		;ae69   ; guarda tipo
	cp 001h		;ae6c   ; 1?
	jr z,nace_de_la_lista_A		;ae6e   ; si: ficha del que se para y tira
	cp 002h		;ae70   ; 2?
	jr z,nace_de_la_lista_B		;ae72   ; si: ficha del que cambia de idea
	cp 003h		;ae74   ; 3?
	jp z,nace_de_la_lista_C		;ae76   ; si: ficha del tercero
	cp 004h		;ae79   ; 4?
	jr z,suelta_una_estrella		;ae7b   ; si: el tipo 4 es el objeto
	ret			;ae7d   ; fin de mete_al_de_la_lista
suelta_una_estrella:		; El tipo 4 es el objeto
	xor a			;ae7e   ; A a cero, y sin acarreo
	ld (ix+000h),000h		;ae7f   ; tipo, a cero
	ld a,004h		;ae83   ; 4, para que objeto hay
	ld (0902dh),a		;ae85   ; guarda que objeto hay
	inc hl			;ae88   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;ae89   ; lee el byte que toca: la X del objeto
	ld (0902eh),a		;ae8a   ; guarda la X del objeto
	ld a,0f5h		;ae8d   ; 0xF5, para la Y del objeto
	ld (0902fh),a		;ae8f   ; guarda la Y del objeto
	inc hl			;ae92   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;ae93   ; guarda la lista de los enemigos que salen
	ret			;ae96   ; fin de suelta_una_estrella
nace_de_la_lista_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;ae97   ; lo que hace: 1
	ld (ix+004h),00fh		;ae9b   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;ae9f   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;aea3   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;aea7
	ld (ix+00ch),000h		;aeab   ; hacia donde mira, a cero
	push hl			;aeaf   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;aeb0   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;aeb3   ; guarda X
	ld (ix+002h),c		;aeb6   ; guarda Y
	ld (ix+006h),h		;aeb9   ; guarda velocidad en X para irse
	ld (ix+007h),l		;aebc   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;aebf   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;aec2   ; guarda velocidad en Y al entrar
	pop hl			;aec5   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;aec6   ; HL al byte siguiente, para la proxima
	inc hl			;aec7   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;aec8   ; guarda la lista de los enemigos que salen
	jp 095beh		;aecb   ; uno de los cuatro grupos libres
nace_de_la_lista_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;aece   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;aed2   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;aed6   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;aeda   ; si esta andando: 1
	ld (ix+00bh),00ah		;aede   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;aee2   ; cada cuanto tira: 0x0A
guarda_su_ficha:		; Sitio, entrada y salida
	push hl			;aee6   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;aee7   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;aeea   ; guarda X
	ld (ix+002h),c		;aeed   ; guarda Y
	ld (ix+003h),d		;aef0   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;aef3   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;aef6   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;aef9   ; guarda dato 6 de la ficha, segun el tipo
	pop hl			;aefc   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;aefd   ; HL al byte siguiente, para la proxima
	inc hl			;aefe   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;aeff   ; guarda la lista de los enemigos que salen
	jp 095beh		;af02   ; uno de los cuatro grupos libres
nace_de_la_lista_C:		; Ficha del tercero
	ld (ix+007h),001h		;af05   ; dato 7 de la ficha, segun el tipo: 1
	ld (ix+008h),014h		;af09   ; dato 8 de la ficha, segun el tipo: 0x14
	ld (ix+009h),005h		;af0d   ; dato 9 de la ficha, segun el tipo: 5
	ld (ix+00ah),00ah		;af11   ; dato 10 de la ficha, segun el tipo: 0x0A
	ld (ix+00bh),000h		;af15   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;af19   ; dato 12 de la ficha, segun el tipo, a cero
	jr guarda_su_ficha		;af1d   ; sitio, entrada y salida
por_donde_sale:		; Los bits 4 a 6 dicen por que lado
	ld a,(hl)			;af1f   ; lee el byte que toca
	bit 4,a		;af20   ; bit 4 de A?
	jr nz,por_donde_sale_4		;af22   ; si: adelante, a 0xAF54
	bit 5,a		;af24   ; bit 5 de A?
	jr nz,por_donde_sale_6		;af26   ; si: adelante, a 0xAF68
	bit 6,a		;af28   ; bit 6 de A?
	jr nz,por_donde_sale_2		;af2a   ; si: adelante, a 0xAF40
	ld c,0c0h		;af2c
	inc hl			;af2e   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;af2f
	ld d,000h		;af30
	ld e,0feh		;af32
	ld h,000h		;af34
	bit 3,a		;af36   ; bit 3 de A?
	jr z,por_donde_sale_1		;af38   ; no: adelante, a 0xAF3D
	ld l,002h		;af3a
	ret			;af3c   ; fin de por_donde_sale
por_donde_sale_1:
	ld l,0feh		;af3d
	ret			;af3f   ; fin de por_donde_sale
por_donde_sale_2:
	ld c,0ech		;af40
	inc hl			;af42   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;af43
	ld d,000h		;af44
	ld e,002h		;af46
	ld h,000h		;af48
	bit 3,a		;af4a   ; bit 3 de A?
	jr z,por_donde_sale_3		;af4c   ; no: adelante, a 0xAF51
	ld l,0feh		;af4e
	ret			;af50   ; fin de por_donde_sale
por_donde_sale_3:
	ld l,002h		;af51
	ret			;af53   ; fin de por_donde_sale
por_donde_sale_4:
	ld b,0ech		;af54
	inc hl			;af56   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;af57
	ld d,002h		;af58
	ld e,000h		;af5a
	ld l,000h		;af5c
	bit 2,a		;af5e   ; bit 2 de A?
	jr z,por_donde_sale_5		;af60   ; no: adelante, a 0xAF65
	ld h,0feh		;af62
	ret			;af64   ; fin de por_donde_sale
por_donde_sale_5:
	ld h,002h		;af65
	ret			;af67   ; fin de por_donde_sale
por_donde_sale_6:
	ld b,0a2h		;af68
	inc hl			;af6a   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;af6b
	ld d,0feh		;af6c
	ld e,000h		;af6e
	ld l,000h		;af70
	bit 2,a		;af72   ; bit 2 de A?
	jr z,por_donde_sale_7		;af74   ; no: adelante, a 0xAF79
	ld h,002h		;af76
	ret			;af78   ; fin de por_donde_sale
por_donde_sale_7:
	ld h,0feh		;af79
	ret			;af7b   ; fin de por_donde_sale
avisa_al_jefe:		; Se acabo la lista: sale el jefe
	ld a,001h		;af7c   ; 1, para si ha salido el jefe
	ld (0fd68h),a		;af7e   ; guarda si ha salido el jefe
	ret			;af81   ; fin de avisa_al_jefe

; ----------------------------------------------------------------------
; DATOS sitios_de_salida: Cuatro: donde y por que lado
;   0xaf82..0xaf8a  (8 bytes)
DATA_sitios_de_salida:
	defb 048h,002h,050h,003h,040h,003h,028h,003h	; af82  H.P.@.(.

; ======================================================================
; CODIGO 0xaf8a..0xb066  (220 bytes)
; ======================================================================


anda_y_dispara:		; Va en linea recta, se para, tira cinco veces y se marcha
	ld a,(ix+001h)		;af8a   ; X
	ld (0901ch),a		;af8d   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;af90   ; Y
	ld (0901dh),a		;af93   ; guarda la Y de lo que se pinta
	ld a,(ix+00ah)		;af96   ; si esta andando
	and a			;af99   ; es cero? (si esta andando)
	jr z,esta_parado		;af9a   ; si: cuenta hasta el tiro siguiente
	ld a,(ix+009h)		;af9c   ; lo que tarda en pararse
	cp 0ffh		;af9f   ; es 0xFF? (lo que tarda en pararse)
	jr z,sigue_andando		;afa1   ; si: un paso mas
	dec a			;afa3   ; lo que tarda en pararse - 1
	ld (ix+009h),a		;afa4   ; guarda lo que tarda en pararse
	jr z,se_para		;afa7   ; si: coge la velocidad con la que se ira
sigue_andando:		; Un paso mas
	ld a,(ix+001h)		;afa9   ; X
	add a,(ix+003h)		;afac   ; velocidad en X
	ld (ix+001h),a		;afaf   ; guarda X
	ld a,(ix+002h)		;afb2   ; Y
	add a,(ix+004h)		;afb5   ; velocidad en Y
	ld (ix+002h),a		;afb8   ; guarda Y
	jr coloca_y_pinta_A		;afbb   ; choques, limites y el dibujo que toca
se_para:		; Coge la velocidad con la que se ira
	ld (ix+00ah),000h		;afbd   ; si esta andando, a cero
	ld a,(ix+005h)		;afc1   ; velocidad en X para irse
	ld (ix+003h),a		;afc4   ; guarda velocidad en X
	ld a,(ix+006h)		;afc7   ; velocidad en Y para irse
	ld (ix+004h),a		;afca   ; guarda velocidad en Y
	jr coloca_y_pinta_A		;afcd   ; choques, limites y el dibujo que toca
esta_parado:		; Cuenta hasta el tiro siguiente
	ld a,(ix+00bh)		;afcf   ; lo que falta para tirar
	dec a			;afd2   ; lo que falta para tirar - 1
	ld (ix+00bh),a		;afd3   ; guarda lo que falta para tirar
	jr nz,coloca_y_pinta_A		;afd6   ; no: choques, limites y el dibujo que toca
	ld a,(ix+00ch)		;afd8   ; cada cuanto tira
	ld (ix+00bh),a		;afdb   ; guarda lo que falta para tirar
	ld h,004h		;afde
	ld l,004h		;afe0
	ld (09021h),hl		;afe2   ; guarda la velocidad del disparo
	ld a,014h		;afe5   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;afe7   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,005h		;afea
	push ix		;afec   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;afee   ; busca un hueco y pone un disparo de la clase A
	ld (ix+004h),004h		;aff1   ; velocidad en Y: 4
	pop ix		;aff5   ; IX otra vez: los tiros que le quedan
	ld a,(ix+007h)		;aff7   ; los tiros que le quedan
	dec a			;affa   ; los tiros que le quedan - 1
	ld (ix+007h),a		;affb   ; guarda los tiros que le quedan
	jr nz,coloca_y_pinta_A		;affe   ; no: choques, limites y el dibujo que toca
	ld (ix+00ah),001h		;b000   ; si esta andando: 1
	ld (ix+009h),0ffh		;b004   ; lo que tarda en pararse: 0xFF
coloca_y_pinta_A:		; Choques, limites y el dibujo que toca
	ld a,(ix+001h)		;b008   ; X
	ld (09018h),a		;b00b   ; guarda la X nueva
	ld a,(ix+002h)		;b00e   ; Y
	ld (09019h),a		;b011   ; guarda la Y nueva
	call 09eb0h		;b014   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;b017   ; tipo
	and a			;b01a   ; es cero? (tipo)
	ret z			;b01b   ; sale de coloca_y_pinta_A si es cero: tipo
	call 092d6h		;b01c   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;b01f   ; la X nueva
	ld (ix+001h),l		;b022   ; guarda X
	ld (ix+002h),h		;b025   ; guarda Y
	ld a,l			;b028   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;b029   ; guarda la X de lo que se pinta
	ld a,h			;b02c   ; la X nueva, byte alto, a A
	ld (0901dh),a		;b02d   ; guarda la Y de lo que se pinta
	ld a,(ix+008h)		;b030   ; que dibujo lleva
	inc a			;b033   ; que dibujo lleva + 1
	and 00fh		;b034   ; que dibujo lleva: solo los bits de 0x0F
	ld (ix+008h),a		;b036   ; guarda que dibujo lleva
	inc a			;b039   ; que dibujo lleva + 1
	ld hl,0b064h		;b03a
coloca_y_pinta_A_1:
	inc hl			;b03d   ; HL al byte siguiente, para la proxima
	inc hl			;b03e   ; HL al byte siguiente, para la proxima
	dec a			;b03f   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_A_1		;b040   ; no: atras, a 0xB03D: el dibujo que toca
	ld de,0901fh		;b042   ; el dibujo que toca
	ldi		;b045   ; copia un byte al dibujo que toca
	ldi		;b047   ; copia un byte al dibujo que toca
	ld a,(ix+00dh)		;b049   ; sus sprites
	ld (09023h),a		;b04c   ; guarda el primer sprite de la figura
	ld ix,09024h		;b04f   ; el primer color
	ld (ix+000h),002h		;b053   ; tipo: 2
	ld (ix+001h),002h		;b057   ; X: 2
	ld (ix+002h),001h		;b05b   ; Y: 1
	ld (ix+003h),001h		;b05f   ; velocidad en X: 1
	jp 09c04h		;b063   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_3: Donde esta cada dibujo, y sus colores si los lleva
;   0xb066..0xb086  (32 bytes)
DATA_dibujos_3:
	defb 0e5h,0efh,065h,0f0h,0e5h,0f0h,065h,0f0h,065h,0f1h,0e5h,0f1h,065h,0f2h,0e5h,0f1h	; b066  ..e...e.e...e...
	defb 0e5h,0f2h,065h,0f3h,0e5h,0f3h,065h,0f3h,065h,0f1h,0e5h,0f1h,065h,0f2h,0e5h,0f1h	; b076  ..e...e.e...e...

; ======================================================================
; CODIGO 0xb086..0xb22c  (422 bytes)
; ======================================================================


cambia_de_idea:		; Cada siete imagenes elige que hace: seguir, acercarse, huir o quedarse
	ld a,(ix+001h)		;b086   ; X
	ld (0901ch),a		;b089   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b08c   ; Y
	ld (0901dh),a		;b08f   ; guarda la Y de lo que se pinta
	ld a,(ix+003h)		;b092   ; lo que hace
	cp 001h		;b095   ; lo que hace: 1?
	jr z,entra_en_la_pantalla		;b097   ; si: con su velocidad de entrada, veinte pasos
	ld a,(ix+004h)		;b099   ; lo que le queda de hacerlo
	dec a			;b09c   ; lo que le queda de hacerlo - 1
	ld (ix+004h),a		;b09d   ; guarda lo que le queda de hacerlo
	jr z,elige_y_dispara		;b0a0   ; si: si venia de acercarse, tira antes
	ld a,(ix+003h)		;b0a2   ; lo que hace
	cp 000h		;b0a5   ; lo que hace: 0?
	jr z,camina_a_su_salida		;b0a7   ; si: con su velocidad de salida
	cp 001h		;b0a9   ; lo que hace: 1?
	jr z,entra_en_la_pantalla		;b0ab   ; si: con su velocidad de entrada, veinte pasos
	cp 002h		;b0ad   ; lo que hace: 2?
	jp z,se_acerca		;b0af   ; si: hacia el protagonista
	cp 003h		;b0b2   ; lo que hace: 3?
	jp z,se_aleja		;b0b4   ; si: al contrario
	cp 004h		;b0b7   ; lo que hace: 4?
	jp z,se_acerca_bajando		;b0b9   ; si: de lado hacia el, y hacia abajo
	cp 005h		;b0bc   ; lo que hace: 5?
	jp z,se_acerca_subiendo		;b0be   ; si: de lado hacia el, y hacia arriba
	cp 006h		;b0c1   ; lo que hace: 6?
	jp z,sigue_igual		;b0c3   ; si: como al entrar
	cp 007h		;b0c6   ; lo que hace: 7?
	jp z,sube		;b0c8   ; si: dos puntos por imagen
	cp 008h		;b0cb   ; lo que hace: 8?
	jp z,no_se_mueve		;b0cd   ; si: se queda
	ret			;b0d0   ; fin de cambia_de_idea
elige_y_dispara:		; Si venia de acercarse, tira antes
	ld a,(ix+003h)		;b0d1   ; lo que hace
	cp 002h		;b0d4   ; lo que hace: 2?
	call z,tira_un_disparo		;b0d6   ; si hay hueco
	ld (ix+004h),007h		;b0d9   ; lo que le queda de hacerlo: 7
	ld a,(ix+005h)		;b0dd   ; las ideas que le quedan
	dec a			;b0e0   ; las ideas que le quedan - 1
	ld (ix+005h),a		;b0e1   ; guarda las ideas que le quedan
	jr z,se_va_de_la_pantalla		;b0e4   ; si: se le acaban las ideas
una_idea_al_azar:		; De 1 a 7
	ld a,r		;b0e6   ; un numero al azar: el registro R
	and 007h		;b0e8   ; un numero al azar: solo los bits de 7
	jr z,una_idea_al_azar		;b0ea   ; si: de 1 a 7
	inc a			;b0ec   ; un numero al azar + 1
	ld (ix+003h),a		;b0ed   ; guarda lo que hace
	jp coloca_y_pinta_B		;b0f0   ; choques, y el dibujo segun hacia donde va
se_va_de_la_pantalla:		; Se le acaban las ideas: camina hasta salir
	ld (ix+003h),000h		;b0f3   ; lo que hace, a cero
	ld (ix+004h),050h		;b0f7   ; lo que le queda de hacerlo: 0x50
	ld (ix+005h),005h		;b0fb   ; las ideas que le quedan: 5
	jp coloca_y_pinta_B		;b0ff   ; choques, y el dibujo segun hacia donde va
camina_a_su_salida:		; Con su velocidad de salida
	ld a,(ix+001h)		;b102   ; X
	add a,(ix+006h)		;b105   ; velocidad en X para irse
	ld (ix+001h),a		;b108   ; guarda X
	ld a,(ix+002h)		;b10b   ; Y
	add a,(ix+007h)		;b10e   ; velocidad en Y para irse
	ld (ix+002h),a		;b111   ; guarda Y
	jp coloca_y_pinta_B		;b114   ; choques, y el dibujo segun hacia donde va
entra_en_la_pantalla:		; Con su velocidad de entrada, veinte pasos
	ld a,(ix+001h)		;b117   ; X
	add a,(ix+008h)		;b11a   ; velocidad en X al entrar, y luego el dibujo
	ld (ix+001h),a		;b11d   ; guarda X
	ld a,(ix+002h)		;b120   ; Y
	add a,(ix+009h)		;b123   ; velocidad en Y al entrar
	ld (ix+002h),a		;b126   ; guarda Y
	ld a,(ix+00ah)		;b129   ; los pasos que le quedan para entrar
	dec a			;b12c   ; los pasos que le quedan para entrar - 1
	ld (ix+00ah),a		;b12d   ; guarda los pasos que le quedan para entrar
	jr z,ya_esta_dentro		;b130   ; si: Y empieza a acercarse
	jp coloca_y_pinta_B		;b132   ; choques, y el dibujo segun hacia donde va
ya_esta_dentro:		; Y empieza a acercarse
	ld (ix+003h),002h		;b135   ; lo que hace: 2
	jp coloca_y_pinta_B		;b139   ; choques, y el dibujo segun hacia donde va
se_acerca:		; Hacia el protagonista
	call 0924ah		;b13c   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b13f   ; X
	add a,d			;b142   ; X + D
	ld (ix+001h),a		;b143   ; guarda X
	ld a,(ix+002h)		;b146   ; Y
	add a,e			;b149   ; Y + E
	ld (ix+002h),a		;b14a   ; guarda Y
	jp coloca_y_pinta_B		;b14d   ; choques, y el dibujo segun hacia donde va
se_aleja:		; Al contrario
	call 09290h		;b150   ; D y E, el paso que lo aleja
	ld a,(ix+001h)		;b153   ; X
	add a,d			;b156   ; X + D
	ld (ix+001h),a		;b157   ; guarda X
	ld a,(ix+002h)		;b15a   ; Y
	add a,e			;b15d   ; Y + E
	ld (ix+002h),a		;b15e   ; guarda Y
	jr coloca_y_pinta_B		;b161   ; choques, y el dibujo segun hacia donde va
se_acerca_bajando:		; De lado hacia el, y hacia abajo
	call 0924ah		;b163   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b166   ; X
	add a,d			;b169   ; X + D
	ld (ix+001h),a		;b16a   ; guarda X
	ld a,(ix+002h)		;b16d   ; Y
	inc a			;b170   ; Y + 1
	inc a			;b171   ; Y + 1
	ld (ix+002h),a		;b172   ; guarda Y
	jr coloca_y_pinta_B		;b175   ; choques, y el dibujo segun hacia donde va
se_acerca_subiendo:		; De lado hacia el, y hacia arriba
	call 0924ah		;b177   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b17a   ; X
	add a,d			;b17d   ; X + D
	ld (ix+001h),a		;b17e   ; guarda X
	ld a,(ix+002h)		;b181   ; Y
	dec a			;b184   ; Y - 1
	dec a			;b185   ; Y - 1
	ld (ix+002h),a		;b186   ; guarda Y
	jr coloca_y_pinta_B		;b189   ; choques, y el dibujo segun hacia donde va
sigue_igual:		; Como al entrar
	jr entra_en_la_pantalla		;b18b   ; con su velocidad de entrada, veinte pasos
sube:		; Dos puntos por imagen
	ld a,(ix+002h)		;b18d   ; Y
	dec a			;b190   ; Y - 1
	dec a			;b191   ; Y - 1
	ld (ix+002h),a		;b192   ; guarda Y
no_se_mueve:		; Se queda
	jr coloca_y_pinta_B		;b195   ; choques, y el dibujo segun hacia donde va
tira_un_disparo:		; Si hay hueco
	ld h,003h		;b197
	ld l,003h		;b199
	ld (09021h),hl		;b19b   ; guarda la velocidad del disparo
	ld a,028h		;b19e   ; 0x28, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b1a0   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,001h		;b1a3
	push ix		;b1a5   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;b1a7   ; busca un hueco y pone un disparo de la clase A
	pop ix		;b1aa   ; IX otra vez, como en 0xB1A5
	ret			;b1ac   ; fin de tira_un_disparo
coloca_y_pinta_B:		; Choques, y el dibujo segun hacia donde va
	ld a,(ix+001h)		;b1ad   ; X
	ld (09018h),a		;b1b0   ; guarda la X nueva
	ld a,(ix+002h)		;b1b3   ; Y
	ld (09019h),a		;b1b6   ; guarda la Y nueva
	call 09eb0h		;b1b9   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;b1bc   ; tipo
	and a			;b1bf   ; es cero? (tipo)
	ret z			;b1c0   ; sale de coloca_y_pinta_B si es cero: tipo
	call 092d6h		;b1c1   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;b1c4   ; la X nueva
	ld (ix+001h),l		;b1c7   ; guarda X
	ld (ix+002h),h		;b1ca   ; guarda Y
	ld a,l			;b1cd   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;b1ce   ; guarda la X de lo que se pinta
	ld a,h			;b1d1   ; la X nueva, byte alto, a A
	ld (0901dh),a		;b1d2   ; guarda la Y de lo que se pinta
	call 0924ah		;b1d5   ; D y E, el paso que acerca al enemigo
	ld a,(ix+00ch)		;b1d8   ; hacia donde mira
	cp 001h		;b1db   ; hacia donde mira: 1?
	jr z,coloca_y_pinta_B_3		;b1dd   ; si: adelante, a 0xB21D
	cp 002h		;b1df   ; hacia donde mira: 2?
	jr z,coloca_y_pinta_B_4		;b1e1   ; si: adelante, a 0xB222
	cp 003h		;b1e3   ; hacia donde mira: 3?
	jr z,coloca_y_pinta_B_5		;b1e5   ; si: adelante, a 0xB227
	ld hl,lb22ah		;b1e7
coloca_y_pinta_B_1:
	ld a,(ix+008h)		;b1ea   ; velocidad en X al entrar, y luego el dibujo
	inc a			;b1ed   ; velocidad en X al entrar, y luego el dibujo + 1
	and 003h		;b1ee   ; velocidad en X al entrar, y luego el dibujo: solo los bits de 3
	ld (ix+008h),a		;b1f0   ; guarda velocidad en X al entrar, y luego el dibujo
	inc a			;b1f3   ; velocidad en X al entrar, y luego el dibujo + 1
coloca_y_pinta_B_2:
	inc hl			;b1f4   ; HL al byte siguiente, para la proxima
	inc hl			;b1f5   ; HL al byte siguiente, para la proxima
	dec a			;b1f6   ; velocidad en X al entrar, y luego el dibujo - 1
	jr nz,coloca_y_pinta_B_2		;b1f7   ; no: atras, a 0xB1F4: el dibujo que toca
	ld de,0901fh		;b1f9   ; el dibujo que toca
	ldi		;b1fc   ; copia un byte al dibujo que toca
	ldi		;b1fe   ; copia un byte al dibujo que toca
	ld a,(ix+00dh)		;b200   ; sus sprites
	ld (09023h),a		;b203   ; guarda el primer sprite de la figura
	ld ix,09024h		;b206   ; el primer color
	ld (ix+000h),001h		;b20a   ; tipo: 1
	ld (ix+001h),001h		;b20e   ; X: 1
	ld (ix+002h),00ah		;b212   ; Y: 0x0A
	ld (ix+003h),00ah		;b216   ; lo que hace: 0x0A
	jp 09c04h		;b21a   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
coloca_y_pinta_B_3:
	ld hl,0b232h		;b21d
	jr coloca_y_pinta_B_1		;b220   ; atras, a 0xB1EA: velocidad en X al entrar, y luego el dibujo
coloca_y_pinta_B_4:
	ld hl,0b23ah		;b222
	jr coloca_y_pinta_B_1		;b225   ; atras, a 0xB1EA: velocidad en X al entrar, y luego el dibujo
coloca_y_pinta_B_5:
	ld hl,0b242h		;b227
L_B22A:
	jr coloca_y_pinta_B_1		;b22a   ; atras, a 0xB1EA: velocidad en X al entrar, y luego el dibujo

; ----------------------------------------------------------------------
; DATOS dibujos_4: Donde esta cada dibujo, y sus colores si los lleva
;   0xb22c..0xb24c  (32 bytes)
DATA_dibujos_4:
	defb 0e5h,0e6h,065h,0e7h,0e5h,0e7h,065h,0e7h,065h,0e8h,0e5h,0e8h,065h,0e9h,0e5h,0e8h	; b22c  ..e...e.e...e...
	defb 0e5h,0e9h,065h,0eah,0e5h,0eah,065h,0eah,065h,0ebh,0e5h,0ebh,065h,0ech,0e5h,0ebh	; b23c  ..e...e.e...e...

; ======================================================================
; CODIGO 0xb24c..0xb408  (444 bytes)
; ======================================================================


salta_y_tira:		; Se mueve, salta y tira dinamita
	ld a,001h		;b24c   ; 1, para si hay un jinete en pantalla
	ld (090a6h),a		;b24e   ; guarda si hay un jinete en pantalla
	ld a,(ix+001h)		;b251   ; X
	ld (0901ch),a		;b254   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b257   ; Y
	ld (0901dh),a		;b25a   ; guarda la Y de lo que se pinta
	ld a,(ix+007h)		;b25d   ; lo que hace
	cp 001h		;b260   ; lo que hace: 1?
	jr z,entra_andando		;b262   ; si: con su velocidad de entrada
	ld a,(ix+008h)		;b264   ; lo que le queda de hacerlo
	dec a			;b267   ; lo que le queda de hacerlo - 1
	ld (ix+008h),a		;b268   ; guarda lo que le queda de hacerlo
	jr z,elige_otro_paso		;b26b   ; si: de 1 a 8
	ld a,(ix+007h)		;b26d   ; lo que hace
	and a			;b270   ; es cero? (lo que hace)
	jr z,camina_y_se_va		;b271   ; si: con su velocidad de salida
	cp 001h		;b273   ; 1?
	jr z,entra_andando		;b275   ; si: con su velocidad de entrada
	cp 002h		;b277   ; 2?
	jp z,paso_abajo		;b279   ; si: dos puntos
	cp 003h		;b27c   ; 3?
	jp z,paso_a_la_derecha		;b27e   ; si: dos puntos
	cp 004h		;b281   ; 4?
	jp z,paso_arriba		;b283   ; si: dos puntos
	cp 005h		;b286   ; 5?
	jp z,paso_a_la_izquierda		;b288   ; si: dos puntos
	cp 006h		;b28b   ; 6?
	jp z,paso_hacia_el		;b28d   ; si: de lado
	cp 007h		;b290   ; 7?
	jp z,un_paso_del_salto		;b292   ; si: el dibujo que diga la lista
	cp 008h		;b295   ; 8?
	jp z,paso_arriba		;b297   ; si: dos puntos
	ret			;b29a   ; fin de salta_y_tira
elige_otro_paso:		; De 1 a 8; el 7 es saltar
	ld a,(ix+00ah)		;b29b   ; los cambios que le quedan
	dec a			;b29e   ; los cambios que le quedan - 1
	ld (ix+00ah),a		;b29f   ; guarda los cambios que le quedan
	jr z,se_marcha		;b2a2   ; si: se le acaban los cambios
	ld a,r		;b2a4   ; un numero al azar: el registro R
	and 007h		;b2a6   ; un numero al azar: solo los bits de 7
	inc a			;b2a8   ; un numero al azar + 1
	ld (ix+007h),a		;b2a9   ; guarda lo que hace
	ld (ix+008h),00ah		;b2ac   ; lo que le queda de hacerlo: 0x0A
	cp 007h		;b2b0   ; un numero al azar: 7?
	call z,empieza_el_salto		;b2b2   ; prepara la lista de dibujos
	jp coloca_y_pinta_C		;b2b5   ; choques y el dibujo que toca
se_marcha:		; Se le acaban los cambios
	ld (ix+007h),000h		;b2b8   ; lo que hace, a cero
	ld (ix+00ah),005h		;b2bc   ; los cambios que le quedan: 5
	ld (ix+008h),050h		;b2c0   ; lo que le queda de hacerlo: 0x50
	jp coloca_y_pinta_C		;b2c4   ; choques y el dibujo que toca
entra_andando:		; Con su velocidad de entrada
	ld a,(ix+008h)		;b2c7   ; lo que le queda de hacerlo
	dec a			;b2ca   ; lo que le queda de hacerlo - 1
	ld (ix+008h),a		;b2cb   ; guarda lo que le queda de hacerlo
	jr z,va_a_saltar		;b2ce   ; si: acaba de entrar
	ld a,(ix+001h)		;b2d0   ; X
	add a,(ix+003h)		;b2d3   ; velocidad en X al entrar
	ld (ix+001h),a		;b2d6   ; guarda X
	ld a,(ix+002h)		;b2d9   ; Y
	add a,(ix+004h)		;b2dc   ; velocidad en Y al entrar
	ld (ix+002h),a		;b2df   ; guarda Y
	jp coloca_y_pinta_C		;b2e2   ; choques y el dibujo que toca
camina_y_se_va:		; Con su velocidad de salida
	ld a,(ix+001h)		;b2e5   ; X
	add a,(ix+005h)		;b2e8   ; velocidad en X para irse
	ld (ix+001h),a		;b2eb   ; guarda X
	ld a,(ix+002h)		;b2ee   ; Y
	add a,(ix+006h)		;b2f1   ; velocidad en Y para irse
	ld (ix+002h),a		;b2f4   ; guarda Y
	jp coloca_y_pinta_C		;b2f7   ; choques y el dibujo que toca
va_a_saltar:		; Acaba de entrar
	call empieza_el_salto		;b2fa   ; prepara la lista de dibujos
	ld (ix+007h),007h		;b2fd   ; lo que hace: 7
	jp coloca_y_pinta_C		;b301   ; choques y el dibujo que toca
paso_abajo:		; Dos puntos
	ld a,(ix+002h)		;b304   ; Y
	inc a			;b307   ; Y + 1
	inc a			;b308   ; Y + 1
	ld (ix+002h),a		;b309   ; guarda Y
	jp coloca_y_pinta_C		;b30c   ; choques y el dibujo que toca
paso_a_la_derecha:		; Dos puntos
	ld a,(ix+001h)		;b30f   ; X
	inc a			;b312   ; X + 1
	inc a			;b313   ; X + 1
	ld (ix+001h),a		;b314   ; guarda X
	jp coloca_y_pinta_C		;b317   ; choques y el dibujo que toca
paso_a_la_izquierda:		; Dos puntos
	ld a,(ix+001h)		;b31a   ; X
	dec a			;b31d   ; X - 1
	dec a			;b31e   ; X - 1
	ld (ix+001h),a		;b31f   ; guarda X
	jp coloca_y_pinta_C		;b322   ; choques y el dibujo que toca
paso_hacia_el:		; De lado
	call 0924ah		;b325   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b328   ; X
	add a,d			;b32b   ; X + D
	ld (ix+001h),a		;b32c   ; guarda X
	jp coloca_y_pinta_C		;b32f   ; choques y el dibujo que toca
paso_arriba:		; Dos puntos
	ld a,(ix+002h)		;b332   ; Y
	dec a			;b335   ; Y - 1
	dec a			;b336   ; Y - 1
	ld (ix+002h),a		;b337   ; guarda Y
	jr coloca_y_pinta_C		;b33a   ; choques y el dibujo que toca
empieza_el_salto:		; Prepara la lista de dibujos
	ld b,010h		;b33c   ; 16 vueltas
	ld (ix+008h),b		;b33e   ; guarda lo que le queda de hacerlo
	ld hl,0b418h		;b341
	ld (ix+00bh),l		;b344   ; guarda por donde va el salto
	ld (ix+00ch),h		;b347   ; guarda por donde va el salto, byte alto
	ret			;b34a   ; fin de empieza_el_salto
tira_la_dinamita:		; Si el protagonista esta mas abajo
	ld h,003h		;b34b
	ld l,003h		;b34d
	ld (09021h),hl		;b34f   ; guarda la velocidad del disparo
	ld a,014h		;b352   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b354   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,(09017h)		;b357   ; la Y del protagonista
	cp (ix+002h)		;b35a   ; Y
	ret c			;b35d   ; sale de tira_la_dinamita si es menor (Y)
	ld a,002h		;b35e
	push ix		;b360   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;b362   ; busca un hueco y pone un disparo de la clase A
	ld (ix+004h),003h		;b365   ; velocidad en Y al entrar: 3
	pop ix		;b369   ; IX otra vez, como en 0xB360
	ret			;b36b   ; fin de tira_la_dinamita
un_paso_del_salto:		; El dibujo que diga la lista; con un cero, tira
	ld l,(ix+00bh)		;b36c   ; por donde va el salto
	ld h,(ix+00ch)		;b36f   ; por donde va el salto, byte alto
	xor a			;b372   ; A a cero, para una marca que nadie lee
	ld (090a4h),a		;b373   ; guarda una marca que nadie lee
	ld a,(hl)			;b376   ; lee el byte que toca
	inc hl			;b377   ; HL al byte siguiente, para la proxima
	ld (ix+00bh),l		;b378   ; guarda por donde va el salto
	ld (ix+00ch),h		;b37b   ; guarda por donde va el salto, byte alto
	and a			;b37e   ; mira si A es cero
	call z,fin_del_salto		;b37f   ; tira y vuelve a andar
	ld b,a			;b382
	ld hl,(09010h)		;b383   ; la lista de los enemigos que salen
	ld a,(hl)			;b386   ; lee la lista de los enemigos que salen
	inc a			;b387   ; la lista de los enemigos que salen + 1
	ld a,(ix+002h)		;b388   ; Y
	jr z,un_paso_del_salto_1		;b38b   ; si: adelante, a 0xB38E: Y
	inc a			;b38d   ; Y + 1
un_paso_del_salto_1:
	ld (ix+002h),a		;b38e   ; guarda Y
	ld (0901dh),a		;b391   ; guarda la Y de lo que se pinta
	ld a,(ix+001h)		;b394   ; X
	ld (0901ch),a		;b397   ; guarda la X de lo que se pinta
	ld hl,0b40eh		;b39a
un_paso_del_salto_2:
	inc hl			;b39d   ; HL al byte siguiente, para la proxima
	inc hl			;b39e   ; HL al byte siguiente, para la proxima
	djnz un_paso_del_salto_2		;b39f   ; repite desde 0xB39D, B vueltas
	jr coloca_y_pinta_C_2		;b3a1   ; adelante, a 0xB3E3: el dibujo que toca
fin_del_salto:		; Tira y vuelve a andar
	call tira_la_dinamita		;b3a3   ; si el protagonista esta mas abajo
	ld a,003h		;b3a6
	ret			;b3a8   ; fin de fin_del_salto
coloca_y_pinta_C:		; Choques y el dibujo que toca
	ld a,(ix+001h)		;b3a9   ; X
	ld (09018h),a		;b3ac   ; guarda la X nueva
	ld a,(ix+002h)		;b3af   ; Y
	ld (09019h),a		;b3b2   ; guarda la Y nueva
	call 09eb0h		;b3b5   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;b3b8   ; tipo
	and a			;b3bb   ; es cero? (tipo)
	ret z			;b3bc   ; sale de coloca_y_pinta_C si es cero: tipo
	call 092d6h		;b3bd   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;b3c0   ; la X nueva
	ld (ix+001h),l		;b3c3   ; guarda X
	ld (ix+002h),h		;b3c6   ; guarda Y
	ld a,l			;b3c9   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;b3ca   ; guarda la X de lo que se pinta
	ld a,h			;b3cd   ; la X nueva, byte alto, a A
	ld (0901dh),a		;b3ce   ; guarda la Y de lo que se pinta
	ld hl,0b406h		;b3d1
	ld a,(ix+009h)		;b3d4   ; que dibujo lleva
	inc a			;b3d7   ; que dibujo lleva + 1
	and 003h		;b3d8   ; que dibujo lleva: solo los bits de 3
	ld (ix+009h),a		;b3da   ; guarda que dibujo lleva
	inc a			;b3dd   ; que dibujo lleva + 1
coloca_y_pinta_C_1:
	inc hl			;b3de   ; HL al byte siguiente, para la proxima
	inc hl			;b3df   ; HL al byte siguiente, para la proxima
	dec a			;b3e0   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_C_1		;b3e1   ; no: atras, a 0xB3DE: el dibujo que toca
coloca_y_pinta_C_2:
	ld de,0901fh		;b3e3   ; el dibujo que toca
	ld bc,00002h		;b3e6   ; 2 bytes
	ldir		;b3e9   ; copia BC bytes de HL a DE en: el dibujo que toca
	ld a,(ix+00dh)		;b3eb   ; sus sprites
	ld (09023h),a		;b3ee   ; guarda el primer sprite de la figura
	ld ix,09024h		;b3f1   ; el primer color
	ld (ix+000h),001h		;b3f5   ; tipo: 1
	ld (ix+001h),001h		;b3f9   ; X: 1
	ld (ix+002h),00bh		;b3fd   ; Y: 0x0B
	ld (ix+003h),00bh		;b401   ; velocidad en X al entrar: 0x0B
	jp 09c04h		;b405   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_5: Donde esta cada dibujo, y sus colores si los lleva
;   0xb408..0xb427  (31 bytes)
DATA_dibujos_5:
	defb 0e5h,0ech,065h,0edh,0e5h,0edh,065h,0edh,0e5h,0ech,065h,0edh,0e5h,0edh,065h,0edh	; b408  ..e...e...e...e.
	defb 001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,000h	; b418  ...............

; ======================================================================
; CODIGO 0xb427..0xb5ff  (472 bytes)
; ======================================================================


mueve_al_jefe:		; Quince imagenes cada cosa que hace, al azar
	call balas_contra_el_jefe		;b427   ; las doce, con su caja
	ld ix,0fd68h		;b42a   ; si ha salido el jefe
	ld a,(0fd6fh)		;b42e   ; lo que le queda de hacerlo
	dec a			;b431   ; lo que le queda de hacerlo - 1
	ld (0fd6fh),a		;b432   ; guarda lo que le queda de hacerlo
	jr z,elige_otra_cosa		;b435   ; si: un numero al azar, y con que velocidad de lado
	ld a,(0fd6eh)		;b437   ; lo que hace el jefe
	and a			;b43a   ; es cero? (lo que hace el jefe)
	jp z,el_jefe_entra		;b43b   ; si: con la velocidad que trae
	dec a			;b43e
	jp z,el_jefe_dispara		;b43f   ; si: una bala, y elige enseguida otra cosa
	dec a			;b442
	jp z,el_jefe_dispara		;b443   ; si: una bala, y elige enseguida otra cosa
	dec a			;b446
	jp z,el_jefe_te_sigue		;b447   ; si: de lado, hacia el protagonista
	dec a			;b44a
	jp z,el_jefe_te_sigue		;b44b   ; si: de lado, hacia el protagonista
	dec a			;b44e
	jp z,el_jefe_dispara		;b44f   ; si: una bala, y elige enseguida otra cosa
	dec a			;b452
	jp z,el_jefe_a_la_derecha		;b453   ; si: dos puntos
	dec a			;b456
	jp z,el_jefe_a_la_izquierda		;b457   ; si: dos puntos
	dec a			;b45a
	jp z,el_jefe_corre		;b45b   ; si: con la velocidad al azar
	dec a			;b45e
	jp z,el_jefe_corre		;b45f   ; si: con la velocidad al azar
	dec a			;b462
	jp z,el_jefe_corre_y_mira		;b463   ; si: las dos cosas
	dec a			;b466
	jp z,el_jefe_corre_y_mira		;b467   ; si: las dos cosas
	dec a			;b46a
	jp z,el_jefe_mira_de_otro_modo		;b46b   ; si: quieto
	dec a			;b46e
	jp z,el_jefe_corre		;b46f   ; si: con la velocidad al azar
	dec a			;b472
	jp z,el_jefe_dispara		;b473   ; si: una bala, y elige enseguida otra cosa
	dec a			;b476
	jp z,el_jefe_dispara		;b477   ; si: una bala, y elige enseguida otra cosa
	jp el_jefe_se_para		;b47a   ; quieto
elige_otra_cosa:		; Un numero al azar, y con que velocidad de lado
	ld a,r		;b47d   ; un numero al azar: el registro R
	and 00fh		;b47f   ; un numero al azar: solo los bits de 0x0F
	inc a			;b481   ; un numero al azar + 1
	ld (0fd6eh),a		;b482   ; guarda lo que hace el jefe
	ld a,00fh		;b485   ; 0x0F, para lo que le queda de hacerlo
	ld (0fd6fh),a		;b487   ; guarda lo que le queda de hacerlo
	ld a,(0fd6eh)		;b48a   ; lo que hace el jefe
	cp 008h		;b48d   ; lo que hace el jefe: 8?
	jp c,coloca_al_jefe		;b48f   ; si: sin pasar de la linea 120 ni pisar el decorado
	cp 00bh		;b492   ; lo que hace el jefe: 0x0B?
	jp nc,coloca_al_jefe		;b494   ; no: sin pasar de la linea 120 ni pisar el decorado
	ld a,r		;b497   ; un numero al azar: el registro R
	and 003h		;b499   ; un numero al azar: solo los bits de 3
	dec a			;b49b   ; un numero al azar - 1
	ld c,a			;b49c   ; un numero al azar, a C
	jr z,elige_otra_cosa_3		;b49d   ; si: adelante, a 0xB4BB: la velocidad del jefe, de lado
	cp 001h		;b49f   ; un numero al azar: 1?
	jr z,elige_otra_cosa_1		;b4a1   ; si: adelante, a 0xB4A7: lo que le queda de hacerlo
	ld a,0fch		;b4a3
	jr elige_otra_cosa_2		;b4a5   ; adelante, a 0xB4A9: lo que le queda de hacerlo
elige_otra_cosa_1:
	ld a,004h		;b4a7
elige_otra_cosa_2:
	ld c,a			;b4a9
	ld a,(0fd6fh)		;b4aa   ; lo que le queda de hacerlo
	cp 009h		;b4ad   ; lo que le queda de hacerlo: 9?
	jr c,elige_otra_cosa_3		;b4af   ; si: adelante, a 0xB4BB: la velocidad del jefe, de lado
	cp 00ah		;b4b1   ; lo que le queda de hacerlo: 0x0A?
	jr nc,elige_otra_cosa_3		;b4b3   ; no: adelante, a 0xB4BB: la velocidad del jefe, de lado
	ld a,c			;b4b5
	xor 004h		;b4b6   ; A, con los bits de 4 del reves
	or 008h		;b4b8   ; A, con los bits de 8 puestos
	ld c,a			;b4ba
elige_otra_cosa_3:
	ld a,c			;b4bb
	ld (0fd70h),a		;b4bc   ; guarda la velocidad del jefe, de lado
	jp coloca_al_jefe		;b4bf   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_entra:		; Con la velocidad que trae
	ld a,(0fd6bh)		;b4c2   ; como entra el jefe, de lado
	ld c,a			;b4c5   ; como entra el jefe, de lado, a C
	ld a,(0fd69h)		;b4c6   ; la X del jefe
	add a,c			;b4c9   ; la X del jefe + como entra el jefe, de lado
	ld (0fd69h),a		;b4ca   ; guarda la X del jefe
	ld a,(0fd6ch)		;b4cd   ; como entra el jefe, a lo alto
	ld c,a			;b4d0   ; como entra el jefe, a lo alto, a C
	ld a,(0fd6ah)		;b4d1   ; la Y del jefe
	add a,c			;b4d4   ; la Y del jefe + como entra el jefe, a lo alto
	ld (0fd6ah),a		;b4d5   ; guarda la Y del jefe
	jp dibujo_del_jefe		;b4d8   ; dos juegos de dibujos
el_jefe_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b4db   ; la X del jefe
	add a,002h		;b4de   ; la X del jefe + 2
	ld (0fd69h),a		;b4e0   ; guarda la X del jefe
	jp coloca_al_jefe		;b4e3   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b4e6   ; la X del jefe
	add a,0feh		;b4e9   ; la X del jefe + 0xFE
	ld (0fd69h),a		;b4eb   ; guarda la X del jefe
	jp coloca_al_jefe		;b4ee   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_mira_de_otro_modo:		; Quieto
	ld a,(0fd6ah)		;b4f1   ; la Y del jefe
	ld (0fd6ah),a		;b4f4   ; guarda la Y del jefe
	ld a,001h		;b4f7   ; 1, para si usa los otros dibujos
	ld (0fd71h),a		;b4f9   ; guarda si usa los otros dibujos
	jp coloca_al_jefe		;b4fc   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_corre:		; Con la velocidad al azar
	ld a,(0fd6ah)		;b4ff   ; la Y del jefe
	ld (0fd6ah),a		;b502   ; guarda la Y del jefe
	ld a,001h		;b505   ; 1, para si corre
	ld (0fd72h),a		;b507   ; guarda si corre
	ld a,(0fd69h)		;b50a   ; la X del jefe
	ld c,a			;b50d   ; la X del jefe, a C
	ld a,(0fd70h)		;b50e   ; la velocidad del jefe, de lado
	add a,c			;b511   ; la velocidad del jefe, de lado + la X del jefe
	ld (0fd69h),a		;b512   ; guarda la X del jefe
	jr coloca_al_jefe		;b515   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_corre_y_mira:		; Las dos cosas
	ld a,(0fd6ah)		;b517   ; la Y del jefe
	ld (0fd6ah),a		;b51a   ; guarda la Y del jefe
	ld a,(0fd69h)		;b51d   ; la X del jefe
	ld c,a			;b520   ; la X del jefe, a C
	ld a,(0fd70h)		;b521   ; la velocidad del jefe, de lado
	add a,c			;b524   ; la velocidad del jefe, de lado + la X del jefe
	ld (0fd69h),a		;b525   ; guarda la X del jefe
	ld a,001h		;b528   ; 1, para si corre
	ld (0fd72h),a		;b52a   ; guarda si corre
	ld (0fd71h),a		;b52d   ; guarda si usa los otros dibujos
	jr coloca_al_jefe		;b530   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_se_para:		; Quieto
	ld a,(0fd6ah)		;b532   ; la Y del jefe
	ld (0fd6ah),a		;b535   ; guarda la Y del jefe
	ld a,001h		;b538   ; 1, para si usa los otros dibujos
	ld (0fd71h),a		;b53a   ; guarda si usa los otros dibujos
	jr coloca_al_jefe		;b53d   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_te_sigue:		; De lado, hacia el protagonista
	call 0924ah		;b53f   ; D y E, el paso que acerca al enemigo
	ld a,(0fd69h)		;b542   ; la X del jefe
	add a,d			;b545   ; la X del jefe + D
	ld (0fd69h),a		;b546   ; guarda la X del jefe
	ld a,(0fd6ah)		;b549   ; la Y del jefe
	ld (0fd6ah),a		;b54c   ; guarda la Y del jefe
	jr coloca_al_jefe		;b54f   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_dispara:		; Una bala, y elige enseguida otra cosa
	ld hl,00505h		;b551
	ld (09021h),hl		;b554   ; guarda la velocidad del disparo
	ld a,028h		;b557   ; 0x28, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b559   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,001h		;b55c
	call 09536h		;b55e   ; busca un hueco y pone un disparo de la clase A
	ld a,001h		;b561   ; 1, para lo que le queda de hacerlo
	ld (0fd6fh),a		;b563   ; guarda lo que le queda de hacerlo
coloca_al_jefe:		; Sin pasar de la linea 120 ni pisar el decorado
	ld hl,(0fd69h)		;b566   ; la X del jefe
	ld (09018h),hl		;b569   ; guarda la X nueva
	ld a,078h		;b56c   ; 0x78, para el limite de abajo
	ld (09b47h),a		;b56e   ; guarda el limite de abajo
	call 09b38h		;b571   ; recorta X e Y
	call 09b7ch		;b574   ; prueba el sitio nuevo
	ld a,0a8h		;b577   ; 0xA8, para el limite de abajo
	ld (09b47h),a		;b579   ; guarda el limite de abajo
	ld hl,(09018h)		;b57c   ; la X nueva
	ld a,l			;b57f   ; la X nueva, byte bajo, a A
	ld (0fd69h),a		;b580   ; guarda la X del jefe
	ld (0901ch),a		;b583   ; guarda la X de lo que se pinta
	ld a,h			;b586   ; la X nueva, byte alto, a A
	ld (0fd6ah),a		;b587   ; guarda la Y del jefe
	ld (0901dh),a		;b58a   ; guarda la Y de lo que se pinta
dibujo_del_jefe:		; Dos juegos de dibujos
	ld a,(0fd71h)		;b58d   ; si usa los otros dibujos
	and a			;b590   ; es cero? (si usa los otros dibujos)
	jr z,dibujo_del_jefe_1		;b591   ; si: adelante, a 0xB598: si corre
	ld hl,0b60bh		;b593
	jr dibujo_del_jefe_2		;b596   ; adelante, a 0xB59B: si corre
dibujo_del_jefe_1:
	ld hl,0b5fdh		;b598
dibujo_del_jefe_2:
	ld a,(0fd72h)		;b59b   ; si corre
	and a			;b59e   ; es cero? (si corre)
	ld de,00008h		;b59f
	jr nz,dibujo_del_jefe_4		;b5a2   ; no: adelante, a 0xB5CC: lo que le queda de hacerlo
	ld a,(0fd6dh)		;b5a4   ; el paso del jefe
	inc a			;b5a7   ; el paso del jefe + 1
	and 003h		;b5a8   ; el paso del jefe: solo los bits de 3
	ld (0fd6dh),a		;b5aa   ; guarda el paso del jefe
	inc a			;b5ad   ; el paso del jefe + 1
dibujo_del_jefe_3:
	inc hl			;b5ae   ; HL al byte siguiente, para la proxima
	inc hl			;b5af   ; HL al byte siguiente, que es el que toca
	dec a			;b5b0   ; el paso del jefe - 1
	jr nz,dibujo_del_jefe_3		;b5b1   ; no: atras, a 0xB5AE
	ld a,(hl)			;b5b3   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b5b4   ; guarda el dibujo que toca
	inc hl			;b5b7   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b5b8   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b5b9   ; guarda el dibujo que toca, byte alto
	ld b,004h		;b5bc
	ld c,020h		;b5be
	ld hl,00000h		;b5c0
	ld (0fd71h),hl		;b5c3   ; guarda si usa los otros dibujos
	call le_dan_al_jefe		;b5c6   ; parpadea cuatro imagenes
	jp 09d81h		;b5c9   ; con mascara, en el bufer
dibujo_del_jefe_4:
	add hl,de			;b5cc   ; HL + DE
	ld a,(0fd6fh)		;b5cd   ; lo que le queda de hacerlo
	cp 003h		;b5d0   ; lo que le queda de hacerlo: 3?
	jr c,dibujo_del_jefe_5		;b5d2   ; si: adelante, a 0xB5DC
	cp 00ah		;b5d4   ; lo que le queda de hacerlo: 0x0A?
	jr c,dibujo_del_jefe_6		;b5d6   ; si: adelante, a 0xB5E0
	ld a,003h		;b5d8
	jr dibujo_del_jefe_3		;b5da   ; atras, a 0xB5AE
dibujo_del_jefe_5:
	ld a,001h		;b5dc
	jr dibujo_del_jefe_3		;b5de   ; atras, a 0xB5AE
dibujo_del_jefe_6:
	ld a,002h		;b5e0
	jr dibujo_del_jefe_3		;b5e2   ; atras, a 0xB5AE
le_dan_al_jefe:		; Parpadea cuatro imagenes; al acabar, un golpe menos. Si le dan antes, vuelve a empezar
	ld a,(0fd73h)		;b5e4   ; lo que le queda de parpadear
	and a			;b5e7   ; es cero? (lo que le queda de parpadear)
	ret z			;b5e8   ; sale de le_dan_al_jefe si es cero: lo que le queda de parpadear
	dec a			;b5e9
	ld (0fd73h),a		;b5ea   ; guarda lo que le queda de parpadear
	call z,un_golpe_menos		;b5ed   ; con el quinto, muere
	rra			;b5f0   ; A: a la derecha: el bit 0 sale al acarreo
	ret nc			;b5f1   ; sale de le_dan_al_jefe si no hay acarreo: con el quinto, muere
	pop bc			;b5f2   ; saca BC, que se guardo antes de llegar aqui
	ret			;b5f3   ; fin de le_dan_al_jefe
un_golpe_menos:		; Con el quinto, muere
	ld a,(0fd75h)		;b5f4   ; los golpes que aguanta
	dec a			;b5f7   ; los golpes que aguanta - 1
	ld (0fd75h),a		;b5f8   ; guarda los golpes que aguanta
	jp z,0a075h		;b5fb   ; si: cuarenta imagenes, el cartel con sus tiros, la recompensa y la fase siguiente
	ret			;b5fe   ; fin de un_golpe_menos

; ----------------------------------------------------------------------
; DATOS dibujos_6: Donde esta cada dibujo, y sus colores si los lleva
;   0xb5ff..0xb61b  (28 bytes)
DATA_dibujos_6:
	defb 065h,0f4h,025h,0f5h,0e5h,0f5h,025h,0f5h,0a5h,0f6h,065h,0f7h,025h,0f8h,0e5h,0f8h	; b5ff  e.%...%...e.%...
	defb 0a5h,0f9h,065h,0fah,0a5h,0f9h,025h,0fbh,0e5h,0fbh,0a5h,0fch	; b60f  ..e...%.....

; ======================================================================
; CODIGO 0xb61b..0xb6b9  (158 bytes)
; ======================================================================


pinta_los_muertos:		; Los cuatro huecos, cinco imagenes cada uno
	ld ix,07323h		;b61b   ; los muertos que hay que pintar
	ld b,004h		;b61f   ; 4 vueltas
pinta_los_muertos_1:
	ld a,(ix+000h)		;b621   ; lo que le queda al muerto
	and a			;b624   ; es cero? (lo que le queda al muerto)
	jr z,pinta_los_muertos_2		;b625   ; si: adelante, a 0xB643
	dec a			;b627
	ld (ix+000h),a		;b628   ; guarda lo que le queda al muerto
	ld a,(ix+001h)		;b62b   ; X del muerto
	ld (0901ch),a		;b62e   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b631   ; Y del muerto
	ld (0901dh),a		;b634   ; guarda la Y de lo que se pinta
	call pinta_los_muertos_3		;b637   ; adelante, a 0xB64B: lo que le queda al muerto
	push ix		;b63a   ; guarda IX: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	push bc			;b63c   ; guarda BC: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	call 09c04h		;b63d   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
	pop bc			;b640   ; BC otra vez, como en 0xB63C
	pop ix		;b641   ; IX otra vez, como en 0xB63A
pinta_los_muertos_2:
	ld de,00005h		;b643   ; 5: para sumarlo
	add ix,de		;b646   ; IX, 5 mas: a lo que sigue
	djnz pinta_los_muertos_1		;b648   ; repite desde 0xB621, 4 vueltas: lo que le queda al muerto
	ret			;b64a   ; fin de pinta_los_muertos
pinta_los_muertos_3:
	ld a,(ix+000h)		;b64b   ; lo que le queda al muerto
	and a			;b64e   ; es cero? (lo que le queda al muerto)
	jr nz,dibujo_del_muerto		;b64f   ; no: parpadea
quita_el_muerto:		; Suelta sus sprites
	ld (ix+000h),000h		;b651   ; lo que le queda al muerto, a cero
	ld l,(ix+004h)		;b655   ; sus sprites
	ld h,069h		;b658
	call quita_el_muerto_1		;b65a   ; adelante, a 0xB667
	ld de,00021h		;b65d   ; 33: para sumarlo
	add hl,de			;b660   ; HL + 33: para sumarlo
	call quita_el_muerto_1		;b661   ; adelante, a 0xB667
	pop de			;b664   ; saca DE, que se guardo antes de llegar aqui
	jr pinta_los_muertos_2		;b665   ; atras, a 0xB643
quita_el_muerto_1:
	ld d,h			;b667
	ld e,l			;b668
	inc e			;b669
	push bc			;b66a   ; guarda BC: el bucle lo gasta
	ld bc,00007h		;b66b   ; 7 bytes
	ld (hl),0d1h		;b66e
	ldir		;b670   ; copia BC bytes de HL a DE
	pop bc			;b672   ; BC otra vez, como en 0xB66A
	ret			;b673   ; fin de quita_el_muerto
dibujo_del_muerto:		; Parpadea: una imagen en negro y otra en color
	ld a,(ix+003h)		;b674   ; de que tipo era
	cp 001h		;b677   ; de que tipo era: 1?
	jr z,quita_el_muerto		;b679   ; si: suelta sus sprites
	push af			;b67b   ; guarda A y banderas: hace falta para otra cosa (sus sprites)
	ld a,(ix+004h)		;b67c   ; sus sprites
	ld (09023h),a		;b67f   ; guarda el primer sprite de la figura
	pop af			;b682   ; A y banderas otra vez, como en 0xB67B
	ld hl,0b6b3h		;b683
dibujo_del_muerto_1:
	inc hl			;b686   ; HL al byte siguiente, para la proxima
	inc hl			;b687   ; HL al byte siguiente, para la proxima
	inc hl			;b688   ; HL al byte siguiente, para la proxima
	inc hl			;b689   ; HL al byte siguiente, para la proxima
	inc hl			;b68a   ; HL al byte siguiente, para la proxima
	inc hl			;b68b   ; HL al byte siguiente, que es el que toca
	dec a			;b68c
	jr nz,dibujo_del_muerto_1		;b68d   ; no: atras, a 0xB686
	ld a,(hl)			;b68f   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b690   ; guarda el dibujo que toca
	inc hl			;b693   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b694   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b695   ; guarda el dibujo que toca, byte alto
	inc hl			;b698   ; HL al byte siguiente, para la proxima
	ld de,09024h		;b699   ; el primer color
	ld a,(ix+000h)		;b69c   ; lo que le queda al muerto
	and 001h		;b69f   ; lo que le queda al muerto: solo los bits de 1
	jr nz,dibujo_del_muerto_2		;b6a1   ; no: adelante, a 0xB6B1
	xor a			;b6a3   ; A a cero, para el primer color
	ld (09024h),a		;b6a4   ; guarda el primer color
	ld (09025h),a		;b6a7   ; guarda el segundo color
	ld (09026h),a		;b6aa   ; guarda el tercer color
	ld (09027h),a		;b6ad   ; guarda el cuarto color
	ret			;b6b0   ; fin de dibujo_del_muerto
dibujo_del_muerto_2:
	push bc			;b6b1   ; guarda BC: el bucle lo gasta
	ld bc,00004h		;b6b2   ; 4 bytes
	ldir		;b6b5   ; copia BC bytes de HL a DE
	pop bc			;b6b7   ; BC otra vez, como en 0xB6B1
	ret			;b6b8   ; fin de dibujo_del_muerto

; ----------------------------------------------------------------------
; DATOS dibujos_7: Donde esta cada dibujo, y sus colores si los lleva
;   0xb6b9..0xb6cb  (18 bytes)
DATA_dibujos_7:
	defb 065h,0f0h,002h,002h,001h,001h,065h,0e7h,001h,001h,00ah,00ah,065h,0edh,001h,001h	; b6b9  e.....e.....e...
	defb 00bh,00bh	; b6c9

; ======================================================================
; CODIGO 0xb6cb..0xb706  (59 bytes)
; ======================================================================


balas_contra_el_jefe:		; Las doce, con su caja
	ld hl,(0fd69h)		;b6cb   ; la X del jefe
	ld e,h			;b6ce   ; la X del jefe, byte alto, a E
	ld d,l			;b6cf   ; la X del jefe, byte bajo, a D
	ld a,004h		;b6d0
	add a,d			;b6d2   ; A + la X del jefe, byte bajo
	ld d,a			;b6d3
	ld a,008h		;b6d4
	add a,e			;b6d6   ; A + la X del jefe, byte alto
	ld e,a			;b6d7
	ld hl,09032h		;b6d8   ; las balas del protagonista
	ld b,00ch		;b6db   ; 12 vueltas
balas_contra_el_jefe_1:
	push bc			;b6dd   ; guarda BC mientras llama a jefe_alcanzado
	ld a,(hl)			;b6de   ; lee las balas del protagonista
	and a			;b6df   ; mira si A es cero
	jr z,balas_contra_el_jefe_2		;b6e0   ; si: adelante, a 0xB6F8
	inc hl			;b6e2   ; HL al byte siguiente de las balas del protagonista
	ld b,(hl)			;b6e3   ; B, de las balas del protagonista
	inc hl			;b6e4   ; HL al byte siguiente de las balas del protagonista
	ld c,(hl)			;b6e5   ; C, de las balas del protagonista
	push hl			;b6e6   ; guarda HL mientras llama a jefe_alcanzado
	ld hl,00204h		;b6e7
	ld ix,01010h		;b6ea
	call 09575h		;b6ee   ; A=1 si dos cajas se tocan
	and a			;b6f1   ; es cero? (A=1 si dos cajas se tocan)
	call nz,jefe_alcanzado		;b6f2   ; empieza a parpadear
	pop hl			;b6f5   ; HL otra vez, como en 0xB6E6
	dec hl			;b6f6   ; HL, al byte de antes
	dec hl			;b6f7   ; HL, al byte de antes
balas_contra_el_jefe_2:
	ld de,00005h		;b6f8   ; 5: para sumarlo
	add hl,de			;b6fb   ; HL + 5: para sumarlo
	pop bc			;b6fc   ; BC otra vez, como en 0xB6DD
	djnz balas_contra_el_jefe_1		;b6fd   ; repite desde 0xB6DD, 12 vueltas
	ret			;b6ff   ; fin de balas_contra_el_jefe
jefe_alcanzado:		; Empieza a parpadear
	ld a,005h		;b700   ; 5, para lo que le queda de parpadear
	ld (0fd73h),a		;b702   ; guarda lo que le queda de parpadear
	ret			;b705   ; fin de jefe_alcanzado

; ----------------------------------------------------------------------
; DATOS resto_de_otro_uso: Lo que habia en la memoria al grabar la cinta
;   0xb706..0xb734  (46 bytes)
DATA_resto_de_otro_uso:
	defb 05eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b706  ^...............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b716  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h,0ffh,000h,0bfh,000h,0ffh	; b726  ..............

; ----------------------------------------------------------------------
; DATOS colores_del_cartel: Los del cartel grande, 20 casillas por 24 filas
;   0xb734..0xb914  (480 bytes)
DATA_colores_del_cartel:
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b734  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b744  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h	; b754  ................
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b764  ................
	defb 0b1h,0f1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b774  ................
	defb 0b1h,0b1h,0b1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h	; b784  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b794  ................
	defb 0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7a4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7b4  ................
	defb 0b1h,0b1h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7c4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0f1h,0f1h,0a1h,0b1h,0b1h,091h,0b1h,0a1h,0b1h,0b1h	; b7d4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0f1h,0f1h,0a1h,0b1h,091h,091h	; b7e4  ................
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,091h,091h,091h,091h,0b1h,0a1h,0a1h	; b7f4  ................
	defb 0a1h,091h,061h,091h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,091h,091h,091h	; b804  ..a.............
	defb 061h,091h,091h,091h,091h,061h,091h,091h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b814  a....a..........
	defb 0b1h,091h,091h,091h,091h,061h,061h,091h,091h,091h,091h,0a1h,0b1h,0b1h,0b1h,0b1h	; b824  .....aa.........
	defb 0b1h,0b1h,0b1h,0b1h,061h,061h,091h,091h,091h,091h,091h,091h,091h,091h,0b1h,0a1h	; b834  ....aa..........
	defb 0b1h,0b1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,061h,061h,091h,091h,091h,091h,091h	; b844  .........aa.....
	defb 091h,091h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,061h,061h,091h	; b854  .............aa.
	defb 091h,091h,091h,091h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h	; b864  ................
	defb 0b1h,0b1h,061h,091h,091h,091h,091h,0a1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b874  ..a.............
	defb 0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,091h,091h,091h,091h,0a1h,0a1h,0b1h,0a1h,0b1h,0b1h	; b884  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,091h,091h,0a1h,0a1h,0a1h,0b1h	; b894  ................
	defb 0b1h,0a1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,091h	; b8a4  ................
	defb 0a1h,0a1h,0b1h,0b1h,0a1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0f1h,0b1h,0b1h,0b1h,0b1h	; b8b4  ................
	defb 0b1h,0a1h,0b1h,0b1h,0b1h,0a1h,0a1h,0a1h,0b1h,0b1h,0a1h,0b1h,0b1h,0b1h,0b1h,0a1h	; b8c4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b8d4  ................
	defb 0b1h,0b1h,0b1h,0a1h,0b1h,0b1h,0b1h,0b1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b8e4  ................
	defb 0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h	; b8f4  ................
	defb 0b1h,0b1h,0b1h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h	; b904  ................

; ----------------------------------------------------------------------
; DATOS retrato: El buscado de esta fase, 48 por 48 puntos
;   0xb914..0xba34  (288 bytes)
DATA_retrato:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b914  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b924  ................
	defb 03eh,000h,000h,000h,000h,000h,0ffh,080h,000h,000h,000h,003h,0ffh,0e0h,000h,000h	; b934  >...............
	defb 000h,00fh,0ffh,0f0h,000h,000h,000h,01fh,0ffh,0f8h,000h,000h,000h,03fh,0ffh,0f8h	; b944  .............?..
	defb 000h,000h,000h,03fh,0ffh,0fch,000h,000h,000h,07fh,0ffh,0fch,000h,000h,000h,05dh	; b954  ...?...........]
	defb 0e7h,0fah,000h,000h,000h,033h,08bh,0f3h,000h,000h,001h,0eeh,055h,0efh,000h,000h	; b964  .....3......U...
	defb 000h,0e8h,08bh,0c9h,000h,000h,000h,052h,077h,0a3h,000h,000h,000h,008h,06bh,066h	; b974  .......Rw.....kf
	defb 000h,000h,000h,07fh,014h,0eeh,000h,000h,001h,083h,0ebh,0ach,000h,000h,001h,0f8h	; b984  ................
	defb 003h,060h,000h,000h,003h,0ffh,0fdh,06ch,000h,000h,003h,0fdh,0fch,0ceh,000h,000h	; b994  .`.....l........
	defb 001h,0feh,07fh,0dfh,000h,000h,001h,0ffh,0bfh,0bfh,000h,000h,002h,0bfh,0fbh,03fh	; b9a4  ...............?
	defb 080h,000h,003h,07fh,0f7h,07eh,040h,000h,003h,0bfh,0eeh,0ffh,0e0h,000h,001h,0ffh	; b9b4  .....~@.........
	defb 0f8h,0bfh,0f8h,000h,001h,0ffh,0f7h,07fh,0fch,000h,001h,0ffh,0efh,0bfh,0feh,0a0h	; b9c4  ................
	defb 000h,0ffh,0dfh,07fh,0ffh,0d4h,000h,05fh,03eh,0ffh,0ffh,0fah,001h,0beh,0ffh,07fh	; b9d4  ......._>.......
	defb 0fbh,0fdh,007h,078h,07fh,0ffh,0ffh,0feh,01fh,077h,07dh,0ffh,0efh,0fdh,03fh,077h	; b9e4  ...x.....w}...?w
	defb 0aah,0feh,06fh,0feh,07fh,02fh,0b5h,0f9h,0dfh,0ffh,07eh,0afh,0fbh,0f7h,0dfh,0ffh	; b9f4  ..o../....~.....
	defb 0fdh,059h,0feh,0cfh,0dfh,0ffh,0fah,0feh,06fh,03fh,0dfh,0ffh,0fch,0ffh,09fh,0ffh	; ba04  .Y......o?......
	defb 0afh,0ffh,0fah,0ffh,0ffh,0ffh,0c7h,0ffh,07dh,0ffh,0f5h,0ffh,0e3h,0feh,079h,0ffh	; ba14  ........}.....y.
	defb 0fah,0ffh,0d5h,0fdh,03dh,0ffh,0f5h,0ffh,0aah,0fah,03ah,0ffh,0eah,0ffh,05fh,0fdh	; ba24  ....=.....:..._.

; ----------------------------------------------------------------------
; DATOS losetas: Sesenta y cuatro, de 32 por 32 puntos
;   0xba34..0xda34  (8192 bytes)
DATA_losetas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba34  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba44  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba54  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba64  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba84  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ba94  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; baa4  ................
	defb 000h,000h,002h,010h,000h,000h,000h,000h,080h,080h,000h,000h,008h,008h,040h,0c0h	; bab4  ..............@.
	defb 000h,000h,000h,0c2h,000h,000h,000h,080h,04ch,040h,000h,000h,00ch,000h,000h,000h	; bac4  ........L@......
	defb 004h,002h,002h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,040h,000h	; bad4  .............@@.
	defb 000h,002h,000h,002h,000h,003h,000h,080h,040h,000h,000h,000h,002h,000h,000h,000h	; bae4  ........@.......
	defb 000h,002h,010h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,000h,000h	; baf4  .............@..
	defb 000h,000h,002h,002h,000h,018h,080h,080h,040h,038h,000h,000h,002h,000h,000h,000h	; bb04  ........@8......
	defb 000h,002h,010h,000h,000h,000h,000h,060h,080h,000h,000h,0a0h,008h,040h,000h,008h	; bb14  .......`.....@..
	defb 000h,000h,002h,000h,000h,000h,080h,000h,041h,000h,000h,040h,000h,000h,000h,000h	; bb24  ........A..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,002h,002h,00ch,008h,040h,010h	; bb34  ........ .....@.
	defb 01eh,000h,000h,000h,01eh,000h,000h,000h,008h,000h,004h,000h,000h,000h,000h,0c0h	; bb44  ................
	defb 000h,000h,000h,0e0h,000h,000h,080h,004h,000h,046h,000h,000h,040h,00fh,084h,000h	; bb54  .........F..@...
	defb 000h,00fh,0c0h,000h,001h,00fh,0c0h,000h,000h,003h,0c0h,044h,000h,000h,000h,000h	; bb64  ...........D....
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,008h,000h,008h,000h,000h	; bb74  ................
	defb 000h,000h,010h,000h,000h,000h,000h,080h,026h,040h,000h,002h,007h,000h,000h,000h	; bb84  ........&@......
	defb 003h,002h,030h,010h,000h,000h,078h,000h,000h,000h,07eh,000h,000h,040h,008h,000h	; bb94  ..0...x...~..@..
	defb 040h,000h,000h,002h,008h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h,000h	; bba4  @...............
	defb 001h,000h,004h,008h,000h,000h,000h,000h,022h,010h,010h,004h,082h,041h,041h,040h	; bbb4  ........"....AA@
	defb 02ah,088h,088h,0edh,04bh,0d7h,0d7h,0fch,0dfh,08eh,08eh,0fbh,06dh,0dfh,0dfh,0ffh	; bbc4  *...K.......m...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe4  ................
	defb 0ffh,0fdh,06fh,0ffh,0ffh,0dfh,0bah,0ffh,0f6h,03bh,0f3h,06fh,078h,091h,028h,01eh	; bbf4  ..o......;.ox.(.
	defb 0fah,082h,092h,05fh,0cch,000h,000h,033h,0aah,002h,040h,055h,020h,020h,004h,004h	; bc04  ..._...3..@U  ..
	defb 000h,000h,000h,000h,000h,000h,001h,000h,020h,000h,020h,000h,000h,000h,000h,000h	; bc14  ........ . .....
	defb 000h,008h,000h,008h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,000h,000h	; bc24  ................
	defb 010h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,040h	; bc34  .............@.@
	defb 040h,000h,004h,000h,000h,000h,000h,000h,000h,002h,000h,002h,001h,000h,001h,000h	; bc44  @...............
	defb 010h,001h,000h,008h,040h,000h,000h,002h,0e8h,022h,010h,017h,0c0h,082h,041h,003h	; bc54  ....@...."....A.
	defb 0f6h,02ah,088h,06fh,0beh,04bh,0d7h,07dh,0ffh,0dfh,08eh,0ffh,0dfh,06fh,0dfh,0fbh	; bc64  .*.o.K.}.....o..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc74  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc84  ................
	defb 0fbh,0fdh,0fdh,0fbh,0bch,0dfh,0dfh,0bch,070h,03bh,03bh,070h,040h,091h,091h,040h	; bc94  ........p;;p@..@
	defb 014h,080h,082h,014h,020h,000h,000h,020h,000h,002h,000h,004h,000h,000h,008h,000h	; bca4  .... .. ........
	defb 001h,0bfh,0f9h,000h,040h,0ffh,0feh,000h,001h,0ffh,0fch,020h,00bh,0ffh,0ech,000h	; bcb4  ....@...... ....
	defb 001h,0ffh,074h,000h,003h,0ffh,042h,000h,020h,0ffh,0e0h,008h,003h,0ffh,080h,000h	; bcc4  ..t...B. .......
	defb 001h,0ffh,0e1h,010h,040h,0ffh,070h,000h,001h,0ffh,0c0h,000h,00bh,0ffh,0c8h,000h	; bcd4  ....@.p.........
	defb 007h,0ffh,0b0h,000h,002h,0ffh,0e2h,000h,009h,0ffh,0f8h,000h,000h,0ffh,0feh,001h	; bce4  ................
	defb 001h,03fh,0ffh,001h,080h,05eh,0fdh,040h,000h,003h,0ffh,000h,008h,009h,0ffh,088h	; bcf4  .?...^.@........
	defb 000h,003h,0ffh,0c0h,002h,003h,0ffh,002h,020h,024h,0feh,0a0h,000h,003h,0ffh,0e0h	; bd04  ........ $......
	defb 001h,003h,0ffh,081h,000h,04fh,0ffh,0c0h,000h,027h,0ffh,080h,008h,07bh,0ffh,088h	; bd14  .....O...'...{..
	defb 000h,09fh,0ffh,000h,002h,027h,0fch,002h,021h,0bfh,0ffh,020h,000h,0ffh,0ffh,000h	; bd24  .....'..!.. ....
	defb 001h,003h,0ffh,0e1h,000h,046h,0ffh,040h,000h,00fh,0ffh,0e0h,040h,00bh,0ffh,0c8h	; bd34  .....F.@....@...
	defb 000h,001h,0ffh,050h,002h,007h,0ffh,0a2h,000h,023h,0ffh,0a8h,000h,006h,0ffh,080h	; bd44  ...P.....#......
	defb 000h,00fh,0ffh,0d1h,000h,047h,0ffh,068h,000h,000h,0ffh,0f0h,010h,009h,0ffh,0e8h	; bd54  .....G.h........
	defb 000h,000h,0ffh,0feh,000h,003h,0ffh,0fah,000h,02fh,0ffh,0f0h,000h,005h,0ffh,0dah	; bd64  ........./......
	defb 001h,001h,0ffh,0ffh,000h,042h,05fh,0ffh,000h,000h,0ffh,0feh,000h,008h,08fh,0ffh	; bd74  .....B_.........
	defb 000h,000h,037h,0fdh,002h,002h,0afh,0fdh,000h,020h,07fh,0feh,000h,000h,0ffh,0ffh	; bd84  ..7...... ......
	defb 000h,003h,0ffh,0ddh,000h,041h,0ffh,078h,040h,002h,0ffh,0f0h,000h,009h,0ffh,0c8h	; bd94  .....A.x@.......
	defb 000h,000h,0ffh,0e0h,002h,003h,0ffh,0c2h,000h,02dh,0ffh,060h,000h,007h,0ffh,0c0h	; bda4  .........-.`....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; bdb4  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; bdc4  ................
	defb 000h,000h,010h,000h,081h,001h,000h,000h,0e0h,040h,000h,000h,080h,000h,000h,040h	; bdd4  .........@.....@
	defb 0eah,000h,000h,000h,0fch,000h,000h,000h,0beh,082h,010h,002h,0f7h,0a0h,001h,000h	; bde4  ................
	defb 0ffh,0c0h,000h,000h,0ffh,0b5h,001h,000h,0ffh,0f7h,000h,020h,0ffh,0afh,000h,000h	; bdf4  ........... ....
	defb 0ffh,0feh,008h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,080h,008h,0ffh,0eeh,0a0h,000h	; be04  ................
	defb 07fh,0ffh,080h,010h,07bh,0ffh,0e1h,000h,04fh,0ffh,0c0h,000h,01fh,0ffh,0e0h,000h	; be14  ....{...O.......
	defb 00ah,0ffh,078h,000h,001h,0ffh,0f8h,004h,002h,0ffh,0eeh,000h,020h,0ffh,0fch,001h	; be24  ..x......... ...
	defb 001h,007h,0ffh,089h,000h,042h,0ffh,0d0h,000h,001h,0ffh,0c2h,008h,00ah,0ffh,0e8h	; be34  .....B..........
	defb 000h,003h,0ffh,0d8h,000h,003h,0ffh,0fah,000h,027h,0ffh,0fch,000h,006h,0ffh,0eeh	; be44  .........'......
	defb 001h,001h,0ffh,0ffh,000h,042h,0ffh,0ffh,000h,000h,0bfh,0ffh,000h,009h,0ffh,0ffh	; be54  .....B..........
	defb 008h,000h,07dh,0ffh,000h,002h,02fh,0ffh,000h,020h,037h,0ffh,000h,000h,008h,0ffh	; be64  ..}.../.. 7.....
	defb 000h,000h,017h,077h,000h,000h,043h,0feh,020h,000h,004h,09fh,000h,000h,008h,03fh	; be74  ...w..C. ......?
	defb 000h,008h,000h,039h,000h,000h,002h,003h,008h,000h,020h,022h,000h,000h,000h,000h	; be84  ...9...... "....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; be94  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; bea4  ................
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; beb4  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; bec4  ..........@.....
	defb 000h,008h,000h,000h,000h,000h,080h,081h,000h,000h,002h,007h,002h,000h,000h,001h	; bed4  ................
	defb 000h,000h,000h,057h,000h,000h,000h,03fh,040h,008h,041h,07dh,000h,080h,005h,0efh	; bee4  ...W...?@.A}....
	defb 000h,000h,003h,0ffh,000h,080h,0adh,0ffh,004h,000h,0efh,0ffh,000h,000h,0f5h,0ffh	; bef4  ................
	defb 000h,010h,07fh,0ffh,000h,000h,0ffh,0ffh,010h,001h,0ffh,0ffh,000h,005h,077h,0ffh	; bf04  ..............w.
	defb 008h,001h,0ffh,0feh,000h,087h,0ffh,0deh,000h,003h,0ffh,0f2h,000h,007h,0ffh,0f8h	; bf14  ................
	defb 000h,01eh,0ffh,050h,020h,01fh,0ffh,080h,000h,077h,0ffh,040h,080h,03fh,0ffh,004h	; bf24  ...P ....w.@.?..
	defb 091h,0ffh,0e0h,080h,00bh,0ffh,042h,000h,043h,0ffh,080h,000h,017h,0ffh,050h,010h	; bf34  ......B.C.....P.
	defb 01bh,0ffh,0c0h,000h,05fh,0ffh,0c0h,000h,03fh,0ffh,0e4h,000h,077h,0ffh,060h,000h	; bf44  ...._...?...w.`.
	defb 0ffh,0ffh,080h,080h,0ffh,0ffh,042h,000h,0ffh,0fdh,000h,000h,0ffh,0ffh,090h,000h	; bf54  ......B.........
	defb 0ffh,0beh,000h,010h,0ffh,0f4h,040h,000h,0ffh,0ech,004h,000h,0ffh,010h,000h,000h	; bf64  ......@.........
	defb 0eeh,0e8h,000h,000h,07fh,0c2h,000h,000h,0f9h,020h,000h,004h,0fch,010h,000h,000h	; bf74  ......... ......
	defb 09ch,000h,010h,000h,0c0h,040h,000h,000h,044h,004h,000h,010h,000h,000h,000h,000h	; bf84  .....@..D.......
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; bf94  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; bfa4  ..........@.....
	defb 000h,000h,03fh,0ffh,000h,008h,03fh,0ffh,008h,000h,03fh,0ffh,000h,020h,03fh,0ffh	; bfb4  ..?...?...?.. ?.
	defb 000h,000h,07fh,0ffh,000h,000h,07fh,0ffh,020h,002h,07fh,0ffh,008h,0f0h,07fh,0ffh	; bfc4  ........ .......
	defb 010h,070h,0ffh,0e0h,000h,000h,0ffh,0edh,000h,000h,0ffh,0edh,000h,008h,0ffh,0d5h	; bfd4  .p..............
	defb 000h,001h,0ffh,0d5h,000h,001h,0ffh,0d5h,018h,001h,0ffh,0b5h,031h,001h,0ffh,0b5h	; bfe4  ............1...
	defb 000h,003h,0ffh,0b5h,000h,003h,0ffh,055h,000h,003h,0ffh,055h,020h,043h,0ffh,055h	; bff4  .......U...U C.U
	defb 000h,007h,0feh,0d5h,000h,007h,0feh,0d5h,000h,087h,0feh,0d5h,000h,007h,0fdh,055h	; c004  ...............U
	defb 017h,0ffh,0fdh,055h,007h,0ffh,0fdh,055h,007h,0ffh,0fbh,055h,007h,0ffh,0fbh,055h	; c014  ...U...U...U...U
	defb 0c7h,0ffh,0fbh,055h,007h,0ffh,0f5h,055h,007h,0ffh,0f5h,055h,087h,0ffh,0f5h,055h	; c024  ...U...U...U...U
	defb 007h,000h,015h,055h,007h,07fh,0f5h,055h,007h,07fh,0f5h,055h,027h,07fh,0f5h,055h	; c034  ...U...U...U'..U
	defb 007h,07fh,0f5h,055h,007h,07fh,0f5h,055h,007h,07fh,0f5h,055h,007h,07fh,0f5h,055h	; c044  ...U...U...U...U
	defb 0ffh,000h,005h,055h,0ffh,07fh,0f5h,055h,0ffh,07fh,0f5h,055h,0ffh,07fh,0f5h,055h	; c054  ...U...U...U...U
	defb 0ffh,07fh,0f5h,055h,0ffh,07fh,0f5h,055h,0ffh,07fh,0f5h,055h,0ffh,07fh,0f5h,055h	; c064  ...U...U...U...U
	defb 0c0h,000h,005h,055h,0c8h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c074  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c084  ...U...U...U...U
	defb 0c0h,000h,005h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c094  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c0a4  ...U...U...U...U
	defb 0c0h,000h,005h,055h,0c2h,07fh,0f5h,055h,0c2h,07fh,0f5h,055h,0c2h,07fh,0f5h,055h	; c0b4  ...U...U...U...U
	defb 0c6h,07fh,0f5h,055h,0c6h,07fh,0f5h,055h,0c6h,07fh,0f5h,055h,0cch,07fh,0f5h,055h	; c0c4  ...U...U...U...U
	defb 0cch,000h,005h,055h,0dch,07fh,0f5h,055h,0d8h,07fh,0f5h,055h,0d8h,07fh,0f5h,055h	; c0d4  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0ffh,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c8h,07fh,0f5h,055h	; c0e4  ...U...U...U...U
	defb 0c0h,000h,005h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c0f4  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c104  ...U...U...U...U
	defb 0c0h,000h,005h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; c114  ...U...U...U...U
	defb 0c0h,07fh,0f5h,056h,0c0h,07fh,0f5h,056h,0c0h,07fh,0f5h,056h,0c0h,07fh,0f5h,055h	; c124  ...V...V...V...U
	defb 0c0h,000h,005h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,05ah,0c0h,07fh,0f5h,05bh	; c134  ...U...U...Z...[
	defb 0c0h,07fh,0f5h,05bh,0c0h,07fh,0f5h,057h,0c0h,07fh,0f5h,057h,0c8h,07fh,0f5h,057h	; c144  ...[...W...W...W
	defb 0c0h,000h,005h,068h,0c0h,07fh,0f5h,06fh,0ffh,07fh,0f5h,06fh,0c0h,07fh,0f5h,05dh	; c154  ...h...o...o...]
	defb 0c8h,07fh,0f5h,05fh,0c0h,07fh,0f5h,05fh,0c0h,07fh,0f5h,0a0h,0c0h,07fh,0f5h,0bfh	; c164  ..._..._........
	defb 0c0h,000h,005h,0bfh,0c0h,07fh,0f5h,077h,0c0h,07fh,0f5h,07fh,0c0h,07fh,0f5h,07fh	; c174  .......w........
	defb 0c0h,07fh,0f6h,080h,0c0h,07fh,0f6h,0ffh,0c0h,07fh,0f6h,0ffh,0c0h,07fh,0f5h,0dfh	; c184  ................
	defb 0c0h,000h,005h,0ffh,0c0h,07fh,0f5h,0ffh,0c3h,07fh,0fah,000h,0c3h,07fh,0fbh,0ffh	; c194  ................
	defb 0c3h,07fh,0fbh,0ffh,0c7h,07fh,0f7h,07fh,0c7h,07fh,0e7h,0ffh,0c7h,07fh,0f7h,0ffh	; c1a4  ................
	defb 0cdh,083h,068h,000h,0cdh,083h,06fh,0ffh,0ddh,093h,06fh,0ffh,0d9h,083h,05dh,0ffh	; c1b4  ..h...o...o...].
	defb 0d9h,0ffh,05fh,0ffh,0c1h,083h,05fh,0ffh,0c1h,093h,0a0h,000h,0c1h,083h,0bfh,0ffh	; c1c4  .._..._.........
	defb 0c1h,083h,0bfh,0ffh,0c1h,083h,077h,0ffh,0c1h,083h,07fh,0ffh,0c1h,083h,07fh,0ffh	; c1d4  ......w.........
	defb 0c1h,083h,000h,000h,0c1h,082h,0ffh,0ffh,0c9h,092h,0ffh,0ffh,0c1h,082h,0dfh,0feh	; c1e4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c1f4  ................
	defb 0ffh,0ffh,07fh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c204  ................
	defb 000h,000h,000h,000h,000h,040h,008h,000h,010h,001h,040h,020h,000h,000h,000h,002h	; c214  .....@....@ ....
	defb 000h,000h,002h,000h,040h,081h,000h,000h,00eh,010h,010h,008h,00ch,000h,000h,000h	; c224  ....@...........
	defb 000h,000h,00fh,0ffh,000h,008h,00fh,0ffh,000h,080h,00fh,0ffh,040h,000h,00fh,0ffh	; c234  ............@...
	defb 000h,020h,01fh,0ffh,000h,001h,01fh,0ffh,002h,000h,05fh,0ffh,000h,000h,01fh,0ffh	; c244  . ........_.....
	defb 010h,000h,03fh,0fch,000h,004h,03fh,0fch,000h,00ch,03fh,0fah,000h,048h,03fh,0fah	; c254  ..?...?...?..H?.
	defb 000h,000h,07fh,0fah,008h,000h,07fh,0f6h,000h,002h,07fh,0f6h,001h,000h,07fh,0f6h	; c264  ................
	defb 000h,000h,0ffh,0eeh,000h,000h,0ffh,0eeh,000h,000h,0ffh,0eeh,040h,000h,0ffh,0d6h	; c274  ............@...
	defb 000h,021h,0ffh,0d6h,000h,001h,0ffh,0d6h,002h,011h,0ffh,0b6h,003h,001h,0ffh,0b6h	; c284  .!..............
	defb 000h,003h,0ffh,0b6h,020h,003h,0ffh,076h,000h,003h,0ffh,076h,000h,003h,0ffh,076h	; c294  .... ..v...v...v
	defb 000h,017h,0feh,0b6h,000h,007h,0feh,0b6h,001h,007h,0feh,0b6h,000h,007h,0fdh,0b6h	; c2a4  ................
	defb 007h,0ffh,0fdh,0b6h,007h,0ffh,0fdh,0b6h,027h,0ffh,0fbh,0b6h,007h,0ffh,0fbh,0b6h	; c2b4  ........'.......
	defb 007h,0ffh,0fbh,0b6h,047h,0ffh,0f5h,0b6h,007h,0ffh,0f5h,0b6h,007h,0ffh,0f5h,0b6h	; c2c4  ....G...........
	defb 007h,000h,001h,0b6h,007h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h,027h,07fh,0fdh,0b6h	; c2d4  .........o..'...
	defb 007h,000h,001h,0b6h,007h,07fh,0fdh,0b6h,007h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h	; c2e4  .............o..
	defb 017h,07fh,0fdh,0b6h,007h,000h,001h,0b6h,007h,07fh,0fdh,0b6h,087h,07fh,0fdh,0b6h	; c2f4  ................
	defb 007h,06fh,0fdh,0b6h,007h,07fh,0fdh,0b6h,007h,000h,001h,0b6h,087h,07fh,0fdh,0b6h	; c304  .o..............
	defb 017h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h,007h,07fh,0fdh,0b6h,047h,000h,001h,0b6h	; c314  .....o......G...
	defb 007h,07fh,0fdh,0b6h,007h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h,087h,07fh,0fdh,0b6h	; c324  .........o......
	defb 0ffh,000h,001h,0b6h,0ffh,07fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h,0ffh,06fh,0fdh,0b6h	; c334  .............o..
	defb 0ffh,07fh,0fdh,0b6h,0ffh,000h,001h,0b6h,0ffh,07fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h	; c344  ................
	defb 08bh,06fh,0fdh,0b6h,003h,07fh,0fdh,0b6h,013h,000h,001h,0b6h,007h,07fh,0fdh,0b6h	; c354  .o..............
	defb 047h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h,00eh,000h,001h,0b6h	; c364  G....o..........
	defb 02eh,07fh,0fdh,0b6h,01eh,07fh,0fdh,0b6h,09ch,06fh,0fdh,0b6h,03ch,07fh,0fdh,0b6h	; c374  .........o..<...
	defb 01ah,000h,001h,0b6h,000h,07fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h,084h,06fh,0fdh,0b6h	; c384  .............o..
	defb 010h,07fh,0fdh,0b6h,000h,000h,001h,0b6h,042h,07fh,0fdh,0b6h,000h,07fh,0fdh,0b5h	; c394  ........B.......
	defb 010h,06fh,0fdh,0b5h,004h,07fh,0fdh,0b3h,0ffh,000h,001h,0b3h,000h,07fh,0fdh,0b3h	; c3a4  .o..............
	defb 020h,07fh,0fdh,0b7h,004h,06fh,0fdh,0b7h,010h,07fh,0fdh,0b7h,000h,000h,001h,0b0h	; c3b4   ....o..........
	defb 048h,07fh,0fdh,0afh,000h,07fh,0fdh,0afh,0ffh,06fh,0fdh,09fh,010h,07fh,0fdh,09fh	; c3c4  H........o......
	defb 000h,000h,001h,09bh,04ah,07fh,0fdh,0bfh,000h,07fh,0fdh,0bfh,012h,06fh,0fdh,0bfh	; c3d4  ....J........o..
	defb 040h,07fh,0fdh,080h,000h,000h,001h,07fh,0ffh,07fh,0fdh,07fh,000h,07fh,0fch,0ffh	; c3e4  @...............
	defb 004h,06fh,0fch,0ffh,014h,07fh,0fch,0dfh,080h,000h,001h,0ffh,008h,07fh,0fdh,0ffh	; c3f4  .o..............
	defb 022h,07fh,0fdh,0ffh,000h,06fh,0fch,000h,0ffh,07fh,0fbh,0ffh,004h,000h,003h,0ffh	; c404  "....o..........
	defb 000h,077h,077h,0ffh,048h,077h,067h,0ffh,002h,0f7h,066h,0ffh,020h,0e7h,06fh,0ffh	; c414  .ww.Hwg...f. .o.
	defb 088h,0e7h,06fh,0ffh,001h,0e7h,06fh,0ffh,0ffh,0d7h,040h,000h,001h,0d7h,05fh,0ffh	; c424  ..o...o...@..._.
	defb 02bh,0d7h,05fh,0ffh,003h,0b7h,03fh,0ffh,013h,0b7h,03fh,0ffh,007h,0b7h,037h,0ffh	; c434  +._...?...?...7.
	defb 027h,077h,07fh,0ffh,087h,077h,07fh,0ffh,0ffh,077h,07fh,0ffh,00eh,077h,000h,000h	; c444  'w...w...w...w..
	defb 02eh,076h,0ffh,0ffh,01eh,076h,0ffh,0ffh,01dh,075h,0ffh,0ffh,03eh,075h,0ffh,0ffh	; c454  .v...v...u..>u..
	defb 098h,075h,0bfh,0ffh,000h,073h,0ffh,0ffh,0ffh,073h,0ffh,0ffh,040h,070h,000h,000h	; c464  .u...s...s..@p..
	defb 03bh,0f7h,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c474  ;...............
	defb 0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c484  ................
	defb 000h,000h,000h,000h,000h,008h,000h,002h,010h,000h,020h,020h,001h,000h,000h,000h	; c494  ..........  ....
	defb 000h,000h,010h,000h,020h,004h,000h,040h,003h,080h,000h,002h,001h,080h,000h,000h	; c4a4  .... ..@........
	defb 000h,008h,000h,0ffh,000h,000h,000h,0ffh,010h,000h,000h,0ffh,002h,000h,080h,0ffh	; c4b4  ................
	defb 000h,010h,001h,0ffh,000h,000h,001h,0ffh,040h,000h,005h,0ffh,000h,000h,0c1h,0ffh	; c4c4  ........@.......
	defb 000h,001h,0e3h,0fch,001h,000h,003h,0fdh,000h,004h,003h,0fdh,00eh,000h,003h,0fah	; c4d4  ................
	defb 006h,000h,007h,0fah,000h,000h,007h,0fah,004h,000h,047h,0f6h,000h,000h,007h,0f6h	; c4e4  ..........G.....
	defb 000h,020h,00fh,0eeh,000h,000h,00fh,0eeh,000h,040h,04fh,0eeh,040h,000h,00fh,0d6h	; c4f4  . .......@O.@...
	defb 004h,002h,01fh,0d6h,000h,000h,01fh,0d6h,000h,080h,09fh,0b6h,040h,000h,01fh,0b6h	; c504  ............@...
	defb 000h,0ffh,0ffh,0b6h,001h,0ffh,0ffh,076h,001h,003h,07fh,076h,001h,012h,0ffh,076h	; c514  .......v...v...v
	defb 011h,002h,0feh,0b6h,003h,022h,0feh,0b6h,002h,000h,000h,0b6h,002h,00fh,0fdh,0b6h	; c524  ....."..........
	defb 007h,0dfh,0fdh,0b6h,007h,0d6h,0fdh,0b6h,027h,0b6h,0fbh,0b6h,007h,0a6h,0fbh,0b6h	; c534  ........'.......
	defb 007h,066h,0fbh,0b6h,007h,056h,0f5h,0b6h,006h,0d6h,0f5h,0b6h,086h,0b6h,0f5h,0b6h	; c544  .f...V..........
	defb 006h,0efh,0edh,0b6h,006h,0eeh,0edh,0b6h,006h,0deh,0edh,0b6h,006h,0d6h,0edh,0b6h	; c554  ................
	defb 006h,0b6h,0edh,0b6h,006h,0aeh,0edh,0b6h,0e6h,0eeh,0edh,0b6h,086h,0deh,0edh,0b6h	; c564  ................
	defb 006h,0c6h,02dh,0b6h,016h,086h,02dh,0b6h,006h,086h,02dh,0b6h,006h,086h,02dh,036h	; c574  ..-...-...-...-6
	defb 006h,086h,02dh,036h,006h,086h,02ch,0b6h,046h,086h,02ch,0b6h,006h,086h,02dh,0b6h	; c584  ..-6..,.F.,...-.
	defb 006h,08eh,02dh,0b6h,016h,08eh,02bh,0b6h,006h,09eh,02bh,0b6h,086h,096h,027h,0b6h	; c594  ..-...+...+...'.
	defb 006h,0b6h,027h,0b6h,006h,0a6h,02fh,0b6h,006h,0e6h,02fh,0b6h,026h,0c6h,01fh,0b6h	; c5a4  ..'.../.../.&...
	defb 0ffh,086h,000h,0b6h,0ffh,086h,000h,0b6h,0ffh,086h,001h,0b6h,0ffh,086h,001h,0b6h	; c5b4  ................
	defb 0ffh,086h,001h,0b6h,0ffh,086h,001h,0b6h,0ffh,086h,005h,0b6h,0ffh,086h,005h,0b6h	; c5c4  ................
	defb 082h,08eh,00dh,0b6h,092h,08eh,00dh,0b6h,082h,09eh,02dh,0b6h,086h,096h,02dh,0b6h	; c5d4  ..........-...-.
	defb 086h,0b6h,02dh,0b6h,086h,0a6h,02dh,0b6h,08eh,0e6h,02dh,0b6h,08eh,0c6h,02dh,0b6h	; c5e4  ..-...-...-...-.
	defb 0eeh,086h,02dh,0b6h,09eh,086h,02dh,0b6h,09ch,086h,02dh,0b6h,09ch,086h,02dh,0b6h	; c5f4  ..-...-...-...-.
	defb 098h,086h,02dh,0b6h,080h,086h,02dh,0b6h,080h,086h,02dh,0b6h,080h,086h,02dh,0b6h	; c604  ..-...-...-...-.
	defb 080h,08eh,02dh,0b6h,080h,08eh,02dh,0b6h,080h,09eh,02dh,0b6h,080h,096h,02dh,0b6h	; c614  ..-...-...-...-.
	defb 080h,0b6h,02dh,0b7h,080h,0a6h,02dh,0b8h,088h,0e6h,02dh,0bbh,080h,0c6h,02dh,0bbh	; c624  ..-...-...-...-.
	defb 0ffh,086h,02dh,0b7h,080h,086h,02dh,0b7h,088h,086h,02dh,0b7h,080h,086h,02dh,0afh	; c634  ..-...-...-...-.
	defb 080h,086h,02dh,0afh,080h,086h,02dh,0afh,080h,086h,02dh,0dfh,080h,086h,02dh,0dfh	; c644  ..-...-...-...-.
	defb 080h,08eh,02dh,0dfh,080h,08eh,02dh,0bfh,080h,09eh,02dh,0bfh,080h,096h,02dh,0bfh	; c654  ..-...-...-...-.
	defb 080h,0b6h,02dh,07fh,080h,0a6h,02dh,07fh,088h,0e6h,02dh,07fh,080h,0c6h,02eh,0feh	; c664  ..-...-...-.....
	defb 0ffh,0c6h,02eh,0feh,080h,086h,02eh,0feh,088h,086h,02dh,0fdh,080h,086h,02dh,0ddh	; c674  ..........-...-.
	defb 080h,086h,02dh,0fdh,080h,086h,02bh,0fbh,080h,086h,00bh,0fbh,080h,08fh,0fbh,0fbh	; c684  ..-...+.........
	defb 080h,08bh,0f7h,0f7h,080h,098h,097h,0f7h,080h,091h,0b7h,0f7h,080h,0b1h,02fh,0efh	; c694  ............../.
	defb 080h,0a3h,02fh,0efh,081h,0e2h,02fh,0efh,089h,0ffh,0dfh,0dfh,081h,0d7h,05fh,0dfh	; c6a4  ../.../......._.
	defb 0ffh,0d7h,05fh,0dfh,083h,0b7h,0bfh,0bfh,08bh,0b7h,0bfh,0bfh,087h,0b7h,0bfh,0bfh	; c6b4  .._.............
	defb 087h,077h,07fh,07fh,087h,077h,077h,077h,08fh,077h,07fh,07fh,08eh,076h,0feh,0feh	; c6c4  .w...www.w...v..
	defb 08eh,076h,0feh,0feh,09eh,076h,0feh,0feh,09ch,075h,0fdh,0fdh,09ch,075h,0fdh,0fdh	; c6d4  .v...v...u...u..
	defb 098h,075h,0fdh,0fdh,080h,07bh,0fbh,0fbh,088h,07bh,0fbh,0fbh,080h,07bh,0fbh,0fbh	; c6e4  .u...{...{...{..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0ffh	; c6f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c704  ................
	defb 000h,000h,000h,000h,000h,040h,000h,000h,080h,000h,002h,000h,002h,002h,000h,004h	; c714  .....@..........
	defb 000h,000h,000h,020h,003h,080h,010h,000h,001h,080h,000h,004h,040h,001h,000h,000h	; c724  ... ........@...
	defb 000h,002h,010h,000h,000h,000h,000h,080h,080h,000h,000h,000h,008h,040h,0c0h,001h	; c734  .............@..
	defb 000h,000h,0c2h,000h,000h,000h,080h,000h,040h,000h,000h,040h,000h,000h,000h,004h	; c744  ........@..@....
	defb 002h,002h,010h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh,040h,040h,000h,0ffh	; c754  ............@@..
	defb 002h,000h,002h,0ffh,003h,000h,080h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh	; c764  ................
	defb 002h,010h,010h,0c0h,000h,000h,000h,0c8h,000h,000h,000h,0c0h,040h,000h,000h,0c0h	; c774  ............@...
	defb 000h,002h,002h,0c0h,018h,080h,080h,0c0h,038h,000h,000h,0c0h,000h,000h,000h,0c0h	; c784  ........8.......
	defb 002h,010h,000h,0c0h,000h,000h,060h,0c0h,000h,000h,0a0h,0c0h,040h,000h,008h,0c0h	; c794  ......`.....@...
	defb 000h,002h,000h,0c0h,000h,080h,000h,0c0h,000h,000h,040h,0c0h,000h,000h,000h,0c0h	; c7a4  ..........@.....
	defb 000h,002h,010h,0c0h,000h,000h,000h,0c0h,080h,000h,000h,0c0h,008h,040h,0c0h,0c0h	; c7b4  .............@..
	defb 000h,000h,0c2h,0c0h,000h,000h,080h,0c0h,040h,000h,000h,0c0h,000h,000h,000h,0c0h	; c7c4  ........@.......
	defb 002h,002h,010h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,040h,040h,000h,0c0h	; c7d4  ............@@..
	defb 002h,000h,002h,0c0h,003h,000h,080h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h	; c7e4  ................
	defb 002h,010h,010h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,040h,000h,000h,0c0h	; c7f4  ............@...
	defb 000h,002h,002h,0c8h,018h,080h,080h,0c0h,038h,000h,000h,0ffh,000h,000h,000h,0c0h	; c804  ........8.......
	defb 002h,010h,000h,0c8h,000h,000h,060h,0c0h,000h,000h,0a0h,0c0h,040h,000h,008h,0c0h	; c814  ......`.....@...
	defb 000h,002h,000h,0c0h,000h,080h,000h,0c0h,000h,000h,040h,0c0h,000h,000h,000h,0c0h	; c824  ..........@.....
	defb 010h,000h,000h,0c0h,000h,007h,000h,0c0h,000h,001h,000h,0c0h,000h,000h,00ch,0c0h	; c834  ................
	defb 042h,020h,016h,0c0h,080h,000h,01eh,0c0h,000h,000h,016h,0c0h,000h,000h,01eh,0c0h	; c844  B ..............
	defb 010h,000h,016h,0c0h,000h,000h,05eh,0c0h,000h,020h,056h,0c0h,000h,000h,0feh,0c0h	; c854  ......^.. V.....
	defb 002h,000h,0d6h,0c0h,080h,001h,0deh,0c0h,000h,001h,09eh,0c0h,000h,011h,09eh,0c0h	; c864  ................
	defb 010h,000h,016h,0c0h,000h,000h,01eh,0c0h,000h,000h,01eh,0c0h,000h,040h,01eh,0c0h	; c874  .............@..
	defb 002h,000h,016h,0c0h,080h,000h,05eh,0c0h,000h,002h,016h,0c0h,000h,000h,01eh,0c0h	; c884  ......^.........
	defb 000h,060h,016h,0c0h,000h,0e0h,05eh,0c0h,080h,000h,05eh,0c8h,008h,000h,0feh,0c0h	; c894  .`....^...^.....
	defb 000h,000h,0cch,0ffh,000h,001h,0c0h,0c0h,040h,021h,080h,0c8h,000h,001h,080h,0c0h	; c8a4  ........@!......
	defb 000h,002h,010h,0c0h,000h,000h,000h,0c0h,080h,000h,000h,0c0h,008h,040h,000h,0c0h	; c8b4  .............@..
	defb 000h,000h,0c2h,0c0h,000h,000h,080h,0c0h,040h,000h,000h,0c0h,000h,000h,000h,0c0h	; c8c4  ........@.......
	defb 002h,002h,010h,0c0h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,040h,040h,000h,0c0h	; c8d4  ............@@..
	defb 002h,000h,002h,0c0h,003h,000h,080h,0c0h,000h,000h,000h,0c8h,000h,000h,000h,0c0h	; c8e4  ................
	defb 002h,010h,010h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh,040h,000h,000h,0ffh	; c8f4  ............@...
	defb 000h,002h,002h,0ffh,018h,080h,080h,0ffh,038h,000h,000h,0ffh,000h,000h,000h,0ffh	; c904  ........8.......
	defb 002h,010h,000h,000h,000h,000h,060h,000h,000h,000h,0a0h,002h,040h,000h,008h,010h	; c914  ......`.....@...
	defb 000h,002h,000h,000h,000h,080h,000h,000h,000h,000h,040h,000h,000h,000h,000h,000h	; c924  ..........@.....
	defb 002h,010h,000h,0ffh,000h,000h,000h,0ffh,000h,000h,011h,0ffh,040h,0c0h,001h,0ffh	; c934  ............@...
	defb 000h,0c2h,001h,0ffh,000h,080h,003h,0ffh,000h,000h,00bh,0ffh,000h,000h,003h,0ffh	; c944  ................
	defb 002h,010h,003h,040h,000h,000h,003h,020h,000h,000h,083h,004h,040h,000h,003h,000h	; c954  ...@... ....@...
	defb 000h,002h,003h,041h,000h,080h,003h,008h,000h,000h,022h,0ffh,000h,000h,001h,000h	; c964  ...A......".....
	defb 010h,010h,043h,021h,000h,000h,003h,08ah,000h,000h,003h,000h,000h,000h,003h,020h	; c974  ..C!........... 
	defb 002h,002h,003h,048h,080h,080h,003h,002h,000h,000h,002h,0ffh,000h,000h,025h,000h	; c984  ...H..........%.
	defb 010h,000h,003h,041h,000h,060h,003h,008h,000h,0e0h,00bh,000h,000h,008h,003h,044h	; c994  ...A.`.........D
	defb 002h,000h,003h,002h,080h,000h,003h,010h,000h,040h,082h,0ffh,000h,000h,001h,004h	; c9a4  .........@......
	defb 002h,010h,003h,041h,000h,000h,00bh,020h,000h,000h,003h,004h,040h,040h,083h,040h	; c9b4  ...A... ....@@.@
	defb 000h,0c2h,003h,008h,000h,080h,003h,002h,000h,000h,00ah,0ffh,000h,000h,001h,021h	; c9c4  ...............!
	defb 002h,010h,003h,008h,000h,000h,003h,042h,000h,000h,083h,000h,040h,000h,007h,044h	; c9d4  .......B....@..D
	defb 000h,002h,003h,001h,000h,080h,003h,010h,000h,000h,002h,0ffh,000h,000h,021h,000h	; c9e4  ..............!.
	defb 010h,010h,003h,084h,000h,000h,003h,020h,000h,000h,003h,080h,000h,000h,003h,008h	; c9f4  ....... ........
	defb 002h,002h,023h,041h,080h,080h,003h,004h,000h,000h,002h,0ffh,000h,000h,001h,001h	; ca04  ..#A............
	defb 010h,000h,003h,048h,000h,060h,0e3h,022h,000h,0a0h,063h,000h,000h,008h,003h,008h	; ca14  ...H.`."..c.....
	defb 002h,000h,003h,040h,080h,000h,003h,002h,000h,040h,00ah,0ffh,000h,000h,001h,008h	; ca24  ...@.....@......
	defb 002h,010h,003h,020h,000h,000h,003h,004h,000h,000h,083h,081h,040h,0c0h,003h,004h	; ca34  ... ........@...
	defb 000h,0c2h,003h,020h,000h,080h,003h,008h,000h,000h,022h,0ffh,000h,000h,001h,001h	; ca44  ... ......".....
	defb 002h,010h,043h,040h,000h,000h,003h,014h,000h,000h,003h,000h,040h,000h,003h,022h	; ca54  ..C@........@.."
	defb 000h,002h,003h,088h,000h,080h,003h,001h,000h,000h,002h,081h,000h,000h,005h,000h	; ca64  ................
	defb 010h,010h,003h,0ffh,000h,000h,003h,0ffh,000h,000h,00bh,0ffh,000h,000h,003h,0ffh	; ca74  ................
	defb 002h,002h,003h,0ffh,080h,080h,001h,0ffh,000h,000h,081h,0ffh,000h,000h,001h,0ffh	; ca84  ................
	defb 010h,000h,002h,000h,000h,060h,000h,000h,000h,0a0h,080h,004h,000h,008h,001h,000h	; ca94  .....`..........
	defb 002h,000h,000h,000h,080h,000h,000h,030h,000h,040h,008h,038h,000h,000h,000h,000h	; caa4  .......0.@.8....
	defb 0ffh,0ffh,0dfh,0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cab4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cac4  ................
	defb 080h,000h,00fh,0ffh,080h,000h,00fh,0ffh,080h,000h,00fh,080h,080h,000h,007h,080h	; cad4  ................
	defb 087h,0ffh,0ffh,09fh,086h,000h,00eh,09fh,087h,0c0h,00eh,09fh,087h,0ffh,0feh,09fh	; cae4  ................
	defb 087h,0dfh,0deh,09fh,087h,0d8h,0deh,09fh,087h,0d8h,0deh,080h,087h,0f8h,0dah,080h	; caf4  ................
	defb 087h,0f8h,0dah,0ffh,087h,0d8h,0dah,080h,087h,0dah,0dbh,0ffh,087h,0d8h,0dbh,0ffh	; cb04  ................
	defb 087h,0dfh,0dbh,000h,087h,0dfh,0dbh,0ffh,087h,0d8h,0dah,000h,087h,0dah,0dbh,0ffh	; cb14  ................
	defb 087h,0d8h,0dch,000h,087h,0d8h,0dfh,0ffh,087h,0d8h,0dch,000h,087h,0d8h,0cfh,0ffh	; cb24  ................
	defb 0ffh,0f0h,000h,000h,0ffh,0f0h,010h,000h,0ffh,0f0h,001h,000h,0ffh,0f0h,000h,002h	; cb34  ................
	defb 0ffh,0f8h,004h,000h,0ffh,0f8h,080h,000h,0ffh,0fah,000h,040h,0ffh,0f8h,000h,000h	; cb44  ...........@....
	defb 03fh,0fch,000h,008h,03fh,0fch,020h,000h,05fh,0fch,030h,000h,05fh,0fch,012h,000h	; cb54  ?...?. ._.0._...
	defb 05fh,0feh,000h,000h,06fh,0feh,000h,010h,06fh,0feh,040h,000h,06fh,0feh,000h,080h	; cb64  _...o...o.@.o...
	defb 077h,0ffh,000h,000h,077h,0ffh,000h,000h,077h,0ffh,000h,000h,06bh,0ffh,000h,002h	; cb74  w...w...w...k...
	defb 06bh,0ffh,084h,000h,06bh,0ffh,080h,000h,06dh,0ffh,088h,040h,06dh,0ffh,080h,0c0h	; cb84  k...k...m..@m...
	defb 06dh,0ffh,0c0h,000h,06eh,0ffh,0c0h,004h,06eh,0ffh,0c0h,000h,06eh,0ffh,0c0h,000h	; cb94  m...n...n...n...
	defb 06dh,07fh,0e8h,000h,06dh,07fh,0e0h,000h,06dh,07fh,0e0h,080h,06dh,0bfh,0e0h,000h	; cba4  m...m...m...m...
	defb 06dh,0bfh,0ffh,0e0h,06dh,0bfh,0ffh,0e0h,06dh,0dfh,0ffh,0e4h,06dh,0dfh,0ffh,0e0h	; cbb4  m...m...m...m...
	defb 06dh,0dfh,0ffh,0e0h,06dh,0afh,0ffh,0e2h,06dh,0afh,0ffh,0e0h,06dh,0afh,0ffh,0e0h	; cbc4  m...m...m...m...
	defb 06dh,080h,000h,0e0h,06dh,0bfh,0feh,0e0h,06dh,0bfh,0f6h,0e0h,06dh,0bfh,0feh,0e4h	; cbd4  m...m...m...m...
	defb 06dh,080h,000h,0e0h,06dh,0bfh,0feh,0e0h,06dh,0bfh,0feh,0e0h,06dh,0bfh,0f6h,0e0h	; cbe4  m...m...m...m...
	defb 06dh,0bfh,0feh,0e8h,06dh,080h,000h,0e0h,06dh,0bfh,0feh,0e0h,06dh,0bfh,0feh,0e1h	; cbf4  m...m...m...m...
	defb 06dh,0bfh,0f6h,0e0h,06dh,0bfh,0feh,0e0h,06dh,080h,000h,0e0h,06dh,0bfh,0feh,0e1h	; cc04  m...m...m...m...
	defb 06dh,0bfh,0feh,0e8h,06dh,0bfh,0f6h,0e0h,06dh,0bfh,0feh,0e0h,06dh,080h,000h,0e2h	; cc14  m...m...m...m...
	defb 06dh,0bfh,0feh,0e0h,06dh,0bfh,0feh,0e0h,06dh,0bfh,0f6h,0e0h,06dh,0bfh,0feh,0e1h	; cc24  m...m...m...m...
	defb 06dh,080h,000h,0ffh,06dh,0bfh,0feh,0ffh,06dh,0bfh,0feh,0ffh,06dh,0bfh,0f6h,0ffh	; cc34  m...m...m...m...
	defb 06dh,0bfh,0feh,0ffh,06dh,080h,000h,0ffh,06dh,0bfh,0feh,0ffh,06dh,0bfh,0feh,0ffh	; cc44  m...m...m...m...
	defb 06dh,0bfh,0f6h,0d1h,06dh,0bfh,0feh,0c0h,06dh,080h,000h,0c8h,06dh,0bfh,0feh,0e0h	; cc54  m...m...m...m...
	defb 06dh,0bfh,0feh,0e2h,06dh,0bfh,0f6h,0e0h,06dh,0bfh,0feh,0ffh,06dh,080h,000h,070h	; cc64  m...m...m...m..p
	defb 06dh,0bfh,0feh,074h,06dh,0bfh,0feh,078h,06dh,0bfh,0f6h,039h,06dh,0bfh,0feh,03ch	; cc74  m..tm..xm..9m..<
	defb 06dh,080h,000h,058h,06dh,0bfh,0feh,000h,06dh,0bfh,0feh,0ffh,06dh,0bfh,0f6h,021h	; cc84  m..Xm...m...m..!
	defb 06dh,0bfh,0feh,008h,06dh,080h,000h,000h,06dh,0bfh,0feh,042h,0adh,0bfh,0feh,000h	; cc94  m...m...m..B....
	defb 0adh,0bfh,0f6h,008h,0cdh,0bfh,0feh,020h,0cdh,080h,000h,0ffh,0cdh,0bfh,0feh,000h	; cca4  ....... ........
	defb 0edh,0bfh,0feh,004h,0edh,0bfh,0f6h,020h,0edh,0bfh,0feh,008h,00dh,080h,000h,000h	; ccb4  ....... ........
	defb 0f5h,0bfh,0feh,012h,0f5h,0bfh,0feh,000h,0f9h,0bfh,0f6h,0ffh,0f9h,0bfh,0feh,008h	; ccc4  ................
	defb 0d9h,080h,000h,000h,0fdh,0bfh,0feh,052h,0fdh,0bfh,0feh,000h,0fdh,0bfh,0f6h,048h	; ccd4  .......R.......H
	defb 001h,0bfh,0feh,002h,0feh,080h,000h,000h,0feh,0bfh,0feh,0ffh,0ffh,03fh,0feh,000h	; cce4  .............?..
	defb 0ffh,03fh,0f6h,020h,0fbh,03fh,0feh,028h,0ffh,080h,000h,001h,0ffh,0bfh,0feh,010h	; ccf4  .?. .?.(........
	defb 0ffh,0bfh,0feh,044h,000h,03fh,0f6h,000h,0ffh,0dfh,0feh,0ffh,0ffh,0c0h,000h,020h	; cd04  ...D.?......... 
	defb 0ffh,0eeh,0eeh,000h,0ffh,0e6h,0eeh,012h,0ffh,066h,0efh,040h,0ffh,0f6h,0e7h,004h	; cd14  .........f.@....
	defb 0ffh,0f6h,0e7h,011h,0ffh,0f6h,0e7h,080h,000h,002h,0ebh,0ffh,0ffh,0fah,0ebh,080h	; cd24  ................
	defb 0ffh,0fah,0ebh,0d4h,0ffh,0fch,0edh,0c0h,0ffh,0fch,0edh,0c8h,0ffh,0ech,0edh,0e0h	; cd34  ................
	defb 0ffh,0feh,0eeh,0e4h,0ffh,0feh,0eeh,0e1h,0ffh,0feh,0eeh,0ffh,000h,000h,0eeh,070h	; cd44  ...............p
	defb 0ffh,0ffh,06eh,074h,0ffh,0ffh,06eh,078h,0ffh,0ffh,0aeh,0b8h,0ffh,0ffh,0aeh,07ch	; cd54  ..nt..nx.......|
	defb 0ffh,0fdh,0aeh,019h,0ffh,0ffh,0ceh,000h,0ffh,0ffh,0ceh,0ffh,000h,000h,00eh,002h	; cd64  ................
	defb 0ffh,0ffh,0eeh,0f7h,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0efh,0beh,0ffh,0ffh,0ffh,0ffh	; cd74  ................
	defb 0ffh,0ffh,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cd84  ................
	defb 000h,000h,000h,000h,040h,000h,010h,000h,004h,004h,000h,008h,000h,000h,000h,080h	; cd94  ....@...........
	defb 000h,008h,000h,000h,002h,000h,020h,004h,040h,000h,001h,0c0h,000h,000h,001h,080h	; cda4  ...... .@.......
	defb 0ffh,000h,008h,040h,0ffh,000h,000h,000h,0ffh,088h,000h,000h,0ffh,080h,003h,002h	; cdb4  ...@............
	defb 0ffh,080h,043h,000h,0ffh,0c0h,001h,000h,0ffh,0d0h,000h,000h,0ffh,0c0h,000h,000h	; cdc4  ..C.............
	defb 002h,0c0h,008h,040h,004h,0c0h,000h,000h,020h,0c1h,000h,000h,000h,0c0h,000h,002h	; cdd4  ...@.... .......
	defb 082h,0c0h,040h,000h,010h,0c0h,001h,000h,0ffh,044h,000h,000h,000h,080h,000h,000h	; cde4  ..@......D......
	defb 084h,0c2h,008h,008h,051h,0c0h,000h,000h,000h,0c0h,000h,000h,004h,0c0h,000h,000h	; cdf4  ....Q...........
	defb 012h,0c0h,040h,040h,040h,0c0h,001h,001h,0ffh,040h,000h,000h,000h,0a4h,000h,000h	; ce04  ..@@@....@......
	defb 082h,0c0h,000h,008h,010h,0c0h,006h,000h,000h,0d0h,007h,000h,022h,0c0h,010h,000h	; ce14  ............"...
	defb 040h,0c0h,000h,040h,008h,0c0h,000h,001h,0ffh,041h,002h,000h,020h,080h,000h,000h	; ce24  @..@.....A.. ...
	defb 082h,0c0h,008h,040h,004h,0d0h,000h,000h,020h,0c0h,000h,000h,002h,0c1h,002h,002h	; ce34  ...@.... .......
	defb 010h,0c0h,043h,000h,040h,0c0h,001h,000h,0ffh,050h,000h,000h,084h,080h,000h,000h	; ce44  ..C.@....P......
	defb 010h,0c0h,008h,040h,042h,0c0h,000h,000h,000h,0c1h,000h,000h,022h,0e0h,000h,002h	; ce54  ...@B......."...
	defb 080h,0c0h,040h,000h,008h,0c0h,001h,000h,0ffh,040h,000h,000h,000h,084h,000h,000h	; ce64  ..@......@......
	defb 021h,0c0h,008h,008h,004h,0c0h,000h,000h,001h,0c0h,000h,000h,010h,0c0h,000h,000h	; ce74  !...............
	defb 082h,0c4h,040h,040h,020h,0c0h,001h,001h,0ffh,040h,000h,000h,080h,080h,000h,000h	; ce84  ..@@ ....@......
	defb 012h,0c0h,000h,008h,044h,0c7h,006h,000h,000h,0c6h,005h,000h,010h,0c0h,010h,000h	; ce94  ....D...........
	defb 002h,0c0h,000h,040h,040h,0c0h,000h,001h,0ffh,050h,002h,000h,010h,080h,000h,000h	; cea4  ...@@....P......
	defb 004h,0c0h,008h,040h,020h,0c0h,000h,000h,081h,0c1h,000h,000h,020h,0c0h,003h,002h	; ceb4  ...@ ....... ...
	defb 004h,0c0h,043h,000h,010h,0c0h,001h,000h,0ffh,044h,000h,000h,080h,080h,000h,000h	; cec4  ..C......D......
	defb 002h,0c2h,008h,040h,028h,0c0h,000h,000h,000h,0c0h,000h,000h,044h,0c0h,000h,002h	; ced4  ...@(.......D...
	defb 011h,0c0h,040h,000h,080h,0c0h,001h,000h,081h,040h,000h,000h,000h,0a0h,000h,000h	; cee4  ..@......@......
	defb 0ffh,0c0h,008h,008h,0ffh,0c0h,000h,000h,0ffh,0d0h,000h,000h,0ffh,0c0h,000h,000h	; cef4  ................
	defb 0ffh,0c0h,040h,040h,0ffh,080h,001h,001h,0ffh,081h,000h,000h,0ffh,080h,000h,000h	; cf04  ..@@............
	defb 000h,040h,000h,008h,000h,000h,006h,000h,020h,001h,005h,000h,000h,080h,010h,000h	; cf14  .@...... .......
	defb 000h,000h,000h,040h,00ch,000h,000h,001h,01ch,010h,002h,000h,000h,000h,000h,000h	; cf24  ...@............
	defb 0ffh,0feh,000h,000h,0ffh,0ffh,000h,080h,0ffh,0ffh,080h,004h,0ffh,0ffh,0c0h,020h	; cf34  ............... 
	defb 0ffh,0ffh,0e0h,060h,0ffh,0ffh,0f2h,070h,0ffh,0ffh,0f8h,020h,09fh,0ffh,0fch,000h	; cf44  ...`...p... ....
	defb 0e7h,0ffh,0fch,008h,0f9h,0ffh,0f8h,000h,0feh,07fh,0f8h,000h,0ffh,09fh,0fch,080h	; cf54  ................
	defb 0ffh,0e7h,0fch,000h,0ffh,0fbh,0fch,004h,07fh,0fbh,0feh,000h,09fh,0fbh,0feh,000h	; cf64  ................
	defb 0e7h,0ebh,0feh,000h,0f9h,0fbh,0ffh,042h,0feh,07bh,0ffh,000h,0ffh,09bh,0ffh,000h	; cf74  .......B.{......
	defb 0ffh,0e3h,0ffh,008h,0ffh,0fbh,0ffh,080h,07fh,0fbh,0ffh,080h,09fh,0f9h,0ffh,080h	; cf84  ................
	defb 0e7h,0e9h,0ffh,0ffh,0f9h,0fah,0ffh,0ffh,0feh,07ah,0ffh,0ffh,0ffh,09ah,0ffh,0ffh	; cf94  .........z......
	defb 0ffh,0e3h,07fh,0ffh,0ffh,0fbh,07fh,0ffh,07fh,0fbh,07fh,0ffh,09fh,0fbh,0ffh,0ffh	; cfa4  ................
	defb 0e7h,0ebh,081h,003h,0f9h,0fbh,081h,013h,0feh,07bh,081h,003h,0ffh,09bh,081h,003h	; cfb4  .........{......
	defb 0ffh,0e3h,081h,003h,0ffh,0fbh,081h,003h,07fh,0fbh,081h,003h,09fh,0fbh,081h,003h	; cfc4  ................
	defb 0e7h,0ebh,081h,003h,0f9h,0fbh,081h,003h,0feh,07bh,081h,003h,0ffh,09bh,081h,003h	; cfd4  .........{......
	defb 0ffh,0e3h,081h,003h,0ffh,0fbh,081h,003h,07fh,0fbh,081h,003h,09fh,0fbh,081h,003h	; cfe4  ................
	defb 0e7h,0ebh,081h,003h,0f9h,0fbh,081h,003h,0feh,07bh,091h,003h,0ffh,09bh,081h,003h	; cff4  .........{......
	defb 0ffh,0e3h,0ffh,003h,0ffh,0fbh,081h,003h,07fh,0fbh,091h,003h,09fh,0fbh,081h,003h	; d004  ................
	defb 0e7h,0ebh,081h,003h,0f9h,0fbh,081h,003h,0feh,07bh,081h,003h,0ffh,09bh,081h,003h	; d014  .........{......
	defb 0ffh,0e3h,081h,003h,0ffh,0fbh,081h,013h,07fh,0fbh,081h,003h,09fh,0fbh,081h,0ffh	; d024  ................
	defb 0e7h,0ebh,081h,003h,0fch,0fbh,081h,013h,001h,07bh,081h,003h,01fh,01bh,081h,003h	; d034  .........{......
	defb 01dh,063h,081h,003h,00fh,07bh,081h,003h,000h,0bfh,081h,003h,00fh,0bfh,081h,003h	; d044  .c...{..........
	defb 00eh,0bfh,081h,003h,007h,0bfh,091h,003h,000h,05fh,081h,003h,007h,0dfh,0ffh,003h	; d054  ........._......
	defb 003h,05fh,081h,003h,0ffh,0dfh,091h,003h,000h,02fh,081h,003h,0ffh,0efh,081h,003h	; d064  ._......./......
	defb 0ffh,0afh,081h,003h,0ffh,0efh,081h,003h,000h,017h,081h,003h,0ffh,0f7h,081h,003h	; d074  ................
	defb 0ffh,0d7h,081h,003h,0ffh,0f7h,081h,003h,000h,00bh,091h,013h,0ffh,0fbh,081h,003h	; d084  ................
	defb 0ffh,0ebh,0ffh,0ffh,0ffh,0fbh,0ffh,0ffh,000h,007h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d094  ................
	defb 0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d0a4  ................
	defb 087h,0d8h,0c6h,031h,087h,0d8h,0d6h,035h,087h,0d8h,0c6h,031h,087h,0f8h,0feh,03fh	; d0b4  ...1...5...1...?
	defb 087h,0f8h,0feh,03fh,087h,0d8h,0c6h,031h,087h,0dah,0d6h,0b5h,087h,0d8h,0c6h,031h	; d0c4  ...?...1.......1
	defb 087h,0dfh,0c7h,0f1h,087h,0dfh,0c7h,0f1h,087h,0d8h,0c6h,031h,087h,0dah,0c6h,0b1h	; d0d4  ...........1....
	defb 087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h	; d0e4  ...1...1...1...1
	defb 087h,0d8h,0c6h,031h,087h,0d8h,0d6h,035h,087h,0d8h,0c6h,031h,087h,0f8h,0feh,03fh	; d0f4  ...1...5...1...?
	defb 087h,0f8h,0feh,03fh,087h,0d8h,0c6h,031h,087h,0dah,0d6h,0b5h,087h,0d8h,0c6h,031h	; d104  ...?...1.......1
	defb 087h,0dfh,0c7h,0f1h,087h,0dfh,0c7h,0f1h,087h,0d8h,0c6h,031h,087h,0dah,0c6h,0b1h	; d114  ...........1....
	defb 087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h	; d124  ...1...1...1...1
	defb 0c1h,07fh,0f5h,054h,0c3h,07fh,0f5h,054h,0c3h,07fh,0f5h,05ah,0c3h,07fh,0f5h,05ah	; d134  ...T...T...Z...Z
	defb 0c6h,07fh,0f5h,05ah,0c6h,07fh,0f5h,056h,0c6h,07fh,0f5h,056h,0cch,000h,005h,056h	; d144  ...Z...V...V...V
	defb 0cch,07fh,0f5h,066h,0dch,07fh,0f5h,066h,0d8h,07fh,0f5h,066h,0d8h,07fh,0f5h,056h	; d154  ...f...f...f...V
	defb 0c0h,07fh,0f5h,056h,0ffh,07fh,0f5h,056h,0c0h,07fh,0f5h,0b6h,0c8h,000h,005h,0b6h	; d164  ...V...V........
	defb 0c0h,07fh,0f5h,0b6h,0c0h,07fh,0f5h,036h,0c0h,07fh,0f5h,036h,0c0h,07fh,0f5h,036h	; d174  .......6...6...6
	defb 0c0h,07fh,0f6h,0b6h,0c0h,07fh,0f6h,0b6h,0c8h,07fh,0f6h,0b6h,0c0h,000h,005h,0b6h	; d184  ................
	defb 0ffh,07fh,0f5h,0b6h,0ffh,07fh,0f5h,0b6h,0ffh,07fh,0f9h,0b6h,0ffh,07fh,0f9h,0b6h	; d194  ................
	defb 0ffh,07fh,0f9h,0b6h,0ffh,07fh,0f5h,0b6h,0ffh,07fh,0e5h,0b6h,0ffh,000h,015h,0b6h	; d1a4  ................
	defb 02bh,07fh,0f5h,055h,003h,07fh,0f5h,055h,013h,07fh,0f5h,055h,007h,07fh,0f5h,055h	; d1b4  +..U...U...U...U
	defb 027h,07fh,0f5h,055h,007h,07fh,0f5h,055h,0feh,07fh,0f5h,055h,00eh,000h,005h,055h	; d1c4  '..U...U...U...U
	defb 02eh,07fh,0f5h,055h,01ch,07fh,0f5h,055h,01dh,07fh,0f5h,055h,03eh,07fh,0f5h,055h	; d1d4  ...U...U...U>..U
	defb 018h,07fh,0f5h,055h,000h,07fh,0f5h,055h,0ffh,07fh,0f5h,055h,040h,000h,005h,055h	; d1e4  ...U...U...U@..U
	defb 0ffh,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c8h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; d1f4  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,000h,005h,055h	; d204  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h	; d214  ...U...U...U...U
	defb 0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,07fh,0f5h,055h,0c0h,000h,005h,055h	; d224  ...U...U...U...U
	defb 087h,0d8h,0c6h,031h,087h,0d8h,0d6h,035h,087h,0d8h,0c6h,031h,087h,0f8h,0feh,03fh	; d234  ...1...5...1...?
	defb 087h,0f8h,0feh,03fh,087h,0d8h,0c6h,031h,087h,0dah,0d6h,0b5h,087h,0d8h,0c6h,031h	; d244  ...?...1.......1
	defb 087h,0dfh,0c7h,0f1h,087h,0dfh,0c7h,0f1h,087h,0d8h,0c6h,031h,087h,0dah,0c6h,0b1h	; d254  ...........1....
	defb 087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h,087h,0d8h,0c6h,031h	; d264  ...1...1...1...1
	defb 087h,0dfh,0c7h,0f1h,087h,0ffh,0ffh,0ffh,087h,0ffh,0ffh,0ffh,087h,0ffh,0ffh,0ffh	; d274  ................
	defb 080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h,000h	; d284  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d294  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d2a4  ................
	defb 0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh	; d2b4  ................
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d2c4  ................
	defb 004h,000h,023h,0fch,0fdh,0ffh,03fh,0fch,0f9h,0fdh,07fh,0fah,0fbh,0f9h,07fh,0fah	; d2d4  ..#...?.........
	defb 0fbh,0fah,07fh,0fah,0f3h,0fah,0ffh,0f6h,017h,0f2h,08fh,0f6h,0f7h,0f4h,0ffh,0f6h	; d2e4  ................
	defb 0e7h,0f5h,0ffh,0eeh,0efh,0e5h,0ffh,0eeh,0ech,009h,0ffh,0eeh,0cfh,0fbh,0ffh,0d6h	; d2f4  ................
	defb 040h,002h,0ffh,0d6h,0ffh,0ffh,0ffh,0d6h,0ffh,0ffh,0ffh,0b6h,0feh,0ffh,0ffh,0b6h	; d304  @...............
	defb 0ffh,0ffh,0ffh,0b6h,0ffh,0ffh,0ffh,076h,000h,000h,0ffh,076h,0ffh,0ffh,0ffh,076h	; d314  .......v...v...v
	defb 0ffh,0ffh,0feh,0b6h,0fbh,0ffh,0feh,0b6h,0ffh,0ffh,0feh,0b6h,0ffh,0ffh,0fdh,0b6h	; d324  ................
	defb 02ah,0afh,0feh,083h,02ah,0afh,0feh,0c3h,05ah,0afh,0feh,0c3h,05ah,0afh,0feh,0c3h	; d334  *...*...Z...Z...
	defb 05ah,0afh,0feh,063h,06ah,0afh,0feh,063h,06ah,0afh,0feh,023h,06ah,0a0h,000h,033h	; d344  Z..cj..cj..#j..3
	defb 066h,0afh,0feh,033h,066h,0afh,0feh,03bh,066h,0afh,0feh,01bh,06ah,0afh,0feh,01bh	; d354  f..3f..;f...j...
	defb 06ah,0afh,0feh,003h,06ah,0afh,0feh,0ffh,06dh,0afh,0feh,003h,06dh,0a0h,000h,013h	; d364  j...j...m...m...
	defb 06dh,0afh,0feh,003h,06ch,0afh,0feh,003h,06ch,0afh,0feh,003h,06ch,0afh,0feh,003h	; d374  m...l...l...l...
	defb 06dh,06fh,0feh,003h,06dh,06fh,0feh,003h,06dh,06fh,0feh,013h,06dh,0a0h,000h,003h	; d384  mo..mo..mo..m...
	defb 06dh,0afh,0feh,0ffh,06dh,0afh,0feh,0ffh,06dh,09fh,0feh,0ffh,06dh,09fh,0feh,0ffh	; d394  m...m...m...m...
	defb 06dh,09fh,0feh,0ffh,06dh,0afh,0feh,0ffh,06dh,0a7h,0feh,0ffh,06dh,0a8h,000h,0ffh	; d3a4  m...m...m...m...
	defb 0aah,0afh,0feh,0d4h,0aah,0afh,0feh,0c0h,0aah,0afh,0feh,0c8h,0aah,0afh,0feh,0e0h	; d3b4  ................
	defb 0aah,0afh,0feh,0e4h,0aah,0afh,0feh,0e0h,0aah,0afh,0feh,0ffh,0aah,0a0h,000h,070h	; d3c4  ...............p
	defb 0aah,0afh,0feh,074h,0aah,0afh,0feh,078h,0aah,0afh,0feh,0b8h,0aah,0afh,0feh,07ch	; d3d4  ...t...x.......|
	defb 0aah,0afh,0feh,018h,0aah,0afh,0feh,000h,0aah,0afh,0feh,0ffh,0aah,0a0h,000h,002h	; d3e4  ................
	defb 0aah,0afh,0feh,0ffh,0aah,0afh,0feh,003h,0aah,0afh,0feh,013h,0aah,0afh,0feh,003h	; d3f4  ................
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0a0h,000h,003h	; d404  ................
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d414  ................
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0a0h,000h,003h	; d424  ................
	defb 000h,0ffh,0fdh,0b6h,0ffh,0ffh,0fdh,0b6h,0ffh,0ffh,0fbh,0b6h,0efh,0ffh,0fbh,0b6h	; d434  ................
	defb 0ffh,0ffh,0fbh,0b6h,0ffh,0ffh,0f5h,0b6h,007h,0ffh,0f5h,0b6h,0ffh,0ffh,0f5h,0b6h	; d444  ................
	defb 0ffh,000h,001h,0b6h,0bfh,07fh,0fdh,0b6h,0ffh,06fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h	; d454  .........o......
	defb 007h,000h,001h,0b6h,0ffh,07fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h,07fh,06fh,0fdh,0b6h	; d464  .............o..
	defb 0ffh,07fh,0fdh,0b6h,0ffh,000h,001h,0b6h,0ffh,07fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h	; d474  ................
	defb 0ffh,06fh,0fdh,0b6h,0ffh,07fh,0fdh,0b6h,0ffh,000h,001h,0b6h,0ffh,07fh,0fdh,0b6h	; d484  .o..............
	defb 017h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h,007h,07fh,0fdh,0b6h,047h,000h,001h,0b6h	; d494  .....o......G...
	defb 007h,07fh,0fdh,0b6h,007h,07fh,0fdh,0b6h,007h,06fh,0fdh,0b6h,087h,07fh,0fdh,0b6h	; d4a4  .........o......
	defb 0ffh,0fch,000h,000h,0ffh,0fch,010h,000h,0ffh,0fch,000h,010h,0ffh,0fch,004h,000h	; d4b4  ................
	defb 0ffh,0feh,000h,000h,0ffh,0feh,000h,000h,0ffh,0feh,040h,004h,0ffh,0feh,00fh,010h	; d4c4  ..........@.....
	defb 007h,0ffh,00eh,008h,0b7h,0ffh,000h,000h,0b7h,0ffh,000h,000h,0abh,0ffh,010h,000h	; d4d4  ................
	defb 0abh,0ffh,080h,000h,0abh,0ffh,080h,000h,0adh,0ffh,080h,018h,0adh,0ffh,080h,08ch	; d4e4  ................
	defb 0adh,0ffh,0c0h,000h,0aah,0ffh,0c0h,000h,0aah,0ffh,0c0h,000h,0aah,0ffh,0c2h,004h	; d4f4  ................
	defb 0abh,07fh,0e0h,000h,0abh,07fh,0e0h,000h,0abh,07fh,0e1h,000h,0aah,0bfh,0e0h,000h	; d504  ................
	defb 0aah,0bfh,0ffh,0e8h,0aah,0bfh,0ffh,0e0h,0aah,0dfh,0ffh,0e0h,0aah,0dfh,0ffh,0e0h	; d514  ................
	defb 0aah,0dfh,0ffh,0e3h,0aah,0afh,0ffh,0e0h,0aah,0afh,0ffh,0e0h,0aah,0afh,0ffh,0e1h	; d524  ................
	defb 0aah,0a8h,000h,0e0h,0aah,0afh,0feh,0e0h,0aah,0afh,0feh,0e0h,0aah,0afh,0feh,0e4h	; d534  ................
	defb 0aah,0afh,0feh,0e0h,0aah,0afh,0feh,0e0h,0aah,0afh,0feh,0e0h,0aah,0afh,0feh,0e0h	; d544  ................
	defb 0aah,0a0h,000h,0ffh,0aah,0afh,0feh,0ffh,0aah,0afh,0feh,0ffh,0aah,0afh,0feh,0ffh	; d554  ................
	defb 0aah,0afh,0feh,0ffh,0aah,0afh,0feh,0ffh,0aah,0afh,0feh,0ffh,0aah,0afh,0feh,0ffh	; d564  ................
	defb 0aah,0a0h,000h,003h,0aah,0afh,0feh,013h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d574  ................
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d584  ................
	defb 0aah,0a0h,000h,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d594  ................
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d5a4  ................
	defb 0aah,0a0h,000h,083h,0aah,0afh,0feh,0c3h,0aah,0afh,0feh,0c3h,0aah,0afh,0feh,0c3h	; d5b4  ................
	defb 0aah,0afh,0feh,0e3h,0aah,0afh,0feh,063h,0aah,0afh,0feh,063h,0aah,0afh,0feh,033h	; d5c4  .......c...c...3
	defb 0aah,0a0h,000h,033h,0aah,0afh,0feh,03bh,0aah,0afh,0feh,01bh,0aah,0afh,0feh,01bh	; d5d4  ...3...;........
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,0ffh,0aah,0afh,0feh,003h,0aah,0afh,0feh,013h	; d5e4  ................
	defb 0aah,0a0h,000h,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d5f4  ................
	defb 0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d604  ................
	defb 0aah,0a0h,000h,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d614  ................
	defb 06ah,0afh,0feh,003h,06ah,0afh,0feh,003h,06ah,0afh,0feh,003h,0aah,0afh,0feh,003h	; d624  j...j...j.......
	defb 0aah,0a0h,000h,003h,0aah,0afh,0feh,003h,05ah,0afh,0feh,003h,0dah,0afh,0feh,003h	; d634  ........Z.......
	defb 0dah,0afh,0feh,003h,0eah,0afh,0feh,003h,0eah,0afh,0feh,003h,0eah,0afh,0feh,013h	; d644  ................
	defb 016h,0a0h,000h,003h,0f6h,0afh,0feh,003h,0f6h,0afh,0feh,0ffh,0bah,0afh,0feh,003h	; d654  ................
	defb 0fah,0afh,0feh,013h,0fah,0afh,0feh,003h,005h,0afh,0feh,003h,0fdh,0afh,0feh,003h	; d664  ................
	defb 0fdh,0a0h,000h,003h,0eeh,0afh,0feh,003h,0feh,0afh,0feh,003h,0feh,0afh,0feh,003h	; d674  ................
	defb 001h,06fh,0feh,003h,0ffh,06fh,0feh,003h,0ffh,06fh,0feh,003h,0fbh,0afh,0feh,003h	; d684  .o...o...o......
	defb 0ffh,0a0h,000h,083h,0ffh,0afh,0feh,083h,000h,05fh,0feh,0c3h,0ffh,0dfh,0feh,0c3h	; d694  ........._......
	defb 0ffh,0dfh,0feh,0c3h,0feh,0efh,0feh,0e3h,0ffh,0e7h,0feh,063h,0ffh,0efh,0feh,063h	; d6a4  ...........c...c
	defb 000h,016h,0c1h,0b3h,0ffh,0f6h,0c1h,0b3h,0ffh,0f6h,0c9h,0bbh,0ffh,0bah,0c1h,09bh	; d6b4  ................
	defb 0ffh,0fah,0ffh,09bh,0ffh,0fah,0c1h,083h,000h,005h,0c9h,083h,0ffh,0fdh,0c1h,083h	; d6c4  ................
	defb 0ffh,0fdh,0c1h,083h,0ffh,0eeh,0c1h,083h,0ffh,0feh,0c1h,083h,0ffh,0feh,0c1h,083h	; d6d4  ................
	defb 000h,000h,0c1h,083h,0ffh,0ffh,041h,083h,0ffh,0ffh,049h,093h,07fh,0fbh,041h,083h	; d6e4  ......A...I...A.
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d6f4  ................
	defb 0dfh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d704  ................
	defb 000h,000h,000h,000h,000h,010h,002h,000h,004h,002h,080h,008h,040h,000h,000h,000h	; d714  ............@...
	defb 000h,040h,000h,000h,000h,000h,081h,002h,010h,008h,008h,070h,000h,000h,000h,030h	; d724  .@.........p...0
	defb 000h,008h,040h,000h,001h,000h,000h,000h,000h,000h,000h,001h,080h,003h,002h,010h	; d734  ..@.............
	defb 000h,043h,000h,000h,000h,001h,000h,000h,002h,000h,000h,002h,020h,000h,000h,000h	; d744  .C.......... ...
	defb 0ffh,008h,040h,040h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh,000h,002h,002h	; d754  ..@@............
	defb 0ffh,040h,000h,040h,0ffh,001h,000h,0c0h,0ffh,000h,000h,000h,0ffh,000h,000h,000h	; d764  .@.@............
	defb 003h,008h,008h,040h,013h,000h,000h,000h,003h,000h,000h,000h,003h,000h,000h,002h	; d774  ...@............
	defb 003h,040h,040h,000h,003h,001h,001h,018h,003h,000h,000h,01ch,003h,000h,000h,000h	; d784  .@@.............
	defb 003h,000h,008h,040h,003h,006h,000h,000h,003h,005h,000h,000h,003h,010h,000h,002h	; d794  ...@............
	defb 003h,000h,040h,000h,003h,000h,001h,000h,003h,002h,000h,000h,003h,000h,000h,000h	; d7a4  ..@.............
	defb 003h,008h,040h,000h,003h,000h,000h,000h,003h,000h,000h,001h,003h,003h,002h,010h	; d7b4  ..@.............
	defb 003h,043h,000h,000h,003h,001h,000h,000h,003h,000h,000h,002h,003h,000h,000h,000h	; d7c4  .C..............
	defb 003h,008h,040h,040h,003h,000h,000h,000h,003h,000h,000h,000h,003h,000h,002h,002h	; d7d4  ..@@............
	defb 003h,040h,000h,040h,003h,001h,000h,0c0h,003h,000h,000h,000h,003h,000h,000h,000h	; d7e4  .@.@............
	defb 003h,008h,008h,040h,003h,000h,000h,000h,003h,000h,000h,000h,003h,000h,000h,002h	; d7f4  ...@............
	defb 013h,040h,040h,000h,003h,001h,001h,018h,0ffh,000h,000h,01ch,003h,000h,000h,000h	; d804  .@@.............
	defb 013h,000h,008h,040h,003h,006h,000h,000h,003h,005h,000h,000h,003h,010h,000h,002h	; d814  ...@............
	defb 003h,000h,040h,000h,003h,000h,001h,000h,003h,002h,000h,000h,003h,000h,000h,000h	; d824  ..@.............
	defb 003h,000h,000h,008h,003h,000h,0e0h,000h,003h,000h,080h,000h,003h,030h,000h,000h	; d834  .............0..
	defb 003h,068h,004h,042h,003h,078h,000h,001h,003h,068h,000h,000h,003h,078h,000h,000h	; d844  .h.B.x...h...x..
	defb 003h,068h,000h,008h,003h,07ah,000h,000h,003h,06ah,004h,000h,003h,07fh,000h,000h	; d854  .h...z...j......
	defb 003h,06bh,000h,040h,003h,07bh,080h,001h,003h,079h,080h,000h,003h,079h,088h,000h	; d864  .k.@.{...y...y..
	defb 003h,068h,000h,008h,003h,078h,000h,000h,003h,078h,000h,000h,003h,078h,002h,000h	; d874  .h...x...x...x..
	defb 003h,068h,000h,040h,003h,07ah,000h,001h,003h,068h,040h,000h,003h,078h,000h,000h	; d884  .h.@.z...h@..x..
	defb 003h,068h,006h,000h,003h,07ah,007h,000h,013h,07ah,000h,001h,003h,07fh,000h,010h	; d894  .h...z...z......
	defb 0ffh,033h,000h,000h,003h,003h,080h,000h,013h,001h,084h,002h,003h,001h,080h,000h	; d8a4  .3..............
	defb 003h,008h,040h,000h,003h,000h,000h,000h,003h,000h,000h,001h,003h,000h,002h,010h	; d8b4  ..@.............
	defb 003h,043h,000h,000h,003h,001h,000h,000h,003h,000h,000h,002h,003h,000h,000h,000h	; d8c4  .C..............
	defb 003h,008h,040h,040h,003h,000h,000h,000h,003h,000h,000h,000h,003h,000h,002h,002h	; d8d4  ..@@............
	defb 003h,040h,000h,040h,003h,001h,000h,0c0h,013h,000h,000h,000h,003h,000h,000h,000h	; d8e4  .@.@............
	defb 0ffh,008h,008h,040h,0ffh,000h,000h,000h,0ffh,000h,000h,000h,0ffh,000h,000h,002h	; d8f4  ...@............
	defb 0ffh,040h,040h,000h,0ffh,001h,001h,018h,0ffh,000h,000h,01ch,0ffh,000h,000h,000h	; d904  .@@.............
	defb 000h,000h,008h,040h,000h,006h,000h,000h,040h,005h,000h,000h,008h,010h,000h,002h	; d914  ...@....@.......
	defb 000h,000h,040h,000h,000h,000h,001h,000h,000h,002h,000h,000h,000h,000h,000h,000h	; d924  ..@.............
	defb 0ffh,0ffh,0ffh,008h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh,090h	; d934  ................
	defb 0ffh,0ffh,0ffh,084h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0c2h	; d944  ................
	defb 088h,088h,0c1h,0e0h,0aah,0aah,0f9h,0e0h,088h,088h,0bah,0e0h,088h,088h,0bah,0e8h	; d954  ................
	defb 088h,088h,0d2h,0e0h,088h,088h,0dch,0e0h,088h,088h,0e8h,0e6h,0aah,0aah,0afh,0e2h	; d964  ................
	defb 088h,088h,0b7h,0e0h,0ffh,0ffh,0d7h,080h,0c0h,001h,0dfh,080h,0e0h,01eh,02fh,080h	; d974  ............../.
	defb 0e1h,0e0h,02fh,088h,0feh,001h,0d7h,080h,0f0h,01eh,017h,080h,0f9h,0e0h,00fh,082h	; d984  ../.............
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,040h,0ffh,0ffh,0ffh,060h,0ffh,0ffh,0ffh,000h	; d994  .......@...`....
	defb 0ffh,0ffh,0ffh,008h,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,020h	; d9a4  ............... 
	defb 010h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,009h,0ffh,0ffh,0ffh	; d9b4  ................
	defb 021h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,043h,0ffh,0ffh,0ffh	; d9c4  !...........C...
	defb 007h,083h,011h,011h,007h,09fh,055h,055h,007h,05dh,011h,011h,017h,05dh,011h,011h	; d9d4  ......UU.]...]..
	defb 007h,04bh,011h,011h,007h,03bh,011h,011h,067h,017h,011h,011h,047h,0f5h,055h,055h	; d9e4  .K...;..g...G.UU
	defb 007h,0edh,011h,011h,001h,0ebh,0ffh,0ffh,001h,0fbh,080h,003h,001h,0f4h,078h,007h	; d9f4  ..............x.
	defb 011h,0f4h,007h,087h,001h,0ebh,080h,07fh,001h,0e8h,078h,00fh,041h,0f0h,007h,09fh	; da04  ..........x.A...
	defb 000h,0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,006h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; da14  ................
	defb 010h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,004h,0ffh,0ffh,0ffh	; da24  ................

; ----------------------------------------------------------------------
; DATOS colores_de_las_losetas: Dieciseis de cada una, al estilo del Spectrum
;   0xda34..0xde34  (1024 bytes)
DATA_colores_de_las_losetas:
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da34  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da44  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da54  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; da64  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h	; da74  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h	; da84  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,008h	; da94  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,008h,008h,008h	; daa4  ................
	defb 010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; dab4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h	; dac4  ................
	defb 008h,008h,010h,010h,008h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; dad4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,050h,050h,008h,008h,050h,050h	; dae4  .......P..PP..PP
	defb 008h,050h,050h,050h,008h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; daf4  .PPP.PPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; db04  XPPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; db14  XPPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,008h,008h,008h,008h	; db24  XPPPXPPPXPPP....
	defb 008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,050h,050h	; db34  .......P...P..PP
	defb 008h,008h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h	; db44  ..PP.PPP.PPP.PPP
	defb 008h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; db54  .PPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; db64  XPPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,008h,008h,008h,008h	; db74  XPPPXPPPXPPP....
	defb 008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h	; db84  .......P...P...P
	defb 008h,008h,050h,050h,008h,008h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h	; db94  ..PP..PP.PPP.PPP
	defb 008h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; dba4  .PPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; dbb4  XPPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,008h,008h,008h,008h	; dbc4  XPPPXPPPXPPP....
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h	; dbd4  ...........P...P
	defb 008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h	; dbe4  ...P...P...P...P
	defb 008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h	; dbf4  ...P...P...P...P
	defb 008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,008h	; dc04  ...P...P...P....
	defb 008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h	; dc14  .......P...P...P
	defb 008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h	; dc24  ...P...P...P...P
	defb 008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,008h	; dc34  ...P...P...P....
	defb 008h,058h,058h,058h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dc44  .XXXPPPPPPPPPPPP
	defb 008h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,050h,008h,008h	; dc54  ....P...P...PP..
	defb 050h,050h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h	; dc64  PP..PPP.PPP.PPP.
	defb 050h,050h,050h,008h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h	; dc74  PPP.PPPXPPPXPPPX
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h	; dc84  PPPXPPPXPPPXPPPX
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,008h,008h,008h,008h	; dc94  PPPXPPPXPPPX....
	defb 008h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h	; dca4  ....P...P...P...
	defb 050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h	; dcb4  P...P...P...P...
	defb 050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,008h,008h,008h,008h	; dcc4  P...P...P.......
	defb 008h,008h,008h,008h,050h,050h,008h,008h,050h,050h,008h,008h,050h,050h,050h,008h	; dcd4  ....PP..PP..PPP.
	defb 050h,050h,058h,058h,050h,050h,058h,058h,050h,050h,058h,058h,050h,050h,058h,058h	; dce4  PPXXPPXXPPXXPPXX
	defb 050h,050h,058h,058h,050h,050h,058h,058h,050h,050h,058h,058h,050h,050h,058h,058h	; dcf4  PPXXPPXXPPXXPPXX
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd04  PPPPPPPPPPPPPPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; dd14  XPPPXPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; dd24  XPPPXPPPXPPPXPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd34  PPPPPPPPPPPPPPPP
	defb 058h,058h,058h,058h,058h,058h,058h,050h,058h,058h,058h,050h,058h,058h,050h,050h	; dd44  XXXXXXXPXXXPXXPP
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h	; dd54  PPPXPPPXPPPXPPPX
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h	; dd64  PPPXPPPXPPPXPPPX
	defb 058h,058h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,008h,050h,050h,050h	; dd74  XXPPXPPPXPPP.PPP
	defb 008h,008h,008h,008h,050h,008h,008h,008h,050h,050h,008h,008h,050h,050h,008h,008h	; dd84  ....P...PP..PP..
	defb 050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,058h,050h,050h,050h,058h	; dd94  PPP.PPP.PPPXPPPX
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h	; dda4  PPPXPPPXPPPXPPPX
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h	; ddb4  PPPXPPPXPPPXPPPX
	defb 050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,008h,008h,008h,008h	; ddc4  PPPXPPPXPPPX....
	defb 008h,008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h	; ddd4  ........P...P...
	defb 050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h	; dde4  P...P...P...P...
	defb 050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h	; ddf4  P...P...P...P...
	defb 050h,008h,008h,008h,050h,008h,008h,008h,050h,008h,008h,008h,008h,008h,008h,008h	; de04  P...P...P.......
	defb 008h,008h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h	; de14  ....PPP.PPP.PPP.
	defb 008h,008h,008h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h	; de24  .....PPP.PPP.PPP

; ----------------------------------------------------------------------
; DATOS mapa: Empieza por el 255 que para el avance. Cinco losetas por fila y
;   dos bytes por loseta: cual es y con que colores; se lee del final al
;   principio
;   0xde34..0xe2e5  (1201 bytes)
DATA_mapa:
	defb 0ffh,006h,066h,001h,02eh,001h,02eh,001h,02eh,010h,0eeh,005h,026h,001h,02eh,001h	; de34  ..f.........&...
	defb 02eh,001h,02eh,011h,0eeh,00ah,034h,002h,0d6h,001h,02eh,00bh,0beh,021h,076h,001h	; de44  ......4......!v.
	defb 036h,001h,02eh,001h,02eh,00ch,0beh,02dh,076h,007h,066h,001h,02eh,001h,02eh,00dh	; de54  6......-v.f.....
	defb 0beh,030h,076h,006h,066h,001h,02eh,001h,02eh,00eh,0beh,031h,0eeh,00ah,074h,002h	; de64  .0v.f......1..t.
	defb 0d6h,001h,02eh,00fh,0beh,034h,0eeh,007h,066h,001h,02eh,001h,02eh,01eh,07eh,012h	; de74  .....4..f.....~.
	defb 0eeh,008h,066h,007h,066h,001h,02eh,01fh,07eh,013h,0eeh,002h,0e4h,005h,066h,001h	; de84  ..f.f...~.....f.
	defb 02eh,020h,07eh,014h,0eeh,002h,0e4h,006h,066h,001h,02eh,009h,066h,003h,0e6h,002h	; de94  . ~.....f...f...
	defb 0e4h,008h,066h,007h,026h,008h,074h,007h,074h,003h,074h,004h,034h,00ah,034h,009h	; dea4  ..f.&.t.t.t.4.4.
	defb 066h,00ah,066h,007h,02eh,001h,036h,002h,0d6h,005h,074h,001h,024h,005h,02eh,001h	; deb4  f.f...6...t.$...
	defb 02eh,009h,026h,00ah,066h,002h,024h,00ah,035h,001h,02eh,005h,034h,002h,0e4h,001h	; dec4  ..&.f.$.5...4...
	defb 024h,001h,02eh,001h,02eh,005h,034h,001h,0d4h,002h,024h,001h,02eh,001h,02eh,006h	; ded4  $.....4...$.....
	defb 074h,002h,0e4h,001h,024h,002h,0d6h,001h,02eh,008h,074h,007h,074h,002h,0e4h,007h	; dee4  t...$.....t.t...
	defb 066h,001h,02eh,001h,02eh,005h,074h,002h,0e4h,005h,066h,001h,02eh,001h,02eh,006h	; def4  f.....t...f.....
	defb 074h,009h,074h,00ah,074h,001h,02eh,002h,0d6h,008h,074h,00ah,074h,001h,02eh,001h	; df04  t.t.t.....t.t...
	defb 02eh,001h,02eh,001h,02eh,009h,066h,007h,06eh,002h,0d6h,001h,02eh,001h,02eh,005h	; df14  ......f.n.......
	defb 074h,008h,06eh,007h,06eh,001h,02eh,002h,0d6h,006h,074h,000h,075h,006h,06eh,001h	; df24  t.n.n.....t.u.n.
	defb 02eh,001h,02eh,008h,074h,009h,075h,00ah,075h,001h,02eh,002h,0d6h,001h,02eh,005h	; df34  ....t.u.u.......
	defb 06eh,001h,02eh,001h,02eh,001h,02eh,00bh,096h,00ah,075h,002h,0d6h,001h,02eh,01ah	; df44  n.........u.....
	defb 0b6h,00ch,096h,022h,0a6h,001h,02eh,001h,02eh,01ch,0b6h,00dh,096h,023h,0a6h,001h	; df54  ...".........#..
	defb 02eh,001h,02eh,01ch,0b6h,00dh,096h,024h,0a6h,027h,0b6h,001h,02eh,01dh,0b6h,02eh	; df64  .......$.'......
	defb 096h,025h,0a6h,028h,0b6h,001h,02eh,01eh,0beh,012h,0d6h,026h,0a6h,029h,0b6h,002h	; df74  .%.(.......&.)..
	defb 0d6h,01fh,0beh,013h,0d6h,001h,02eh,001h,02eh,001h,02eh,020h,0beh,014h,0d6h,002h	; df84  ........... ....
	defb 0d6h,001h,02eh,001h,02eh,001h,02eh,001h,02eh,001h,02eh,001h,02eh,001h,02eh,001h	; df94  ................
	defb 02eh,015h,0aeh,02ah,0e6h,001h,02eh,001h,02eh,001h,02eh,016h,0aeh,02bh,0e6h,001h	; dfa4  ...*.........+..
	defb 02eh,001h,02eh,01ah,036h,017h,0aeh,02bh,0e6h,001h,02eh,001h,02eh,01ch,036h,018h	; dfb4  ....6..+......6.
	defb 0aeh,02ch,0e6h,002h,0d6h,001h,02eh,01dh,036h,019h,0aeh,001h,02eh,001h,02eh,001h	; dfc4  .,......6.......
	defb 02eh,001h,02eh,00bh,036h,035h,0aeh,001h,02eh,001h,02eh,001h,02eh,00ch,036h,036h	; dfd4  ....65........66
	defb 0aeh,001h,02eh,002h,07eh,001h,02eh,00dh,037h,037h,0aeh,001h,02eh,001h,02eh,01ah	; dfe4  ....~...77......
	defb 0a6h,00eh,037h,037h,0aeh,002h,07eh,001h,02eh,01dh,0a6h,00fh,036h,032h,0aeh,001h	; dff4  ..77..~.....62..
	defb 02eh,001h,02eh,001h,02eh,001h,02eh,024h,02eh,027h,0a6h,001h,02eh,001h,02eh,002h	; e004  .......$.'......
	defb 066h,025h,02eh,028h,0a6h,009h,066h,003h,066h,003h,066h,033h,02fh,029h,0a6h,006h	; e014  f%.(..f.f.f3/)..
	defb 074h,002h,064h,010h,0bch,037h,02fh,001h,02eh,005h,074h,001h,064h,011h,0bch,037h	; e024  t.d..7/...t.d..7
	defb 02fh,001h,02eh,006h,074h,01eh,0b4h,012h,0bch,037h,02fh,001h,02eh,006h,074h,01fh	; e034  /...t....7/...t.
	defb 0b4h,013h,0bch,037h,02fh,001h,02eh,005h,074h,020h,0b4h,014h,0bch,039h,02eh,001h	; e044  ...7/...t ...9..
	defb 02eh,006h,034h,001h,064h,002h,064h,001h,02eh,001h,02eh,008h,034h,004h,034h,004h	; e054  ..4.d.d.....4.4.
	defb 034h,001h,02eh,001h,02eh,001h,02eh,001h,02eh,03fh,036h,001h,02eh,009h,02eh,007h	; e064  4........?6.....
	defb 02eh,002h,066h,03fh,03eh,001h,02eh,005h,035h,008h,02eh,007h,02eh,001h,02eh,001h	; e074  ..f?>...5.......
	defb 02eh,006h,035h,000h,02dh,005h,02eh,001h,02eh,002h,066h,005h,035h,009h,035h,00ah	; e084  ..5.-.....f.5.5.
	defb 035h,002h,066h,001h,02eh,008h,035h,00ah,035h,001h,02eh,001h,026h,022h,016h,001h	; e094  5.f...5.5...&"..
	defb 02eh,001h,02eh,002h,066h,015h,026h,023h,016h,001h,02eh,001h,02eh,001h,02eh,016h	; e0a4  ....f.&#........
	defb 026h,024h,016h,027h,026h,001h,02eh,00bh,0f6h,021h,03eh,025h,016h,028h,026h,001h	; e0b4  &$.'&....!>%.(&.
	defb 02eh,00ch,0f6h,02dh,0beh,026h,016h,029h,026h,001h,02eh,00dh,0f6h,02dh,0beh,002h	; e0c4  ...-.&.)&....-..
	defb 066h,001h,02eh,03fh,0f6h,00dh,0f6h,030h,0beh,035h,0eeh,001h,02eh,03fh,0f6h,00eh	; e0d4  f..?...0.5...?..
	defb 0f6h,031h,096h,036h,0eeh,002h,066h,001h,02eh,00fh,0f6h,034h,096h,037h,0eeh,001h	; e0e4  .1.6..f....4.7..
	defb 02eh,001h,02eh,01eh,0b6h,012h,096h,038h,0eeh,001h,02eh,002h,066h,01fh,0b6h,013h	; e0f4  .......8....f...
	defb 096h,039h,0eeh,001h,02eh,001h,02eh,020h,0b6h,02fh,096h,03eh,0beh,001h,02eh,001h	; e104  .9..... ./.>....
	defb 02eh,002h,0f6h,00dh,096h,001h,02eh,001h,02eh,001h,02eh,01ah,0b6h,00dh,096h,002h	; e114  ................
	defb 026h,001h,02eh,001h,02eh,01ch,0b6h,00eh,096h,007h,026h,001h,02eh,002h,0feh,01dh	; e124  &.........&.....
	defb 0b6h,00fh,096h,006h,026h,002h,026h,001h,02eh,001h,02eh,010h,06eh,00ah,034h,001h	; e134  ....&.&.....n.4.
	defb 02eh,001h,0f6h,001h,02eh,011h,06eh,007h,026h,001h,02eh,001h,02eh,00bh,03eh,021h	; e144  ......n.&.....>!
	defb 076h,005h,026h,002h,026h,01ah,0b6h,00ch,0beh,02dh,0f6h,00ah,034h,001h,02eh,01ch	; e154  v.&.&....-..4...
	defb 0b6h,00dh,0beh,030h,0f6h,007h,026h,001h,02eh,01ch,0b6h,00eh,0beh,031h,0eeh,00ah	; e164  ...0..&......1..
	defb 034h,002h,026h,01dh,0b6h,00fh,0beh,034h,0eeh,007h,026h,001h,02eh,001h,02eh,01eh	; e174  4.&....4..&.....
	defb 03eh,012h,0eeh,005h,026h,001h,02eh,001h,02eh,01fh,03eh,013h,0eeh,005h,026h,002h	; e184  >...&.....>...&.
	defb 026h,001h,02eh,020h,03eh,014h,0eeh,006h,026h,001h,02eh,001h,02eh,002h,026h,015h	; e194  &.. >...&.....&.
	defb 0a6h,006h,026h,001h,02eh,001h,02eh,001h,02eh,016h,0a6h,005h,026h,001h,02eh,001h	; e1a4  ..&.........&...
	defb 02eh,03fh,07eh,017h,0a6h,00ah,034h,001h,02eh,001h,02eh,001h,02eh,018h,0a6h,002h	; e1b4  .?~...4.........
	defb 026h,001h,02eh,001h,02eh,001h,02eh,019h,0a6h,001h,02eh,001h,02eh,001h,02eh,001h	; e1c4  &...............
	defb 02eh,002h,076h,02ah,0e6h,001h,02eh,001h,02eh,001h,02eh,009h,0aeh,02bh,0e6h,03ah	; e1d4  ..v*.........+.:
	defb 03eh,001h,02eh,002h,076h,005h,0b5h,02bh,0e6h,03ch,03eh,001h,02eh,001h,02eh,006h	; e1e4  >...v..+.<>.....
	defb 0b5h,02ch,0e6h,03dh,03eh,001h,02eh,001h,02eh,005h,0b5h,022h,036h,001h,02eh,001h	; e1f4  .,.=>......"6...
	defb 02eh,001h,02eh,008h,0b5h,023h,036h,001h,02eh,001h,02eh,001h,02eh,002h,076h,024h	; e204  .....#6.......v$
	defb 036h,027h,026h,002h,076h,001h,02eh,001h,02eh,025h,036h,028h,026h,001h,02eh,001h	; e214  6'&.v....%6(&...
	defb 0beh,00bh,0f6h,026h,036h,029h,026h,001h,02eh,01ah,0feh,00ch,0f6h,03eh,02eh,001h	; e224  ...&6)&......>..
	defb 02eh,002h,076h,01bh,0feh,00dh,0f6h,03eh,02eh,001h,02eh,001h,02eh,01ch,0feh,00dh	; e234  ..v....>........
	defb 0f6h,001h,02eh,001h,02eh,001h,02eh,01ch,0feh,00dh,0f6h,002h,076h,001h,02eh,001h	; e244  ............v...
	defb 02eh,01dh,0feh,02eh,0f6h,001h,02eh,001h,02eh,001h,02eh,002h,076h,016h,036h,035h	; e254  ............v.65
	defb 0e6h,001h,02eh,001h,02eh,001h,02eh,017h,036h,036h,0e6h,03ah,07eh,002h,076h,001h	; e264  ........66.:~.v.
	defb 02eh,018h,036h,037h,0e6h,03bh,07eh,001h,02eh,001h,02eh,019h,036h,037h,0e6h,03bh	; e274  ..67.;~.....67.;
	defb 07eh,001h,02eh,001h,02eh,010h,0aeh,037h,0e6h,03ch,07eh,001h,02eh,002h,076h,011h	; e284  ~......7.<~...v.
	defb 0aeh,038h,0e6h,03bh,07eh,001h,02eh,01eh,0e6h,012h,02eh,039h,0e6h,03dh,07eh,001h	; e294  .8.;~......9.=~.
	defb 02eh,01fh,0e6h,013h,02eh,001h,02eh,001h,02eh,001h,02eh,020h,0e6h,014h,02eh,03eh	; e2a4  ........... ...>
	defb 0beh,001h,02eh,001h,02eh,002h,076h,00bh,0beh,02ah,076h,002h,076h,001h,02eh,001h	; e2b4  ......v..*v.v...
	defb 02eh,00ch,0beh,02bh,076h,001h,076h,001h,02eh,001h,02eh,00dh,0beh,02bh,073h,001h	; e2c4  ...+v.v......+s.
	defb 076h,001h,0f6h,001h,02eh,00eh,0beh,02ch,076h,001h,02eh,002h,076h,001h,02eh,00fh	; e2d4  v......,v...v...
	defb 000h	; e2e4

; ----------------------------------------------------------------------
; DATOS lista_de_enemigos: Tres bytes cada uno: cuantas imagenes despues,
;   quien y por donde, y en que punto
;   0xe2e5..0xe5e3  (766 bytes)
DATA_lista_de_enemigos:
	defb 028h,04dh,030h,00dh,04dh,038h,001h,04dh,050h,012h,04fh,028h,00eh,01dh,078h,008h	; e2e5  (M0.M8.MP.O(..x.
	defb 08dh,050h,00ch,04dh,038h,00dh,04dh,030h,001h,04dh,058h,011h,04dh,030h,001h,041h	; e2f5  .P.M8.M0.MX.M0.A
	defb 038h,00dh,04ch,058h,00bh,04ch,038h,007h,040h,030h,010h,04dh,010h,008h,04dh,048h	; e305  8.LX.L8.@0.M..MH
	defb 00bh,08dh,038h,010h,04eh,010h,00bh,04dh,028h,010h,04eh,050h,007h,081h,060h,002h	; e315  ..8.N..M(.NP..`.
	defb 010h,018h,015h,04dh,058h,001h,04fh,018h,00dh,04dh,028h,007h,011h,030h,00dh,04dh	; e325  ...MX.O..M(..0.M
	defb 030h,00ah,04dh,048h,007h,04dh,058h,008h,010h,070h,00dh,04dh,038h,005h,04dh,058h	; e335  0.MH.MX..p.M8.MX
	defb 00bh,04eh,030h,00eh,08dh,008h,00dh,04dh,020h,00bh,04dh,068h,007h,04ch,048h,010h	; e345  .N0....M .Mh.LH.
	defb 04dh,028h,009h,020h,010h,013h,04eh,070h,00bh,04dh,010h,00ah,04eh,028h,00dh,02dh	; e355  M(. ..Np.M..N(.-
	defb 040h,00ch,04dh,068h,009h,04dh,038h,008h,08ch,028h,00eh,04dh,020h,001h,04dh,060h	; e365  @.Mh.M8..(.M .M`
	defb 00ah,02dh,070h,004h,04fh,028h,001h,04dh,058h,009h,041h,038h,00ch,04eh,068h,00ch	; e375  .-p.O(.MX.A8.Nh.
	defb 04ch,020h,009h,04eh,048h,00ah,04dh,030h,00ch,08dh,058h,00fh,04dh,020h,008h,020h	; e385  L .NH.M0..X.M . 
	defb 010h,001h,010h,008h,00eh,04dh,060h,001h,04dh,030h,00ah,01dh,028h,00dh,04eh,020h	; e395  .....M`.M0..(.N 
	defb 007h,04eh,048h,00ah,02dh,058h,00fh,04dh,028h,001h,04ch,030h,009h,081h,058h,00dh	; e3a5  .NH.-X.M(.L0..X.
	defb 04eh,060h,00eh,04dh,038h,00eh,04eh,030h,002h,041h,060h,012h,04fh,060h,009h,04dh	; e3b5  N`.M8.N0.A`.O`.M
	defb 028h,012h,041h,030h,00ch,08dh,040h,00bh,04dh,050h,064h,04dh,018h,007h,04dh,030h	; e3c5  (.A0..@.MPdM..M0
	defb 007h,08dh,040h,009h,04eh,020h,00fh,04eh,020h,00dh,04ch,038h,012h,04dh,018h,009h	; e3d5  ..@.N .N .L8.M..
	defb 04dh,050h,00fh,04dh,028h,001h,04fh,070h,00ah,08dh,038h,00dh,04eh,020h,00fh,04dh	; e3e5  MP.M(.Op..8.N .M
	defb 060h,010h,04dh,020h,00ah,040h,028h,00eh,04dh,008h,001h,04dh,058h,006h,08ch,038h	; e3f5  `.M .@(.M..MX..8
	defb 014h,04dh,030h,00ah,010h,010h,00bh,04ch,040h,010h,011h,028h,009h,04dh,030h,009h	; e405  .M0....L@..(.M0.
	defb 04dh,050h,00ch,040h,038h,012h,04dh,030h,007h,04eh,060h,005h,04fh,020h,009h,01dh	; e415  MP.@8.M0.N`.O ..
	defb 060h,010h,04eh,058h,011h,04dh,038h,012h,04dh,040h,005h,080h,050h,012h,04dh,028h	; e425  `.NX.M8.M@..P.M(
	defb 008h,04ch,030h,010h,04dh,038h,00eh,04dh,010h,015h,08dh,040h,015h,012h,018h,00ch	; e435  .L0.M8.M...@....
	defb 04dh,030h,007h,04dh,048h,00ah,04eh,030h,00dh,01dh,048h,00dh,04dh,048h,001h,04dh	; e445  M0.MH.N0..H.MH.M
	defb 030h,078h,08dh,020h,006h,04dh,008h,001h,04dh,080h,00fh,02dh,020h,008h,011h,020h	; e455  0x. .M..M..- .. 
	defb 00ch,04dh,010h,007h,04eh,080h,005h,020h,050h,00ch,04dh,008h,006h,04dh,070h,010h	; e465  .M..N.. P.M..Mp.
	defb 04eh,010h,00ah,08dh,050h,00ch,04dh,038h,011h,04eh,060h,00bh,01dh,038h,00ch,02dh	; e475  N...P.M8.N`..8.-
	defb 068h,006h,01dh,070h,009h,04eh,028h,008h,01dh,038h,00ch,01dh,060h,007h,04dh,028h	; e485  h..p.N(..8..`.M(
	defb 008h,04dh,038h,008h,010h,058h,010h,04eh,020h,011h,04dh,020h,001h,04dh,038h,010h	; e495  .M8..X.N .M .M8.
	defb 04fh,020h,008h,04dh,038h,00eh,01dh,090h,033h,08ch,038h,00ch,04dh,030h,001h,04dh	; e4a5  O .M8...3.8.M0.M
	defb 038h,016h,04dh,028h,027h,020h,008h,00dh,04dh,030h,008h,04dh,058h,006h,08dh,020h	; e4b5  8.M(' ..M0.MX.. 
	defb 00ah,04eh,058h,00ah,04dh,020h,010h,04eh,038h,009h,020h,048h,011h,04dh,020h,001h	; e4c5  .NX.M .N8. H.M .
	defb 04dh,058h,047h,04dh,028h,00bh,04dh,060h,00bh,081h,050h,010h,04dh,030h,00ah,04dh	; e4d5  MXGM(.M`..P.M0.M
	defb 050h,00bh,04fh,020h,00eh,04eh,048h,00bh,04dh,028h,002h,08ch,030h,00eh,04dh,060h	; e4e5  P.O .NH.M(..0.M`
	defb 00ch,04dh,030h,008h,042h,030h,032h,01dh,008h,009h,04dh,038h,001h,04dh,060h,03ah	; e4f5  .M0.B02...M8.M`:
	defb 040h,030h,001h,020h,030h,002h,080h,040h,001h,010h,040h,006h,04dh,030h,001h,04dh	; e505  @0. 0..@..@.M0.M
	defb 060h,010h,01dh,070h,00bh,04eh,058h,00fh,04eh,028h,00bh,04fh,028h,00bh,08dh,050h	; e515  `..p.NX.N(.O(..P
	defb 009h,04eh,048h,009h,01dh,088h,00eh,04eh,028h,00ah,04eh,050h,006h,04dh,030h,00ah	; e525  .NH....N(.NP.M0.
	defb 04dh,010h,008h,04eh,058h,03dh,04dh,030h,001h,04dh,058h,007h,08dh,038h,001h,08dh	; e535  M..NX=M0.MX..8..
	defb 058h,00ah,04eh,070h,008h,04ch,030h,010h,04eh,058h,00eh,021h,028h,00ch,04eh,020h	; e545  X.Np.L0.NX.!(.N 
	defb 006h,04eh,040h,007h,04eh,060h,007h,08ch,048h,00ch,04dh,020h,00ah,04eh,058h,009h	; e555  .N@.N`..H.M .NX.
	defb 02dh,070h,00fh,04eh,038h,00dh,04dh,010h,009h,012h,020h,00ch,02dh,008h,005h,04dh	; e565  -p.N8.M... .-..M
	defb 050h,008h,04eh,028h,005h,04eh,018h,008h,04fh,028h,008h,08dh,050h,008h,01dh,058h	; e575  P.N(.N..O(..P..X
	defb 007h,04eh,018h,008h,04ch,048h,010h,04dh,020h,013h,01eh,010h,012h,04eh,028h,00eh	; e585  .N..LH.M ....N(.
	defb 08dh,050h,014h,04dh,030h,001h,010h,040h,00ah,04dh,020h,007h,08dh,048h,00ah,04dh	; e595  .P.M0..@.M ..H.M
	defb 030h,00ch,08eh,020h,00ah,01dh,078h,011h,04dh,028h,00dh,04dh,020h,011h,04dh,048h	; e5a5  0.. ..x.M(.M .MH
	defb 00bh,080h,028h,010h,04dh,060h,012h,04dh,038h,006h,08dh,010h,009h,04fh,020h,00dh	; e5b5  ..(.M`.M8....O .
	defb 04dh,058h,00eh,04dh,040h,05ch,04dh,020h,006h,04dh,040h,002h,08dh,058h,0d2h,04dh	; e5c5  MX.M@\M .M@..X.M
	defb 020h,001h,04ch,028h,001h,04ch,048h,004h,08dh,030h,001h,08dh,048h,0ffh	; e5d5   .L(.LH..0..H.

; ----------------------------------------------------------------------
; DATOS figuras: Enemigos, disparos y jefe
;   0xe5e3..0xfd65  (6018 bytes)
DATA_figuras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5f3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e603  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e613  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e623  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e633  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e643  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e653  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e663  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e673  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e683  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e693  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6a3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6b3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h	; e6c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6d3  ................
	defb 000h,00fh,000h,007h,00fh,01fh,012h,015h,010h,017h,028h,02dh,067h,070h,078h,05fh	; e6e3  ..........(-gpx_
	defb 0dfh,0eeh,000h,0c0h,0e0h,0f0h,070h,030h,030h,060h,0ech,0dch,03eh,07eh,0feh,0f6h	; e6f3  ......p00`..>~..
	defb 0ceh,03eh,0cdh,000h,0cfh,08fh,01dh,00bh,007h,014h,03bh,000h,003h,007h,000h,000h	; e703  .>........;.....
	defb 000h,000h,0dch,040h,0a0h,0e0h,0e0h,0c0h,000h,080h,080h,0c0h,0c0h,000h,000h,000h	; e713  ...@............
	defb 000h,000h,00fh,018h,030h,020h,02dh,02ah,02fh,068h,057h,0d2h,098h,08fh,087h,0a0h	; e723  ....0 -*/hW.....
	defb 020h,011h,0e0h,030h,018h,008h,088h,0c8h,0c8h,09eh,012h,023h,0c1h,081h,001h,009h	; e733   ..0.......#....
	defb 031h,0c1h,032h,0ffh,030h,070h,0e2h,034h,038h,06bh,044h,07fh,00ch,008h,00fh,000h	; e743  1.2.0p.48kD.....
	defb 000h,000h,023h,0beh,050h,010h,010h,030h,0e0h,040h,060h,020h,020h,0e0h,080h,000h	; e753  ..#.P..0.@`  ...
	defb 000h,000h,000h,007h,00fh,01fh,012h,015h,010h,017h,028h,02dh,067h,070h,078h,05fh	; e763  ..........(-gpx_
	defb 05fh,06fh,000h,0c0h,0e0h,0f0h,070h,030h,030h,060h,0e0h,0d8h,03ch,07ch,0fch,0ech	; e773  _o....p00`..<|..
	defb 0ech,09ch,06ch,003h,06ch,05fh,01dh,003h,01ah,00dh,03ch,071h,003h,000h,000h,000h	; e783  ..l.l_....<q....
	defb 000h,000h,078h,0b0h,080h,060h,0e0h,080h,040h,0c0h,060h,0e0h,080h,000h,000h,000h	; e793  ..x..`..@.`.....
	defb 000h,000h,00fh,018h,030h,020h,02dh,02ah,02fh,068h,057h,0d2h,098h,08fh,087h,0a0h	; e7a3  ....0 -*/hW.....
	defb 0a0h,090h,0e0h,030h,018h,008h,088h,0c8h,0c8h,098h,01ch,026h,0c2h,082h,002h,012h	; e7b3  ...0.......&....
	defb 012h,062h,093h,0fch,093h,0a0h,0e2h,03ch,025h,072h,0c3h,08eh,0fch,007h,000h,000h	; e7c3  .b.....<%r......
	defb 000h,000h,086h,04ch,078h,090h,010h,070h,0a0h,030h,090h,010h,070h,0c0h,000h,000h	; e7d3  ...Lx..p.0..p...
	defb 000h,000h,000h,007h,00fh,01fh,012h,015h,010h,017h,028h,02dh,027h,070h,078h,05fh	; e7e3  ..........(-'px_
	defb 05fh,02fh,000h,0c0h,0e0h,0f0h,070h,030h,030h,060h,0e0h,0d8h,038h,07ch,0fch,0ech	; e7f3  _/....p00`..8|..
	defb 0ech,09ch,02ch,003h,02ch,01fh,01dh,005h,038h,030h,018h,078h,0c0h,000h,000h,000h	; e803  ..,.,...80.x....
	defb 000h,000h,078h,0b0h,080h,070h,0e0h,0d0h,0f0h,018h,078h,0e0h,000h,000h,000h,000h	; e813  ..x..p....x.....
	defb 000h,000h,00fh,018h,030h,020h,02dh,02ah,02fh,068h,057h,052h,0d8h,08fh,087h,0a0h	; e823  ....0 -*/hWR....
	defb 0a0h,0d0h,0e0h,030h,018h,008h,088h,0c8h,0c8h,098h,01ch,024h,0c6h,082h,002h,012h	; e833  ...0.......$....
	defb 012h,062h,053h,07ch,053h,060h,022h,07ah,047h,04dh,0e5h,085h,03dh,0e0h,000h,000h	; e843  .bS|S`"zGM..=...
	defb 000h,000h,086h,04ch,078h,088h,018h,028h,00ch,0e4h,084h,01ch,0f0h,000h,000h,000h	; e853  ...Lx..(........
	defb 000h,000h,000h,003h,007h,00fh,00eh,00ch,00ch,006h,007h,01bh,01ch,03eh,03fh,037h	; e863  .............>?7
	defb 037h,039h,000h,0e0h,0f0h,0f8h,048h,0a8h,008h,0e8h,014h,0b4h,0e4h,00eh,01eh,0fah	; e873  79....H.........
	defb 0fah,0f4h,01eh,00dh,001h,00eh,007h,00bh,00fh,018h,01eh,007h,000h,000h,000h,000h	; e883  ................
	defb 000h,000h,034h,0c0h,034h,0f8h,0b8h,0a0h,01ch,00ch,018h,01eh,003h,000h,000h,000h	; e893  ..4.4...........
	defb 000h,000h,007h,00ch,018h,010h,011h,013h,013h,019h,038h,024h,063h,041h,040h,048h	; e8a3  ..........8$cA@H
	defb 048h,046h,0f0h,018h,00ch,004h,0b4h,054h,0f4h,016h,0eah,04ah,01bh,0f1h,0e1h,005h	; e8b3  HF.....T...J....
	defb 005h,00bh,061h,032h,01eh,011h,018h,014h,030h,027h,021h,038h,00fh,000h,000h,000h	; e8c3  ..a2....0'!8....
	defb 000h,000h,0cah,03eh,0cah,006h,044h,05eh,0e2h,0b2h,0a7h,0a1h,0bch,007h,000h,000h	; e8d3  ...>..D^........
	defb 000h,000h,000h,003h,007h,00fh,00eh,00ch,00ch,006h,007h,01bh,03ch,03eh,03fh,037h	; e8e3  ............<>?7
	defb 037h,039h,000h,0e0h,0f0h,0f8h,048h,0a8h,008h,0e8h,014h,0b4h,0e6h,00eh,01eh,0fah	; e8f3  79....H.........
	defb 0fah,0f6h,01eh,00dh,001h,006h,007h,001h,002h,003h,006h,007h,001h,000h,000h,000h	; e903  ................
	defb 000h,000h,036h,0c0h,036h,0fah,0b8h,0c0h,058h,0b0h,03ch,08eh,0c0h,000h,000h,000h	; e913  ..6.6...X.<.....
	defb 000h,000h,007h,00ch,018h,010h,011h,013h,013h,019h,038h,064h,043h,041h,040h,048h	; e923  ..........8dCA@H
	defb 048h,046h,0f0h,018h,00ch,004h,0b4h,054h,0f4h,016h,0eah,04bh,019h,0f1h,0e1h,005h	; e933  HF.....T...K....
	defb 005h,009h,061h,032h,01eh,009h,008h,00eh,005h,00ch,009h,008h,00eh,003h,000h,000h	; e943  ..a2............
	defb 000h,000h,0c9h,03fh,0c9h,005h,047h,03ch,0a4h,04eh,0c3h,071h,03fh,0e0h,000h,000h	; e953  ...?..G<.N.q?...
	defb 000h,000h,000h,003h,007h,00fh,00eh,00ch,00ch,006h,037h,03bh,07ch,07eh,07fh,06fh	; e963  ..........7;|~.o
	defb 073h,07ch,000h,0e0h,0f0h,0f8h,048h,0a8h,008h,0e8h,014h,0b4h,0e6h,00eh,01eh,0fah	; e973  s|....H.........
	defb 0fbh,077h,03bh,002h,005h,007h,007h,003h,000h,001h,001h,003h,003h,000h,000h,000h	; e983  .w;.............
	defb 000h,000h,0b3h,000h,0f3h,0f1h,0b8h,0d0h,0e0h,028h,0dch,000h,0c0h,0e0h,000h,000h	; e993  .........(......
	defb 000h,000h,007h,00ch,018h,010h,011h,013h,013h,079h,048h,0c4h,083h,081h,080h,090h	; e9a3  .........yH.....
	defb 08ch,083h,0f0h,018h,00ch,004h,0b4h,054h,0f4h,016h,0eah,04bh,019h,0f1h,0e1h,005h	; e9b3  .......T...K....
	defb 004h,088h,0c4h,07dh,00ah,008h,008h,00ch,007h,002h,006h,004h,004h,007h,001h,000h	; e9c3  ...}............
	defb 000h,000h,04ch,0ffh,00ch,00eh,047h,02ch,01ch,0d6h,022h,0feh,030h,010h,0f0h,000h	; e9d3  ..L...G,..".0...
	defb 000h,000h,000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,02fh,077h,078h,07fh,05fh	; e9e3  .........../wx._
	defb 05fh,02fh,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0dch,03eh,07eh,0feh,0eeh	; e9f3  _/..........>~..
	defb 0cch,0c0h,02fh,000h,00fh,00fh,00bh,004h,00fh,00ch,000h,000h,000h,000h,000h,000h	; ea03  ../.............
	defb 000h,000h,08ch,004h,080h,0c0h,0e0h,0c0h,020h,040h,0c0h,0f0h,0c0h,000h,000h,000h	; ea13  ........ @......
	defb 000h,000h,00fh,018h,030h,020h,020h,020h,020h,020h,070h,0d0h,088h,087h,080h,0a0h	; ea23  ....0     p.....
	defb 0a0h,0d0h,0e0h,030h,018h,008h,008h,008h,008h,018h,01eh,023h,0c1h,081h,001h,011h	; ea33  ...0.......#....
	defb 033h,03eh,050h,07fh,010h,010h,014h,01bh,010h,013h,01fh,001h,001h,001h,000h,000h	; ea43  3>P.............
	defb 000h,000h,072h,0dah,06eh,030h,010h,030h,0d0h,0b0h,038h,008h,038h,0e0h,000h,000h	; ea53  ..r.n0.0..8.8...
	defb 000h,000h,000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,02fh,077h,078h,07fh,05fh	; ea63  .........../wx._
	defb 05fh,02fh,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0c0h,038h,078h,0fch,0fch	; ea73  _/..........8x..
	defb 0cch,0dch,00fh,000h,00fh,01fh,01bh,004h,018h,01eh,018h,000h,000h,000h,000h,000h	; ea83  ................
	defb 000h,000h,080h,018h,088h,0c0h,0e0h,0c0h,020h,060h,078h,060h,000h,000h,000h,000h	; ea93  ........ `x`....
	defb 000h,000h,00fh,018h,030h,020h,020h,020h,020h,020h,070h,0d0h,088h,087h,080h,0a0h	; eaa3  ....0     p.....
	defb 0a0h,0d0h,0e0h,030h,018h,008h,008h,008h,008h,018h,010h,03ch,0c4h,086h,002h,002h	; eab3  ...0.......<....
	defb 032h,022h,070h,01fh,030h,020h,024h,03bh,027h,021h,027h,03ch,000h,000h,000h,000h	; eac3  2"p.0 $;'!'<....
	defb 000h,000h,07eh,0e4h,074h,03ch,010h,030h,0d0h,09ch,084h,09ch,0f0h,000h,000h,000h	; ead3  ..~.t<.0........
	defb 000h,000h,000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,02fh,077h,078h,07fh,05fh	; eae3  .........../wx._
	defb 01fh,00fh,000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0c0h,030h,078h,0f8h,0f8h	; eaf3  ............0x..
	defb 0d8h,0d8h,00fh,000h,00fh,01fh,019h,03ch,008h,030h,03ch,030h,000h,000h,000h,000h	; eb03  .......<.0<0....
	defb 000h,000h,0b8h,000h,0b0h,0d0h,0e0h,0d0h,030h,03ch,030h,000h,000h,000h,000h,000h	; eb13  ........0<0.....
	defb 000h,000h,00fh,018h,030h,020h,020h,020h,020h,020h,070h,0d0h,088h,087h,080h,0a0h	; eb23  ....0     p.....
	defb 0e0h,030h,0e0h,030h,018h,008h,008h,008h,008h,018h,010h,038h,0cch,084h,004h,004h	; eb33  .0.0.......8....
	defb 024h,024h,010h,01fh,030h,020h,066h,043h,077h,04eh,042h,04eh,078h,000h,000h,000h	; eb43  $$..0 fCwNBNx...
	defb 000h,000h,044h,0fch,048h,028h,018h,028h,0ceh,042h,04eh,078h,000h,000h,000h,000h	; eb53  ..D.H(.(.BNx....
	defb 000h,000h,000h,003h,007h,00fh,00fh,00fh,00fh,007h,007h,003h,00ch,01eh,01fh,01fh	; eb63  ................
	defb 01bh,01bh,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f4h,0eeh,01eh,0feh,0fah	; eb73  ................
	defb 0f8h,0f0h,01dh,000h,00dh,00bh,007h,00bh,00ch,03ch,00ch,000h,000h,000h,000h,000h	; eb83  .........<......
	defb 000h,000h,0f0h,000h,0f0h,0f8h,098h,03ch,010h,00ch,03ch,00ch,000h,000h,000h,000h	; eb93  .......<..<.....
	defb 000h,000h,007h,00ch,018h,010h,010h,010h,010h,018h,008h,01ch,033h,021h,020h,020h	; eba3  ............3!  
	defb 024h,024h,0f0h,018h,00ch,004h,004h,004h,004h,004h,00eh,00bh,011h,0e1h,001h,005h	; ebb3  $$..............
	defb 007h,00ch,022h,03fh,012h,014h,018h,014h,073h,042h,072h,01eh,000h,000h,000h,000h	; ebc3  .."?....sBr.....
	defb 000h,000h,008h,0f8h,00ch,004h,066h,0c2h,0eeh,072h,042h,072h,01eh,000h,000h,000h	; ebd3  ......f..rBr....
	defb 000h,000h,000h,003h,007h,00fh,00fh,00fh,00fh,007h,007h,003h,01ch,01eh,03fh,03fh	; ebe3  ..............??
	defb 033h,03bh,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f4h,0eeh,01eh,0feh,0fah	; ebf3  3;..............
	defb 0fah,0f4h,001h,018h,011h,003h,007h,003h,004h,006h,01eh,006h,000h,000h,000h,000h	; ec03  ................
	defb 000h,000h,0f0h,000h,0f0h,0f8h,0d8h,020h,018h,078h,018h,000h,000h,000h,000h,000h	; ec13  ....... .x......
	defb 000h,000h,007h,00ch,018h,010h,010h,010h,010h,018h,008h,03ch,023h,061h,040h,040h	; ec23  ...........<#a@@
	defb 04ch,044h,0f0h,018h,00ch,004h,004h,004h,004h,004h,00eh,00bh,011h,0e1h,001h,005h	; ec33  LD..............
	defb 005h,00bh,07eh,027h,02eh,03ch,008h,00ch,00bh,039h,021h,039h,00fh,000h,000h,000h	; ec43  ..~'.<...9!9....
	defb 000h,000h,00eh,0f8h,00ch,004h,024h,0dch,0e4h,084h,0e4h,03ch,000h,000h,000h,000h	; ec53  ......$....<....
	defb 000h,000h,000h,003h,007h,00fh,00fh,00fh,00fh,007h,007h,03bh,07ch,07eh,07fh,077h	; ec63  ...........;|~.w
	defb 033h,003h,000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f4h,0eeh,01eh,0feh,0fah	; ec73  3...............
	defb 0fah,0f4h,031h,020h,001h,003h,007h,003h,004h,002h,003h,00fh,003h,000h,000h,000h	; ec83  ..1 ............
	defb 000h,000h,0f4h,000h,0f0h,0f0h,0d0h,020h,0f0h,030h,000h,000h,000h,000h,000h,000h	; ec93  ....... .0......
	defb 000h,000h,007h,00ch,018h,010h,010h,010h,010h,018h,078h,0c4h,083h,081h,080h,088h	; eca3  ..........x.....
	defb 0cch,07ch,0f0h,018h,00ch,004h,004h,004h,004h,004h,00eh,00bh,011h,0e1h,001h,005h	; ecb3  .|..............
	defb 005h,00bh,04eh,05bh,076h,00ch,008h,00ch,00bh,00dh,01ch,010h,01ch,007h,000h,000h	; ecc3  ..N[v...........
	defb 000h,000h,00ah,0feh,008h,008h,028h,0d8h,008h,0c8h,0f8h,080h,080h,080h,000h,000h	; ecd3  ......(.........
	defb 000h,000h,000h,003h,006h,006h,013h,03fh,03bh,03ch,01fh,027h,038h,03eh,03bh,01dh	; ece3  .......?;<.'8>;.
	defb 00eh,033h,000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e4h,01eh,07ch,0f2h,0e7h	; ecf3  .3..`....<...|..
	defb 03ah,07ch,072h,064h,00eh,071h,068h,0cch,028h,02eh,01ah,014h,01ch,03ah,003h,002h	; ed03  :|rd.qh.(....:..
	defb 001h,000h,04eh,026h,070h,08eh,016h,033h,014h,074h,058h,028h,038h,05ch,0c0h,040h	; ed13  ..N&p..3.tX(8\.@
	defb 080h,000h,007h,00ch,009h,039h,06ch,040h,044h,043h,060h,058h,047h,041h,044h,062h	; ed23  .....9l@DC`XGADb
	defb 071h,0cch,0e0h,030h,090h,01ch,036h,002h,022h,0c2h,006h,01bh,0e1h,083h,00dh,018h	; ed33  q..0..6.".......
	defb 0c5h,083h,08dh,09bh,0f1h,08eh,097h,033h,0d7h,051h,065h,02bh,063h,045h,07ch,005h	; ed43  .......3.Qe+cE|.
	defb 006h,003h,0b1h,0d9h,08fh,071h,0e9h,0cch,0ebh,08ah,0a6h,0d4h,0c6h,0a2h,03eh,0a0h	; ed53  .....q........>.
	defb 060h,0c0h,000h,003h,006h,006h,013h,03fh,03bh,03ch,01fh,027h,038h,03eh,03bh,01dh	; ed63  `......?;<.'8>;.
	defb 00eh,033h,000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e4h,01eh,07ch,0f2h,0e7h	; ed73  .3..`....<...|..
	defb 03ah,07ch,074h,06eh,011h,068h,06ch,0c8h,02eh,02ah,02ch,01ch,012h,013h,01ah,039h	; ed83  :|tn.hl..*,....9
	defb 000h,000h,02eh,076h,088h,016h,036h,013h,074h,054h,034h,038h,048h,0c8h,058h,09ch	; ed93  ...v..6.tT48H.X.
	defb 000h,000h,007h,00ch,009h,039h,06ch,040h,044h,043h,060h,058h,047h,041h,044h,062h	; eda3  .....9l@DC`XGADb
	defb 071h,0cch,0e0h,030h,090h,01ch,036h,002h,022h,0c2h,006h,01bh,0e1h,083h,00dh,018h	; edb3  q..0..6.".......
	defb 0c5h,083h,08bh,091h,0eeh,097h,093h,037h,0d1h,055h,053h,063h,02dh,02ch,065h,046h	; edc3  .......7.USc-,eF
	defb 07fh,000h,0d1h,089h,077h,0e9h,0c9h,0ech,08bh,0aah,0cah,0c6h,0b4h,034h,0a6h,062h	; edd3  ....w........4.b
	defb 0feh,000h,003h,006h,006h,013h,03fh,03bh,03ch,01fh,027h,038h,03eh,03bh,01dh,00eh	; ede3  ......?;<.'8>;..
	defb 013h,039h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e4h,01eh,07ch,0f2h,0e7h,03ah	; edf3  .9.`....<...|..:
	defb 07ch,05ch,032h,074h,06eh,011h,068h,06ch,0c8h,02eh,02ah,024h,01ch,012h,013h,012h	; ee03  |\2tn.hl..*$....
	defb 019h,038h,04ch,02eh,076h,088h,016h,036h,013h,074h,054h,024h,038h,048h,0c8h,048h	; ee13  .8L.v..6.tT$8H.H
	defb 098h,01ch,00ch,009h,039h,06ch,040h,044h,043h,060h,058h,047h,041h,044h,062h,031h	; ee23  ....9l@DC`XGADb1
	defb 06ch,046h,030h,090h,01ch,036h,002h,022h,0c2h,006h,01bh,0e1h,083h,00dh,018h,0c5h	; ee33  lF0..6."........
	defb 083h,0a2h,0cdh,08bh,091h,0eeh,097h,093h,037h,0d1h,055h,05bh,063h,02dh,02ch,02dh	; ee43  ........7.U[c-,-
	defb 066h,047h,0b3h,0d1h,089h,077h,0e9h,0c9h,0ech,08bh,0aah,0dah,0c6h,0b4h,034h,0b4h	; ee53  fG...w........4.
	defb 066h,0e2h,000h,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h	; ee63  f......?;<.gX??3
	defb 058h,03fh,000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech	; ee73  X?..`....<......
	defb 00ah,0fch,078h,060h,0c0h,040h,0a0h,062h,046h,0a7h,02dh,015h,019h,00ch,01dh,018h	; ee83  ..x`.@.bF.-.....
	defb 000h,000h,03eh,006h,003h,002h,084h,086h,0c2h,045h,0a8h,0a8h,098h,0b0h,038h,018h	; ee93  ..>......E....8.
	defb 000h,000h,007h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch	; eea3  .....8l@DC....@.
	defb 0a7h,0c0h,0e0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h	; eeb3  ...0..6.".......
	defb 0f5h,003h,087h,09fh,03fh,0bfh,05fh,09dh,0b9h,058h,0d2h,06ah,026h,033h,022h,027h	; eec3  ....?._..X.j&3"'
	defb 03ch,000h,0c1h,0f9h,0fch,0fdh,07bh,079h,03dh,0bah,057h,054h,064h,04ch,0c4h,0e4h	; eed3  <.....{y=.WTdL..
	defb 03ch,000h,000h,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h	; eee3  <......?;<.gX??3
	defb 058h,03fh,000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech	; eef3  X?..`....<......
	defb 00ah,0fch,078h,060h,0c0h,040h,0a2h,066h,046h,0a7h,02dh,015h,015h,018h,00dh,01ch	; ef03  ..x`.@.fF.-.....
	defb 018h,000h,03eh,006h,003h,082h,084h,0c6h,0c2h,045h,0a4h,0a8h,0a8h,098h,030h,038h	; ef13  ..>......E....08
	defb 018h,000h,007h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch	; ef23  .....8l@DC....@.
	defb 0a7h,0c0h,0e0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h	; ef33  ...0..6.".......
	defb 0f5h,003h,087h,09fh,03fh,0bfh,05dh,099h,0b9h,058h,0d2h,06ah,02ah,027h,032h,023h	; ef43  ....?.]..X.j*'2#
	defb 026h,03ch,0c1h,0f9h,0fch,07dh,07bh,039h,03dh,0bah,05bh,056h,054h,064h,0cch,0c4h	; ef53  &<...}{9=.[VTd..
	defb 064h,03ch,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h	; ef63  d<....?;<.gX??3X
	defb 03fh,03fh,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah	; ef73  ??.`....<.......
	defb 0fch,0fch,078h,0e0h,040h,080h,062h,046h,0a7h,025h,02dh,015h,014h,019h,018h,00ch	; ef83  ..x.@.bF.%-.....
	defb 01ch,018h,03eh,007h,002h,082h,086h,0c2h,043h,0a4h,0a4h,0a8h,0a8h,018h,018h,030h	; ef93  ..>.....C......0
	defb 038h,018h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h	; efa3  8...8l@DC....@..
	defb 0c0h,0c0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h	; efb3  ..0..6."........
	defb 003h,003h,087h,01fh,0bfh,07fh,09dh,0b9h,058h,0dah,052h,06ah,02bh,026h,027h,032h	; efc3  ........X.Rj+&'2
	defb 022h,026h,0c1h,0f8h,0fdh,07dh,079h,03dh,0bch,05bh,05ah,056h,054h,0e4h,0e4h,04ch	; efd3  "&...}y=.[ZVT..L
	defb 044h,064h,000h,000h,001h,001h,001h,001h,007h,00dh,00eh,007h,003h,004h,00fh,00dh	; efe3  Dd..............
	defb 01dh,019h,000h,0c0h,020h,0e0h,0e0h,0e0h,0f8h,0ech,01ch,0f8h,0f0h,008h,0fch,0ech	; eff3  .... ...........
	defb 09ch,078h,026h,01ch,031h,003h,007h,003h,000h,003h,007h,000h,000h,000h,000h,000h	; f003  .x&.1...........
	defb 000h,000h,0e0h,000h,0f0h,0b8h,018h,098h,01ch,0b8h,000h,038h,01ch,000h,000h,000h	; f013  ...........8....
	defb 000h,000h,001h,003h,002h,002h,002h,00eh,018h,012h,011h,018h,00ch,01bh,010h,032h	; f023  ...............2
	defb 022h,066h,0e0h,030h,0d0h,010h,010h,01ch,006h,012h,0e2h,006h,00ch,0f6h,002h,012h	; f033  "f.0............
	defb 062h,086h,059h,063h,04eh,07ch,008h,00ch,007h,00ch,008h,00fh,000h,000h,000h,000h	; f043  b.YcN|..........
	defb 000h,000h,01ch,0f8h,00ch,044h,0e4h,066h,0e2h,046h,0fch,0c6h,062h,03eh,000h,000h	; f053  .....D.f.F..b>..
	defb 000h,000h,000h,001h,002h,003h,003h,003h,00fh,01bh,01ch,00fh,007h,008h,01fh,01bh	; f063  ................
	defb 03bh,032h,000h,080h,040h,0c0h,0c0h,0c0h,0f0h,0d8h,038h,0f0h,0e0h,010h,0f8h,0d8h	; f073  ;2..@.....8.....
	defb 038h,0f0h,04dh,038h,0e7h,00eh,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h,000h	; f083  8.M8............
	defb 000h,000h,0c0h,000h,0e0h,070h,030h,038h,070h,000h,070h,038h,000h,000h,000h,000h	; f093  .....p08p.p8....
	defb 000h,000h,003h,006h,005h,004h,004h,01ch,030h,024h,023h,030h,018h,037h,020h,064h	; f0a3  ........0$#0.7 d
	defb 044h,0cdh,0c0h,060h,0a0h,020h,020h,038h,00ch,024h,0c4h,00ch,018h,0ech,004h,024h	; f0b3  D..`.  8.$.....$
	defb 0c4h,00ch,0b2h,0c7h,018h,0f1h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h,000h	; f0c3  ......3#1.1#>...
	defb 000h,000h,038h,0f0h,018h,088h,0cch,0c4h,08ch,0f8h,08ch,0c4h,07ch,000h,000h,000h	; f0d3  ..8.........|...
	defb 000h,000h,000h,003h,004h,007h,007h,007h,01fh,037h,038h,01fh,00fh,010h,03fh,037h	; f0e3  .........78...?7
	defb 076h,065h,000h,000h,080h,080h,080h,080h,0e0h,0b0h,070h,0e0h,0c0h,020h,0f0h,0b0h	; f0f3  ve........p.. ..
	defb 070h,0e0h,09bh,070h,0c7h,00eh,00ch,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h	; f103  p..p............
	defb 000h,000h,080h,000h,0c0h,0e0h,070h,0e0h,000h,0e0h,070h,000h,000h,000h,000h,000h	; f113  ......p...p.....
	defb 000h,000h,007h,00ch,00bh,008h,008h,038h,060h,048h,047h,060h,030h,06fh,040h,0c8h	; f123  .......8`HG`0o@.
	defb 089h,09ah,080h,0c0h,040h,040h,040h,070h,018h,048h,088h,018h,030h,0d8h,008h,048h	; f133  ....@@@p.H..0..H
	defb 088h,018h,064h,08fh,038h,0f1h,013h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h	; f143  ..d.8..3#1.1#>..
	defb 000h,000h,070h,0e0h,030h,018h,088h,018h,0f0h,018h,088h,0f8h,000h,000h,000h,000h	; f153  ..p.0...........
	defb 000h,000h,000h,000h,001h,001h,001h,001h,007h,00dh,00eh,007h,003h,00ch,01fh,01bh	; f163  ................
	defb 018h,01ah,000h,0c0h,020h,0e0h,0e0h,0e0h,0f8h,0ech,01ch,0f8h,0f0h,008h,0fch,0ech	; f173  .... ...........
	defb 09eh,07ch,00bh,00ah,006h,006h,002h,001h,000h,003h,007h,000h,000h,000h,000h,000h	; f183  .|..............
	defb 000h,000h,0f8h,0c0h,030h,0b8h,018h,098h,01ch,0b8h,000h,038h,01ch,000h,000h,000h	; f193  ....0......8....
	defb 000h,000h,001h,003h,002h,002h,002h,00eh,018h,012h,011h,018h,01ch,033h,020h,024h	; f1a3  .............3 $
	defb 027h,025h,0e0h,030h,0d0h,010h,010h,01ch,006h,012h,0e2h,006h,00ch,0f6h,002h,013h	; f1b3  '%.0............
	defb 061h,083h,034h,015h,019h,009h,00dh,006h,007h,00ch,008h,00fh,000h,000h,000h,000h	; f1c3  a.4.............
	defb 000h,000h,006h,03ch,0cch,044h,0e4h,066h,0e2h,046h,0fch,0c6h,062h,03eh,000h,000h	; f1d3  ...<.D.f.F..b>..
	defb 000h,000h,000h,001h,002h,003h,003h,003h,00fh,01bh,01ch,00fh,007h,018h,03fh,037h	; f1e3  ..............?7
	defb 031h,034h,000h,080h,040h,0c0h,0c0h,0c0h,0f0h,0d8h,038h,0f0h,0e0h,010h,0f8h,0d8h	; f1f3  14..@.....8.....
	defb 03ch,0f8h,017h,015h,00ch,00ch,004h,018h,00eh,000h,00eh,01ch,000h,000h,000h,000h	; f203  <...............
	defb 000h,000h,0f0h,080h,060h,070h,030h,038h,070h,000h,070h,038h,000h,000h,000h,000h	; f213  ....`p08p.p8....
	defb 000h,000h,003h,006h,005h,004h,004h,01ch,030h,024h,023h,030h,038h,067h,040h,048h	; f223  ........0$#08g@H
	defb 04eh,04bh,0c0h,060h,0a0h,020h,020h,038h,00ch,024h,0c4h,00ch,018h,0ech,004h,026h	; f233  NK.`.  8.$.....&
	defb 0c2h,006h,068h,02ah,033h,012h,03ah,027h,031h,01fh,031h,023h,03eh,000h,000h,000h	; f243  ..h*3.:'1.1#>...
	defb 000h,000h,00ch,078h,098h,088h,0cch,0c4h,08ch,0f8h,08ch,0c4h,07ch,000h,000h,000h	; f253  ...x........|...
	defb 000h,000h,000h,003h,004h,007h,007h,007h,01fh,037h,038h,01fh,00fh,030h,07fh,06fh	; f263  .........78..0.o
	defb 062h,069h,000h,000h,080h,080h,080h,080h,0e0h,0b0h,070h,0e0h,0c0h,020h,0f0h,0b0h	; f273  bi........p.. ..
	defb 078h,0f0h,02fh,02bh,018h,018h,008h,004h,01ch,00eh,000h,00eh,01ch,000h,000h,000h	; f283  x./+............
	defb 000h,000h,0e0h,000h,0c0h,0e0h,070h,0e0h,000h,0e0h,070h,000h,000h,000h,000h,000h	; f293  ......p...p.....
	defb 000h,000h,007h,00ch,00bh,008h,008h,038h,060h,048h,047h,060h,070h,0cfh,080h,090h	; f2a3  .......8`HG`p...
	defb 09dh,096h,080h,0c0h,040h,040h,040h,070h,018h,048h,088h,018h,030h,0d8h,008h,04ch	; f2b3  ....@@@p.H..0..L
	defb 084h,00ch,0d0h,054h,067h,025h,037h,03bh,023h,031h,01fh,031h,023h,03eh,000h,000h	; f2c3  ...Tg%7;#1.1#>..
	defb 000h,000h,018h,0f0h,030h,018h,088h,018h,0f0h,018h,088h,0f8h,000h,000h,000h,000h	; f2d3  ....0...........
	defb 000h,000h,000h,000h,001h,001h,001h,001h,007h,00dh,00eh,007h,003h,004h,00fh,00dh	; f2e3  ................
	defb 01ah,01dh,000h,0c0h,020h,0e0h,0e0h,0e0h,0f8h,0ech,01ch,0f8h,0f0h,00ch,0feh,0f6h	; f2f3  .... ...........
	defb 076h,08eh,00eh,000h,001h,003h,007h,003h,000h,003h,007h,000h,000h,000h,000h,000h	; f303  v...............
	defb 000h,000h,0e4h,038h,0ceh,0b0h,018h,098h,01ch,0b8h,000h,038h,01ch,000h,000h,000h	; f313  ...8.......8....
	defb 000h,000h,001h,003h,002h,002h,002h,00eh,018h,012h,011h,018h,00ch,01bh,010h,032h	; f323  ...............2
	defb 025h,022h,0e0h,030h,0d0h,010h,010h,01ch,006h,012h,0e2h,006h,00eh,0f3h,001h,009h	; f333  %".0............
	defb 089h,071h,031h,01fh,006h,00ch,008h,00ch,007h,00ch,008h,00fh,000h,000h,000h,000h	; f343  .q1.............
	defb 000h,000h,01bh,0c7h,031h,04fh,0e4h,066h,0e2h,046h,0fch,0c6h,062h,03eh,000h,000h	; f353  ....1O.f.F..b>..
	defb 000h,000h,000h,001h,002h,003h,003h,003h,00fh,01bh,01ch,00fh,007h,008h,01fh,01bh	; f363  ................
	defb 034h,03bh,000h,080h,040h,0c0h,0c0h,0c0h,0f0h,0d8h,038h,0f0h,0e0h,018h,0fch,0ech	; f373  4;..@.....8.....
	defb 0ech,01ch,01dh,000h,007h,00eh,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h,000h	; f383  ................
	defb 000h,000h,0c8h,070h,09ch,066h,030h,038h,070h,000h,070h,038h,000h,000h,000h,000h	; f393  ...p.f08p.p8....
	defb 000h,000h,003h,006h,005h,004h,004h,01ch,030h,024h,023h,030h,018h,037h,020h,064h	; f3a3  ........0$#0.7 d
	defb 04bh,044h,0c0h,060h,0a0h,020h,020h,038h,00ch,024h,0c4h,00ch,01ch,0e6h,002h,012h	; f3b3  KD.`.  8.$......
	defb 012h,0e2h,062h,03fh,018h,011h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h,000h	; f3c3  ..b?..3#1.1#>...
	defb 000h,000h,036h,08eh,063h,099h,0cfh,0c4h,08ch,0f8h,08ch,0c4h,07ch,000h,000h,000h	; f3d3  ..6.c.......|...
	defb 000h,000h,000h,003h,004h,007h,007h,007h,01fh,037h,038h,01fh,00fh,010h,03fh,037h	; f3e3  .........78...?7
	defb 069h,076h,000h,000h,080h,080h,080h,080h,0e0h,0b0h,070h,0e0h,0c0h,030h,0f8h,0d8h	; f3f3  iv........p..0..
	defb 0d8h,038h,03bh,000h,007h,00eh,00ch,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h	; f403  .8;.............
	defb 000h,000h,090h,0e0h,038h,0c0h,070h,0e0h,000h,0e0h,070h,000h,000h,000h,000h,000h	; f413  ....8.p...p.....
	defb 000h,000h,007h,00ch,00bh,008h,008h,038h,060h,048h,047h,060h,030h,06fh,040h,0c8h	; f423  .......8`HG`0o@.
	defb 096h,089h,080h,0c0h,040h,040h,040h,070h,018h,048h,088h,018h,038h,0cch,004h,024h	; f433  ....@@@p.H..8..$
	defb 024h,0c4h,0c4h,07fh,018h,011h,013h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h	; f443  $......3#1.1#>..
	defb 000h,000h,06ch,01ch,0c4h,03ch,088h,018h,0f0h,018h,088h,0f8h,000h,000h,000h,000h	; f453  ..l..<..........
	defb 000h,000h,0ffh,000h,0c0h,000h,0ffh,000h,0ffh,000h,01eh,01eh,03fh,000h,0feh,000h	; f463  ............?...
	defb 061h,061h,09fh,080h,0fch,000h,090h,090h,04fh,040h,0f9h,001h,000h,000h,027h,020h	; f473  aa......O@....' 
	defb 0fbh,003h,000h,000h,037h,030h,0e2h,002h,000h,000h,017h,010h,08dh,00dh,033h,033h	; f483  ....70........33
	defb 023h,020h,0b0h,030h,0cch,0cch,0d8h,0d8h,028h,028h,0ffh,0ffh,0c6h,0c6h,053h,053h	; f493  # .0....((....SS
	defb 0efh,0efh,0e2h,0e2h,044h,044h,077h,077h,092h,092h,042h,042h,0beh,0beh,0d2h,0d2h	; f4a3  ....DDww..BB....
	defb 04dh,04dh,0ddh,0ddh,004h,004h,045h,045h,0cah,0cah,009h,008h,036h,036h,0beh,0beh	; f4b3  MM....EE....66..
	defb 013h,010h,09eh,01eh,082h,082h,02bh,028h,0cdh,00dh,040h,040h,0d3h,0d0h,0e1h,001h	; f4c3  ......+(..@@....
	defb 0f3h,0f3h,027h,020h,0fdh,001h,0fch,0fch,04fh,040h,0fdh,001h,0bfh,0bfh,0dfh,0c0h	; f4d3  ..' ....O@......
	defb 0fch,000h,07fh,07fh,0cfh,0c0h,0f9h,001h,0ffh,0ffh,0efh,0e0h,0fbh,003h,0f3h,0f3h	; f4e3  ................
	defb 0efh,0e0h,0fbh,003h,0c1h,0c1h,0cfh,0c0h,0fbh,003h,0cah,0c2h,01fh,000h,0f9h,001h	; f4f3  ................
	defb 0ebh,0e3h,0cfh,0c0h,0fdh,001h,0c9h,0c1h,0efh,0e0h,0fch,000h,02ch,020h,0efh,0e0h	; f503  ............, ..
	defb 0f9h,001h,0eeh,0e0h,00fh,000h,0fbh,003h,0cfh,0c0h,0ffh,000h,0fbh,003h,09fh,080h	; f513  ................
	defb 0ffh,000h,0ffh,000h,01eh,01eh,03fh,000h,0feh,000h,061h,061h,09fh,080h,0fch,000h	; f523  ......?...aa....
	defb 090h,090h,04fh,040h,0f9h,001h,000h,000h,027h,020h,0fbh,003h,000h,000h,037h,030h	; f533  ..O@....' ....70
	defb 0e2h,002h,000h,000h,017h,010h,08dh,00dh,033h,033h,023h,020h,0b0h,030h,0cch,0cch	; f543  ........33# .0..
	defb 0d8h,0d8h,028h,028h,0ffh,0ffh,0c6h,0c6h,053h,053h,0efh,0efh,0e2h,0e2h,044h,044h	; f553  ..((....SS....DD
	defb 077h,077h,092h,092h,042h,042h,0beh,0beh,0d2h,0d2h,04dh,04dh,0ddh,0ddh,004h,004h	; f563  ww..BB....MM....
	defb 045h,045h,0cah,0cah,009h,008h,036h,036h,0beh,0beh,013h,010h,09eh,01eh,082h,082h	; f573  EE....66........
	defb 02bh,028h,0cdh,00dh,040h,040h,0d3h,0d0h,0e1h,001h,0f3h,0f3h,027h,020h,0fdh,001h	; f583  +(..@@......' ..
	defb 0fch,0fch,04fh,040h,0fdh,001h,0bfh,0bfh,0dfh,0c0h,0fch,000h,07fh,07fh,0dfh,0c0h	; f593  ..O@............
	defb 0fch,000h,0ffh,0ffh,0cfh,0c0h,0fdh,001h,0f3h,0f3h,0efh,0e0h,0fdh,001h,0e1h,0e1h	; f5a3  ................
	defb 0efh,0e0h,0fch,000h,0f3h,0f3h,0cfh,0c0h,0feh,000h,0e1h,0e1h,0dfh,0c0h,0feh,000h	; f5b3  ................
	defb 012h,012h,01fh,000h,0fch,000h,0f3h,0f3h,0cfh,0c0h,0fdh,001h,0e1h,0e1h,0efh,0e0h	; f5c3  ................
	defb 0fdh,001h,0cch,0c0h,0efh,0e0h,0fch,000h,01eh,000h,00fh,000h,0ffh,000h,0ffh,000h	; f5d3  ................
	defb 0ffh,000h,0ffh,000h,0c0h,000h,0ffh,000h,0ffh,000h,01eh,01eh,03fh,000h,0feh,000h	; f5e3  ............?...
	defb 061h,061h,09fh,080h,0fch,000h,090h,090h,04fh,040h,0f9h,001h,000h,000h,027h,020h	; f5f3  aa......O@....' 
	defb 0fbh,003h,000h,000h,037h,030h,0e2h,002h,000h,000h,017h,010h,08dh,00dh,033h,033h	; f603  ....70........33
	defb 023h,020h,0b0h,030h,0cch,0cch,0d8h,0d8h,028h,028h,0ffh,0ffh,0c6h,0c6h,053h,053h	; f613  # .0....((....SS
	defb 0efh,0efh,0e2h,0e2h,044h,044h,077h,077h,092h,092h,042h,042h,0beh,0beh,0d2h,0d2h	; f623  ....DDww..BB....
	defb 04dh,04dh,0ddh,0ddh,004h,004h,045h,045h,0cah,0cah,009h,008h,036h,036h,0beh,0beh	; f633  MM....EE....66..
	defb 013h,010h,09eh,01eh,082h,082h,02bh,028h,0cdh,00dh,040h,040h,0d3h,0d0h,0e1h,001h	; f643  ......+(..@@....
	defb 0f3h,0f3h,027h,020h,0fdh,001h,0fch,0fch,04fh,040h,0fdh,001h,0bfh,0bfh,0cfh,0c0h	; f653  ..' ....O@......
	defb 0fch,000h,07fh,07fh,0efh,0e0h,0fdh,001h,0ffh,0ffh,0e7h,0e0h,0fdh,001h,0f3h,0f3h	; f663  ................
	defb 0f7h,0f0h,0fch,000h,0e0h,0e0h,0f7h,0f0h,0feh,000h,014h,010h,0f7h,0f0h,0fch,000h	; f673  ................
	defb 0f5h,0f1h,0e7h,0e0h,0fdh,001h,0e4h,0e0h,0efh,0e0h,0fdh,001h,0cdh,0c1h,00fh,000h	; f683  ................
	defb 0fch,000h,01dh,001h,0e7h,0e0h,0ffh,000h,0fch,000h,0f7h,0f0h,0ffh,000h,0feh,000h	; f693  ................
	defb 077h,070h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f6a3  wp..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f6b3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,07fh,000h,0feh,000h,03fh,03fh	; f6c3  ..............??
	defb 01fh,000h,0f8h,000h,0e1h,0e1h,0c7h,0c0h,0f3h,003h,01eh,01eh,033h,030h,0e4h,004h	; f6d3  ............30..
	defb 061h,061h,089h,088h,0c8h,008h,090h,090h,044h,044h,0d1h,011h,000h,000h,022h,022h	; f6e3  aa......DD....""
	defb 0d3h,013h,000h,000h,032h,032h,0d2h,012h,000h,000h,012h,012h,011h,011h,033h,033h	; f6f3  ....22........33
	defb 022h,022h,090h,090h,0cch,0cch,0c2h,0c2h,0c8h,0c8h,0ffh,0ffh,0d2h,0d2h,0c8h,0c8h	; f703  ""..............
	defb 0efh,0efh,091h,091h,092h,092h,077h,077h,009h,009h,0d3h,0d3h,03eh,03eh,0d5h,0d5h	; f713  ......ww....>>..
	defb 064h,064h,09ch,09ch,027h,027h,068h,068h,0fbh,0fbh,0c3h,0c3h,079h,079h,0ffh,0ffh	; f723  dd..''hh....yy..
	defb 0e6h,0e6h,033h,033h,0f3h,0f3h,0f0h,0f0h,0b3h,033h,0c0h,0c0h,0f7h,0f0h,099h,019h	; f733  ..33.....3......
	defb 0edh,0e1h,0e7h,0e0h,0d8h,018h,0e1h,0e1h,0cfh,0c0h,0cah,008h,012h,012h,01fh,000h	; f743  ................
	defb 0e0h,000h,0f3h,0f3h,0cfh,0c0h,0fdh,001h,0e1h,0e1h,0efh,0e0h,0fdh,001h,0cch,0c0h	; f753  ................
	defb 0efh,0e0h,0ffh,000h,01eh,01eh,03fh,000h,0feh,000h,061h,061h,09fh,080h,0fch,000h	; f763  ......?...aa....
	defb 090h,090h,04fh,040h,0f9h,001h,000h,000h,027h,020h,0fbh,003h,000h,000h,037h,030h	; f773  ..O@....' ....70
	defb 0fah,002h,000h,000h,017h,010h,0f1h,001h,033h,033h,023h,020h,0c6h,006h,0cch,0cch	; f783  ........33# ....
	defb 0d8h,0d8h,0d8h,018h,0ffh,0ffh,0c6h,0c6h,0d0h,010h,0efh,0efh,082h,082h,090h,010h	; f793  ................
	defb 077h,077h,002h,002h,0a1h,021h,03eh,03eh,022h,022h,0a4h,024h,0dch,0dch,0c9h,0c9h	; f7a3  ww...!>>"".$....
	defb 024h,024h,008h,008h,009h,009h,044h,044h,00ch,00ch,019h,019h,04ah,04ah,0f3h,0f3h	; f7b3  $$....DD....JJ..
	defb 0d1h,0d1h,08ah,08ah,000h,000h,011h,011h,091h,091h,000h,000h,033h,033h,0d5h,0d1h	; f7c3  ............33..
	defb 008h,008h,034h,034h,0e4h,0e0h,0ffh,0ffh,059h,058h,066h,060h,07fh,07fh,083h,080h	; f7d3  ..44....YXf`....
	defb 076h,070h,0ffh,0ffh,0dfh,0c0h,036h,030h,0ffh,0ffh,0dfh,0c0h,0b0h,030h,0ffh,0ffh	; f7e3  vp....60.....0..
	defb 0cfh,0c0h,099h,019h,0f3h,0f3h,0efh,0e0h,0d9h,019h,0e1h,0e1h,0efh,0e0h,0c9h,009h	; f7f3  ................
	defb 0edh,0e1h,0efh,0e0h,0e1h,001h,0edh,0e1h,0efh,0e0h,0fch,000h,00ch,000h,00fh,000h	; f803  ................
	defb 0fdh,001h,0edh,0e1h,0efh,0e0h,0fch,000h,0edh,0e1h,0cfh,0c0h,0feh,000h,06dh,061h	; f813  ..............ma
	defb 09fh,080h,0ffh,000h,01eh,01eh,03fh,000h,0feh,000h,061h,061h,09fh,080h,0fch,000h	; f823  ......?...aa....
	defb 090h,090h,04fh,040h,0f9h,001h,000h,000h,027h,020h,0c3h,003h,000h,000h,037h,030h	; f833  ..O@....' ....70
	defb 09eh,01eh,000h,000h,011h,010h,023h,023h,033h,033h,02ch,02ch,040h,040h,0cch,0cch	; f843  ......##33,,@@..
	defb 0d3h,0d3h,040h,040h,0ffh,0ffh,0c1h,0c1h,088h,088h,0efh,0efh,081h,081h,08dh,08dh	; f853  ..@@............
	defb 077h,077h,011h,011h,094h,094h,0beh,0beh,021h,021h,0d4h,0d4h,01ch,01ch,009h,009h	; f863  ww......!!......
	defb 0f2h,0f2h,008h,008h,009h,009h,062h,062h,00ch,00ch,011h,011h,072h,072h,0f3h,0f3h	; f873  ......bb....rr..
	defb 0dah,0dah,031h,031h,000h,000h,02ah,02ah,0b1h,031h,000h,000h,036h,036h,098h,018h	; f883  ..11..**.1..66..
	defb 088h,088h,054h,054h,0dah,018h,0ffh,0ffh,0fdh,0fch,0cah,008h,07fh,07fh,099h,098h	; f893  ..TT............
	defb 0e2h,000h,0ffh,0ffh,0c3h,0c0h,0feh,000h,0ffh,0ffh,0dfh,0c0h,0fch,000h,0ffh,0ffh	; f8a3  ................
	defb 0cfh,0c0h,0fdh,001h,0f3h,0f3h,0efh,0e0h,0fdh,001h,0e1h,0e1h,0efh,0e0h,0fdh,001h	; f8b3  ................
	defb 0e1h,0e1h,0efh,0e0h,0fdh,001h,0f3h,0f3h,0efh,0e0h,0fch,000h,0e1h,0e1h,0cfh,0c0h	; f8c3  ................
	defb 0feh,000h,012h,012h,01fh,000h,0fch,000h,0f3h,0f3h,0cfh,0c0h,0fdh,001h,0e1h,0e1h	; f8d3  ................
	defb 0efh,0e0h,0ffh,000h,003h,000h,0ffh,000h,0fch,000h,078h,078h,0ffh,000h,0f9h,001h	; f8e3  ..........xx....
	defb 086h,086h,07fh,000h,0f2h,002h,001h,001h,03fh,000h,0e4h,004h,000h,000h,09fh,080h	; f8f3  ........?.......
	defb 0ech,00ch,000h,000h,0dfh,0c0h,0e8h,008h,000h,000h,05fh,040h,0e4h,004h,000h,000h	; f903  .........._@....
	defb 08fh,080h,0e2h,002h,001h,001h,067h,060h,08dh,00dh,002h,002h,093h,090h,030h,030h	; f913  ......g`......00
	defb 084h,084h,00bh,008h,046h,046h,001h,001h,089h,088h,040h,040h,010h,010h,005h,004h	; f923  ....FF....@@....
	defb 050h,050h,020h,020h,004h,004h,050h,050h,020h,020h,002h,002h,030h,030h,020h,020h	; f933  PP  ..PP  ..00  
	defb 022h,022h,090h,010h,010h,010h,02ch,02ch,0c8h,008h,010h,010h,049h,048h,0e4h,004h	; f943  ""....,,....IH..
	defb 010h,010h,0b3h,0b0h,0f2h,002h,021h,021h,007h,000h,0fbh,003h,0ffh,0ffh,07fh,000h	; f953  ......!!........
	defb 0f9h,001h,0feh,0feh,07fh,000h,0f3h,003h,0ffh,0ffh,07fh,000h,0f7h,007h,0ffh,0ffh	; f963  ................
	defb 03fh,000h,0f7h,007h,09fh,09fh,0bfh,080h,0e3h,003h,087h,087h,0bfh,080h,0ech,00ch	; f973  ?...............
	defb 027h,007h,0bfh,080h,0efh,00fh,0a7h,087h,03fh,000h,0e7h,007h,02fh,00fh,03fh,000h	; f983  '.......?.../.?.
	defb 0f0h,000h,060h,000h,0bfh,080h,0ffh,000h,0e7h,007h,0bfh,080h,0ffh,000h,0efh,00fh	; f993  ..`.............
	defb 03fh,000h,0fch,000h,078h,078h,0ffh,000h,0f9h,001h,086h,086h,07fh,000h,0f2h,002h	; f9a3  ?...xx..........
	defb 001h,001h,03fh,000h,0e4h,004h,000h,000h,09fh,080h,0ech,00ch,000h,000h,0dfh,0c0h	; f9b3  ..?.............
	defb 0e8h,008h,000h,000h,05fh,040h,0e4h,004h,000h,000h,08fh,080h,0e2h,002h,001h,001h	; f9c3  ...._@..........
	defb 067h,060h,08dh,00dh,002h,002h,093h,090h,030h,030h,084h,084h,00bh,008h,046h,046h	; f9d3  g`......00....FF
	defb 001h,001h,089h,088h,040h,040h,010h,010h,005h,004h,050h,050h,020h,020h,004h,004h	; f9e3  ....@@....PP  ..
	defb 050h,050h,020h,020h,002h,002h,030h,030h,020h,020h,022h,022h,090h,010h,010h,010h	; f9f3  PP  ..00  ""....
	defb 02ch,02ch,0c8h,008h,010h,010h,049h,048h,0e4h,004h,010h,010h,0b3h,0b0h,0f2h,002h	; fa03  ,,....IH........
	defb 021h,021h,007h,000h,0fbh,003h,0ffh,0ffh,07fh,000h,0f9h,001h,0feh,0feh,07fh,000h	; fa13  !!..............
	defb 0fbh,003h,0ffh,0ffh,07fh,000h,0f3h,003h,0ffh,0ffh,03fh,000h,0f7h,007h,0ffh,0ffh	; fa23  ..........?.....
	defb 0bfh,080h,0f7h,007h,0cfh,0cfh,0bfh,080h,0f7h,007h,087h,087h,0bfh,080h,0f3h,003h	; fa33  ................
	defb 0cfh,0cfh,03fh,000h,0f4h,004h,000h,000h,0bfh,080h,0f7h,007h,087h,087h,0bfh,080h	; fa43  ..?.............
	defb 0f3h,003h,0cfh,0cfh,03fh,000h,0f8h,000h,000h,000h,07fh,000h,0ffh,000h,0ffh,000h	; fa53  ....?...........
	defb 0ffh,000h,0ffh,000h,003h,000h,0ffh,000h,0fch,000h,078h,078h,0ffh,000h,0f9h,001h	; fa63  ..........xx....
	defb 086h,086h,07fh,000h,0f2h,002h,001h,001h,03fh,000h,0e4h,004h,000h,000h,09fh,080h	; fa73  ........?.......
	defb 0ech,00ch,000h,000h,0dfh,0c0h,0e8h,008h,000h,000h,05fh,040h,0e4h,004h,000h,000h	; fa83  .........._@....
	defb 08fh,080h,0e2h,002h,001h,001h,067h,060h,08dh,00dh,002h,002h,093h,090h,030h,030h	; fa93  ......g`......00
	defb 084h,084h,00bh,008h,046h,046h,001h,001h,089h,088h,040h,040h,010h,010h,005h,004h	; faa3  ....FF....@@....
	defb 050h,050h,020h,020h,004h,004h,050h,050h,020h,020h,002h,002h,030h,030h,020h,020h	; fab3  PP  ..PP  ..00  
	defb 022h,022h,090h,010h,010h,010h,02ch,02ch,0c8h,008h,010h,010h,049h,048h,0e4h,004h	; fac3  ""....,,....IH..
	defb 010h,010h,0b3h,0b0h,0f2h,002h,021h,021h,007h,000h,0fbh,003h,0ffh,0ffh,07fh,000h	; fad3  ......!!........
	defb 0f9h,001h,0feh,0feh,03fh,000h,0fbh,003h,0ffh,0ffh,09fh,080h,0f3h,003h,0ffh,0ffh	; fae3  ....?...........
	defb 0dfh,0c0h,0f7h,007h,0e7h,0e7h,0dfh,0c0h,0f7h,007h,083h,083h,08fh,080h,0f7h,007h	; faf3  ................
	defb 0b8h,080h,06fh,060h,0f3h,003h,09bh,083h,0efh,0e0h,0f3h,003h,0d9h,0c1h,0cfh,0c0h	; fb03  ..o`............
	defb 0f4h,004h,01ch,000h,01fh,000h,0f7h,007h,09fh,080h,0ffh,000h,0f3h,003h,0dfh,0c0h	; fb13  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fb23  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fb33  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,007h,000h	; fb43  ................
	defb 0ffh,000h,0f8h,000h,0f1h,0f0h,0ffh,000h,0f3h,003h,00ch,00ch,0ffh,000h,0e4h,004h	; fb53  ................
	defb 002h,002h,07fh,000h,0c8h,008h,001h,001h,03fh,000h,0d8h,018h,001h,001h,0bfh,080h	; fb63  ........?.......
	defb 0d0h,010h,000h,000h,0bfh,080h,00bh,00bh,09dh,09dh,01fh,000h,07ch,07ch,063h,063h	; fb73  ............||cc
	defb 0cfh,0c0h,0c0h,0c0h,000h,000h,02fh,020h,080h,080h,000h,000h,02fh,020h,083h,083h	; fb83  ....../ ..../ ..
	defb 026h,026h,020h,020h,080h,080h,020h,020h,012h,012h,048h,048h,040h,040h,056h,056h	; fb93  &&  ..  ..HH@@VV
	defb 04ch,04ch,041h,041h,08ch,08ch,033h,033h,0feh,0feh,02dh,02ch,09bh,01bh,0feh,0feh	; fba3  LLAA..33..-,....
	defb 07dh,07ch,0c7h,007h,0ffh,0ffh,059h,058h,0efh,00fh,09fh,09fh,09bh,098h,0e7h,007h	; fbb3  }|....YX........
	defb 00fh,00fh,033h,030h,0e7h,007h,09eh,09eh,037h,030h,0e8h,008h,091h,091h,027h,020h	; fbc3  ..30....70....' 
	defb 0efh,00fh,00fh,00fh,00fh,000h,0e7h,007h,09eh,09eh,07fh,000h,0f0h,000h,000h,000h	; fbd3  ................
	defb 0ffh,000h,0feh,000h,03ch,03ch,07fh,000h,0fch,000h,0c3h,0c3h,03fh,000h,0f9h,001h	; fbe3  ....<<......?...
	defb 000h,000h,09fh,080h,0f2h,002h,000h,000h,04fh,040h,0f6h,006h,000h,000h,06fh,060h	; fbf3  ........O@....o`
	defb 0f4h,004h,000h,000h,02fh,020h,0e2h,002h,000h,000h,047h,040h,08dh,00dh,000h,000h	; fc03  ..../ ....G@....
	defb 0b1h,0b0h,0b0h,030h,081h,081h,00dh,00ch,0a0h,020h,042h,042h,005h,004h,020h,020h	; fc13  ...0..... BB..  
	defb 000h,000h,0c5h,0c4h,043h,043h,008h,008h,004h,004h,048h,048h,010h,010h,002h,002h	; fc23  ....CC....HH....
	defb 048h,048h,010h,010h,002h,002h,098h,098h,010h,010h,021h,021h,094h,094h,008h,008h	; fc33  HH........!!....
	defb 029h,029h,094h,094h,008h,008h,029h,029h,0a2h,0a2h,008h,008h,045h,045h,0aah,0a2h	; fc43  ))....))....EE..
	defb 010h,010h,055h,045h,0c8h,0c0h,0ffh,0ffh,013h,003h,01dh,001h,0ffh,0ffh,0b7h,087h	; fc53  ..UE............
	defb 0fdh,001h,0ffh,0ffh,0b6h,086h,0f9h,001h,0ffh,0ffh,086h,086h,0fbh,003h,0e7h,0e7h	; fc63  ................
	defb 0cch,0cch,0fbh,003h,0c3h,0c3h,0cdh,0cch,0fbh,003h,0dbh,0c3h,0c9h,0c8h,0fbh,003h	; fc73  ................
	defb 0c3h,0c3h,0c3h,0c0h,0f9h,001h,0e7h,0e7h,09fh,080h,0fch,000h,000h,000h,03fh,000h	; fc83  ..............?.
	defb 0fdh,001h,0c3h,0c3h,0bfh,080h,0fdh,001h,0e7h,0e7h,0bfh,080h,0fch,000h,0e7h,0e7h	; fc93  ................
	defb 03fh,000h,0ffh,000h,01eh,01eh,03fh,000h,0feh,000h,061h,061h,09fh,080h,0fch,000h	; fca3  ?.....?...aa....
	defb 080h,080h,04fh,040h,0f9h,001h,000h,000h,027h,020h,0fbh,003h,000h,000h,037h,030h	; fcb3  ..O@....' ....70
	defb 082h,002h,000h,000h,017h,010h,03dh,03dh,000h,000h,021h,020h,043h,043h,080h,080h	; fcc3  ......==..! CC..
	defb 05ch,05ch,080h,080h,040h,040h,0a2h,0a2h,090h,090h,021h,021h,001h,001h,048h,048h	; fcd3  \\..@@....!!..HH
	defb 000h,000h,001h,001h,048h,048h,0c4h,0c4h,0cbh,0cbh,024h,024h,008h,008h,00ah,00ah	; fce3  ....HH....$$....
	defb 0a4h,024h,008h,008h,00bh,00bh,0a2h,022h,008h,008h,019h,019h,09ah,01ah,004h,004h	; fcf3  .$....."........
	defb 011h,011h,0cdh,00dh,004h,004h,02fh,02fh,0e1h,001h,004h,004h,023h,023h,0fch,000h	; fd03  ......//....##..
	defb 088h,088h,046h,046h,0feh,000h,080h,080h,056h,046h,0feh,000h,07fh,07fh,094h,084h	; fd13  ..FF....VF......
	defb 0feh,000h,0ffh,0ffh,0d1h,0c0h,0feh,000h,0ffh,0ffh,0dfh,0c0h,0fch,000h,0ffh,0ffh	; fd23  ................
	defb 0cfh,0c0h,0fdh,001h,0f3h,0f3h,0efh,0e0h,0fdh,001h,0e1h,0e1h,0efh,0e0h,0fdh,001h	; fd33  ................
	defb 0e1h,0e1h,0efh,0e0h,0fdh,001h,0f3h,0f3h,0efh,0e0h,0fch,000h,0e1h,0e1h,0cfh,0c0h	; fd43  ................
	defb 0fdh,001h,00ch,000h,02fh,020h,0fdh,001h,0e1h,0e1h,0efh,0e0h,0fch,000h,0f3h,0f3h	; fd53  ..../ ..........
	defb 0cfh,0c0h	; fd63

; ----------------------------------------------------------------------
; DATOS recompensa: En BCD
;   0xfd65..0xfd67  (2 bytes)
DATA_recompensa:
	defb 020h,000h	; fd65

; ----------------------------------------------------------------------
; DATOS color_del_suelo: Lo que se puede pisar
;   0xfd67..0xfd68  (1 bytes)
DATA_color_del_suelo:
	defb 01ah	; fd67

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
	defb 001h	; fd98
