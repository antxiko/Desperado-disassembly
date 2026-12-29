; ==========================================================================
; DESPERADO - MSX (Topo Soft) - la fase 5, la orilla
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0acf8


; ======================================================================
; CODIGO 0xacf8..0xada1  (169 bytes)
; ======================================================================


enemigo_1:		; Tipo 1
	jp anda_y_dispara		;acf8   ; va en linea recta, se para, tira cinco veces y se marcha
enemigo_2:		; Tipo 2
	jp el_que_no_muere		;acfb   ; baja dos puntos por imagen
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
entrada_curva:		; El disparo que vuelve
	jp curva_del_disparo		;ad0d   ; el disparo de clase 7 frena y vuelve, segun la tabla
el_que_no_muere:		; Baja dos puntos por imagen; un tiro solo lo frena
	ld a,(ix+00ch)		;ad10   ; si un tiro lo ha frenado
	and a			;ad13   ; es cero? (si un tiro lo ha frenado)
	jr z,sigue_bajando		;ad14   ; si: dos puntos
	ld l,(ix+001h)		;ad16   ; X
	ld h,(ix+002h)		;ad19   ; Y
	ld (0901ch),hl		;ad1c   ; guarda la X de lo que se pinta
	ld (09018h),hl		;ad1f   ; guarda la X nueva
	ld hl,0ada3h		;ad22
	ld a,(ix+003h)		;ad25   ; lo que tarda en volver a bajar
	dec a			;ad28   ; lo que tarda en volver a bajar - 1
	ld (ix+003h),a		;ad29   ; guarda lo que tarda en volver a bajar
	jr z,vuelve_a_bajar		;ad2c   ; si: se le ha pasado
	jr coloca_y_pinta_D		;ad2e   ; choques y el dibujo que toca
vuelve_a_bajar:		; Se le ha pasado
	ld (ix+00ch),000h		;ad30   ; si un tiro lo ha frenado, a cero
	jr coloca_y_pinta_D		;ad34   ; choques y el dibujo que toca
sigue_bajando:		; Dos puntos
	ld a,(ix+001h)		;ad36   ; X
	ld (0901ch),a		;ad39   ; guarda la X de lo que se pinta
	ld (09018h),a		;ad3c   ; guarda la X nueva
	ld a,(ix+002h)		;ad3f   ; Y
	ld (0901dh),a		;ad42   ; guarda la Y de lo que se pinta
	add a,002h		;ad45   ; Y + 2
	ld (ix+002h),a		;ad47   ; guarda Y
	ld (09019h),a		;ad4a   ; guarda la Y nueva
	ld hl,0ad9fh		;ad4d
coloca_y_pinta_D:		; Choques y el dibujo que toca
	push hl			;ad50   ; guarda HL: hace falta para otra cosa (si ha salido de la pantalla)
	call 09eb0h		;ad51   ; si ha salido de la pantalla, suelta sus sprites
	pop hl			;ad54   ; HL otra vez: tipo
	ld a,(ix+000h)		;ad55   ; tipo
	and a			;ad58   ; es cero? (tipo)
	ret z			;ad59   ; sale de coloca_y_pinta_D si es cero: tipo
	push hl			;ad5a   ; guarda HL: hace falta para otra cosa (choca con el decorado y con los demas)
	call 092d6h		;ad5b   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;ad5e   ; la X nueva
	ld (ix+001h),l		;ad61   ; guarda X
	ld (ix+002h),h		;ad64   ; guarda Y
	ld a,l			;ad67   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;ad68   ; guarda la X de lo que se pinta
	ld a,h			;ad6b   ; la X nueva, byte alto, a A
	ld (0901dh),a		;ad6c   ; guarda la Y de lo que se pinta
	ld a,(ix+008h)		;ad6f   ; que dibujo lleva
	inc a			;ad72   ; que dibujo lleva + 1
	and 001h		;ad73   ; que dibujo lleva: solo los bits de 1
	ld (ix+008h),a		;ad75   ; guarda que dibujo lleva
	inc a			;ad78   ; que dibujo lleva + 1
	pop hl			;ad79   ; HL otra vez, como en 0xAD5A
coloca_y_pinta_D_1:
	inc hl			;ad7a   ; HL al byte siguiente, para la proxima
	inc hl			;ad7b   ; HL al byte siguiente, que es el que toca
	dec a			;ad7c   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_D_1		;ad7d   ; no: atras, a 0xAD7A
	ld a,(hl)			;ad7f   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;ad80   ; guarda el dibujo que toca
	inc hl			;ad83   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;ad84   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;ad85   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;ad88   ; sus sprites
	ld (09023h),a		;ad8b   ; guarda el primer sprite de la figura
	ld a,001h		;ad8e   ; 1, para el primer color
	ld (09024h),a		;ad90   ; guarda el primer color
	ld (09025h),a		;ad93   ; guarda el segundo color
	ld a,003h		;ad96   ; 3, para el tercer color
	ld (09026h),a		;ad98   ; guarda el tercer color
	ld (09027h),a		;ad9b   ; guarda el cuarto color
	jp 09c04h		;ad9e   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_1: Donde esta cada dibujo, y sus colores si los lleva
;   0xada1..0xada9  (8 bytes)
DATA_dibujos_1:
	defb 0e5h,0e6h,065h,0e7h,0edh,0e7h,065h,0e8h	; ada1  ..e...e.

; ======================================================================
; CODIGO 0xada9..0xb01d  (628 bytes)
; ======================================================================


sale_uno_al_azar:		; Con el jefe en pantalla siguen saliendo enemigos
	ld hl,(09010h)		;ada9   ; la lista de los enemigos que salen
	ld a,(hl)			;adac   ; lee la lista de los enemigos que salen
	inc a			;adad   ; la lista de los enemigos que salen + 1
	ret nz			;adae   ; sale de sale_uno_al_azar si no es cero
	ld a,(09013h)		;adaf   ; la cuenta hasta el enemigo siguiente
	inc a			;adb2   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;adb3   ; guarda la cuenta hasta el enemigo siguiente
	cp 005h		;adb6   ; la cuenta hasta el enemigo siguiente: 5?
	ret c			;adb8   ; sale de sale_uno_al_azar si es menor
	xor a			;adb9   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;adba   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;adbd   ; los enemigos
	ld b,004h		;adc1   ; 4 vueltas
sale_uno_al_azar_1:
	ld a,(ix+000h)		;adc3   ; tipo
	and a			;adc6   ; es cero? (tipo)
	jr z,elige_su_tipo		;adc7   ; si: de tres
	ld de,0000eh		;adc9   ; 14: para sumarlo
	add ix,de		;adcc   ; IX, 14 mas: a lo que sigue
	djnz sale_uno_al_azar_1		;adce   ; repite desde 0xADC3, 4 vueltas: tipo
	ret			;add0   ; fin de sale_uno_al_azar
elige_su_tipo:		; De tres
	ld a,r		;add1   ; un numero al azar: el registro R
	and 003h		;add3   ; un numero al azar: solo los bits de 3
	inc a			;add5   ; un numero al azar + 1
	and 003h		;add6   ; un numero al azar: solo los bits de 3
	ld (ix+000h),a		;add8   ; guarda tipo
	cp 001h		;addb   ; un numero al azar: 1?
	jr z,nace_A		;addd   ; si: ficha del que se para y tira
	cp 002h		;addf   ; un numero al azar: 2?
	jr z,nace_B		;ade1   ; si: ficha del que cambia de idea
	cp 003h		;ade3   ; un numero al azar: 3?
	jp z,nace_C		;ade5   ; si: ficha del tercero
	ret			;ade8   ; fin de elige_su_tipo
nace_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;ade9   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;aded   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;adf1   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;adf5   ; si esta andando: 1
	ld (ix+00bh),00ah		;adf9   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;adfd   ; cada cuanto tira: 0x0A
	call sitio_al_azar		;ae01   ; de cuatro sitios
	ld (ix+001h),b		;ae04   ; guarda X
	ld (ix+002h),c		;ae07   ; guarda Y
	ld (ix+003h),d		;ae0a   ; guarda velocidad en X
	ld (ix+004h),e		;ae0d   ; guarda velocidad en Y
	ld (ix+005h),h		;ae10   ; guarda velocidad en X para irse
	ld (ix+006h),l		;ae13   ; guarda velocidad en Y para irse
	jp 095beh		;ae16   ; uno de los cuatro grupos libres
nace_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;ae19   ; lo que hace: 1
	ld (ix+004h),00fh		;ae1d   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;ae21   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;ae25   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;ae29
	ld (ix+00ch),000h		;ae2d   ; hacia donde mira, a cero
	call sitio_al_azar		;ae31   ; de cuatro sitios
	ld (ix+001h),b		;ae34   ; guarda X
	ld (ix+002h),c		;ae37   ; guarda Y
	ld (ix+006h),h		;ae3a   ; guarda velocidad en X para irse
	ld (ix+007h),l		;ae3d   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;ae40   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;ae43   ; guarda velocidad en Y al entrar
	jp 095beh		;ae46   ; uno de los cuatro grupos libres
nace_C:		; Ficha del tercero
	ld (ix+007h),001h		;ae49   ; dato 7 de la ficha, segun el tipo: 1
	ld (ix+008h),014h		;ae4d   ; dato 8 de la ficha, segun el tipo: 0x14
	ld (ix+009h),005h		;ae51   ; dato 9 de la ficha, segun el tipo: 5
	ld (ix+00ah),00ah		;ae55   ; dato 10 de la ficha, segun el tipo: 0x0A
	ld (ix+00bh),000h		;ae59   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;ae5d   ; dato 12 de la ficha, segun el tipo, a cero
	call sitio_al_azar		;ae61   ; de cuatro sitios
	ld (ix+001h),b		;ae64   ; guarda X
	ld (ix+002h),c		;ae67   ; guarda Y
	ld (ix+003h),d		;ae6a   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;ae6d   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;ae70   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;ae73   ; guarda dato 6 de la ficha, segun el tipo
	jp 095beh		;ae76   ; uno de los cuatro grupos libres
sitio_al_azar:		; De cuatro sitios
	ld a,r		;ae79   ; un numero al azar: el registro R
	and 006h		;ae7b   ; un numero al azar: solo los bits de 6
	ld h,000h		;ae7d
	ld l,a			;ae7f   ; un numero al azar, a L
	ld de,0b01dh		;ae80   ; cuatro
	add hl,de			;ae83   ; HL + cuatro
	inc hl			;ae84   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;ae85   ; lee el byte que toca
	dec hl			;ae86   ; HL, al byte de antes de cuatro
	cp 001h		;ae87   ; cuatro: 1?
	jr z,sale_por_la_derecha		;ae89   ; si: B, C el sitio
	cp 002h		;ae8b   ; cuatro: 2?
	jr z,sale_por_la_izquierda		;ae8d   ; si: B, C el sitio
	cp 003h		;ae8f   ; cuatro: 3?
	jr z,sale_por_abajo		;ae91   ; si: B, C el sitio
	cp 004h		;ae93   ; cuatro: 4?
	jr z,sale_por_arriba		;ae95   ; si: B, C el sitio
	ret			;ae97   ; fin de sitio_al_azar
sale_por_la_derecha:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;ae98   ; lee el byte que toca: 162 vueltas
	ld b,0a2h		;ae99   ; 162 vueltas
	ld c,a			;ae9b   ; cuatro, a C
	ld d,0feh		;ae9c
	ld e,000h		;ae9e
	ld h,002h		;aea0
	ld l,000h		;aea2
	ret			;aea4   ; fin de sale_por_la_derecha
sale_por_la_izquierda:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;aea5   ; lee el byte que toca: 204 vueltas
	ld b,0cch		;aea6   ; 204 vueltas
	ld c,a			;aea8   ; cuatro, a C
	ld d,002h		;aea9
	ld e,000h		;aeab
	ld h,0feh		;aead
	ld l,000h		;aeaf
	ret			;aeb1   ; fin de sale_por_la_izquierda
sale_por_abajo:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;aeb2   ; lee el byte que toca
	ld b,a			;aeb3   ; cuatro, a B
	ld c,0ech		;aeb4
	ld d,000h		;aeb6
	ld e,002h		;aeb8
	ld h,000h		;aeba
	ld l,0feh		;aebc
	ret			;aebe   ; fin de sale_por_abajo
sale_por_arriba:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;aebf   ; lee el byte que toca
	ld b,a			;aec0   ; cuatro, a B
	ld c,0c0h		;aec1
	ld d,000h		;aec3
	ld e,0feh		;aec5
	ld h,000h		;aec7
	ld l,002h		;aec9
	ret			;aecb   ; fin de sale_por_arriba
sale_el_de_la_lista:		; Cuando pasan las imagenes que dice, mete el siguiente
	ld hl,(09010h)		;aecc   ; la lista de los enemigos que salen
	ld a,(hl)			;aecf   ; lee la lista de los enemigos que salen
	cp 0ffh		;aed0   ; es 0xFF?
	jp z,avisa_al_jefe		;aed2   ; si: se acabo la lista
	ld a,(09013h)		;aed5   ; la cuenta hasta el enemigo siguiente
	cp (hl)			;aed8   ; la cuenta hasta el enemigo siguiente, contra la lista de los enemigos que salen
	jr z,sale_el_de_la_lista_1		;aed9   ; si: adelante, a 0xAEE0: la cuenta hasta el enemigo siguiente
	inc a			;aedb   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;aedc   ; guarda la cuenta hasta el enemigo siguiente
	ret			;aedf   ; fin de sale_el_de_la_lista
sale_el_de_la_lista_1:
	xor a			;aee0   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;aee1   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;aee4   ; los enemigos
	ld b,006h		;aee8   ; 6 vueltas
busca_ficha_libre:		; Si no hay, se lo salta
	ld a,(ix+000h)		;aeea   ; tipo
	and a			;aeed   ; es cero? (tipo)
	jr z,mete_al_de_la_lista		;aeee   ; si: los dos bits de abajo dicen que es
	ld de,0000eh		;aef0   ; 14: para sumarlo
	add ix,de		;aef3   ; IX, 14 mas: a lo que sigue
	djnz busca_ficha_libre		;aef5   ; repite desde 0xAEEA, 6 vueltas: tipo
	ld de,00003h		;aef7   ; 3: para sumarlo
	add hl,de			;aefa   ; HL + 3: para sumarlo
	ld (09010h),hl		;aefb   ; guarda la lista de los enemigos que salen
	ret			;aefe   ; fin de busca_ficha_libre
mete_al_de_la_lista:		; Los dos bits de abajo dicen que es
	inc hl			;aeff   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;af00   ; lee el byte que toca
	and 003h		;af01   ; A: solo los bits de 3
	inc a			;af03
	ld (ix+000h),a		;af04   ; guarda tipo
	cp 001h		;af07   ; 1?
	jr z,nace_de_la_lista_A		;af09   ; si: ficha del que se para y tira
	cp 002h		;af0b   ; 2?
	jr z,nace_de_la_lista_B		;af0d   ; si: ficha del que cambia de idea
	cp 003h		;af0f   ; 3?
	jp z,nace_de_la_lista_C		;af11   ; si: ficha del tercero
	cp 004h		;af14   ; 4?
	jr z,suelta_una_estrella		;af16   ; si: el tipo 4 es el objeto
	ret			;af18   ; fin de mete_al_de_la_lista
suelta_una_estrella:		; El tipo 4 es el objeto
	xor a			;af19   ; A a cero, y sin acarreo
	ld (ix+000h),000h		;af1a   ; tipo, a cero
	ld a,004h		;af1e   ; 4, para que objeto hay
	ld (0902dh),a		;af20   ; guarda que objeto hay
	inc hl			;af23   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;af24   ; lee el byte que toca: la X del objeto
	ld (0902eh),a		;af25   ; guarda la X del objeto
	ld a,0f5h		;af28   ; 0xF5, para la Y del objeto
	ld (0902fh),a		;af2a   ; guarda la Y del objeto
	inc hl			;af2d   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;af2e   ; guarda la lista de los enemigos que salen
	ret			;af31   ; fin de suelta_una_estrella
nace_de_la_lista_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;af32   ; lo que hace: 1
	ld (ix+004h),00fh		;af36   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;af3a   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;af3e   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;af42
	ld (ix+00ch),000h		;af46   ; hacia donde mira, a cero
	push hl			;af4a   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;af4b   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;af4e   ; guarda X
	ld (ix+002h),c		;af51   ; guarda Y
	ld (ix+006h),h		;af54   ; guarda velocidad en X para irse
	ld (ix+007h),l		;af57   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;af5a   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;af5d   ; guarda velocidad en Y al entrar
	pop hl			;af60   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;af61   ; HL al byte siguiente, para la proxima
	inc hl			;af62   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;af63   ; guarda la lista de los enemigos que salen
	jp 095beh		;af66   ; uno de los cuatro grupos libres
nace_de_la_lista_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;af69   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;af6d   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;af71   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;af75   ; si esta andando: 1
	ld (ix+00bh),00ah		;af79   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;af7d   ; cada cuanto tira: 0x0A
guarda_su_ficha:		; Sitio, entrada y salida
	push hl			;af81   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;af82   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;af85   ; guarda X
	ld (ix+002h),c		;af88   ; guarda Y
	ld (ix+003h),d		;af8b   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;af8e   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;af91   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;af94   ; guarda dato 6 de la ficha, segun el tipo
	pop hl			;af97   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;af98   ; HL al byte siguiente, para la proxima
	inc hl			;af99   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;af9a   ; guarda la lista de los enemigos que salen
	jp 095beh		;af9d   ; uno de los cuatro grupos libres
nace_de_la_lista_C:		; Ficha del tercero
	ld (ix+007h),001h		;afa0   ; dato 7 de la ficha, segun el tipo: 1
	ld (ix+008h),014h		;afa4   ; dato 8 de la ficha, segun el tipo: 0x14
	ld (ix+009h),005h		;afa8   ; dato 9 de la ficha, segun el tipo: 5
	ld (ix+00ah),00ah		;afac   ; dato 10 de la ficha, segun el tipo: 0x0A
	ld (ix+00bh),000h		;afb0   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;afb4   ; dato 12 de la ficha, segun el tipo, a cero
	jr guarda_su_ficha		;afb8   ; sitio, entrada y salida
por_donde_sale:		; Los bits 4 a 6 dicen por que lado
	ld a,(hl)			;afba   ; lee el byte que toca
	bit 4,a		;afbb   ; bit 4 de A?
	jr nz,por_donde_sale_4		;afbd   ; si: adelante, a 0xAFEF
	bit 5,a		;afbf   ; bit 5 de A?
	jr nz,por_donde_sale_6		;afc1   ; si: adelante, a 0xB003
	bit 6,a		;afc3   ; bit 6 de A?
	jr nz,por_donde_sale_2		;afc5   ; si: adelante, a 0xAFDB
	ld c,0c0h		;afc7
	inc hl			;afc9   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;afca
	ld d,000h		;afcb
	ld e,0feh		;afcd
	ld h,000h		;afcf
	bit 3,a		;afd1   ; bit 3 de A?
	jr z,por_donde_sale_1		;afd3   ; no: adelante, a 0xAFD8
	ld l,002h		;afd5
	ret			;afd7   ; fin de por_donde_sale
por_donde_sale_1:
	ld l,0feh		;afd8
	ret			;afda   ; fin de por_donde_sale
por_donde_sale_2:
	ld c,0ech		;afdb
	inc hl			;afdd   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;afde
	ld d,000h		;afdf
	ld e,002h		;afe1
	ld h,000h		;afe3
	bit 3,a		;afe5   ; bit 3 de A?
	jr z,por_donde_sale_3		;afe7   ; no: adelante, a 0xAFEC
	ld l,0feh		;afe9
	ret			;afeb   ; fin de por_donde_sale
por_donde_sale_3:
	ld l,002h		;afec
	ret			;afee   ; fin de por_donde_sale
por_donde_sale_4:
	ld b,0cch		;afef
	inc hl			;aff1   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;aff2
	ld d,002h		;aff3
	ld e,000h		;aff5
	ld l,000h		;aff7
	bit 2,a		;aff9   ; bit 2 de A?
	jr z,por_donde_sale_5		;affb   ; no: adelante, a 0xB000
	ld h,0feh		;affd
	ret			;afff   ; fin de por_donde_sale
por_donde_sale_5:
	ld h,002h		;b000
	ret			;b002   ; fin de por_donde_sale
por_donde_sale_6:
	ld b,0a2h		;b003
	inc hl			;b005   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b006
	ld d,0feh		;b007
	ld e,000h		;b009
	ld l,000h		;b00b
	bit 2,a		;b00d   ; bit 2 de A?
	jr z,por_donde_sale_7		;b00f   ; no: adelante, a 0xB014
	ld h,002h		;b011
	ret			;b013   ; fin de por_donde_sale
por_donde_sale_7:
	ld h,0feh		;b014
	ret			;b016   ; fin de por_donde_sale
avisa_al_jefe:		; Se acabo la lista: sale el jefe
	ld a,001h		;b017   ; 1, para si ha salido el jefe
	ld (0fd68h),a		;b019   ; guarda si ha salido el jefe
	ret			;b01c   ; fin de avisa_al_jefe

; ----------------------------------------------------------------------
; DATOS sitios_de_salida: Cuatro: donde y por que lado
;   0xb01d..0xb025  (8 bytes)
DATA_sitios_de_salida:
	defb 040h,003h,050h,003h,078h,002h,028h,004h	; b01d  @.P.x.(.

; ======================================================================
; CODIGO 0xb025..0xb101  (220 bytes)
; ======================================================================


anda_y_dispara:		; Va en linea recta, se para, tira cinco veces y se marcha
	ld a,(ix+001h)		;b025   ; X
	ld (0901ch),a		;b028   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b02b   ; Y
	ld (0901dh),a		;b02e   ; guarda la Y de lo que se pinta
	ld a,(ix+00ah)		;b031   ; si esta andando
	and a			;b034   ; es cero? (si esta andando)
	jr z,esta_parado		;b035   ; si: cuenta hasta el tiro siguiente
	ld a,(ix+009h)		;b037   ; lo que tarda en pararse
	cp 0ffh		;b03a   ; es 0xFF? (lo que tarda en pararse)
	jr z,sigue_andando		;b03c   ; si: un paso mas
	dec a			;b03e   ; lo que tarda en pararse - 1
	ld (ix+009h),a		;b03f   ; guarda lo que tarda en pararse
	jr z,se_para		;b042   ; si: coge la velocidad con la que se ira
sigue_andando:		; Un paso mas
	ld a,(ix+001h)		;b044   ; X
	add a,(ix+003h)		;b047   ; velocidad en X
	ld (ix+001h),a		;b04a   ; guarda X
	ld a,(ix+002h)		;b04d   ; Y
	add a,(ix+004h)		;b050   ; velocidad en Y
	ld (ix+002h),a		;b053   ; guarda Y
	jr coloca_y_pinta_A		;b056   ; choques, limites y el dibujo que toca
se_para:		; Coge la velocidad con la que se ira
	ld (ix+00ah),000h		;b058   ; si esta andando, a cero
	ld a,(ix+005h)		;b05c   ; velocidad en X para irse
	ld (ix+003h),a		;b05f   ; guarda velocidad en X
	ld a,(ix+006h)		;b062   ; velocidad en Y para irse
	ld (ix+004h),a		;b065   ; guarda velocidad en Y
	jr coloca_y_pinta_A		;b068   ; choques, limites y el dibujo que toca
esta_parado:		; Cuenta hasta el tiro siguiente
	ld a,(ix+00bh)		;b06a   ; lo que falta para tirar
	dec a			;b06d   ; lo que falta para tirar - 1
	ld (ix+00bh),a		;b06e   ; guarda lo que falta para tirar
	jr nz,coloca_y_pinta_A		;b071   ; no: choques, limites y el dibujo que toca
	ld a,(ix+00ch)		;b073   ; cada cuanto tira
	ld (ix+00bh),a		;b076   ; guarda lo que falta para tirar
	ld h,004h		;b079
	ld l,004h		;b07b
	ld (09021h),hl		;b07d   ; guarda la velocidad del disparo
	ld a,014h		;b080   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b082   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,005h		;b085
	push ix		;b087   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;b089   ; busca un hueco y pone un disparo de la clase A
	ld (ix+004h),004h		;b08c   ; velocidad en Y: 4
	pop ix		;b090   ; IX otra vez: los tiros que le quedan
	ld a,(ix+007h)		;b092   ; los tiros que le quedan
	dec a			;b095   ; los tiros que le quedan - 1
	ld (ix+007h),a		;b096   ; guarda los tiros que le quedan
	jr nz,coloca_y_pinta_A		;b099   ; no: choques, limites y el dibujo que toca
	ld (ix+00ah),001h		;b09b   ; si esta andando: 1
	ld (ix+009h),0ffh		;b09f   ; lo que tarda en pararse: 0xFF
coloca_y_pinta_A:		; Choques, limites y el dibujo que toca
	ld a,(ix+001h)		;b0a3   ; X
	ld (09018h),a		;b0a6   ; guarda la X nueva
	ld a,(ix+002h)		;b0a9   ; Y
	ld (09019h),a		;b0ac   ; guarda la Y nueva
	call 09eb0h		;b0af   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;b0b2   ; tipo
	and a			;b0b5   ; es cero? (tipo)
	ret z			;b0b6   ; sale de coloca_y_pinta_A si es cero: tipo
	call 092d6h		;b0b7   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;b0ba   ; la X nueva
	ld (ix+001h),l		;b0bd   ; guarda X
	ld (ix+002h),h		;b0c0   ; guarda Y
	ld a,l			;b0c3   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;b0c4   ; guarda la X de lo que se pinta
	ld a,h			;b0c7   ; la X nueva, byte alto, a A
	ld (0901dh),a		;b0c8   ; guarda la Y de lo que se pinta
	ld a,(ix+008h)		;b0cb   ; que dibujo lleva
	inc a			;b0ce   ; que dibujo lleva + 1
	and 00fh		;b0cf   ; que dibujo lleva: solo los bits de 0x0F
	ld (ix+008h),a		;b0d1   ; guarda que dibujo lleva
	inc a			;b0d4   ; que dibujo lleva + 1
	ld hl,0b0ffh		;b0d5
coloca_y_pinta_A_1:
	inc hl			;b0d8   ; HL al byte siguiente, para la proxima
	inc hl			;b0d9   ; HL al byte siguiente, para la proxima
	dec a			;b0da   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_A_1		;b0db   ; no: atras, a 0xB0D8: el dibujo que toca
	ld de,0901fh		;b0dd   ; el dibujo que toca
	ldi		;b0e0   ; copia un byte al dibujo que toca
	ldi		;b0e2   ; copia un byte al dibujo que toca
	ld a,(ix+00dh)		;b0e4   ; sus sprites
	ld (09023h),a		;b0e7   ; guarda el primer sprite de la figura
	ld ix,09024h		;b0ea   ; el primer color
	ld (ix+000h),001h		;b0ee   ; tipo: 1
	ld (ix+001h),001h		;b0f2   ; X: 1
	ld (ix+002h),00ch		;b0f6   ; Y: 0x0C
	ld (ix+003h),00ch		;b0fa   ; velocidad en X: 0x0C
	jp 09c04h		;b0fe   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_3: Donde esta cada dibujo, y sus colores si los lleva
;   0xb101..0xb121  (32 bytes)
DATA_dibujos_3:
	defb 0e5h,0efh,065h,0f0h,0e5h,0f0h,065h,0f0h,065h,0f1h,0e5h,0f1h,065h,0f2h,0e5h,0f1h	; b101  ..e...e.e...e...
	defb 0e5h,0f2h,065h,0f3h,0e5h,0f3h,065h,0f3h,065h,0f1h,0e5h,0f1h,065h,0f2h,0e5h,0f1h	; b111  ..e...e.e...e...

; ======================================================================
; CODIGO 0xb121..0xb2d8  (439 bytes)
; ======================================================================


salta_y_tira:		; Se mueve, salta y tira dinamita
	ld a,(ix+001h)		;b121   ; X
	ld (0901ch),a		;b124   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b127   ; Y
	ld (0901dh),a		;b12a   ; guarda la Y de lo que se pinta
	ld a,(ix+007h)		;b12d   ; lo que hace
	cp 001h		;b130   ; lo que hace: 1?
	jr z,entra_andando		;b132   ; si: con su velocidad de entrada
	ld a,(ix+008h)		;b134   ; lo que le queda de hacerlo
	dec a			;b137   ; lo que le queda de hacerlo - 1
	ld (ix+008h),a		;b138   ; guarda lo que le queda de hacerlo
	jr z,elige_otro_paso		;b13b   ; si: de 1 a 8
	ld a,(ix+007h)		;b13d   ; lo que hace
	and a			;b140   ; es cero? (lo que hace)
	jr z,camina_y_se_va		;b141   ; si: con su velocidad de salida
	cp 001h		;b143   ; 1?
	jr z,entra_andando		;b145   ; si: con su velocidad de entrada
	cp 002h		;b147   ; 2?
	jp z,paso_abajo		;b149   ; si: dos puntos
	cp 003h		;b14c   ; 3?
	jp z,paso_a_la_derecha		;b14e   ; si: dos puntos
	cp 004h		;b151   ; 4?
	jp z,paso_arriba		;b153   ; si: dos puntos
	cp 005h		;b156   ; 5?
	jp z,paso_a_la_izquierda		;b158   ; si: dos puntos
	cp 006h		;b15b   ; 6?
	jp z,paso_hacia_el		;b15d   ; si: de lado
	cp 007h		;b160   ; 7?
	jp z,un_paso_del_salto		;b162   ; si: el dibujo que diga la lista
	cp 008h		;b165   ; 8?
	jp z,paso_arriba		;b167   ; si: dos puntos
	ret			;b16a   ; fin de salta_y_tira
elige_otro_paso:		; De 1 a 8; el 7 es saltar
	ld a,(ix+00ah)		;b16b   ; los cambios que le quedan
	dec a			;b16e   ; los cambios que le quedan - 1
	ld (ix+00ah),a		;b16f   ; guarda los cambios que le quedan
	jr z,se_marcha		;b172   ; si: se le acaban los cambios
	ld a,r		;b174   ; un numero al azar: el registro R
	and 007h		;b176   ; un numero al azar: solo los bits de 7
	inc a			;b178   ; un numero al azar + 1
	ld (ix+007h),a		;b179   ; guarda lo que hace
	ld (ix+008h),00ah		;b17c   ; lo que le queda de hacerlo: 0x0A
	cp 007h		;b180   ; un numero al azar: 7?
	call z,empieza_el_salto		;b182   ; prepara la lista de dibujos
	jp coloca_y_pinta_C		;b185   ; choques y el dibujo que toca
se_marcha:		; Se le acaban los cambios
	ld (ix+007h),000h		;b188   ; lo que hace, a cero
	ld (ix+00ah),005h		;b18c   ; los cambios que le quedan: 5
	ld (ix+008h),050h		;b190   ; lo que le queda de hacerlo: 0x50
	jp coloca_y_pinta_C		;b194   ; choques y el dibujo que toca
entra_andando:		; Con su velocidad de entrada
	ld a,(ix+008h)		;b197   ; lo que le queda de hacerlo
	dec a			;b19a   ; lo que le queda de hacerlo - 1
	ld (ix+008h),a		;b19b   ; guarda lo que le queda de hacerlo
	jr z,va_a_saltar		;b19e   ; si: acaba de entrar
	ld a,(ix+001h)		;b1a0   ; X
	add a,(ix+003h)		;b1a3   ; velocidad en X al entrar
	ld (ix+001h),a		;b1a6   ; guarda X
	ld a,(ix+002h)		;b1a9   ; Y
	add a,(ix+004h)		;b1ac   ; velocidad en Y al entrar
	ld (ix+002h),a		;b1af   ; guarda Y
	jp coloca_y_pinta_C		;b1b2   ; choques y el dibujo que toca
camina_y_se_va:		; Con su velocidad de salida
	ld a,(ix+001h)		;b1b5   ; X
	add a,(ix+005h)		;b1b8   ; velocidad en X para irse
	ld (ix+001h),a		;b1bb   ; guarda X
	ld a,(ix+002h)		;b1be   ; Y
	add a,(ix+006h)		;b1c1   ; velocidad en Y para irse
	ld (ix+002h),a		;b1c4   ; guarda Y
	jp coloca_y_pinta_C		;b1c7   ; choques y el dibujo que toca
va_a_saltar:		; Acaba de entrar
	call empieza_el_salto		;b1ca   ; prepara la lista de dibujos
	ld (ix+007h),007h		;b1cd   ; lo que hace: 7
	jp coloca_y_pinta_C		;b1d1   ; choques y el dibujo que toca
paso_abajo:		; Dos puntos
	ld a,(ix+002h)		;b1d4   ; Y
	inc a			;b1d7   ; Y + 1
	inc a			;b1d8   ; Y + 1
	ld (ix+002h),a		;b1d9   ; guarda Y
	jp coloca_y_pinta_C		;b1dc   ; choques y el dibujo que toca
paso_a_la_derecha:		; Dos puntos
	ld a,(ix+001h)		;b1df   ; X
	inc a			;b1e2   ; X + 1
	inc a			;b1e3   ; X + 1
	ld (ix+001h),a		;b1e4   ; guarda X
	jp coloca_y_pinta_C		;b1e7   ; choques y el dibujo que toca
paso_a_la_izquierda:		; Dos puntos
	ld a,(ix+001h)		;b1ea   ; X
	dec a			;b1ed   ; X - 1
	dec a			;b1ee   ; X - 1
	ld (ix+001h),a		;b1ef   ; guarda X
	jp coloca_y_pinta_C		;b1f2   ; choques y el dibujo que toca
paso_hacia_el:		; De lado
	call 0924ah		;b1f5   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;b1f8   ; X
	add a,d			;b1fb   ; X + D
	ld (ix+001h),a		;b1fc   ; guarda X
	jp coloca_y_pinta_C		;b1ff   ; choques y el dibujo que toca
paso_arriba:		; Dos puntos
	ld a,(ix+002h)		;b202   ; Y
	dec a			;b205   ; Y - 1
	dec a			;b206   ; Y - 1
	ld (ix+002h),a		;b207   ; guarda Y
	jr coloca_y_pinta_C		;b20a   ; choques y el dibujo que toca
empieza_el_salto:		; Prepara la lista de dibujos
	ld b,010h		;b20c   ; 16 vueltas
	ld (ix+008h),b		;b20e   ; guarda lo que le queda de hacerlo
	ld hl,0b2e6h		;b211
	ld (ix+00bh),l		;b214   ; guarda por donde va el salto
	ld (ix+00ch),h		;b217   ; guarda por donde va el salto, byte alto
	ret			;b21a   ; fin de empieza_el_salto
tira_la_dinamita:		; Si el protagonista esta mas abajo
	ld h,003h		;b21b
	ld l,003h		;b21d
	ld (09021h),hl		;b21f   ; guarda la velocidad del disparo
	ld a,014h		;b222   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b224   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,(09017h)		;b227   ; la Y del protagonista
	cp (ix+002h)		;b22a   ; Y
	ret c			;b22d   ; sale de tira_la_dinamita si es menor (Y)
	ld a,002h		;b22e
	push ix		;b230   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;b232   ; busca un hueco y pone un disparo de la clase A
	ld (ix+004h),003h		;b235   ; velocidad en Y al entrar: 3
	pop ix		;b239   ; IX otra vez, como en 0xB230
	ret			;b23b   ; fin de tira_la_dinamita
un_paso_del_salto:		; El dibujo que diga la lista; con un cero, tira
	ld l,(ix+00bh)		;b23c   ; por donde va el salto
	ld h,(ix+00ch)		;b23f   ; por donde va el salto, byte alto
	xor a			;b242   ; A a cero, para una marca que nadie lee
	ld (090a4h),a		;b243   ; guarda una marca que nadie lee
	ld a,(hl)			;b246   ; lee el byte que toca
	inc hl			;b247   ; HL al byte siguiente, para la proxima
	ld (ix+00bh),l		;b248   ; guarda por donde va el salto
	ld (ix+00ch),h		;b24b   ; guarda por donde va el salto, byte alto
	and a			;b24e   ; mira si A es cero
	call z,fin_del_salto		;b24f   ; tira y vuelve a andar
	ld b,a			;b252
	ld hl,(09010h)		;b253   ; la lista de los enemigos que salen
	ld a,(hl)			;b256   ; lee la lista de los enemigos que salen
	inc a			;b257   ; la lista de los enemigos que salen + 1
	ld a,(ix+002h)		;b258   ; Y
	jr z,un_paso_del_salto_1		;b25b   ; si: adelante, a 0xB25E: Y
	inc a			;b25d   ; Y + 1
un_paso_del_salto_1:
	ld (ix+002h),a		;b25e   ; guarda Y
	ld (0901dh),a		;b261   ; guarda la Y de lo que se pinta
	ld a,(ix+001h)		;b264   ; X
	ld (0901ch),a		;b267   ; guarda la X de lo que se pinta
	ld hl,0b2deh		;b26a
un_paso_del_salto_2:
	inc hl			;b26d   ; HL al byte siguiente, para la proxima
	inc hl			;b26e   ; HL al byte siguiente, para la proxima
	djnz un_paso_del_salto_2		;b26f   ; repite desde 0xB26D, B vueltas
	jr coloca_y_pinta_C_2		;b271   ; adelante, a 0xB2B3: el dibujo que toca
fin_del_salto:		; Tira y vuelve a andar
	call tira_la_dinamita		;b273   ; si el protagonista esta mas abajo
	ld a,003h		;b276
	ret			;b278   ; fin de fin_del_salto
coloca_y_pinta_C:		; Choques y el dibujo que toca
	ld a,(ix+001h)		;b279   ; X
	ld (09018h),a		;b27c   ; guarda la X nueva
	ld a,(ix+002h)		;b27f   ; Y
	ld (09019h),a		;b282   ; guarda la Y nueva
	call 09eb0h		;b285   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;b288   ; tipo
	and a			;b28b   ; es cero? (tipo)
	ret z			;b28c   ; sale de coloca_y_pinta_C si es cero: tipo
	call 092d6h		;b28d   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;b290   ; la X nueva
	ld (ix+001h),l		;b293   ; guarda X
	ld (ix+002h),h		;b296   ; guarda Y
	ld a,l			;b299   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;b29a   ; guarda la X de lo que se pinta
	ld a,h			;b29d   ; la X nueva, byte alto, a A
	ld (0901dh),a		;b29e   ; guarda la Y de lo que se pinta
	ld hl,0b2d6h		;b2a1
	ld a,(ix+009h)		;b2a4   ; que dibujo lleva
	inc a			;b2a7   ; que dibujo lleva + 1
	and 003h		;b2a8   ; que dibujo lleva: solo los bits de 3
	ld (ix+009h),a		;b2aa   ; guarda que dibujo lleva
	inc a			;b2ad   ; que dibujo lleva + 1
coloca_y_pinta_C_1:
	inc hl			;b2ae   ; HL al byte siguiente, para la proxima
	inc hl			;b2af   ; HL al byte siguiente, para la proxima
	dec a			;b2b0   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_C_1		;b2b1   ; no: atras, a 0xB2AE: el dibujo que toca
coloca_y_pinta_C_2:
	ld de,0901fh		;b2b3   ; el dibujo que toca
	ld bc,00002h		;b2b6   ; 2 bytes
	ldir		;b2b9   ; copia BC bytes de HL a DE en: el dibujo que toca
	ld a,(ix+00dh)		;b2bb   ; sus sprites
	ld (09023h),a		;b2be   ; guarda el primer sprite de la figura
	ld ix,09024h		;b2c1   ; el primer color
	ld (ix+000h),001h		;b2c5   ; tipo: 1
	ld (ix+001h),001h		;b2c9   ; X: 1
	ld (ix+002h),00ch		;b2cd   ; Y: 0x0C
	ld (ix+003h),00ch		;b2d1   ; velocidad en X al entrar: 0x0C
	jp 09c04h		;b2d5   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_4: Donde esta cada dibujo, y sus colores si los lleva
;   0xb2d8..0xb2f5  (29 bytes)
DATA_dibujos_4:
	defb 0e5h,0ech,065h,0edh,0e5h,0edh,065h,0edh,065h,0eeh,0e5h,0eeh,065h,0efh,001h,001h	; b2d8  ..e...e.e...e...
	defb 001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,000h	; b2e8  .............

; ======================================================================
; CODIGO 0xb2f5..0xb391  (156 bytes)
; ======================================================================


pinta_los_muertos:		; Los cuatro huecos, cinco imagenes cada uno
	ld ix,07323h		;b2f5   ; los muertos que hay que pintar
	ld b,004h		;b2f9   ; 4 vueltas
pinta_los_muertos_1:
	ld a,(ix+000h)		;b2fb   ; lo que le queda al muerto
	and a			;b2fe   ; es cero? (lo que le queda al muerto)
	jr z,pinta_los_muertos_2		;b2ff   ; si: adelante, a 0xB31D
	dec a			;b301
	ld (ix+000h),a		;b302   ; guarda lo que le queda al muerto
	ld a,(ix+001h)		;b305   ; X del muerto
	ld (0901ch),a		;b308   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b30b   ; Y del muerto
	ld (0901dh),a		;b30e   ; guarda la Y de lo que se pinta
	call pinta_los_muertos_3		;b311   ; adelante, a 0xB325: lo que le queda al muerto
	push ix		;b314   ; guarda IX: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	push bc			;b316   ; guarda BC: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	call 09c04h		;b317   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
	pop bc			;b31a   ; BC otra vez, como en 0xB316
	pop ix		;b31b   ; IX otra vez, como en 0xB314
pinta_los_muertos_2:
	ld de,00005h		;b31d   ; 5: para sumarlo
	add ix,de		;b320   ; IX, 5 mas: a lo que sigue
	djnz pinta_los_muertos_1		;b322   ; repite desde 0xB2FB, 4 vueltas: lo que le queda al muerto
	ret			;b324   ; fin de pinta_los_muertos
pinta_los_muertos_3:
	ld a,(ix+000h)		;b325   ; lo que le queda al muerto
	and a			;b328   ; es cero? (lo que le queda al muerto)
	jr nz,dibujo_del_muerto		;b329   ; no: parpadea
quita_el_muerto:		; Suelta sus sprites
	ld (ix+000h),000h		;b32b   ; lo que le queda al muerto, a cero
	ld l,(ix+004h)		;b32f   ; sus sprites
	ld h,069h		;b332
	call quita_el_muerto_1		;b334   ; adelante, a 0xB341
	ld de,00021h		;b337   ; 33: para sumarlo
	add hl,de			;b33a   ; HL + 33: para sumarlo
	call quita_el_muerto_1		;b33b   ; adelante, a 0xB341
	pop de			;b33e   ; saca DE, que se guardo antes de llegar aqui
	jr pinta_los_muertos_2		;b33f   ; atras, a 0xB31D
quita_el_muerto_1:
	ld d,h			;b341
	ld e,l			;b342
	inc e			;b343
	push bc			;b344   ; guarda BC: el bucle lo gasta
	ld bc,00007h		;b345   ; 7 bytes
	ld (hl),0d1h		;b348
	ldir		;b34a   ; copia BC bytes de HL a DE
	pop bc			;b34c   ; BC otra vez, como en 0xB344
	ret			;b34d   ; fin de quita_el_muerto
dibujo_del_muerto:		; Parpadea: una imagen en negro y otra en color
	ld a,(ix+003h)		;b34e   ; de que tipo era
	cp 001h		;b351   ; de que tipo era: 1?
	jr z,quita_el_muerto		;b353   ; si: suelta sus sprites
	ld hl,0b38bh		;b355
dibujo_del_muerto_1:
	inc hl			;b358   ; HL al byte siguiente, para la proxima
	inc hl			;b359   ; HL al byte siguiente, para la proxima
	inc hl			;b35a   ; HL al byte siguiente, para la proxima
	inc hl			;b35b   ; HL al byte siguiente, para la proxima
	inc hl			;b35c   ; HL al byte siguiente, para la proxima
	inc hl			;b35d   ; HL al byte siguiente, para la proxima
	dec a			;b35e   ; de que tipo era - 1
	jr nz,dibujo_del_muerto_1		;b35f   ; no: atras, a 0xB358
	ld a,(ix+004h)		;b361   ; sus sprites
	ld (09023h),a		;b364   ; guarda el primer sprite de la figura
	ld a,(hl)			;b367   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b368   ; guarda el dibujo que toca
	inc hl			;b36b   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b36c   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b36d   ; guarda el dibujo que toca, byte alto
	ld a,(ix+000h)		;b370   ; lo que le queda al muerto
	and 001h		;b373   ; lo que le queda al muerto: solo los bits de 1
	jr nz,dibujo_del_muerto_2		;b375   ; no: adelante, a 0xB385: el primer color
	xor a			;b377   ; A a cero, para el primer color
	ld (09024h),a		;b378   ; guarda el primer color
	ld (09025h),a		;b37b   ; guarda el segundo color
	ld (09026h),a		;b37e   ; guarda el tercer color
	ld (09027h),a		;b381   ; guarda el cuarto color
	ret			;b384   ; fin de dibujo_del_muerto
dibujo_del_muerto_2:
	inc hl			;b385   ; HL al byte siguiente, para la proxima
	ld de,09024h		;b386   ; el primer color
	push bc			;b389   ; guarda BC: el bucle lo gasta
	ld bc,00004h		;b38a   ; 4 bytes
	ldir		;b38d   ; copia BC bytes de HL a DE en: el primer color
	pop bc			;b38f   ; BC otra vez, como en 0xB389
	ret			;b390   ; fin de dibujo_del_muerto

; ----------------------------------------------------------------------
; DATOS dibujos_5: Donde esta cada dibujo, y sus colores si los lleva
;   0xb391..0xb3a3  (18 bytes)
DATA_dibujos_5:
	defb 065h,0f0h,001h,001h,00ch,00ch,065h,0e7h,001h,001h,00fh,00fh,065h,0edh,001h,001h	; b391  e.....e.....e...
	defb 00ch,00ch	; b3a1

; ======================================================================
; CODIGO 0xb3a3..0xb418  (117 bytes)
; ======================================================================


mueve_al_jefe:		; Quince imagenes cada cosa que hace, al azar
	call balas_contra_el_jefe		;b3a3   ; las doce, con su caja
	ld ix,0fd68h		;b3a6   ; si ha salido el jefe
	ld a,(0fd6fh)		;b3aa   ; lo que le queda de hacerlo
	dec a			;b3ad   ; lo que le queda de hacerlo - 1
	ld (0fd6fh),a		;b3ae   ; guarda lo que le queda de hacerlo
	jr z,elige_otra_cosa		;b3b1   ; si: un numero al azar
	ld a,(0fd6eh)		;b3b3   ; lo que hace el jefe
	and a			;b3b6   ; es cero? (lo que hace el jefe)
	jp z,el_jefe_entra		;b3b7   ; si: con la velocidad que trae
	dec a			;b3ba
	jp z,el_jefe_a_la_derecha		;b3bb   ; si: dos puntos
	dec a			;b3be
	jp z,el_jefe_a_la_derecha_2		;b3bf   ; si: lo mismo
	dec a			;b3c2
	jp z,el_jefe_a_la_izquierda		;b3c3   ; si: dos puntos
	dec a			;b3c6
	jp z,el_jefe_a_la_izquierda_2		;b3c7   ; si: lo mismo
	dec a			;b3ca
	jp z,el_jefe_de_frente_a_la_derecha		;b3cb   ; si: dos puntos
	dec a			;b3ce
	jp z,el_jefe_de_frente_a_la_izquierda		;b3cf   ; si: dos puntos
	dec a			;b3d2
	jp z,el_jefe_a_la_derecha		;b3d3   ; si: dos puntos
	dec a			;b3d6
	jp z,el_jefe_a_la_izquierda_2		;b3d7   ; si: lo mismo
	dec a			;b3da
	jp z,el_jefe_a_la_izquierda		;b3db   ; si: dos puntos
	dec a			;b3de
	jp z,el_jefe_a_la_derecha_2		;b3df   ; si: lo mismo
	dec a			;b3e2
	jp z,el_jefe_a_la_derecha		;b3e3   ; si: dos puntos
	jp el_jefe_lanza		;b3e6   ; el disparo que va y vuelve, a la septima imagen
elige_otra_cosa:		; Un numero al azar
	ld a,r		;b3e9   ; un numero al azar: el registro R
	and 00fh		;b3eb   ; un numero al azar: solo los bits de 0x0F
	inc a			;b3ed   ; un numero al azar + 1
	ld (0fd6eh),a		;b3ee   ; guarda lo que hace el jefe
	ld a,00fh		;b3f1   ; 0x0F, para lo que le queda de hacerlo
	ld (0fd6fh),a		;b3f3   ; guarda lo que le queda de hacerlo
	ld hl,0b579h		;b3f6   ; donde esta cada dibujo, y sus colores si los lleva
	jp coloca_al_jefe		;b3f9   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_entra:		; Con la velocidad que trae
	ld a,(0fd6bh)		;b3fc   ; como entra el jefe, de lado
	ld c,a			;b3ff   ; como entra el jefe, de lado, a C
	ld a,(0fd69h)		;b400   ; la X del jefe
	add a,c			;b403   ; la X del jefe + como entra el jefe, de lado
	ld (0fd69h),a		;b404   ; guarda la X del jefe
	ld a,(0fd6ch)		;b407   ; como entra el jefe, a lo alto
	ld c,a			;b40a   ; como entra el jefe, a lo alto, a C
	ld a,(0fd6ah)		;b40b   ; la Y del jefe
	add a,c			;b40e   ; la Y del jefe + como entra el jefe, a lo alto
	ld (0fd6ah),a		;b40f   ; guarda la Y del jefe
	ld hl,0b579h		;b412   ; donde esta cada dibujo, y sus colores si los lleva
	jp dibujo_del_jefe		;b415   ; de cuatro, el que toca

; ----------------------------------------------------------------------
; DATOS ataque_antiguo: Otra forma de disparar del jefe; ningun salto llega
;   0xb418..0xb45f  (71 bytes)
DATA_ataque_antiguo:
	defb 03ah,06fh,0fdh,0feh,001h,028h,040h,0feh,002h,028h,041h,0feh,00eh,028h,03dh,0feh	; b418  :o...(@..(A..(=.
	defb 00dh,028h,034h,0cbh,03fh,038h,035h,02ah,01ch,090h,0e5h,07dh,0d6h,008h,032h,01ch	; b428  .(4.?85*...}..2.
	defb 090h,021h,003h,003h,022h,021h,090h,03eh,028h,032h,087h,090h,03eh,001h,0cdh,036h	; b438  .!.."!.>(2..>..6
	defb 095h,03ah,01ch,090h,0c6h,010h,032h,01ch,090h,03eh,001h,0cdh,036h,095h,0e1h,022h	; b448  .:....2..>..6.."
	defb 01ch,090h,021h,0a5h,0fch,018h,008h	; b458

; ======================================================================
; CODIGO 0xb45f..0xb579  (282 bytes)
; ======================================================================


jefe_apunta:		; Un dibujo
	ld hl,0fb25h		;b45f
	jr pinta_al_jefe_tirando		;b462   ; con el dibujo HL
jefe_lanza:		; Otro dibujo
	ld hl,0fbe5h		;b464
pinta_al_jefe_tirando:		; Con el dibujo HL
	ld (0901fh),hl		;b467   ; guarda el dibujo que toca
	ld hl,(0901ch)		;b46a   ; la X de lo que se pinta
	ld (09018h),hl		;b46d   ; guarda la X nueva
	call 09b7ch		;b470   ; prueba el sitio nuevo
	ld hl,(09018h)		;b473   ; la X nueva
	ld (0901ch),hl		;b476   ; guarda la X de lo que se pinta
	ld (0fd69h),hl		;b479   ; guarda la X del jefe
	jp dibujo_del_jefe_2		;b47c   ; adelante, a 0xB554: parpadea cuatro imagenes
el_jefe_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b47f   ; la X del jefe
	inc a			;b482   ; la X del jefe + 1
	inc a			;b483   ; la X del jefe + 1
	ld (0fd69h),a		;b484   ; guarda la X del jefe
	ld a,(0fd6ah)		;b487   ; la Y del jefe
	ld (0fd6ah),a		;b48a   ; guarda la Y del jefe
	ld hl,0b589h		;b48d
	jp coloca_al_jefe		;b490   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_derecha_2:		; Lo mismo
	ld a,(0fd69h)		;b493   ; la X del jefe
	inc a			;b496   ; la X del jefe + 1
	inc a			;b497   ; la X del jefe + 1
	ld (0fd69h),a		;b498   ; guarda la X del jefe
	ld a,(0fd6ah)		;b49b   ; la Y del jefe
	ld (0fd6ah),a		;b49e   ; guarda la Y del jefe
	ld hl,0b589h		;b4a1
	jr coloca_al_jefe		;b4a4   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b4a6   ; la X del jefe
	dec a			;b4a9   ; la X del jefe - 1
	dec a			;b4aa   ; la X del jefe - 1
	ld (0fd69h),a		;b4ab   ; guarda la X del jefe
	ld a,(0fd6ah)		;b4ae   ; la Y del jefe
	ld (0fd6ah),a		;b4b1   ; guarda la Y del jefe
	ld hl,0b581h		;b4b4
	jr coloca_al_jefe		;b4b7   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_izquierda_2:		; Lo mismo
	ld a,(0fd69h)		;b4b9   ; la X del jefe
	dec a			;b4bc   ; la X del jefe - 1
	dec a			;b4bd   ; la X del jefe - 1
	ld (0fd69h),a		;b4be   ; guarda la X del jefe
	ld a,(0fd6ah)		;b4c1   ; la Y del jefe
	ld (0fd6ah),a		;b4c4   ; guarda la Y del jefe
	ld hl,0b581h		;b4c7
	jr coloca_al_jefe		;b4ca   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_de_frente_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b4cc   ; la X del jefe
	inc a			;b4cf   ; la X del jefe + 1
	inc a			;b4d0   ; la X del jefe + 1
	ld (0fd69h),a		;b4d1   ; guarda la X del jefe
	ld hl,0b579h		;b4d4   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b4d7   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_de_frente_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b4d9   ; la X del jefe
	dec a			;b4dc   ; la X del jefe - 1
	dec a			;b4dd   ; la X del jefe - 1
	ld (0fd69h),a		;b4de   ; guarda la X del jefe
	ld hl,0b579h		;b4e1   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b4e4   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_lanza:		; El disparo que va y vuelve, a la septima imagen
	ld a,(0fd6fh)		;b4e6   ; lo que le queda de hacerlo
	cp 006h		;b4e9   ; lo que le queda de hacerlo: 6?
	jp c,jefe_apunta		;b4eb   ; si: un dibujo
	cp 007h		;b4ee   ; lo que le queda de hacerlo: 7?
	jp c,jefe_lanza		;b4f0   ; si: otro dibujo
	jr z,suelta_el_que_vuelve		;b4f3   ; si: clase 7, cuarenta imagenes
	ld hl,0fca5h		;b4f5
	jp pinta_al_jefe_tirando		;b4f8   ; con el dibujo HL
suelta_el_que_vuelve:		; Clase 7, cuarenta imagenes
	ld hl,00808h		;b4fb
	ld (09021h),hl		;b4fe   ; guarda la velocidad del disparo
	ld a,028h		;b501   ; 0x28, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b503   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,007h		;b506
	call 09536h		;b508   ; busca un hueco y pone un disparo de la clase A
	jp jefe_lanza		;b50b   ; otro dibujo
coloca_al_jefe:		; Sin pasar de la linea 120 ni pisar el decorado
	push hl			;b50e   ; guarda HL: hace falta para otra cosa (la X del jefe)
	ld hl,(0fd69h)		;b50f   ; la X del jefe
	ld (09018h),hl		;b512   ; guarda la X nueva
	ld a,078h		;b515   ; 0x78, para el limite de abajo
	ld (09b47h),a		;b517   ; guarda el limite de abajo
	ld a,(0fd67h)		;b51a   ; el color del suelo
	ld (090a9h),a		;b51d   ; guarda un color que usa el jefe de la fase 5
	call 09b38h		;b520   ; recorta X e Y
	call 09b7ch		;b523   ; prueba el sitio nuevo
	ld a,0f1h		;b526   ; 0xF1, para un color que usa el jefe de la fase 5
	ld (090a9h),a		;b528   ; guarda un color que usa el jefe de la fase 5
	ld a,0a8h		;b52b   ; 0xA8, para el limite de abajo
	ld (09b47h),a		;b52d   ; guarda el limite de abajo
	ld hl,(09018h)		;b530   ; la X nueva
	ld (0fd69h),hl		;b533   ; guarda la X del jefe
	ld (0901ch),hl		;b536   ; guarda la X de lo que se pinta
	pop hl			;b539   ; HL otra vez: el paso del jefe
dibujo_del_jefe:		; De cuatro, el que toca
	dec hl			;b53a   ; HL, al byte de antes de donde esta cada dibujo, y sus colores si los lleva
	dec hl			;b53b   ; HL, al byte de antes de donde esta cada dibujo, y sus colores si los lleva
	ld a,(0fd6dh)		;b53c   ; el paso del jefe
	inc a			;b53f   ; el paso del jefe + 1
	and 003h		;b540   ; el paso del jefe: solo los bits de 3
	ld (0fd6dh),a		;b542   ; guarda el paso del jefe
	inc a			;b545   ; el paso del jefe + 1
dibujo_del_jefe_1:
	inc hl			;b546   ; HL al byte siguiente, para la proxima
	inc hl			;b547   ; HL al byte siguiente, que es el que toca
	dec a			;b548   ; el paso del jefe - 1
	jr nz,dibujo_del_jefe_1		;b549   ; no: atras, a 0xB546
	ld a,(hl)			;b54b   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b54c   ; guarda el dibujo que toca
	inc hl			;b54f   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b550   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b551   ; guarda el dibujo que toca, byte alto
dibujo_del_jefe_2:
	call le_dan_al_jefe		;b554   ; parpadea cuatro imagenes
	ld b,004h		;b557
	ld c,020h		;b559
	jp 09d81h		;b55b   ; con mascara, en el bufer
le_dan_al_jefe:		; Parpadea cuatro imagenes; al acabar, un golpe menos. Si le dan antes, vuelve a empezar
	ld a,(0fd73h)		;b55e   ; lo que le queda de parpadear
	and a			;b561   ; es cero? (lo que le queda de parpadear)
	ret z			;b562   ; sale de le_dan_al_jefe si es cero: lo que le queda de parpadear
	dec a			;b563
	ld (0fd73h),a		;b564   ; guarda lo que le queda de parpadear
	call z,un_golpe_menos		;b567   ; con el quinto, muere
	rra			;b56a   ; A: a la derecha: el bit 0 sale al acarreo
	ret nc			;b56b   ; sale de le_dan_al_jefe si no hay acarreo: con el quinto, muere
	pop bc			;b56c   ; saca BC, que se guardo antes de llegar aqui
	ret			;b56d   ; fin de le_dan_al_jefe
un_golpe_menos:		; Con el quinto, muere
	ld a,(0fd75h)		;b56e   ; los golpes que aguanta
	dec a			;b571   ; los golpes que aguanta - 1
	ld (0fd75h),a		;b572   ; guarda los golpes que aguanta
	jp z,0a075h		;b575   ; si: cuarenta imagenes, el cartel con sus tiros, la recompensa y la fase siguiente
	ret			;b578   ; fin de un_golpe_menos

; ----------------------------------------------------------------------
; DATOS dibujos_7: Donde esta cada dibujo, y sus colores si los lleva
;   0xb579..0xb597  (30 bytes)
DATA_dibujos_7:
	defb 065h,0f4h,025h,0f5h,0e5h,0f5h,025h,0f5h,0a5h,0f6h,065h,0f7h,025h,0f8h,065h,0f7h	; b579  e.%...%...e.%.e.
	defb 0e5h,0f8h,0a5h,0f9h,065h,0fah,0a5h,0f9h,025h,0fbh,0e5h,0fbh,0a5h,0fch	; b589  ....e...%.....

; ======================================================================
; CODIGO 0xb597..0xb5c2  (43 bytes)
; ======================================================================


curva_del_disparo:		; El disparo de clase 7 frena y vuelve, segun la tabla
	ld a,028h		;b597
	sub (ix+005h)		;b599   ; lo que le queda al disparo
	cp 009h		;b59c   ; 9?
	jr c,curva_del_disparo_1		;b59e   ; si: adelante, a 0xB5A2: dos bytes por paso de la curva
	ld a,008h		;b5a0
curva_del_disparo_1:
	add a,a			;b5a2   ; dos bytes por paso de la curva
	ld d,000h		;b5a3   ; D a cero: solo cuenta E
	ld e,a			;b5a5
	ld hl,0b5c2h		;b5a6   ; nueve pasos
	add hl,de			;b5a9   ; nueve pasos + DE
	ld a,(ix+003h)		;b5aa   ; velocidad del disparo en X
	cp 008h		;b5ad   ; velocidad del disparo en X: 8?
	ld a,(hl)			;b5af   ; lee nueve pasos
	jr z,curva_del_disparo_2		;b5b0   ; si: adelante, a 0xB5B3: X del disparo
	cpl			;b5b2
curva_del_disparo_2:
	add a,(ix+001h)		;b5b3   ; X del disparo
	ld (ix+001h),a		;b5b6   ; guarda X del disparo
	inc hl			;b5b9   ; HL al byte siguiente de nueve pasos
	ld a,(ix+002h)		;b5ba   ; Y del disparo
	add a,(hl)			;b5bd   ; Y del disparo + nueve pasos
	ld (ix+002h),a		;b5be   ; guarda Y del disparo
	ret			;b5c1   ; fin de curva_del_disparo

; ----------------------------------------------------------------------
; DATOS curva: Nueve pasos: lo que avanza de lado y a lo alto
;   0xb5c2..0xb5d4  (18 bytes)
DATA_curva:
	defb 008h,002h,005h,003h,007h,005h,008h,008h,002h,008h,0feh,008h,0f8h,008h,0f8h,002h	; b5c2  ................
	defb 0f8h,000h	; b5d2

; ======================================================================
; CODIGO 0xb5d4..0xb60f  (59 bytes)
; ======================================================================


balas_contra_el_jefe:		; Las doce, con su caja
	ld hl,(0fd69h)		;b5d4   ; la X del jefe
	ld e,h			;b5d7   ; la X del jefe, byte alto, a E
	ld d,l			;b5d8   ; la X del jefe, byte bajo, a D
	ld a,004h		;b5d9
	add a,d			;b5db   ; A + la X del jefe, byte bajo
	ld d,a			;b5dc
	ld a,008h		;b5dd
	add a,e			;b5df   ; A + la X del jefe, byte alto
	ld e,a			;b5e0
	ld hl,09032h		;b5e1   ; las balas del protagonista
	ld b,00ch		;b5e4   ; 12 vueltas
balas_contra_el_jefe_1:
	push bc			;b5e6   ; guarda BC mientras llama a jefe_alcanzado
	ld a,(hl)			;b5e7   ; lee las balas del protagonista
	and a			;b5e8   ; mira si A es cero
	jr z,balas_contra_el_jefe_2		;b5e9   ; si: adelante, a 0xB601
	inc hl			;b5eb   ; HL al byte siguiente de las balas del protagonista
	ld b,(hl)			;b5ec   ; B, de las balas del protagonista
	inc hl			;b5ed   ; HL al byte siguiente de las balas del protagonista
	ld c,(hl)			;b5ee   ; C, de las balas del protagonista
	push hl			;b5ef   ; guarda HL mientras llama a jefe_alcanzado
	ld hl,00204h		;b5f0
	ld ix,01010h		;b5f3
	call 09575h		;b5f7   ; A=1 si dos cajas se tocan
	and a			;b5fa   ; es cero? (A=1 si dos cajas se tocan)
	call nz,jefe_alcanzado		;b5fb   ; empieza a parpadear
	pop hl			;b5fe   ; HL otra vez, como en 0xB5EF
	dec hl			;b5ff   ; HL, al byte de antes
	dec hl			;b600   ; HL, al byte de antes
balas_contra_el_jefe_2:
	ld de,00005h		;b601   ; 5: para sumarlo
	add hl,de			;b604   ; HL + 5: para sumarlo
	pop bc			;b605   ; BC otra vez, como en 0xB5E6
	djnz balas_contra_el_jefe_1		;b606   ; repite desde 0xB5E6, 12 vueltas
	ret			;b608   ; fin de balas_contra_el_jefe
jefe_alcanzado:		; Empieza a parpadear
	ld a,005h		;b609   ; 5, para lo que le queda de parpadear
	ld (0fd73h),a		;b60b   ; guarda lo que le queda de parpadear
	ret			;b60e   ; fin de jefe_alcanzado

; ----------------------------------------------------------------------
; DATOS resto_de_otro_uso: Lo que habia en la memoria al grabar la cinta
;   0xb60f..0xb734  (293 bytes)
DATA_resto_de_otro_uso:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b60f  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b61f  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b62f  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0fdh,09bh,000h,0ffh,000h,0ffh,000h,0ffh	; b63f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b64f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b65f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b66f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b67f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b68f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b69f  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b6af  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,060h,0ffh,000h,0ffh,000h,0ffh,000h	; b6bf  .........`......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b6cf  ................
	defb 0ffh,000h,0ffh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,014h	; b6df  ...._._._&`.....
	defb 05ch,0e5h,05fh,0e5h,05fh,0e5h,05fh,0b1h,05fh,026h,060h,05ch,00fh,09dh,00dh,001h	; b6ef  \._._._._&`\....
	defb 000h,03fh,001h,07fh,004h,0ech,0fbh,0e1h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b6ff  .?..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b70f  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h	; b71f  ................
	defb 0ffh,000h,0bfh,000h,0ffh	; b72f

; ----------------------------------------------------------------------
; DATOS colores_del_cartel: Los del cartel grande, 20 casillas por 24 filas
;   0xb734..0xb914  (480 bytes)
DATA_colores_del_cartel:
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a1h,0a1h,0a1h,0a1h	; b734  ................
	defb 0a1h,0a1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h	; b744  ................
	defb 0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0a1h	; b754  ................
	defb 0a1h,0a1h,0e1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a1h,0a1h,0a1h,0a1h,0a1h	; b764  ................
	defb 0a1h,0e1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0a1h	; b774  ................
	defb 0b1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b784  ................
	defb 0e1h,0e1h,0e1h,0e1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b794  ................
	defb 0b1h,0b1h,0e1h,0e1h,0e1h,0a1h,0a1h,0a1h,0e1h,0a1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h	; b7a4  ................
	defb 0e1h,0e1h,0e1h,0b1h,0b1h,0e1h,0e1h,0e1h,0b1h,0b1h,0a1h,0a1h,0e1h,0b1h,0a1h,0e1h	; b7b4  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h	; b7c4  ................
	defb 0e1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7d4  ................
	defb 0b1h,0b1h,0e1h,0e1h,0e1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h	; b7e4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b7f4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0a1h,0e1h,0e1h	; b804  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0f1h,0b1h,0b1h,0f1h,0e1h,0e1h,0e1h	; b814  ................
	defb 0e1h,0a1h,0c1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0f1h,0b1h,0b1h	; b824  ................
	defb 0f1h,0e1h,0e1h,0e1h,0e1h,0c1h,0c1h,0e1h,0e1h,0e1h,0b1h,0b1h,0e1h,0b1h,0b1h,0b1h	; b834  ................
	defb 0b1h,0f1h,0e1h,0b1h,0f1h,0e1h,0e1h,0e1h,0e1h,0c1h,0c1h,0c1h,0e1h,0e1h,0b1h,0b1h	; b844  ................
	defb 0e1h,0b1h,0b1h,0b1h,0b1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0c1h,0c1h,0c1h	; b854  ................
	defb 0c1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h	; b864  ................
	defb 0e1h,0c1h,0c1h,0c1h,0c1h,0c1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b874  ................
	defb 0b1h,0b1h,0b1h,0e1h,0e1h,0c1h,0c1h,0c1h,0c1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b884  ................
	defb 0b1h,0b1h,0e1h,0e1h,0b1h,0b1h,0e1h,0e1h,0e1h,071h,0c1h,0c1h,0c1h,0e1h,0e1h,0e1h	; b894  .........q......
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,091h,091h,091h,0b1h,0e1h,0e1h,0e1h,031h,071h,0c1h,0c1h	; b8a4  ............1q..
	defb 0c1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,091h,091h,0b1h,0e1h,0e1h,0e1h	; b8b4  ................
	defb 031h,071h,0c1h,0c1h,071h,071h,071h,071h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b8c4  1q..qqqq........
	defb 0e1h,0e1h,0e1h,0e1h,031h,071h,0f1h,0f1h,0f1h,0e1h,071h,071h,071h,071h,0b1h,0b1h	; b8d4  ....1q....qqqq..
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,031h,0f1h,0f1h,0f1h,0f1h,0e1h,071h	; b8e4  ........11.....q
	defb 071h,071h,071h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,031h,0f1h,0f1h,0f1h	; b8f4  qqq.........1...
	defb 0f1h,0f1h,0e1h,0e1h,071h,071h,071h,0f1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b904  ....qqq.........

; ----------------------------------------------------------------------
; DATOS retrato: El buscado de esta fase, 48 por 48 puntos
;   0xb914..0xba34  (288 bytes)
DATA_retrato:
	defb 000h,000h,000h,003h,003h,0c0h,000h,000h,000h,00dh,01ch,03ch,000h,002h,000h,032h	; b914  ...........<...2
	defb 060h,002h,000h,005h,000h,0c3h,080h,001h,000h,005h,001h,00ch,000h,006h,007h,084h	; b924  `...............
	defb 08eh,030h,000h,009h,008h,064h,090h,0c0h,000h,010h,006h,018h,061h,000h,000h,030h	; b934  .0...d......a..0
	defb 001h,008h,000h,000h,000h,008h,001h,080h,000h,000h,000h,004h,002h,046h,000h,000h	; b944  .............F..
	defb 000h,006h,004h,028h,000h,000h,001h,0c3h,003h,000h,000h,010h,00eh,022h,000h,080h	; b954  ...(........."..
	defb 000h,01ch,006h,012h,000h,040h,000h,01fh,0feh,00ah,000h,080h,000h,01fh,0f6h,004h	; b964  .....@..........
	defb 000h,080h,000h,03dh,0f2h,000h,001h,000h,000h,071h,0fah,000h,001h,000h,001h,0a1h	; b974  ...=.....q......
	defb 0fah,000h,001h,000h,002h,063h,0feh,000h,001h,000h,004h,067h,0feh,000h,001h,000h	; b984  .....c.....g....
	defb 000h,0efh,0f4h,000h,001h,000h,001h,0fch,0e8h,000h,001h,000h,001h,07bh,06ch,000h	; b994  .............{l.
	defb 000h,000h,002h,0fbh,06ch,000h,000h,080h,000h,0fbh,024h,000h,000h,080h,000h,0fah	; b9a4  ....l.....$.....
	defb 034h,000h,000h,0c0h,040h,0fah,034h,000h,001h,0c0h,0e0h,07bh,03fh,080h,001h,0e0h	; b9b4  4...@.4....{?...
	defb 0f0h,0fdh,0e2h,0c0h,001h,0f0h,0f8h,0efh,0dbh,080h,001h,0f8h,0cdh,0fdh,0fdh,0c0h	; b9c4  ................
	defb 001h,0fch,067h,0d7h,07ah,0c0h,001h,0feh,06fh,0ffh,073h,080h,001h,0fch,0bfh,0feh	; b9d4  ..g.z...o.s.....
	defb 007h,000h,001h,0fch,01fh,0fch,007h,000h,000h,0fch,00fh,0fdh,046h,000h,000h,0f8h	; b9e4  ............F...
	defb 007h,0fah,0eeh,000h,002h,078h,007h,0fbh,06ch,000h,019h,078h,007h,0ffh,098h,000h	; b9f4  .....x..l..x....
	defb 07ah,037h,08fh,0ffh,0f8h,000h,079h,020h,0f7h,0f8h,070h,000h,02ah,098h,079h,0e0h	; ba04  z7....y ..p.*.y.
	defb 000h,000h,029h,07ch,036h,040h,000h,000h,034h,07ch,03bh,0b0h,000h,000h,03eh,0feh	; ba14  ..)|6@..4|;...>.
	defb 01ch,0b8h,000h,000h,01eh,0feh,00eh,0c0h,000h,000h,00dh,0feh,00fh,0b8h,000h,000h	; ba24  ................

; ----------------------------------------------------------------------
; DATOS losetas: Sesenta y cuatro, de 32 por 32 puntos
;   0xba34..0xda34  (8192 bytes)
DATA_losetas:
	defb 000h,000h,002h,010h,000h,000h,000h,000h,080h,080h,000h,000h,008h,008h,040h,0c0h	; ba34  ..............@.
	defb 000h,000h,000h,0c2h,000h,000h,000h,080h,04ch,040h,000h,000h,00ch,000h,000h,000h	; ba44  ........L@......
	defb 004h,002h,002h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,040h,000h	; ba54  .............@@.
	defb 000h,002h,000h,002h,000h,003h,000h,080h,040h,000h,000h,000h,002h,000h,000h,000h	; ba64  ........@.......
	defb 004h,002h,010h,010h,08ch,000h,000h,000h,040h,000h,000h,000h,0c0h,040h,000h,000h	; ba74  ........@....@..
	defb 039h,000h,002h,002h,04ch,018h,080h,080h,07ch,038h,000h,000h,000h,000h,000h,000h	; ba84  9...L...|8......
	defb 084h,002h,010h,000h,0f0h,000h,000h,060h,0c8h,000h,000h,0a0h,014h,040h,000h,008h	; ba94  .......`.....@..
	defb 0ach,000h,002h,000h,0dbh,000h,080h,000h,0fdh,000h,000h,040h,0c7h,000h,000h,000h	; baa4  ...........@....
	defb 083h,000h,002h,010h,077h,000h,000h,000h,0a9h,080h,000h,000h,0d7h,008h,040h,0c0h	; bab4  ....w.........@.
	defb 0f8h,000h,000h,0c2h,0c0h,000h,000h,080h,0f8h,040h,000h,000h,09ch,000h,000h,000h	; bac4  .........@......
	defb 0c6h,002h,002h,010h,03ch,000h,000h,000h,000h,000h,000h,000h,000h,040h,040h,000h	; bad4  ....<........@@.
	defb 003h,002h,000h,002h,030h,003h,000h,080h,068h,000h,000h,000h,038h,000h,000h,000h	; bae4  ....0...h...8...
	defb 000h,002h,010h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,000h,000h	; baf4  .............@..
	defb 000h,000h,002h,002h,000h,018h,080h,080h,040h,038h,000h,000h,002h,000h,000h,000h	; bb04  ........@8......
	defb 000h,002h,010h,000h,000h,000h,000h,060h,080h,000h,000h,0a0h,008h,040h,000h,008h	; bb14  .......`.....@..
	defb 000h,000h,002h,000h,000h,000h,080h,000h,041h,000h,000h,040h,000h,000h,000h,000h	; bb24  ........A..@....
	defb 008h,040h,000h,0c1h,000h,000h,000h,0eeh,000h,000h,001h,095h,003h,002h,010h,0ebh	; bb34  .@..............
	defb 043h,000h,000h,01fh,001h,000h,000h,003h,000h,000h,002h,01fh,000h,000h,000h,039h	; bb44  C..............9
	defb 008h,040h,040h,063h,000h,000h,000h,03ch,000h,000h,000h,000h,000h,002h,002h,000h	; bb54  .@@c...<........
	defb 040h,000h,040h,0c0h,001h,000h,0c0h,00ch,000h,000h,000h,016h,000h,000h,000h,01ch	; bb64  @.@.............
	defb 008h,008h,040h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h,002h,010h	; bb74  ..@.............
	defb 040h,040h,000h,000h,001h,001h,018h,000h,000h,000h,01ch,002h,000h,000h,000h,040h	; bb84  @@.............@
	defb 000h,008h,040h,000h,006h,000h,000h,000h,005h,000h,000h,001h,010h,000h,002h,010h	; bb94  ..@.............
	defb 000h,040h,000h,000h,000h,001h,000h,000h,002h,000h,000h,082h,000h,000h,000h,000h	; bba4  .@..............
	defb 008h,040h,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,003h,002h,010h,010h	; bbb4  .@..............
	defb 043h,000h,000h,000h,001h,000h,000h,000h,000h,000h,002h,032h,000h,000h,000h,030h	; bbc4  C..........2...0
	defb 008h,040h,040h,020h,000h,000h,000h,000h,000h,000h,000h,001h,000h,002h,002h,010h	; bbd4  .@@ ............
	defb 040h,000h,040h,000h,001h,000h,0c0h,000h,000h,000h,000h,002h,000h,000h,000h,040h	; bbe4  @.@............@
	defb 008h,008h,040h,020h,000h,000h,000h,031h,000h,000h,000h,002h,000h,000h,002h,003h	; bbf4  ..@ ...1........
	defb 040h,040h,000h,09ch,001h,001h,018h,032h,000h,000h,01ch,03eh,000h,000h,000h,000h	; bc04  @@.....2...>....
	defb 000h,008h,040h,021h,006h,000h,000h,00fh,005h,000h,000h,013h,010h,000h,002h,028h	; bc14  ..@!...........(
	defb 000h,040h,000h,035h,000h,001h,000h,0dbh,002h,000h,000h,0bfh,000h,000h,000h,0e3h	; bc24  .@.5............
	defb 001h,000h,004h,008h,000h,000h,000h,000h,022h,010h,010h,004h,082h,041h,041h,040h	; bc34  ........"....AA@
	defb 02ah,088h,088h,0edh,04bh,0d7h,0d7h,0fch,0dfh,08eh,08eh,0fbh,06dh,0dfh,0dfh,0ffh	; bc44  *...K.......m...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc54  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc64  ................
	defb 0ffh,0fdh,06fh,0ffh,0ffh,0dfh,0bah,0ffh,0f6h,03bh,0f3h,06fh,078h,091h,028h,01eh	; bc74  ..o......;.ox.(.
	defb 0fah,082h,092h,05fh,0cch,000h,000h,033h,0aah,002h,040h,055h,020h,020h,004h,004h	; bc84  ..._...3..@U  ..
	defb 000h,000h,000h,000h,000h,000h,001h,000h,020h,000h,020h,000h,000h,000h,000h,000h	; bc94  ........ . .....
	defb 000h,008h,000h,008h,000h,000h,000h,000h,008h,000h,008h,000h,000h,000h,000h,000h	; bca4  ................
	defb 010h,000h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,040h,000h,040h	; bcb4  .............@.@
	defb 040h,000h,004h,000h,000h,000h,000h,000h,000h,002h,000h,002h,001h,000h,001h,000h	; bcc4  @...............
	defb 010h,001h,000h,008h,040h,000h,000h,002h,0e8h,022h,010h,017h,0c0h,082h,041h,003h	; bcd4  ....@...."....A.
	defb 0f6h,02ah,088h,06fh,0beh,04bh,0d7h,07dh,0ffh,0dfh,08eh,0ffh,0dfh,06fh,0dfh,0fbh	; bce4  .*.o.K.}.....o..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd04  ................
	defb 0fbh,0fdh,0fdh,0fbh,0bch,0dfh,0dfh,0bch,070h,03bh,03bh,070h,040h,091h,091h,040h	; bd14  ........p;;p@..@
	defb 014h,080h,082h,014h,020h,000h,000h,020h,000h,002h,000h,004h,000h,000h,008h,000h	; bd24  .... .. ........
	defb 001h,0bfh,0f9h,000h,040h,0ffh,0feh,000h,001h,0ffh,0fch,020h,00bh,0ffh,0ech,000h	; bd34  ....@...... ....
	defb 001h,0ffh,074h,000h,003h,0ffh,042h,000h,020h,0ffh,0e0h,008h,003h,0ffh,080h,000h	; bd44  ..t...B. .......
	defb 001h,0ffh,0e1h,010h,040h,0ffh,070h,000h,001h,0ffh,0c0h,000h,00bh,0ffh,0c8h,000h	; bd54  ....@.p.........
	defb 007h,0ffh,0b0h,000h,002h,0ffh,0e2h,000h,009h,0ffh,0f8h,000h,000h,0ffh,0feh,001h	; bd64  ................
	defb 001h,03fh,0ffh,001h,080h,05eh,0fdh,040h,000h,003h,0ffh,000h,008h,009h,0ffh,088h	; bd74  .?...^.@........
	defb 000h,003h,0ffh,0c0h,002h,003h,0ffh,002h,020h,024h,0feh,0a0h,000h,003h,0ffh,0e0h	; bd84  ........ $......
	defb 001h,003h,0ffh,081h,000h,04fh,0ffh,0c0h,000h,027h,0ffh,080h,008h,07bh,0ffh,088h	; bd94  .....O...'...{..
	defb 000h,09fh,0ffh,000h,002h,027h,0fch,002h,021h,0bfh,0ffh,020h,000h,0ffh,0ffh,000h	; bda4  .....'..!.. ....
	defb 001h,003h,0ffh,0e1h,000h,046h,0ffh,040h,000h,00fh,0ffh,0e0h,040h,00bh,0ffh,0c8h	; bdb4  .....F.@....@...
	defb 000h,001h,0ffh,050h,002h,007h,0ffh,0a2h,000h,023h,0ffh,0a8h,000h,006h,0ffh,080h	; bdc4  ...P.....#......
	defb 000h,00fh,0ffh,0d1h,000h,047h,0ffh,068h,000h,000h,0ffh,0f0h,010h,009h,0ffh,0e8h	; bdd4  .....G.h........
	defb 000h,000h,0ffh,0feh,000h,003h,0ffh,0fah,000h,02fh,0ffh,0f0h,000h,005h,0ffh,0dah	; bde4  ........./......
	defb 001h,001h,0ffh,0ffh,000h,042h,05fh,0ffh,000h,000h,0ffh,0feh,000h,008h,08fh,0ffh	; bdf4  .....B_.........
	defb 000h,000h,037h,0fdh,002h,002h,0afh,0fdh,000h,020h,07fh,0feh,000h,000h,0ffh,0ffh	; be04  ..7...... ......
	defb 000h,003h,0ffh,0ddh,000h,041h,0ffh,078h,040h,002h,0ffh,0f0h,000h,009h,0ffh,0c8h	; be14  .....A.x@.......
	defb 000h,000h,0ffh,0e0h,002h,003h,0ffh,0c2h,000h,02dh,0ffh,060h,000h,007h,0ffh,0c0h	; be24  .........-.`....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; be34  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; be44  ................
	defb 000h,000h,010h,000h,081h,001h,000h,000h,0e0h,040h,000h,000h,080h,000h,000h,040h	; be54  .........@.....@
	defb 0eah,000h,000h,000h,0fch,000h,000h,000h,0beh,082h,010h,002h,0f7h,0a0h,001h,000h	; be64  ................
	defb 0ffh,0c0h,000h,000h,0ffh,0b5h,001h,000h,0ffh,0f7h,000h,020h,0ffh,0afh,000h,000h	; be74  ........... ....
	defb 0ffh,0feh,008h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,080h,008h,0ffh,0eeh,0a0h,000h	; be84  ................
	defb 07fh,0ffh,080h,010h,07bh,0ffh,0e1h,000h,04fh,0ffh,0c0h,000h,01fh,0ffh,0e0h,000h	; be94  ....{...O.......
	defb 00ah,0ffh,078h,000h,001h,0ffh,0f8h,004h,002h,0ffh,0eeh,000h,020h,0ffh,0fch,001h	; bea4  ..x......... ...
	defb 001h,007h,0ffh,089h,000h,042h,0ffh,0d0h,000h,001h,0ffh,0c2h,008h,00ah,0ffh,0e8h	; beb4  .....B..........
	defb 000h,003h,0ffh,0d8h,000h,003h,0ffh,0fah,000h,027h,0ffh,0fch,000h,006h,0ffh,0eeh	; bec4  .........'......
	defb 001h,001h,0ffh,0ffh,000h,042h,0ffh,0ffh,000h,000h,0bfh,0ffh,000h,009h,0ffh,0ffh	; bed4  .....B..........
	defb 008h,000h,07dh,0ffh,000h,002h,02fh,0ffh,000h,020h,037h,0ffh,000h,000h,008h,0ffh	; bee4  ..}.../.. 7.....
	defb 000h,000h,017h,077h,000h,000h,043h,0feh,020h,000h,004h,09fh,000h,000h,008h,03fh	; bef4  ...w..C. ......?
	defb 000h,008h,000h,039h,000h,000h,002h,003h,008h,000h,020h,022h,000h,000h,000h,000h	; bf04  ...9...... "....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; bf14  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; bf24  ................
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; bf34  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; bf44  ..........@.....
	defb 000h,008h,000h,000h,000h,000h,080h,081h,000h,000h,002h,007h,002h,000h,000h,001h	; bf54  ................
	defb 000h,000h,000h,057h,000h,000h,000h,03fh,040h,008h,041h,07dh,000h,080h,005h,0efh	; bf64  ...W...?@.A}....
	defb 000h,000h,003h,0ffh,000h,080h,0adh,0ffh,004h,000h,0efh,0ffh,000h,000h,0f5h,0ffh	; bf74  ................
	defb 000h,010h,07fh,0ffh,000h,000h,0ffh,0ffh,010h,001h,0ffh,0ffh,000h,005h,077h,0ffh	; bf84  ..............w.
	defb 008h,001h,0ffh,0feh,000h,087h,0ffh,0deh,000h,003h,0ffh,0f2h,000h,007h,0ffh,0f8h	; bf94  ................
	defb 000h,01eh,0ffh,050h,020h,01fh,0ffh,080h,000h,077h,0ffh,040h,080h,03fh,0ffh,004h	; bfa4  ...P ....w.@.?..
	defb 091h,0ffh,0e0h,080h,00bh,0ffh,042h,000h,043h,0ffh,080h,000h,017h,0ffh,050h,010h	; bfb4  ......B.C.....P.
	defb 01bh,0ffh,0c0h,000h,05fh,0ffh,0c0h,000h,03fh,0ffh,0e4h,000h,077h,0ffh,060h,000h	; bfc4  ...._...?...w.`.
	defb 0ffh,0ffh,080h,080h,0ffh,0ffh,042h,000h,0ffh,0fdh,000h,000h,0ffh,0ffh,090h,000h	; bfd4  ......B.........
	defb 0ffh,0beh,000h,010h,0ffh,0f4h,040h,000h,0ffh,0ech,004h,000h,0ffh,010h,000h,000h	; bfe4  ......@.........
	defb 0eeh,0e8h,000h,000h,07fh,0c2h,000h,000h,0f9h,020h,000h,004h,0fch,010h,000h,000h	; bff4  ......... ......
	defb 09ch,000h,010h,000h,0c0h,040h,000h,000h,044h,004h,000h,010h,000h,000h,000h,000h	; c004  .....@..D.......
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; c014  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; c024  ..........@.....
	defb 040h,0ffh,0eeh,008h,001h,0ffh,0dch,008h,010h,0ffh,0ach,008h,000h,0ffh,0dch,008h	; c034  @...............
	defb 001h,0ffh,0bch,010h,001h,0ffh,05fh,010h,031h,0feh,0bfh,0f0h,021h,0ffh,077h,0ffh	; c044  ......_.1...!.w.
	defb 003h,0feh,0f0h,0ffh,003h,0fdh,070h,01fh,043h,0fah,0e0h,010h,003h,0f5h,0e0h,010h	; c054  ......p.C.......
	defb 007h,0eah,0e0h,010h,007h,0f5h,0c0h,010h,007h,0ebh,0c0h,020h,023h,0d5h,0c0h,020h	; c064  ........... #.. 
	defb 005h,0ffh,0d0h,020h,001h,0ffh,090h,020h,041h,0ffh,090h,020h,001h,0ffh,088h,020h	; c074  ... ... A.. ... 
	defb 011h,0ffh,088h,020h,000h,0ffh,004h,020h,002h,0ffh,064h,020h,001h,0ffh,0d8h,020h	; c084  ... ... ..d ... 
	defb 010h,07fh,000h,021h,000h,07fh,000h,041h,000h,03fh,000h,042h,0c0h,03fh,080h,043h	; c094  ...!...A.?.B.?.C
	defb 0c2h,01fh,0c0h,040h,080h,00fh,0f0h,040h,000h,003h,0fch,040h,000h,003h,0ffh,080h	; c0a4  ...@...@...@....
	defb 010h,011h,0ffh,0ffh,000h,001h,0ffh,0ffh,000h,031h,0ffh,0ffh,000h,021h,0ffh,0ffh	; c0b4  .........1...!..
	defb 002h,000h,0ffh,0ffh,080h,002h,0ffh,0ffh,000h,012h,0ffh,0ffh,000h,012h,0ffh,0ffh	; c0c4  ................
	defb 001h,057h,002h,03fh,001h,0deh,098h,0c3h,001h,0deh,098h,0dbh,008h,0feh,099h,09bh	; c0d4  .W.?............
	defb 001h,0feh,0d9h,0b7h,001h,0feh,0cdh,0b7h,001h,0ffh,04dh,0afh,043h,0ffh,06dh,06fh	; c0e4  ..........M.C.mo
	defb 033h,0ffh,0b5h,05fh,003h,0ffh,0d7h,05fh,007h,0ffh,0efh,0ffh,007h,0ffh,0d5h,05fh	; c0f4  3.._..._......._
	defb 017h,0ffh,0b5h,02fh,00fh,0ffh,065h,02fh,00fh,0ffh,0a4h,097h,08fh,0ffh,044h,093h	; c104  .../..e/......D.
	defb 01fh,0feh,0c4h,08bh,01fh,0fdh,048h,089h,01fh,0fah,088h,084h,03fh,0fdh,088h,044h	; c114  ......H.....?..D
	defb 03fh,0fbh,008h,042h,03fh,0f7h,008h,042h,07fh,0ebh,008h,041h,07fh,0f6h,008h,021h	; c124  ?..B?..B...A...!
	defb 0ffh,0eeh,008h,020h,0ffh,0dch,008h,020h,0ffh,0ach,008h,020h,0ffh,0dch,008h,020h	; c134  ... ... ... ... 
	defb 0ffh,0bch,010h,010h,0ffh,05fh,010h,011h,0feh,0bfh,0f0h,017h,0ffh,077h,0ffh,0ffh	; c144  ....._.......w..
	defb 0feh,0f0h,0ffh,0ffh,0fdh,070h,01fh,0ffh,0fah,0e0h,010h,0ffh,0f5h,0e0h,012h,0ffh	; c154  .....p..........
	defb 0eah,0e0h,013h,0ffh,0f5h,0c0h,01bh,0ffh,0ebh,0c0h,02fh,0ffh,0d5h,0c0h,02fh,0ffh	; c164  ........../.../.
	defb 0ffh,0d0h,02eh,002h,0ffh,090h,02eh,098h,0ffh,090h,02eh,098h,0ffh,088h,026h,099h	; c174  ..............&.
	defb 0ffh,088h,026h,0d9h,0ffh,004h,02eh,0cdh,0ffh,064h,03fh,04dh,0ffh,0d8h,03fh,06dh	; c184  ..&......d?M..?m
	defb 0ffh,000h,0ffh,0b5h,0ffh,000h,0ffh,0d7h,0ffh,000h,0ffh,0efh,0ffh,081h,0ffh,0d5h	; c194  ................
	defb 0ffh,0c1h,0ffh,0b5h,0ffh,0f1h,0ffh,065h,0ffh,0fdh,0ffh,0a4h,0ffh,0ffh,0ffh,044h	; c1a4  .......e.......D
	defb 0ffh,0ffh,0feh,0c4h,0ffh,0ffh,0fdh,048h,0ffh,0ffh,0fah,088h,0ffh,0ffh,0fdh,088h	; c1b4  .......H........
	defb 07fh,0ffh,0fbh,008h,07fh,0ffh,0f7h,008h,03fh,0ffh,0ebh,008h,05fh,0ffh,0f6h,008h	; c1c4  ........?..._...
	defb 0ffh,0ffh,0eeh,008h,0ffh,0ffh,0dch,008h,0ffh,0ffh,0ach,008h,0ffh,0ffh,0dch,008h	; c1d4  ................
	defb 0ffh,0ffh,0bch,010h,0ffh,0ffh,05fh,010h,0ffh,0feh,0bfh,0f0h,0ffh,0ffh,077h,0ffh	; c1e4  ......_.......w.
	defb 03fh,0feh,0f0h,0ffh,0c3h,0fdh,070h,01fh,0dbh,0fah,0e0h,010h,09bh,0f5h,0e0h,010h	; c1f4  ?.....p.........
	defb 0b7h,0eah,0e0h,010h,0b7h,0f5h,0c0h,010h,0afh,0ebh,0c0h,020h,06fh,0d5h,0c0h,020h	; c204  ........... o.. 
	defb 05fh,0ffh,0d0h,020h,05fh,0ffh,090h,020h,0ffh,0ffh,090h,020h,05fh,0ffh,088h,020h	; c214  _.. _.. ... _.. 
	defb 02fh,0ffh,088h,020h,02fh,0ffh,004h,020h,097h,0ffh,064h,020h,093h,0ffh,0d8h,020h	; c224  /.. /.. ..d ... 
	defb 08bh,0ffh,000h,021h,089h,0ffh,000h,041h,084h,0ffh,000h,042h,044h,0ffh,080h,043h	; c234  ...!...A...BD..C
	defb 042h,07fh,0c0h,040h,042h,07fh,0f0h,040h,041h,03fh,0fch,040h,021h,01fh,0ffh,080h	; c244  B..@B..@A?.@!...
	defb 020h,09fh,0ffh,0ffh,020h,05fh,0ffh,0ffh,020h,05fh,0ffh,0ffh,020h,037h,0ffh,0ffh	; c254   ... _.. _.. 7..
	defb 010h,073h,0ffh,0ffh,011h,0e1h,0ffh,0ffh,017h,0f1h,0ffh,0ffh,0ffh,088h,0ffh,0ffh	; c264  .s..............
	defb 0feh,008h,07fh,0ffh,0f8h,004h,07fh,0dfh,008h,004h,02fh,0fch,008h,002h,035h,0f1h	; c274  ........../...5.
	defb 008h,001h,01bh,0feh,008h,001h,00dh,0b1h,004h,030h,0abh,0c0h,004h,030h,0a7h,080h	; c284  .........0...0..
	defb 004h,030h,053h,015h,044h,010h,04bh,02eh,084h,008h,029h,093h,082h,008h,024h,0f2h	; c294  .0S.D.K...)...$.
	defb 082h,010h,016h,0e5h,042h,010h,010h,0ffh,042h,010h,009h,0ffh,021h,008h,009h,0f3h	; c2a4  ....B...B...!...
	defb 021h,008h,007h,0ffh,011h,010h,003h,0ffh,061h,008h,007h,0ffh,081h,008h,00fh,0ffh	; c2b4  !.......a.......
	defb 000h,080h,03fh,0ffh,000h,081h,0ffh,0ffh,000h,08fh,0ffh,0ffh,001h,0ffh,0ffh,0ffh	; c2c4  ..?.............
	defb 0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,098h,0ffh,0ffh,0ffh,098h,0ffh,0ffh,0ffh,099h	; c2d4  ................
	defb 0ffh,0ffh,0ffh,0d9h,0ffh,0ffh,0ffh,0cdh,0ffh,0ffh,0ffh,04dh,0ffh,0ffh,0ffh,06dh	; c2e4  ...........M...m
	defb 0ffh,0ffh,0ffh,0b5h,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0d5h	; c2f4  ................
	defb 0ffh,0ffh,0ffh,0b5h,0e7h,0ffh,0ffh,065h,057h,0ffh,0ffh,0a4h,0c1h,07fh,0ffh,044h	; c304  .......eW......D
	defb 098h,03fh,0feh,0c4h,001h,05fh,0fdh,048h,080h,0ffh,0fah,088h,080h,03fh,0fdh,088h	; c314  .?..._.H.....?..
	defb 090h,0bfh,0fbh,008h,002h,07fh,0f7h,008h,000h,0ffh,0ebh,008h,040h,07fh,0f6h,008h	; c324  ............@...
	defb 010h,010h,000h,004h,000h,000h,081h,080h,000h,000h,011h,000h,000h,000h,018h,029h	; c334  ...............)
	defb 002h,002h,018h,021h,080h,080h,05ah,021h,000h,000h,07ah,061h,000h,000h,07eh,073h	; c344  ...!..Z!..za..~s
	defb 010h,000h,0ffh,0ffh,000h,060h,0ffh,0ffh,000h,0a0h,0ffh,0ffh,000h,009h,0ffh,0ffh	; c354  .....`..........
	defb 002h,001h,0ffh,0ffh,080h,000h,0ffh,0ffh,000h,040h,0ffh,0ffh,000h,003h,0ffh,0ffh	; c364  .........@......
	defb 000h,001h,002h,03fh,000h,001h,098h,0c3h,000h,041h,098h,0dbh,010h,000h,099h,09bh	; c374  ...?.....A......
	defb 003h,00ah,0d9h,0b7h,000h,008h,0cdh,0b7h,002h,02ch,04dh,0afh,042h,03ch,06dh,06fh	; c384  .........,M.B<mo
	defb 003h,0ffh,0b5h,05fh,013h,0ffh,0d7h,05fh,001h,0ffh,0efh,0ffh,063h,0ffh,0d5h,05fh	; c394  ..._..._....c.._
	defb 043h,0ffh,0b5h,02fh,007h,0ffh,065h,02fh,017h,0ffh,0a4h,097h,00fh,0ffh,044h,093h	; c3a4  C../..e/......D.
	defb 00fh,0feh,0c4h,08bh,09fh,0fdh,048h,089h,01fh,0fah,088h,084h,03fh,0fdh,088h,044h	; c3b4  ......H.....?..D
	defb 03fh,0fbh,008h,042h,07fh,0f7h,009h,052h,07fh,0ebh,009h,057h,07fh,0f6h,009h,0bfh	; c3c4  ?..B...R...W....
	defb 0ffh,0eeh,00ah,0ffh,0ffh,0dch,00bh,0ffh,0ffh,0ach,00bh,0ffh,0ffh,0dch,009h,0ffh	; c3d4  ................
	defb 0ffh,0bch,013h,0ffh,0ffh,05fh,013h,0ffh,0feh,0bfh,0f0h,0ffh,0ffh,077h,0ffh,0ffh	; c3e4  ....._.......w..
	defb 0feh,0f0h,0ffh,002h,0fdh,070h,01fh,098h,0fah,0e0h,018h,098h,0f5h,0e0h,01eh,099h	; c3f4  .....p..........
	defb 0eah,0e0h,01eh,0d9h,0f5h,0c0h,03eh,0cdh,0ebh,0c0h,03fh,04dh,0d5h,0c0h,03fh,06dh	; c404  ......>...?M..?m
	defb 0ffh,0d0h,0ffh,0b5h,0ffh,090h,0ffh,0d7h,0ffh,090h,0ffh,0efh,0ffh,089h,0ffh,0d5h	; c414  ................
	defb 0ffh,089h,0ffh,0b5h,0ffh,005h,0ffh,065h,0ffh,065h,0ffh,0a4h,0ffh,0dbh,0ffh,044h	; c424  .......e.e.....D
	defb 07fh,003h,0feh,0c4h,07fh,003h,0fdh,048h,0bfh,003h,0fah,088h,0bfh,087h,0fdh,088h	; c434  .......H........
	defb 05fh,0c7h,0fbh,008h,00fh,0f7h,0f7h,008h,01bh,0fdh,0ebh,008h,037h,0ffh,0f6h,008h	; c444  _...........7...
	defb 003h,0ffh,0eeh,008h,00bh,0ffh,0dch,008h,00bh,0ffh,0ach,008h,007h,0ffh,0dch,008h	; c454  ................
	defb 027h,0ffh,0bch,010h,009h,0ffh,05fh,010h,01fh,0feh,0bfh,0f0h,027h,0ffh,077h,0ffh	; c464  '....._.....'.w.
	defb 005h,0feh,0f0h,0ffh,001h,0fdh,070h,01fh,00bh,0fah,0e0h,010h,00fh,0f5h,0e0h,010h	; c474  ......p.........
	defb 01fh,0eah,0e0h,010h,00bh,0f5h,0c0h,010h,017h,0ebh,0c0h,020h,007h,0d5h,0c0h,020h	; c484  ........... ... 
	defb 00bh,0ffh,0d0h,020h,003h,0ffh,090h,020h,001h,0ffh,090h,020h,001h,0ffh,088h,020h	; c494  ... ... ... ... 
	defb 015h,0ffh,088h,020h,004h,0ffh,004h,020h,007h,0ffh,064h,020h,00eh,0ffh,0d8h,020h	; c4a4  ... ... ..d ... 
	defb 001h,07fh,000h,021h,008h,0ffh,000h,041h,003h,0ffh,000h,042h,001h,05fh,080h,043h	; c4b4  ...!...A...B._.C
	defb 041h,03fh,0c0h,040h,008h,07fh,0f0h,040h,000h,06fh,0fch,040h,000h,03fh,0ffh,080h	; c4c4  A?.@...@.o.@.?..
	defb 004h,037h,0ffh,0ffh,000h,0b7h,0ffh,0ffh,000h,07bh,0ffh,0ffh,020h,00fh,0ffh,0ffh	; c4d4  .7.......{.. ...
	defb 000h,01fh,0ffh,0ffh,000h,0cfh,0ffh,0ffh,007h,0ffh,0ffh,0ffh,007h,0f9h,0ffh,0ffh	; c4e4  ................
	defb 00ch,069h,0ffh,0ffh,008h,0d4h,0ffh,0ffh,04fh,0fdh,06fh,0ffh,003h,0e7h,0e3h,0ffh	; c4f4  .i......O.o.....
	defb 027h,0ffh,0cfh,0ffh,006h,0f6h,0b7h,0c3h,00ch,07bh,0c3h,0c4h,00ch,01bh,031h,0eah	; c504  '........{....1.
	defb 013h,0ceh,0a8h,0bfh,01fh,03eh,0e5h,07eh,004h,00eh,0efh,0ffh,026h,0afh,0f8h,0f3h	; c514  .....>.~....&...
	defb 003h,0f8h,0f1h,080h,000h,060h,02fh,0cfh,008h,072h,0bch,078h,040h,01dh,070h,000h	; c524  .....`/..r.x@.p.
	defb 03fh,0e0h,000h,000h,0e1h,0fch,080h,000h,0a0h,01eh,002h,002h,002h,00fh,050h,010h	; c534  ?.............P.
	defb 051h,057h,0e0h,000h,0aah,0aah,030h,000h,055h,05eh,014h,000h,0aah,0f8h,07ch,0c0h	; c544  QW....0.U^....|.
	defb 0ffh,0ffh,0ffh,0e0h,0ffh,0ffh,0e7h,0c4h,0ffh,0ffh,0a9h,0e0h,0ffh,0ffh,0d4h,0e0h	; c554  ................
	defb 0ffh,0ffh,0bch,060h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0cfh,0c4h,0ffh,0ffh,023h,000h	; c564  ...`..........#.
	defb 020h,0ffh,0ffh,000h,000h,03fh,0ffh,080h,000h,087h,0ffh,0c8h,000h,00fh,0ffh,0e0h	; c574   ....?..........
	defb 000h,001h,0ffh,0fch,000h,000h,0ffh,0f6h,026h,040h,0ffh,0e2h,007h,001h,0ffh,0feh	; c584  ........&@......
	defb 003h,003h,07fh,0ffh,000h,003h,0bfh,0ffh,000h,00fh,07fh,0ffh,000h,05ah,0afh,0ffh	; c594  .............Z..
	defb 040h,00dh,057h,0ffh,008h,007h,0abh,0ffh,000h,007h,0d7h,0ffh,000h,006h,0ebh,0ffh	; c5a4  @.W.............
	defb 01dh,05dh,055h,0ffh,0dah,0aah,0abh,0ffh,075h,05dh,055h,0ffh,0eah,0bfh,0abh,0ffh	; c5b4  .]U.....u]U.....
	defb 055h,075h,057h,0ffh,0eah,0aah,0afh,0ffh,055h,075h,07fh,0ffh,0bah,0abh,0ffh,0ffh	; c5c4  UuW.....Uu......
	defb 05dh,0ffh,0ffh,0f6h,0abh,0ffh,0ffh,0e2h,055h,0ffh,0ffh,083h,0abh,0ffh,0ffh,0d5h	; c5d4  ].......U.......
	defb 05fh,0ffh,0ffh,02bh,0afh,0ffh,0ffh,0f7h,05fh,0ffh,0ffh,0bch,0ffh,0ffh,0ffh,010h	; c5e4  _..+...._.......
	defb 0ffh,0c3h,0deh,0e0h,0ffh,0d1h,01ch,000h,0ffh,029h,0cch,084h,0ffh,0d7h,078h,000h	; c5f4  .........)....x.
	defb 0ffh,0fch,004h,010h,0ffh,0bch,000h,000h,0ffh,08ch,041h,000h,0ffh,058h,060h,010h	; c604  ..........A..X`.
	defb 086h,0f4h,000h,000h,003h,0f0h,004h,000h,000h,0f9h,000h,032h,008h,078h,000h,010h	; c614  ...........2.x..
	defb 054h,070h,000h,000h,0aah,0b8h,030h,000h,0f5h,072h,000h,040h,0ffh,0e0h,000h,002h	; c624  Tp....0..r.@....
	defb 0e0h,000h,000h,000h,0fch,080h,000h,000h,01eh,002h,002h,080h,00fh,050h,010h,008h	; c634  .............P..
	defb 057h,0e0h,000h,000h,0aah,030h,000h,000h,05eh,014h,000h,04ch,0f8h,07ch,0c0h,00ch	; c644  W....0..^..L.|..
	defb 0ffh,0ffh,0e0h,004h,0ffh,0e7h,0c4h,000h,0ffh,0a9h,0e0h,080h,0ffh,0d4h,0e0h,008h	; c654  ................
	defb 0ffh,0bch,060h,000h,0ffh,0ffh,0c0h,000h,0ffh,0cfh,0c4h,040h,0ffh,023h,000h,002h	; c664  ..`........@.#..
	defb 0ffh,0ffh,000h,000h,03fh,0ffh,080h,000h,087h,0ffh,0c8h,080h,00fh,0ffh,0e0h,008h	; c674  ....?...........
	defb 001h,0ffh,0fch,000h,000h,0ffh,0f6h,000h,040h,0ffh,0e2h,040h,001h,0ffh,0feh,002h	; c684  ........@..@....
	defb 003h,07fh,0ffh,000h,003h,0bfh,0ffh,000h,00fh,07fh,0ffh,080h,05ah,0afh,0ffh,008h	; c694  ............Z...
	defb 00dh,057h,0ffh,080h,007h,0abh,0ffh,080h,007h,0d7h,0ffh,0c1h,006h,0ebh,0ffh,080h	; c6a4  .W..............
	defb 05dh,055h,0ffh,004h,0aah,0abh,0ffh,000h,05dh,055h,0ffh,080h,0bfh,0abh,0ffh,008h	; c6b4  ]U......]U......
	defb 075h,057h,0ffh,000h,0aah,0afh,0ffh,000h,075h,07fh,0ffh,040h,0abh,0ffh,0ffh,002h	; c6c4  uW......u..@....
	defb 0ffh,0ffh,0f6h,000h,0ffh,0ffh,0e2h,000h,0ffh,0ffh,083h,080h,0ffh,0ffh,0d5h,008h	; c6d4  ................
	defb 0ffh,0ffh,02bh,000h,0ffh,0ffh,0f7h,000h,0ffh,0ffh,0bch,040h,0ffh,0ffh,010h,002h	; c6e4  ..+........@....
	defb 0c3h,0deh,0e0h,000h,0d1h,01ch,000h,000h,029h,0cch,084h,080h,0d7h,078h,000h,008h	; c6f4  ........)....x..
	defb 0fch,004h,010h,000h,0bch,000h,000h,000h,08ch,041h,000h,041h,058h,060h,010h,000h	; c704  .........A.AX`..
	defb 0f4h,000h,000h,000h,0f0h,004h,000h,000h,0f9h,000h,032h,080h,078h,000h,010h,008h	; c714  ..........2.x...
	defb 070h,000h,000h,000h,0b8h,030h,000h,000h,072h,000h,040h,04ch,0e0h,000h,002h,00ch	; c724  p....0..r.@L....
	defb 000h,000h,007h,0fch,000h,001h,03fh,087h,040h,040h,078h,005h,008h,00ah,0f0h,040h	; c734  ......?.@@x....@
	defb 000h,007h,0eah,08ah,000h,00ch,055h,055h,000h,028h,07ah,0aah,003h,03eh,01fh,055h	; c744  ......UU.(z..>.U
	defb 007h,0ffh,0ffh,0ffh,023h,0e7h,0ffh,0ffh,007h,095h,0ffh,0ffh,007h,02bh,0ffh,0ffh	; c754  ....#........+..
	defb 006h,03dh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,023h,0f3h,0ffh,0ffh,000h,0c4h,0ffh,0ffh	; c764  .=......#.......
	defb 000h,0ffh,0ffh,004h,001h,0ffh,0fch,000h,013h,0ffh,0e1h,000h,007h,0ffh,0f0h,000h	; c774  ................
	defb 03fh,0ffh,080h,000h,06fh,0ffh,000h,000h,047h,0ffh,002h,064h,07fh,0ffh,080h,0e0h	; c784  ?...o...G..d....
	defb 0ffh,0feh,0c0h,0c0h,0ffh,0fdh,0c0h,000h,0ffh,0feh,0f0h,000h,0ffh,0f5h,05ah,000h	; c794  ..............Z.
	defb 0ffh,0eah,0b0h,002h,0ffh,0d5h,0e0h,010h,0ffh,0ebh,0e0h,000h,0ffh,0d7h,060h,000h	; c7a4  ..............`.
	defb 0ffh,0aah,0bah,0b8h,0ffh,0d5h,055h,05bh,0ffh,0aah,0bah,0aeh,0ffh,0d5h,0fdh,057h	; c7b4  ......U[.......W
	defb 0ffh,0eah,0aeh,0aah,0ffh,0f5h,055h,057h,0ffh,0feh,0aeh,0aah,0ffh,0ffh,0d5h,05dh	; c7c4  ......UW.......]
	defb 06fh,0ffh,0ffh,0bah,047h,0ffh,0ffh,0d5h,0c1h,0ffh,0ffh,0aah,0abh,0ffh,0ffh,0d5h	; c7d4  o...G...........
	defb 0d4h,0ffh,0ffh,0fah,0efh,0ffh,0ffh,0f5h,03dh,0ffh,0ffh,0fah,008h,0ffh,0ffh,0ffh	; c7e4  ........=.......
	defb 007h,07bh,0c3h,0ffh,000h,038h,08bh,0ffh,021h,033h,094h,0ffh,000h,01eh,0ebh,0ffh	; c7f4  .{...8..!3......
	defb 008h,020h,03fh,0ffh,000h,000h,03dh,0ffh,000h,082h,031h,0ffh,008h,006h,01ah,0ffh	; c804  . ?...=...1.....
	defb 000h,000h,02fh,061h,000h,020h,00fh,0c0h,04ch,000h,09fh,000h,008h,000h,01eh,010h	; c814  ../a. ..L.......
	defb 000h,000h,00eh,02ah,000h,00ch,01dh,055h,002h,000h,04eh,0afh,040h,000h,007h,0ffh	; c824  ...*...U..N.@...
	defb 000h,000h,000h,007h,000h,000h,001h,03fh,001h,040h,040h,078h,010h,008h,00ah,0f0h	; c834  .......?.@@x....
	defb 000h,000h,007h,0eah,000h,000h,00ch,055h,032h,000h,028h,07ah,030h,003h,03eh,01fh	; c844  .......U2.(z0.>.
	defb 020h,007h,0ffh,0ffh,000h,023h,0e7h,0ffh,001h,007h,095h,0ffh,010h,007h,02bh,0ffh	; c854   ....#........+.
	defb 000h,006h,03dh,0ffh,000h,003h,0ffh,0ffh,002h,023h,0f3h,0ffh,040h,000h,0c4h,0ffh	; c864  ..=......#..@...
	defb 000h,000h,0ffh,0ffh,000h,001h,0ffh,0fch,001h,013h,0ffh,0e1h,010h,007h,0ffh,0f0h	; c874  ................
	defb 000h,03fh,0ffh,080h,000h,06fh,0ffh,000h,002h,047h,0ffh,002h,040h,07fh,0ffh,080h	; c884  .?...o...G..@...
	defb 000h,0ffh,0feh,0c0h,000h,0ffh,0fdh,0c0h,001h,0ffh,0feh,0f0h,010h,0ffh,0f5h,05ah	; c894  ...............Z
	defb 001h,0ffh,0eah,0b0h,001h,0ffh,0d5h,0e0h,083h,0ffh,0ebh,0e0h,001h,0ffh,0d7h,060h	; c8a4  ...............`
	defb 020h,0ffh,0aah,0bah,000h,0ffh,0d5h,055h,001h,0ffh,0aah,0bah,010h,0ffh,0d5h,0fdh	; c8b4   ......U........
	defb 000h,0ffh,0eah,0aeh,000h,0ffh,0f5h,055h,002h,0ffh,0feh,0aeh,040h,0ffh,0ffh,0d5h	; c8c4  .......U....@...
	defb 000h,06fh,0ffh,0ffh,000h,047h,0ffh,0ffh,001h,0c1h,0ffh,0ffh,010h,0abh,0ffh,0ffh	; c8d4  .o...G..........
	defb 000h,0d4h,0ffh,0ffh,000h,0efh,0ffh,0ffh,002h,03dh,0ffh,0ffh,040h,008h,0ffh,0ffh	; c8e4  .........=..@...
	defb 000h,007h,07bh,0c3h,000h,000h,038h,08bh,001h,021h,033h,094h,010h,000h,01eh,0ebh	; c8f4  ..{...8..!3.....
	defb 000h,008h,020h,03fh,000h,000h,000h,03dh,082h,000h,082h,031h,000h,008h,006h,01ah	; c904  .. ?...=...1....
	defb 000h,000h,000h,02fh,000h,000h,020h,00fh,001h,04ch,000h,09fh,010h,008h,000h,01eh	; c914  .../.. ..L......
	defb 000h,000h,000h,00eh,000h,000h,00ch,01dh,032h,002h,000h,04eh,030h,040h,000h,007h	; c924  ........2..N0@..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h	; c934  ................
	defb 000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c944  ................
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c954  ................
	defb 000h,004h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c964  .... ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; c974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; c984  ................
	defb 000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c994  ................
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h	; c9a4  ................
	defb 000h,000h,002h,010h,000h,000h,000h,000h,080h,080h,000h,000h,008h,008h,040h,0c0h	; c9b4  ..............@.
	defb 000h,000h,000h,0c2h,000h,000h,000h,080h,04ch,040h,000h,000h,00ch,000h,000h,000h	; c9c4  ........L@......
	defb 004h,002h,002h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,040h,000h	; c9d4  .............@@.
	defb 000h,002h,000h,002h,000h,003h,000h,080h,040h,000h,000h,000h,002h,000h,000h,000h	; c9e4  ........@.......
	defb 000h,002h,010h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,000h,000h	; c9f4  .............@..
	defb 000h,000h,002h,002h,000h,018h,080h,080h,040h,038h,000h,000h,002h,000h,000h,000h	; ca04  ........@8......
	defb 000h,002h,010h,000h,000h,000h,000h,060h,080h,000h,000h,0a0h,008h,040h,000h,008h	; ca14  .......`.....@..
	defb 000h,000h,002h,000h,000h,000h,080h,000h,041h,000h,000h,040h,000h,000h,000h,000h	; ca24  ........A..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,002h,002h,00ch,008h,040h,010h	; ca34  ........ .....@.
	defb 01eh,000h,000h,000h,01eh,000h,000h,000h,008h,000h,004h,000h,000h,000h,000h,0c0h	; ca44  ................
	defb 000h,000h,000h,0e0h,000h,000h,080h,004h,000h,046h,000h,000h,040h,00fh,084h,000h	; ca54  .........F..@...
	defb 000h,00fh,0c0h,000h,001h,00fh,0c0h,000h,000h,003h,0c0h,044h,000h,000h,000h,000h	; ca64  ...........D....
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,008h,000h,008h,000h,000h	; ca74  ................
	defb 000h,000h,010h,000h,000h,000h,000h,080h,026h,040h,000h,002h,007h,000h,000h,000h	; ca84  ........&@......
	defb 003h,002h,030h,010h,000h,000h,078h,000h,000h,000h,07eh,000h,000h,040h,008h,000h	; ca94  ..0...x...~..@..
	defb 040h,000h,000h,002h,008h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h,000h	; caa4  @...............
	defb 001h,000h,004h,008h,000h,000h,000h,000h,022h,010h,010h,004h,082h,041h,041h,040h	; cab4  ........"....AA@
	defb 02ah,088h,088h,0edh,04bh,0d7h,0d7h,0fch,0dfh,08eh,08eh,0fbh,06dh,0dfh,0dfh,0ffh	; cac4  *...K.......m...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cad4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; cae4  ................
	defb 0ffh,0fdh,06fh,0ffh,0ffh,0dfh,0bah,0ffh,0f6h,03bh,0f3h,06fh,078h,091h,0fdh,05eh	; caf4  ..o......;.ox..^
	defb 0fah,083h,0bah,0ffh,0cch,001h,055h,073h,0aah,003h,06ah,0ffh,07ch,026h,085h,05eh	; cb04  ......Us..j.|&.^
	defb 02eh,005h,002h,035h,017h,00fh,005h,06ah,02bh,03dh,0a2h,0f5h,015h,0eah,0c1h,0a2h	; cb14  ...5...j+=......
	defb 08bh,049h,04bh,05ch,012h,080h,0d6h,0a9h,00fh,041h,06fh,054h,006h,0b2h,0feh,0aah	; cb24  .IK\.....AoT....
	defb 000h,076h,0ffh,0a3h,000h,07fh,0ffh,085h,004h,0ebh,0ffh,0cbh,000h,03fh,0ffh,0edh	; cb34  .v...........?..
	defb 000h,03fh,0ffh,0c2h,001h,05fh,0ffh,0c1h,080h,03fh,0ffh,09ah,003h,0ffh,0ffh,081h	; cb44  .?..._...?......
	defb 010h,0ffh,0beh,080h,001h,0ffh,07eh,080h,007h,0ffh,0e9h,0c1h,003h,0ffh,0eah,0c7h	; cb54  ......~.........
	defb 04eh,0ffh,0d9h,0dfh,03dh,0ffh,0dah,0cbh,06fh,0ffh,075h,039h,077h,0ffh,0ebh,03fh	; cb64  N...=...o.u9w..?
	defb 0ffh,0ffh,0d5h,0ffh,0ffh,0ffh,0ebh,0ffh,0ffh,0ffh,0d6h,0ffh,0ffh,0ffh,0bfh,0ffh	; cb74  ................
	defb 0ffh,0ffh,093h,0ffh,0ffh,0ffh,0f2h,0ffh,0ffh,0ffh,0c7h,0ffh,0ffh,0ffh,007h,0ffh	; cb84  ................
	defb 0ffh,0d6h,02fh,0fch,0feh,0aeh,057h,0f0h,0f8h,054h,02fh,0e0h,0e8h,0ach,055h,0f0h	; cb94  ../...W..T/...U.
	defb 0f9h,058h,0abh,0ech,0d8h,0a9h,057h,0fch,0b1h,0d8h,0afh,0f8h,072h,0f9h,05dh,0c2h	; cba4  .X....W.....r.].
	defb 044h,0ffh,0ffh,032h,08fh,0ffh,0ffh,0f7h,05fh,0ffh,0ffh,0ddh,0fbh,0ffh,0ffh,07ch	; cbb4  D..2...._......|
	defb 0f7h,0ffh,0ffh,0bch,07bh,0ffh,0ffh,0efh,0afh,0ffh,0ffh,0d9h,07eh,0ffh,0ffh,0ffh	; cbc4  ....{.......~...
	defb 0ffh,0feh,03fh,0ffh,0ffh,0e0h,007h,0ffh,0ffh,080h,087h,0ffh,0ffh,000h,003h,0ffh	; cbd4  ..?.............
	defb 0ffh,00ch,023h,0ffh,0ffh,080h,003h,0ffh,0ffh,080h,004h,0ffh,0ffh,000h,000h,0ffh	; cbe4  ..#.............
	defb 076h,008h,000h,03bh,0fch,000h,060h,00fh,0e0h,0c0h,000h,007h,060h,000h,000h,087h	; cbf4  v..;..`.....`...
	defb 0d0h,008h,00ch,007h,080h,000h,000h,003h,08ch,000h,000h,000h,001h,003h,008h,000h	; cc04  ................
	defb 000h,000h,000h,000h,000h,000h,000h,018h,040h,040h,004h,000h,004h,000h,000h,000h	; cc14  ........@@......
	defb 000h,000h,000h,000h,030h,002h,000h,0c0h,000h,010h,000h,000h,000h,000h,020h,008h	; cc24  ....0......... .
	defb 095h,0ffh,06ch,000h,069h,0ffh,0fch,000h,0cfh,0ffh,0d9h,020h,0ffh,0ffh,0f8h,000h	; cc34  ..l.i...... ....
	defb 043h,0ffh,0fch,000h,083h,0ffh,0fah,080h,05dh,0ffh,0fch,001h,083h,0ffh,0ffh,0c0h	; cc44  C.......].......
	defb 0d5h,07dh,0ffh,008h,0abh,03eh,0ffh,080h,0f7h,017h,0ffh,020h,0ebh,017h,0ffh,080h	; cc54  .}...>..... ....
	defb 0ffh,01bh,0ffh,050h,07bh,00bh,0ffh,094h,0c8h,0ceh,0ffh,0f0h,0fch,0a3h,0ffh,0ech	; cc64  ...P{...........
	defb 0ffh,0d3h,0ffh,0ffh,0ffh,0a3h,0ffh,0ffh,0ffh,053h,0ffh,0ffh,0ffh,0e9h,0ffh,0ffh	; cc74  .........S......
	defb 0ffh,0d1h,0ffh,0ffh,0ffh,069h,0ffh,0ffh,0ffh,0d0h,0ffh,0ffh,0ffh,060h,0ffh,0ffh	; cc84  .....i.......`..
	defb 030h,0d4h,06bh,0ffh,01fh,020h,075h,07fh,07fh,054h,02ah,01fh,04fh,0aah,035h,017h	; cc94  0.k.. u..T*.O.5.
	defb 037h,0f4h,01ah,09fh,03fh,0fah,015h,01bh,07fh,0ddh,01ah,08dh,07fh,0aeh,03dh,04eh	; cca4  7...?.........=N
	defb 000h,004h,0ffh,0ffh,010h,011h,0ffh,0ffh,000h,005h,0ffh,0ffh,000h,036h,0ffh,0ffh	; ccb4  .............6..
	defb 002h,01fh,0ffh,0ffh,000h,03fh,0ffh,0ffh,001h,0afh,0ffh,0ffh,040h,07fh,0ffh,0ffh	; ccc4  .....?......@...
	defb 000h,0ffh,07dh,075h,004h,0ffh,0fbh,08ah,001h,0ffh,0dfh,095h,013h,0ffh,0bch,00bh	; ccd4  ..}u............
	defb 003h,0ffh,0c0h,057h,002h,0ffh,080h,0aeh,00bh,0ffh,005h,058h,007h,0ffh,02ah,0f0h	; cce4  ...W.......X..*.
	defb 007h,0feh,055h,0e0h,027h,0fch,0abh,080h,00fh,0fdh,055h,002h,01fh,0fah,0abh,005h	; ccf4  ..U.'.....U.....
	defb 02bh,0f5h,056h,00ah,007h,0aah,0ach,005h,002h,0d4h,058h,02ah,003h,08ah,0b8h,055h	; cd04  +.V.......X*...U
	defb 008h,0e1h,070h,0aah,006h,0beh,0c1h,055h,040h,0d7h,0c2h,0aah,005h,0aah,081h,054h	; cd14  ..p....U@......T
	defb 00fh,055h,082h,0a9h,02bh,0bbh,005h,057h,04fh,0d6h,00ah,0aeh,07fh,0beh,005h,03ch	; cd24  .U..+..WO......<
	defb 0b0h,0aah,0bbh,086h,061h,05dh,059h,0e0h,0e0h,0aeh,0bah,0f0h,061h,05dh,071h,078h	; cd34  ....a]Y.....a]qx
	defb 0e2h,0bah,0b2h,0e8h,041h,075h,066h,0f0h,0c2h,0a2h,0e3h,0c0h,0c5h,071h,0c5h,0cch	; cd44  ....Auf......q..
	defb 082h,0a2h,0cbh,080h,085h,071h,0c5h,080h,08ah,0e3h,08bh,080h,005h,045h,085h,000h	; cd54  .....q.......E..
	defb 00ah,0cbh,08bh,00ch,015h,0c5h,087h,080h,02bh,08bh,08bh,080h,017h,015h,097h,080h	; cd64  ........+.......
	defb 02ah,08bh,00bh,060h,057h,017h,007h,000h,0aeh,02bh,00bh,006h,054h,056h,005h,000h	; cd74  *..`W....+..TV..
	defb 0bch,0aeh,00bh,000h,071h,056h,015h,00ch,0a2h,02ch,02bh,000h,071h,05ch,017h,000h	; cd84  ....qV...,+.q\..
	defb 0e0h,0ach,02fh,060h,045h,058h,055h,080h,0e2h,0b8h,0aeh,086h,0c5h,058h,05dh,080h	; cd94  ../`EXU......X].
	defb 08ah,0b0h,0bbh,080h,015h,071h,057h,00ch,00ah,0b2h,0beh,000h,015h,061h,077h,000h	; cda4  .....qW......aw.
	defb 00dh,0c5h,024h,084h,01dh,086h,0bah,007h,00fh,007h,055h,042h,033h,082h,0bah,023h	; cdb4  ..$.......UB3..#
	defb 003h,043h,04dh,041h,003h,0a3h,0aah,0a1h,019h,0c5h,009h,041h,001h,0a6h,08eh,0e0h	; cdc4  .CMA.......A....
	defb 001h,0c5h,005h,040h,001h,0a6h,086h,080h,003h,047h,047h,040h,003h,0a2h,0a2h,0a0h	; cdd4  ...@.....GG@....
	defb 01bh,043h,043h,050h,003h,083h,0a3h,0a0h,000h,0c2h,081h,050h,000h,0a3h,041h,0a8h	; cde4  .CCP.......P..A.
	defb 0c0h,0c2h,081h,0d4h,006h,0a3h,040h,0aah,000h,043h,0a0h,0d4h,000h,0e1h,050h,0eah	; cdf4  ......@..C....P.
	defb 000h,0d1h,028h,055h,060h,0e1h,0d4h,06ah,000h,0d0h,0a8h,075h,006h,068h,0d4h,02ah	; ce04  ..(U`..j...u.h.*
	defb 000h,0d4h,06ah,035h,003h,028h,075h,03ah,007h,050h,02ah,015h,00fh,0a8h,035h,012h	; ce14  ..j5.(u:.P*...5.
	defb 037h,0d0h,01ah,09dh,03fh,0e8h,015h,01ah,07fh,0d0h,01bh,08dh,07fh,0a8h,01fh,04eh	; ce24  7...?..........N
	defb 07fh,0ffh,0b8h,020h,03fh,0ffh,0d4h,040h,07fh,0ffh,0a0h,000h,07fh,0ffh,0f4h,000h	; ce34  ... ?..@........
	defb 06fh,0ffh,0e8h,000h,057h,0ffh,0fdh,020h,0efh,0ffh,0fah,000h,0d7h,0ffh,0fdh,044h	; ce44  o...W.. .......D
	defb 0aah,09fh,0ffh,0a0h,0f5h,003h,0ffh,0c5h,0abh,023h,0ffh,0a8h,0ddh,051h,0ffh,0c8h	; ce54  .........#...Q..
	defb 06bh,021h,0ffh,0e2h,0d7h,040h,0ffh,0d0h,0bbh,020h,0ffh,0f8h,057h,050h,0ffh,051h	; ce64  k!...@... ..WP.Q
	defb 0abh,0a8h,03bh,0a0h,095h,054h,01fh,0c4h,0cbh,0aah,01eh,0a8h,055h,055h,00fh,0c0h	; ce74  ..;..T......UU..
	defb 04bh,0aah,08fh,0e8h,077h,055h,04fh,0d2h,02ah,0eah,087h,0e0h,035h,0f5h,047h,0d0h	; ce84  K...wUO.*...5.G.
	defb 01ah,0bah,0a7h,0bah,095h,05dh,053h,0d1h,01ah,0aeh,0a2h,0f8h,09dh,045h,053h,0fch	; ce94  .....]S......ES.
	defb 04ah,09eh,0a9h,0eah,09dh,07ah,055h,0d0h,01ah,0b2h,0a9h,0a8h,037h,063h,051h,0f1h	; cea4  J....zU.....7cQ.
	defb 0ffh,0f5h,005h,0f0h,0ffh,0e0h,02ah,0c0h,0ffh,0c0h,014h,080h,0ffh,0c0h,08bh,080h	; ceb4  ......*.........
	defb 0ffh,0c0h,017h,001h,0ffh,0e0h,0abh,002h,0ffh,0c0h,052h,005h,0ffh,0e0h,0aeh,00ah	; cec4  ..........R.....
	defb 03fh,0f0h,05ch,015h,05fh,0deh,0ach,008h,00fh,0fdh,058h,015h,02fh,0f2h,0b8h,00ah	; ced4  ?.\._.....X./...
	defb 01fh,0fdh,070h,055h,0afh,0fah,0e0h,0aah,07fh,0d9h,041h,055h,07fh,0feh,0c2h,0aah	; cee4  ..pU......AU....
	defb 0ffh,0d7h,081h,055h,0ffh,0efh,082h,0aah,0ffh,057h,005h,017h,0ffh,0afh,002h,0aah	; cef4  ...U.....W......
	defb 0ffh,0deh,005h,055h,0ffh,0aeh,00ah,0abh,0ffh,07ch,015h,056h,0ffh,0b8h,00ah,0aeh	; cf04  ...U.....|.V....
	defb 075h,060h,015h,0dch,0bah,0e0h,0aah,0a8h,075h,085h,055h,059h,0afh,00ah,0aah,0b2h	; cf14  u`......u.UY....
	defb 0deh,005h,015h,051h,0ach,00ah,0aah,0b2h,05ch,055h,055h,0e1h,0b8h,0aah,0aah,0e0h	; cf24  ...Q....\UU.....
	defb 00bh,080h,0adh,060h,015h,081h,047h,000h,00bh,000h,0e7h,006h,0abh,000h,04fh,000h	; cf34  ...`..G.......O.
	defb 076h,000h,08dh,000h,0aah,001h,09bh,00ch,0d6h,002h,0bdh,080h,0aeh,001h,03ah,080h	; cf44  v.............:.
	defb 054h,002h,075h,0e0h,0ech,006h,06bh,000h,05ch,00ah,0f5h,006h,0a8h,004h,0dbh,000h	; cf54  T.u...k.\.......
	defb 058h,00ch,0d7h,000h,0b0h,015h,08bh,00ch,0f0h,009h,087h,000h,0e0h,019h,0a7h,080h	; cf64  X...............
	defb 0c0h,02bh,013h,0e0h,0c0h,01bh,022h,080h,080h,033h,011h,0cch,080h,056h,021h,0c0h	; cf74  .+...."..3...V!.
	defb 000h,0b6h,051h,0e0h,000h,066h,0abh,0e0h,000h,0ech,053h,0e6h,001h,04ch,0a3h,0a0h	; cf84  ..Q..f....S..L..
	defb 002h,0cch,047h,0c0h,005h,0d8h,0a6h,040h,00bh,099h,045h,0c6h,007h,018h,0a6h,080h	; cf94  ..G....@..E.....
	defb 00ah,030h,057h,0e0h,017h,030h,0a3h,080h,00bh,030h,053h,000h,017h,060h,0a9h,000h	; cfa4  .0W..0...0S..`..
	defb 037h,0f4h,007h,085h,02fh,0fah,001h,046h,01fh,075h,001h,0a7h,00bh,0fah,000h,0d2h	; cfb4  7.../..F.u......
	defb 00fh,075h,000h,0a3h,006h,0aah,0a0h,0d1h,083h,0fdh,050h,0a9h,019h,0fah,0aah,0d1h	; cfc4  .u........P.....
	defb 000h,0b7h,055h,068h,001h,0deh,0aah,074h,000h,0fdh,055h,02ah,001h,0deh,0aah,034h	; cfd4  ..Uh...t..U*...4
	defb 018h,0efh,055h,01ah,001h,0dah,0aah,014h,003h,0bbh,055h,019h,0c7h,075h,0aah,05fh	; cfe4  ..U.......U..u._
	defb 003h,069h,054h,087h,001h,0d5h,0bbh,041h,000h,0a9h,0d5h,040h,019h,050h,0aah,0a0h	; cff4  .iT....A...@.P..
	defb 001h,0a8h,0d5h,050h,003h,050h,0eah,0a0h,003h,0a0h,055h,050h,001h,050h,06ah,0aah	; d004  ...P.P....UP.Pj.
	defb 001h,020h,075h,055h,00ch,0d0h,06ah,0aah,000h,0a0h,035h,055h,001h,0d0h,02ah,0aah	; d014  . uU..j...5U..*.
	defb 0c1h,0e0h,035h,055h,000h,0d0h,01eh,0aah,000h,0a8h,015h,055h,000h,0d0h,01bh,0aah	; d024  ..5U.......U....
	defb 0eah,041h,026h,0e8h,0d5h,081h,00fh,0c0h,0aah,081h,09fh,0e0h,055h,008h,0bfh,0d0h	; d034  .A&.........U...
	defb 0abh,014h,0bbh,0e2h,055h,008h,0fdh,051h,0efh,014h,06fh,0eah,055h,008h,07fh,0c0h	; d044  ....U..Q..o.U...
	defb 0aah,014h,05eh,088h,0d5h,088h,03fh,0c0h,0aah,084h,03eh,082h,05dh,04ah,03fh,0c0h	; d054  ..^...?...>.]J?.
	defb 0eah,0c4h,01fh,0e8h,057h,04ah,01fh,0d1h,0eah,085h,01bh,0e0h,055h,042h,00fh,0d4h	; d064  ....WJ......UB..
	defb 0bah,0c1h,00fh,0f8h,055h,062h,087h,0f1h,0aah,0a1h,007h,0fah,0d5h,062h,087h,0d4h	; d074  ....Ub.......b..
	defb 0eeh,0c1h,043h,0feh,055h,04ah,083h,0fdh,0eah,0c5h,042h,0feh,077h,082h,023h,0feh	; d084  ..C.UJ....B.w.#.
	defb 0eah,085h,041h,0ffh,055h,082h,0a1h,0ffh,0eah,045h,041h,0ffh,0f5h,0c8h,0a0h,0ffh	; d094  ..A.U....EA.....
	defb 0aah,045h,050h,0ffh,0d7h,08ah,0a8h,0ffh,06ah,085h,044h,0ffh,055h,08ah,0a8h,0ffh	; d0a4  .EP.....j.D.U...
	defb 059h,055h,05fh,08ah,0e8h,0aah,0adh,005h,058h,055h,058h,00ah,0ech,0a2h,0b8h,015h	; d0b4  YU_.....XUX.....
	defb 0d4h,055h,070h,02ah,0fah,02ah,0b0h,015h,076h,055h,060h,02ah,0fah,02ah,0c0h,055h	; d0c4  .Up*.*..vU`*.*.U
	defb 0ffh,057h,080h,0aah,0ffh,02fh,000h,055h,0ffh,056h,000h,0abh,0ffh,02ch,001h,057h	; d0d4  .W.../.U.V...,.W
	defb 0ffh,058h,00ah,0aeh,0ffh,0b0h,015h,05ch,0ffh,060h,0aah,0b8h,0ffh,045h,055h,050h	; d0e4  .X.....\.`...EUP
	defb 0f6h,0eah,0aah,0b0h,0edh,0d5h,055h,060h,057h,0aah,0aah,0c0h,0efh,055h,055h,080h	; d0f4  ......U`W....UU.
	defb 0d2h,0aah,0abh,000h,0b5h,055h,057h,001h,05ah,0aah,0aah,001h,0efh,0d5h,056h,001h	; d104  .....UW.Z.....V.
	defb 07fh,0eah,0aeh,002h,0a1h,0fdh,05ch,001h,040h,07ah,0a8h,002h,0c0h,03fh,058h,015h	; d114  ......\.@z...?X.
	defb 090h,05fh,0f0h,02eh,0ach,03dh,0f0h,015h,097h,051h,0e1h,02ah,0e2h,0b1h,082h,05fh	; d124  ._...=...Q.*..._
	defb 02eh,060h,057h,060h,01ch,0e0h,0abh,000h,038h,0c1h,053h,006h,071h,080h,0abh,000h	; d134  .`W`....8.S.q...
	defb 0a3h,001h,057h,000h,077h,000h,0a6h,00ch,0e6h,001h,047h,080h,04eh,002h,0afh,080h	; d144  ..W.w.....G.N...
	defb 0cch,005h,04dh,0e0h,0d8h,002h,08bh,082h,098h,005h,05dh,000h,010h,02ah,093h,000h	; d154  ..M.......]..*..
	defb 0b0h,055h,035h,000h,030h,02ah,02fh,00ch,060h,055h,075h,000h,060h,08ah,0ebh,000h	; d164  .U5.0*/.`Uu.`...
	defb 0c0h,054h,0d5h,060h,0c2h,0aah,0eah,000h,081h,055h,0d5h,006h,082h,02bh,0dah,000h	; d174  .T.`.....U...+..
	defb 081h,057h,0f4h,000h,000h,0adh,0bbh,08ch,001h,056h,0ceh,000h,080h,0adh,0d7h,000h	; d184  .W.......V......
	defb 0c1h,05ah,0cbh,0c0h,0a8h,0a9h,0c5h,000h,051h,05ah,06bh,006h,082h,0b1h,065h,000h	; d194  .Z......QZk...e.
	defb 005h,072h,0e3h,080h,08ah,0a5h,065h,080h,005h,062h,062h,098h,00ah,0c5h,065h,080h	; d1a4  .r....e..bb...e.
	defb 000h,0e8h,00dh,054h,0c6h,0f0h,00eh,0afh,000h,0a8h,00dh,05ah,000h,070h,006h,0b7h	; d1b4  ...T.......Z.p..
	defb 060h,0e8h,003h,07ah,000h,054h,003h,0f5h,000h,0e8h,001h,0aah,000h,0b4h,000h,0ddh	; d1c4  `..z.T..........
	defb 006h,0aah,000h,0eah,000h,094h,000h,0f7h,001h,0dah,000h,06ah,001h,0ddh,000h,0f5h	; d1d4  ...........j....
	defb 031h,04ah,001h,07eh,001h,08dh,000h,095h,001h,08eh,0a0h,05ah,001h,0c5h,050h,01fh	; d1e4  1J.~.......Z..P.
	defb 000h,086h,0a8h,00ah,001h,0c7h,054h,00dh,001h,0a2h,0aah,00fh,00dh,053h,054h,005h	; d1f4  ......T......ST.
	defb 001h,0a3h,0aah,006h,003h,051h,055h,007h,0c2h,0a1h,0aah,002h,001h,051h,0d5h,003h	; d204  .....QU......Q..
	defb 001h,0a0h,0aah,003h,001h,0d0h,0d5h,001h,061h,0e8h,0eah,001h,000h,0d4h,055h,000h	; d214  ........a.....U.
	defb 001h,0aah,06ah,000h,006h,0d4h,075h,000h,000h,0a8h,02ah,080h,001h,0d4h,035h,040h	; d224  ..j...u...*...5@
	defb 06ah,095h,054h,07bh,03dh,08ah,0a8h,03fh,02ah,085h,054h,03ah,035h,08ah,0a8h,03fh	; d234  j.T{=..?*.T:5..?
	defb 01bh,015h,014h,01ah,016h,00ah,0a8h,01dh,09ch,005h,054h,01fh,05dh,00ah,0aah,00fh	; d244  ..........T.]...
	defb 08eh,085h,055h,00eh,04dh,042h,0aah,00fh,0a6h,085h,054h,006h,056h,0c2h,0aah,087h	; d254  ..U.MB....T.V...
	defb 0afh,0a1h,055h,046h,056h,0d0h,0aah,085h,0abh,068h,055h,045h,056h,0f4h,00ah,087h	; d264  ..UFV....hUEV...
	defb 0bdh,0eah,005h,006h,03bh,055h,000h,00dh,0f5h,06ah,0a0h,01fh,0eah,035h,054h,03fh	; d274  ....;U...j...5T?
	defb 056h,02ah,0aah,03fh,0aah,035h,055h,03fh,05fh,01ah,0aah,09eh,0edh,01dh,055h,04fh	; d284  V*.?.5U?_.....UO
	defb 05fh,00eh,0aah,0a7h,0b7h,085h,055h,045h,063h,086h,0aah,0a6h,0c0h,0a3h,055h,047h	; d294  _.....UEc.....UG
	defb 0e0h,0c1h,0aah,08fh,054h,051h,0d5h,01fh,06ah,068h,0abh,03fh,0d4h,074h,0d7h,0f5h	; d2a4  ....TQ..jh.?.t..
	defb 0ffh,0ffh,015h,0d8h,0ffh,0ffh,0aah,0c0h,0ffh,0ffh,0d4h,080h,0ffh,0ffh,0ebh,080h	; d2b4  ................
	defb 0ffh,0ffh,077h,000h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0f6h,000h,0ffh,0ffh,0feh,001h	; d2c4  ..w.............
	defb 03fh,0dfh,0ffh,002h,0ffh,0dfh,0ffh,005h,06dh,0ffh,0ffh,002h,0afh,0f6h,0ffh,005h	; d2d4  ?.......m.......
	defb 019h,0bfh,0ffh,08ah,082h,07bh,0ffh,095h,000h,053h,0ffh,0cbh,010h,007h,0ffh,0ffh	; d2e4  .....{...S......
	defb 000h,020h,0efh,0ffh,000h,001h,0ffh,0ffh,000h,021h,01fh,0ffh,001h,001h,00fh,0ffh	; d2f4  . .......!......
	defb 000h,000h,03fh,0ffh,040h,004h,01fh,0ffh,000h,000h,04fh,0ffh,000h,000h,00dh,0ffh	; d304  ..?.@.....O.....
	defb 008h,001h,037h,0ffh,000h,000h,01fh,0ffh,000h,080h,02fh,0ffh,000h,000h,07fh,0ffh	; d314  ..7......./.....
	defb 000h,004h,0bfh,0ffh,004h,001h,07dh,0ffh,000h,000h,0ffh,0ffh,020h,009h,05fh,0ffh	; d324  ......}..... ._.
	defb 0aah,062h,0fah,060h,055h,065h,06fh,040h,0aah,0c2h,0e7h,0f6h,055h,0c5h,0c3h,090h	; d334  .b.`Ueo@....U...
	defb 0abh,0cah,0d1h,0d8h,055h,095h,0c9h,0feh,0abh,08bh,095h,0f2h,057h,015h,089h,0beh	; d344  ....U.......W...
	defb 0afh,02bh,097h,0ffh,056h,057h,02bh,0ffh,0ach,02bh,012h,0ffh,05ch,017h,02fh,0ffh	; d354  .+..VW+..+..\./.
	defb 0b8h,02bh,017h,0ffh,058h,017h,00dh,0ffh,0b0h,02eh,017h,0ffh,060h,056h,00fh,0ffh	; d364  .+..X.......`V..
	defb 0e0h,0a6h,01bh,0f3h,060h,05ch,005h,05fh,0c0h,0ach,00bh,0f7h,0c1h,04ch,015h,0ddh	; d374  ....`\._.....L..
	defb 082h,0b8h,00bh,0a7h,095h,058h,016h,05dh,02ah,0b8h,02bh,0a0h,055h,070h,017h,050h	; d384  .....X.]*.+.Up.P
	defb 022h,0f0h,02dh,0e0h,045h,070h,056h,050h,0aah,060h,0adh,0a7h,054h,0e0h,05fh,042h	; d394  ".-.EpVP.`..T._B
	defb 0aah,0c0h,0afh,081h,0d5h,0c1h,05ah,042h,0abh,082h,0bfh,0a1h,0d7h,001h,05bh,040h	; d3a4  ......ZB......[@
	defb 000h,000h,004h,000h,010h,040h,008h,000h,000h,001h,000h,040h,000h,000h,000h,003h	; d3b4  .....@.....@....
	defb 003h,000h,000h,000h,060h,000h,000h,040h,000h,002h,00ch,000h,000h,030h,000h,008h	; d3c4  ....`..@.....0..
	defb 000h,000h,000h,000h,08ch,001h,000h,061h,080h,020h,018h,001h,0c2h,000h,000h,003h	; d3d4  .......a. ......
	defb 070h,006h,004h,01fh,0d0h,000h,00ch,01fh,0d3h,0c0h,00eh,03dh,0ffh,079h,01fh,0efh	; d3e4  p..........=.y..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d3f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d404  ................
	defb 05fh,0e7h,0ffh,0feh,0bdh,0bdh,0c7h,07ch,057h,0fdh,0a7h,0e4h,0aah,0cfh,041h,07ch	; d414  _......|W.....A|
	defb 056h,086h,082h,0a8h,0afh,00bh,041h,078h,056h,016h,080h,0a0h,0bdh,02dh,001h,070h	; d424  V.....AxV....-.p
	defb 001h,0eah,03ah,080h,003h,074h,01dh,040h,037h,0e8h,00eh,0a0h,01fh,054h,00fh,050h	; d434  ..:..t.@7....T.P
	defb 07fh,0aah,003h,0aah,03fh,0d5h,003h,055h,00fh,0eah,001h,0aah,0ddh,0d1h,000h,0d5h	; d444  ....?..U........
	defb 0ffh,0a8h,0a0h,0abh,0ffh,0d5h,050h,0d7h,0ffh,0a8h,0a0h,0ebh,0ffh,0f5h,040h,057h	; d454  ......P.......@W
	defb 0ffh,0aah,0a0h,06fh,0ffh,0f5h,040h,077h,0ffh,0eah,0a0h,02bh,0ffh,0d5h,040h,03fh	; d464  ...o..@w...+..@?
	defb 0fch,0eah,0a0h,03eh,03eh,0d5h,050h,01ch,0e6h,0eah,088h,018h,08eh,0f5h,054h,01ah	; d474  ...>>.P.......T.
	defb 0e3h,06ah,0a8h,019h,0e0h,0d5h,054h,00eh,0d8h,0aah,0a8h,00dh,0a1h,0d5h,054h,00eh	; d484  .j....T.......T.
	defb 0c1h,0aeh,0aah,005h,0a9h,0d5h,050h,006h,0d7h,02ah,0aah,007h,0bbh,057h,055h,003h	; d494  ......P..*...WU.
	defb 0ffh,0aeh,0aah,081h,06fh,0f5h,07dh,001h,051h,0bbh,0ffh,083h,068h,0f5h,0f7h,04fh	; d4a4  ....o.}.Q...h..O
	defb 0fbh,0e8h,0ffh,0ffh,0cfh,0d5h,0ffh,0ffh,083h,02bh,0ffh,0ffh,081h,0d7h,0ffh,0ffh	; d4b4  .........+......
	defb 080h,0eeh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0c0h,06fh,0ffh,0ffh,080h,07fh,0ffh,0ffh	; d4c4  .........o......
	defb 0c0h,0ffh,0fbh,0fch,0a8h,0ffh,0fbh,0ffh,054h,0ffh,0ffh,0b6h,0a8h,0ffh,06fh,0f5h	; d4d4  ........T.....o.
	defb 055h,0ffh,0fdh,098h,0e9h,0ffh,0deh,041h,0d3h,0ffh,0cah,000h,01fh,0ffh,0e0h,008h	; d4e4  U......A........
	defb 007h,0f7h,004h,000h,003h,0ffh,080h,000h,003h,0f8h,084h,000h,003h,0f0h,080h,080h	; d4f4  ................
	defb 043h,0fch,000h,000h,0a7h,0f8h,020h,002h,05fh,0f2h,000h,000h,0ffh,0b0h,000h,000h	; d504  C..... ._.......
	defb 07fh,0ech,080h,010h,0ffh,0f8h,000h,000h,0ffh,0f4h,001h,000h,0ffh,0feh,000h,000h	; d514  ................
	defb 0ffh,0fdh,020h,000h,0ffh,0beh,080h,020h,0ffh,0ffh,000h,000h,0ffh,0fah,090h,004h	; d524  .. .... ........
	defb 0ffh,08ah,0c2h,0a1h,0ffh,085h,0c5h,040h,0ffh,00ah,0c2h,0a1h,0ffh,094h,0c5h,042h	; d534  .......@.......B
	defb 0ffh,08ah,0c3h,081h,0ffh,0d5h,087h,042h,0ffh,0ebh,08bh,021h,0ffh,0fdh,085h,052h	; d544  .......B...!...R
	defb 07fh,0ffh,08bh,0a1h,0ffh,0ffh,007h,0f3h,067h,0ffh,00ah,0e3h,0ffh,0ffh,005h,0e7h	; d554  ........g.......
	defb 0ffh,0ffh,00ah,0f6h,05dh,0ffh,005h,05dh,04bh,0ffh,00eh,0fah,017h,0ffh,08dh,0f5h	; d564  ....]..]K.......
	defb 04eh,0ffh,08ah,0eah,003h,0ffh,0d5h,0f4h,003h,0ffh,0aah,0eeh,005h,0ffh,0d5h,054h	; d574  N..............T
	defb 000h,0ffh,0ebh,0c8h,001h,0ffh,0f5h,0d4h,008h,0ffh,0efh,0e8h,000h,0ffh,0fdh,090h	; d584  ................
	defb 080h,0efh,0ffh,0a8h,001h,0bfh,0ffh,0d0h,000h,03eh,0ffh,0e0h,001h,017h,0ffh,0d0h	; d594  .........>......
	defb 000h,00bh,0ffh,0e0h,000h,017h,0ffh,050h,008h,002h,0ffh,061h,000h,081h,0ffh,0c2h	; d5a4  .......P...a....
	defb 072h,056h,000h,0f0h,0d4h,02dh,001h,070h,068h,056h,080h,0f8h,0a4h,08bh,001h,064h	; d5b4  rV...-.phV.....d
	defb 068h,056h,080h,0d4h,0f0h,0abh,001h,06ah,0e0h,05eh,080h,0d1h,0c0h,0afh,000h,069h	; d5c4  hV.....j.^.....i
	defb 0a1h,05bh,080h,0b1h,0c0h,0a9h,040h,06bh,0a1h,05bh,0a0h,0feh,042h,0b1h,045h,06ah	; d5d4  .[....@k.[..B.Ej
	defb 085h,05bh,0aah,0dch,002h,0b1h,075h,0aah,005h,073h,0a9h,0dch,002h,0b1h,0d7h,0bah	; d5e4  .[....u..s......
	defb 005h,062h,0ebh,0f4h,002h,0b1h,07fh,0e8h,005h,062h,0afh,034h,00ah,0c1h,056h,068h	; d5f4  .b.......b.4..Vh
	defb 011h,0e2h,0abh,0d4h,00ah,0c4h,056h,0a0h,015h,082h,0bdh,040h,02bh,045h,07ah,0a0h	; d604  ......V....@+Ez.
	defb 015h,08ah,0d5h,050h,009h,015h,0eah,0a0h,017h,08bh,0d5h,040h,02bh,017h,0aah,020h	; d614  ...P.......@+.. 
	defb 016h,02bh,055h,040h,02fh,012h,0bah,088h,056h,02fh,05dh,050h,0ach,05ah,0aah,0aah	; d624  .+U@/...V/]P.Z..
	defb 030h,07fh,05bh,0ffh,028h,0feh,0a5h,0ffh,034h,04fh,052h,0ffh,02ah,0a7h,02dh,0ffh	; d634  0.[.(...4OR.*.-.
	defb 034h,0c3h,0d1h,0ffh,01ah,0e1h,0abh,0ffh,015h,0d1h,0d7h,0ffh,00ah,0a1h,0ffh,0ffh	; d644  4...............
	defb 00dh,0d1h,0ffh,0feh,087h,0e0h,0ffh,0ffh,0c7h,050h,0ffh,0e6h,047h,0a0h,0ffh,0ffh	; d654  .........P..G...
	defb 06fh,050h,0ffh,0ffh,03ah,0a0h,0ffh,0bah,05fh,070h,0ffh,0d2h,02bh,0b1h,0ffh,0e8h	; d664  oP..:..._p..+...
	defb 015h,051h,0ffh,072h,02fh,0abh,0ffh,0c0h,077h,055h,0ffh,0c0h,00ah,0abh,0ffh,0a0h	; d674  .Q.r/...wU......
	defb 017h,0d7h,0ffh,000h,00bh,0afh,0ffh,080h,017h,0f7h,0ffh,010h,009h,0bfh,0ffh,000h	; d684  ................
	defb 005h,0ffh,0f7h,001h,00bh,0ffh,0fdh,080h,017h,0ffh,07ch,000h,00bh,0ffh,0e8h,080h	; d694  ..........|.....
	defb 007h,0ffh,0d0h,000h,00ah,0ffh,0e8h,000h,006h,0ffh,040h,010h,009h,0ffh,081h,000h	; d6a4  ..........@.....
	defb 018h,027h,055h,050h,0f0h,016h,0aah,0a8h,060h,03dh,055h,041h,0d0h,05ah,0aah,0c0h	; d6b4  .'UP....`=UA.Z..
	defb 0e0h,03dh,055h,001h,040h,05ah,0aah,082h,080h,0afh,055h,057h,045h,05eh,0abh,0aah	; d6c4  .=U.@Z....UWE^..
	defb 0bah,0adh,055h,05dh,055h,056h,0aah,0aah,0eah,0afh,055h,057h,0d5h,0d6h,0ebh,0abh	; d6d4  ..U]UV....UW....
	defb 0f6h,0aah,0ddh,07fh,0bfh,05bh,0f7h,07dh,0ffh,0ffh,08eh,0ffh,0dfh,06fh,0dfh,0fbh	; d6e4  .....[.}.....o..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d6f4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; d704  ................
	defb 0fbh,0fdh,0fdh,0fbh,0bch,0dfh,0dfh,0bch,070h,03bh,03bh,070h,040h,091h,091h,040h	; d714  ........p;;p@..@
	defb 014h,080h,082h,014h,020h,000h,000h,020h,000h,002h,000h,004h,000h,000h,008h,000h	; d724  .... .. ........
	defb 000h,000h,0e0h,000h,040h,07fh,0ffh,0c2h,007h,0fbh,0ffh,0e0h,00ch,000h,003h,0e0h	; d734  ....@...........
	defb 00fh,0fbh,0feh,008h,020h,09ah,0e0h,000h,000h,01fh,0e1h,000h,000h,07bh,0fch,000h	; d744  .... ........{..
	defb 04bh,0ffh,0ffh,020h,007h,0ffh,0ffh,0c2h,00fh,0ffh,0ffh,0e0h,01fh,0ffh,0ffh,0f0h	; d754  K.. ............
	defb 01fh,0ffh,0ffh,0f4h,01fh,0fbh,0ffh,0f8h,03fh,0ffh,0ffh,0f8h,0bfh,03fh,0fdh,0f8h	; d764  ........?....?..
	defb 03dh,0e0h,03eh,0f8h,03bh,080h,017h,07ch,036h,080h,005h,0bch,035h,000h,013h,0bch	; d774  =.>.;..|6...5...
	defb 076h,080h,005h,0dch,04dh,000h,013h,0dch,06ah,080h,005h,0dch,06dh,000h,012h,0deh	; d784  v...M...j...m...
	defb 0fah,080h,005h,0dch,0ddh,00ah,013h,0dch,09ah,08eh,005h,0dch,0bdh,031h,092h,0dch	; d794  .............1..
	defb 0aah,09dh,005h,0dch,0adh,03dh,093h,0dch,0dah,08eh,005h,0dch,06dh,00ah,012h,0dch	; d7a4  .....=......m...
	defb 06ah,080h,005h,0dch,04dh,000h,013h,0dch,02ah,080h,005h,0dch,02dh,040h,012h,0dch	; d7b4  j...M...*...-@..
	defb 02ah,080h,005h,0dch,03dh,000h,013h,0dch,07ah,080h,005h,0dch,07dh,000h,012h,0dch	; d7c4  *...=...z...}...
	defb 07ah,080h,005h,0dch,05dh,07fh,0d3h,0dch,0dbh,0e0h,075h,0dch,0dfh,00fh,0feh,0dch	; d7d4  z...].....u.....
	defb 09eh,07fh,0ffh,0dch,09ch,0ffh,0ffh,05eh,0bdh,0ffh,0fbh,05ch,0a9h,0ffh,0ebh,0dch	; d7e4  .......^...\....
	defb 0ebh,0ffh,0ebh,0deh,0fbh,0ffh,0ebh,0dch,059h,0ffh,0abh,0dch,05dh,0ffh,0abh,0dch	; d7f4  ........Y...]...
	defb 03dh,0ffh,0abh,0bch,08ch,0ffh,02bh,0bch,00eh,0feh,07fh,0b8h,00eh,07fh,001h,078h	; d804  =.....+........x
	defb 007h,07fh,0fbh,0f8h,017h,0ffh,0ffh,078h,007h,022h,0ffh,070h,007h,029h,0ffh,074h	; d814  .......x.".p.).t
	defb 087h,022h,0ffh,070h,001h,029h,0ffh,000h,009h,022h,0ffh,048h,001h,0ffh,0ffh,000h	; d824  .".p.)...".H....
	defb 001h,001h,0ffh,0ffh,000h,042h,0ffh,0ffh,000h,000h,0bfh,0ffh,000h,009h,0ffh,0ffh	; d834  .....B..........
	defb 008h,000h,07dh,0ffh,000h,002h,02fh,0ffh,000h,020h,037h,0ffh,000h,000h,008h,0ffh	; d844  ..}.../.. 7.....
	defb 000h,000h,017h,077h,000h,000h,043h,0feh,020h,000h,004h,09fh,000h,000h,008h,03fh	; d854  ...w..C. ......?
	defb 000h,008h,000h,039h,000h,000h,002h,003h,008h,000h,020h,022h,000h,000h,000h,000h	; d864  ...9...... "....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; d874  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; d884  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; d894  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; d8a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h	; d8b4  ................
	defb 010h,010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h	; d8c4  ...........@....
	defb 000h,000h,008h,000h,000h,000h,000h,080h,000h,000h,000h,002h,002h,002h,000h,000h	; d8d4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,040h,040h,008h,041h,000h,000h,080h,005h	; d8e4  ........@@.A....
	defb 000h,000h,000h,003h,000h,000h,080h,0adh,004h,004h,000h,0efh,000h,000h,000h,0f5h	; d8f4  ................
	defb 000h,000h,010h,07fh,000h,000h,000h,0ffh,010h,010h,001h,0ffh,000h,000h,005h,077h	; d904  ...............w
	defb 008h,008h,001h,0ffh,000h,000h,087h,0ffh,000h,000h,003h,0ffh,000h,000h,007h,0ffh	; d914  ................
	defb 000h,000h,01eh,0ffh,020h,020h,01fh,0ffh,000h,000h,077h,0ffh,080h,080h,03fh,0ffh	; d924  ....  ....w...?.
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; d934  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; d944  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; d954  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; d964  ................
	defb 000h,000h,010h,000h,081h,001h,000h,000h,0e0h,040h,000h,000h,080h,000h,000h,040h	; d974  .........@.....@
	defb 0eah,000h,000h,000h,0fch,000h,000h,000h,0beh,082h,010h,002h,0f7h,0a0h,001h,000h	; d984  ................
	defb 0ffh,0c0h,000h,000h,0ffh,0b5h,001h,000h,0ffh,0f7h,000h,020h,0ffh,0afh,000h,000h	; d994  ........... ....
	defb 0ffh,0feh,008h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,080h,008h,0ffh,0eeh,0a0h,000h	; d9a4  ................
	defb 0ffh,0ffh,080h,080h,0ffh,0ffh,042h,000h,0ffh,0fdh,000h,000h,0ffh,0ffh,090h,000h	; d9b4  ......B.........
	defb 0ffh,0beh,000h,010h,0ffh,0f4h,040h,000h,0ffh,0ech,004h,000h,0ffh,010h,000h,000h	; d9c4  ......@.........
	defb 0eeh,0e8h,000h,000h,07fh,0c2h,000h,000h,0f9h,020h,000h,004h,0fch,010h,000h,000h	; d9d4  ......... ......
	defb 09ch,000h,010h,000h,0c0h,040h,000h,000h,044h,004h,000h,010h,000h,000h,000h,000h	; d9e4  .....@..D.......
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; d9f4  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; da04  ..........@.....
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; da14  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; da24  ..........@.....

; ----------------------------------------------------------------------
; DATOS colores_de_las_losetas: Dieciseis de cada una, al estilo del Spectrum
;   0xda34..0xde34  (1024 bytes)
DATA_colores_de_las_losetas:
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da34  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da44  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da54  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da64  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; da74  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h	; da84  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h	; da94  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,008h	; daa4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,008h,008h,008h	; dab4  ................
	defb 010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; dac4  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,008h	; dad4  ................
	defb 010h,010h,008h,008h,010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dae4  ................
	defb 008h,008h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h,008h,050h,050h	; daf4  ..PP.PPP.PPP..PP
	defb 008h,008h,058h,058h,008h,008h,050h,010h,008h,008h,050h,010h,008h,050h,050h,010h	; db04  ..XX..P...P..PP.
	defb 008h,050h,050h,010h,050h,050h,050h,010h,050h,050h,050h,058h,008h,050h,050h,058h	; db14  .PP.PPP.PPPX.PPX
	defb 028h,050h,058h,058h,028h,058h,058h,058h,008h,058h,058h,058h,008h,058h,058h,058h	; db24  (PXX(XXX.XXX.XXX
	defb 010h,010h,058h,058h,010h,010h,058h,058h,010h,010h,010h,008h,010h,010h,010h,008h	; db34  ..XX..XX........
	defb 010h,010h,010h,008h,010h,010h,010h,058h,008h,010h,010h,058h,008h,008h,058h,058h	; db44  .......X...X..XX
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,010h,008h,008h,050h,010h	; db54  ..........P...P.
	defb 008h,050h,050h,010h,008h,050h,050h,010h,050h,050h,050h,058h,050h,050h,050h,058h	; db64  .PP..PP.PPPXPPPX
	defb 008h,050h,058h,058h,008h,050h,058h,058h,008h,058h,058h,058h,008h,058h,058h,058h	; db74  .PXX.PXX.XXX.XXX
	defb 008h,008h,058h,058h,008h,008h,058h,058h,008h,008h,008h,008h,008h,008h,008h,008h	; db84  ..XX..XX........
	defb 008h,008h,008h,008h,008h,008h,008h,008h,050h,050h,008h,008h,050h,050h,050h,008h	; db94  ........PP..PPP.
	defb 050h,050h,050h,050h,050h,050h,050h,008h,050h,008h,008h,008h,008h,008h,008h,008h	; dba4  PPPPPPP.P.......
	defb 008h,008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,008h,050h,050h,008h,008h	; dbb4  ........P...PP..
	defb 050h,050h,050h,008h,050h,050h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dbc4  PPP.PP..........
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,050h,008h,050h,050h,050h	; dbd4  ..........PP.PPP
	defb 008h,050h,050h,050h,008h,050h,050h,050h,008h,008h,008h,050h,008h,008h,008h,008h	; dbe4  .PPP.PPP...P....
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,008h,008h,050h,050h	; dbf4  ...........P..PP
	defb 008h,008h,050h,050h,008h,008h,050h,050h,008h,008h,008h,008h,008h,008h,008h,008h	; dc04  ..PP..PP........
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dc14  PPPPPPPPPPPPPPPP
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc24  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc34  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; dc44  ................
	defb 008h,008h,008h,010h,008h,008h,010h,010h,008h,008h,010h,010h,010h,010h,010h,058h	; dc54  ...............X
	defb 010h,010h,010h,010h,010h,058h,058h,010h,058h,058h,058h,058h,058h,058h,058h,058h	; dc64  .....XX.XXXXXXXX
	defb 010h,008h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h,058h,010h,010h,010h	; dc74  ............X...
	defb 008h,008h,008h,008h,008h,008h,010h,010h,008h,010h,010h,010h,008h,010h,010h,010h	; dc84  ................
	defb 010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h	; dc94  ...X...X...X...X
	defb 058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h	; dca4  X...X...X...X...
	defb 010h,008h,008h,008h,010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,008h	; dcb4  ................
	defb 008h,010h,010h,010h,008h,010h,010h,010h,008h,010h,010h,010h,010h,010h,010h,010h	; dcc4  ................
	defb 010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h	; dcd4  ...X...X...X...X
	defb 058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h	; dce4  X...X...X...X...
	defb 010h,010h,010h,008h,010h,010h,010h,008h,010h,010h,010h,008h,010h,010h,010h,008h	; dcf4  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; dd04  ................
	defb 010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h	; dd14  ...X...X...X...X
	defb 058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h	; dd24  X...X...X...X...
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; dd34  ................
	defb 018h,010h,010h,010h,008h,008h,010h,010h,008h,008h,008h,010h,008h,008h,008h,008h	; dd44  ................
	defb 010h,010h,010h,058h,010h,010h,010h,058h,010h,010h,010h,010h,010h,010h,010h,010h	; dd54  ...X...X........
	defb 058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,058h,010h,010h,010h,010h	; dd64  XXXXXXXXXXXX....
	defb 058h,010h,010h,010h,058h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; dd74  X...X...........
	defb 010h,010h,010h,018h,010h,010h,008h,008h,010h,008h,008h,008h,010h,008h,008h,008h	; dd84  ................
	defb 018h,010h,010h,010h,008h,010h,010h,010h,008h,010h,010h,010h,008h,008h,010h,010h	; dd94  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h	; dda4  ................
	defb 010h,010h,010h,018h,010h,010h,010h,008h,010h,010h,010h,008h,010h,010h,008h,008h	; ddb4  ................
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,008h,008h,008h,008h	; ddc4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,010h,008h,008h,050h,010h,008h	; ddd4  .........P...P..
	defb 008h,050h,010h,008h,008h,050h,010h,008h,008h,050h,010h,008h,008h,008h,010h,008h	; dde4  .P...P...P......
	defb 008h,008h,008h,010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; ddf4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; de04  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; de14  ................
	defb 010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; de24  ................

; ----------------------------------------------------------------------
; DATOS mapa: Empieza por el 255 que para el avance. Cinco losetas por fila y
;   dos bytes por loseta: cual es y con que colores; se lee del final al
;   principio
;   0xde34..0xe2e5  (1201 bytes)
DATA_mapa:
	defb 0ffh,02fh,0bch,030h,03ch,000h,0bch,031h,0fch,032h,0bch,034h,0bch,035h,0fch,001h	; de34  ./.0<..1.2.4.5..
	defb 0bch,03ch,0fch,036h,0fch,038h,0fch,03fh,0bch,01fh,0bch,01fh,0fch,009h,0e7h,00bh	; de44  .<.6.8.?........
	defb 0bch,01fh,0bch,020h,0a4h,01fh,0fch,01fh,02ch,01fh,0bch,01fh,0fch,01fh,0fch,01fh	; de54  ... ....,.......
	defb 02ch,01fh,02ch,000h,0bch,020h,0a4h,00ah,0a7h,021h,0bch,008h,0bch,001h,0bch,03dh	; de64  ,.,.. ...!.....=
	defb 0bch,022h,0bch,023h,0bch,024h,0bch,01fh,0bch,025h,0bch,026h,0bch,01eh,0b4h,027h	; de74  .".#.$...%.&...'
	defb 0bch,002h,0bch,029h,0bch,02ah,0bch,01eh,0b4h,02bh,0bch,003h,0bch,02dh,0bch,02eh	; de84  ...).*...+...-..
	defb 0bch,01eh,0b4h,02fh,0bch,002h,0bch,031h,0fch,032h,0bch,033h,0bch,034h,0bch,008h	; de94  .../...1.2.3.4..
	defb 0f4h,03ch,0bch,036h,0fch,037h,0bch,038h,0fch,009h,0f4h,008h,0f4h,009h,0a7h,039h	; dea4  .<.6.7.8.......9
	defb 0bch,00bh,0bch,018h,0a6h,007h,0f4h,01fh,0ach,020h,02ch,003h,03ch,019h,0a6h,006h	; deb4  ......... ,.<...
	defb 0f4h,01fh,0ach,01fh,02ch,00ah,0a6h,005h,0e6h,00bh,0f4h,01fh,02ch,03dh,03ch,022h	; dec4  ....,.......,=<"
	defb 0f4h,01fh,02ch,01fh,02ch,020h,02ch,025h,0f4h,026h,0f4h,020h,0a4h,01fh,02ch,01ch	; ded4  ..,., ,%.&. ..,.
	defb 0b4h,029h,0f4h,02ah,0f4h,021h,0b4h,008h,0b4h,01dh,0b4h,02dh,0f4h,02eh,0f4h,023h	; dee4  .).*.!.....-...#
	defb 0f4h,024h,0f4h,03eh,0b4h,031h,0b4h,032h,0f4h,01eh,0bch,027h,0f4h,028h,0f4h,03ch	; def4  .$.>.1.2...'.(.<
	defb 03ch,036h,0b4h,01eh,0bch,02bh,0f4h,02ch,0f4h,000h,0fch,009h,0a6h,01eh,0bch,02fh	; df04  <6...+.,......./
	defb 0f4h,030h,0f4h,03eh,0f4h,020h,0a4h,033h,0f4h,034h,0f4h,035h,0b4h,03fh,0f4h,03dh	; df14  .0.>. .3.4.5.?.=
	defb 0b4h,037h,0b4h,038h,0b4h,03fh,0fch,01fh,02ch,025h,0f4h,039h,0b4h,00bh,0b4h,003h	; df24  .7.8.?..,%.9....
	defb 0b4h,01ah,0b4h,029h,0f4h,016h,0bch,000h,0bch,002h,0b4h,01bh,0b4h,02dh,0f4h,017h	; df34  ...).........-..
	defb 0bch,001h,0bch,01fh,02ch,002h,0b4h,031h,0b4h,018h,0bch,01fh,02ch,01fh,02ch,020h	; df44  ....,..1....,., 
	defb 02ch,03ch,0b4h,019h,0bch,01fh,02ch,00ah,0e6h,021h,0f4h,008h,0f4h,001h,0bch,03dh	; df54  ,<....,..!.....=
	defb 0f4h,022h,0f4h,023h,0f4h,024h,0f4h,003h,0f4h,025h,0f4h,026h,0f4h,01eh,03eh,027h	; df64  .".#.$...%.&..>'
	defb 0f4h,003h,0f4h,029h,0f4h,02eh,0f4h,01eh,03eh,02fh,0f4h,002h,0f4h,031h,0b4h,032h	; df74  ...)....>/...1.2
	defb 0f4h,033h,0f4h,034h,0f4h,01fh,02ch,03ch,0f4h,036h,0b4h,037h,034h,038h,0b4h,018h	; df84  .3.4..,<.6.748..
	defb 034h,020h,02ch,009h,026h,039h,034h,00bh,034h,019h,034h,01fh,02ch,01fh,02ch,01fh	; df94  4 ,.&94.4.4.,.,.
	defb 02ch,003h,034h,01fh,02ch,01fh,02ch,01fh,02ch,003h,034h,01ah,034h,01fh,02ch,03ah	; dfa4  ,.4.,.,.,.4.4.,:
	defb 034h,01fh,02ch,002h,034h,01bh,034h,01fh,02ch,03bh,034h,01fh,02ch,01fh,02ch,01ch	; dfb4  4.,.4.4.,;4.,.,.
	defb 034h,03ah,02ch,01fh,02ch,01fh,02ch,01fh,02ch,01dh,034h,03bh,02ch,020h,02ch,01fh	; dfc4  4:,.,.,.,.4;, ,.
	defb 02ch,01fh,02ch,01fh,02ch,008h,034h,01fh,02ch,01fh,02ch,01fh,02ch,03dh,024h,024h	; dfd4  ,.,.,.4.,.,.,=$$
	defb 034h,03eh,034h,01fh,02ch,01fh,02ch,025h,034h,027h,034h,028h,034h,020h,02ch,03dh	; dfe4  4>4.,.,%4'4(4 ,=
	defb 024h,029h,034h,02bh,034h,02ch,034h,01fh,02ch,03ch,024h,02dh,0b4h,02fh,034h,030h	; dff4  $)4+4,4.,<$-./40
	defb 034h,018h,034h,003h,024h,02dh,034h,02fh,034h,030h,034h,019h,034h,002h,024h,031h	; e004  4.4.$-4/404.4.$1
	defb 0b4h,034h,034h,035h,034h,01fh,034h,01fh,034h,03ch,034h,038h,034h,03fh,034h,01fh	; e014  .4454.4.4<484?4.
	defb 034h,020h,02ch,01fh,034h,03fh,034h,01fh,034h,01fh,02ch,01fh,02ch,00ah,024h,000h	; e024  4 ,.4?4.4.,.,.$.
	defb 034h,020h,02ch,01fh,02ch,01fh,02ch,00dh,014h,001h,034h,01fh,02ch,01fh,02ch,012h	; e034  4 ,.,.,...4.,.,.
	defb 02ch,00eh,0d4h,01fh,02ch,01fh,02ch,003h,034h,013h,02ch,00fh,0d4h,01fh,02ch,01fh	; e044  ,...,.,.4.,...,.
	defb 02ch,01fh,02ch,014h,02ch,010h,0e4h,01fh,02ch,01fh,02ch,020h,02ch,015h,034h,011h	; e054  ,.,.,...,., ,.4.
	defb 0a4h,020h,02ch,03ah,034h,01fh,02ch,01fh,02ch,00ch,0b4h,01fh,02ch,03bh,034h,01fh	; e064  . ,:4.,.,...,;4.
	defb 02ch,01fh,02ch,00dh,0bch,008h,02ch,01fh,02ch,01fh,02ch,003h,034h,00eh,07ch,006h	; e074  ,.,...,.,.,.4.|.
	defb 02ch,01fh,02ch,020h,02ch,01fh,02ch,014h,07ch,00bh,02ch,01fh,02ch,01fh,02ch,01fh	; e084  ,., ,.,.|.,.,.,.
	defb 02ch,015h,07ch,01fh,02ch,01fh,02ch,01fh,02ch,01fh,02ch,00ah,0e6h,020h,02ch,01fh	; e094  ,.|.,.,.,.,.. ,.
	defb 02ch,01fh,02ch,03dh,0f4h,022h,0f4h,000h,034h,01fh,02ch,01fh,02ch,025h,0f4h,026h	; e0a4  ,.,=."..4.,.,%.&
	defb 0f4h,016h,034h,000h,034h,002h,0f4h,031h,034h,032h,0f4h,017h,034h,001h,034h,020h	; e0b4  ..4.4..142..4.4 
	defb 02ch,03ch,0f4h,036h,0b4h,018h,034h,01fh,02ch,01fh,02ch,01fh,02ch,009h,0e6h,019h	; e0c4  ,<.6..4.,.,.,...
	defb 034h,01fh,02ch,01fh,02ch,01fh,02ch,012h,0bch,01fh,02ch,01fh,02ch,01fh,02ch,003h	; e0d4  4.,.,.,...,.,.,.
	defb 0bch,013h,0bch,01fh,02ch,01fh,02ch,01fh,02ch,020h,02ch,014h,0bch,03eh,034h,01fh	; e0e4  ....,.,., ,..>4.
	defb 02ch,01fh,02ch,01fh,02ch,015h,0b4h,028h,034h,020h,02ch,01fh,02ch,01fh,02ch,01fh	; e0f4  ,.,.,..(4 ,.,.,.
	defb 02ch,02ch,034h,000h,034h,01fh,02ch,01fh,02ch,00ah,0e5h,030h,034h,03eh,034h,01fh	; e104  ,,4.4.,.,..04>4.
	defb 02ch,01fh,02ch,007h,0e5h,035h,0b4h,03fh,034h,020h,02ch,01fh,02ch,006h,0e5h,03fh	; e114  ,.,..5.?4 ,.,..?
	defb 034h,01fh,02ch,01fh,02ch,00ah,0e5h,00bh,0e5h,01fh,02ch,01fh,02ch,00ah,0e5h,00bh	; e124  4.,.,.....,.,...
	defb 0e5h,01fh,02dh,020h,02ch,01fh,02ch,007h,0e5h,01fh,02dh,01fh,02dh,01fh,02ch,00ah	; e134  ..- ,.,...-.-.,.
	defb 0e5h,00bh,0e5h,003h,0f5h,01ah,0f5h,01fh,02ch,009h,0e5h,008h,0e5h,002h,0f5h,01bh	; e144  ........,.......
	defb 0f5h,016h,034h,000h,034h,007h,0e5h,01fh,02dh,01ch,0f5h,017h,034h,001h,034h,006h	; e154  ..4.4...-...4.4.
	defb 0e5h,01fh,02dh,01dh,0f5h,001h,034h,00ah,0e5h,00bh,0e5h,01fh,02dh,00ah,0eeh,01fh	; e164  ..-...4.....-...
	defb 02ch,007h,0e5h,01fh,02dh,03dh,0f5h,022h,0f5h,020h,024h,006h,025h,01fh,02dh,025h	; e174  ,...-=.". $.%.-%
	defb 0f5h,026h,0f5h,00ah,025h,00bh,025h,01ch,0e5h,029h,0f5h,02ah,0f5h,009h,025h,008h	; e184  .&..%.%..).*..%.
	defb 025h,01dh,0e5h,02dh,0f5h,02eh,0f5h,01fh,024h,006h,025h,002h,0e5h,031h,0b5h,032h	; e194  %..-....$.%..1.2
	defb 0f5h,020h,02ch,007h,0e5h,01fh,02dh,03ch,0f5h,036h,0b5h,01fh,02ch,009h,0e5h,008h	; e1a4  . ,...-<.6..,...
	defb 0e5h,01fh,02dh,009h,0eeh,01fh,02ch,00ah,0e5h,00bh,0e5h,01fh,02dh,01fh,02dh,020h	; e1b4  ..-...,.....-.- 
	defb 024h,006h,0e5h,01fh,02dh,01fh,02dh,03dh,0f5h,01fh,024h,007h,025h,01fh,02dh,01fh	; e1c4  $...-.-=..$.%.-.
	defb 02dh,025h,0f5h,01fh,024h,007h,025h,01fh,02dh,01ch,0e5h,029h,0f5h,01fh,024h,006h	; e1d4  -%..$.%.-..)..$.
	defb 025h,01fh,02dh,01dh,0e5h,02dh,0f5h,01fh,024h,009h,025h,008h,0e5h,002h,0e5h,031h	; e1e4  %.-..-..$.%....1
	defb 0b5h,020h,02ch,01fh,02ch,007h,0e5h,01fh,02dh,03ch,0f5h,01fh,02ch,01fh,02ch,009h	; e1f4  . ,.,...-<..,.,.
	defb 0e5h,008h,0e5h,01fh,02dh,01fh,02ch,01fh,02ch,01fh,02ch,007h,0e5h,01fh,02dh,01fh	; e204  ....-.,.,.,...-.
	defb 02ch,01fh,02ch,01fh,02ch,009h,0e5h,008h,0e5h,01fh,02ch,01fh,02ch,020h,02ch,01fh	; e214  ,.,.,.....,., ,.
	defb 02ch,009h,0e5h,01fh,02ch,01fh,02ch,01fh,02ch,01fh,02ch,01fh,02ch,01fh,02ch,020h	; e224  ,...,.,.,.,.,., 
	defb 02ch,01fh,02ch,003h,0f4h,01ah,0f4h,01fh,02ch,01fh,02ch,01fh,02ch,002h,0f4h,01bh	; e234  ,.,.....,.,.,...
	defb 0f4h,01fh,02ch,01fh,02ch,01fh,02ch,01fh,02ch,00ah,025h,01fh,02ch,01fh,02ch,01fh	; e244  ..,.,.,.,.%.,.,.
	defb 02ch,03ah,0fch,007h,025h,01fh,02ch,01fh,02ch,01fh,0fch,03bh,0fch,006h,025h,01fh	; e254  ,:..%.,.,..;..%.
	defb 02ch,020h,02ch,01fh,0fch,00ah,025h,00bh,025h,01fh,02ch,01fh,02ch,01fh,02ch,007h	; e264  , ,...%.%.,.,.,.
	defb 025h,01fh,02dh,01fh,02ch,01fh,02ch,03ah,0f4h,006h,025h,01fh,02dh,020h,02ch,01fh	; e274  %.-.,.,:..%.- ,.
	defb 02ch,03bh,0f4h,007h,025h,01fh,02dh,01fh,02ch,01fh,02ch,01fh,02ch,006h,025h,01fh	; e284  ,;..%.-.,.,.,.%.
	defb 02dh,01fh,02ch,01fh,02ch,00ah,025h,00bh,025h,01ch,03dh,01fh,02ch,00ah,025h,00bh	; e294  -.,.,.%.%.=.,.%.
	defb 025h,01fh,02dh,01dh,03dh,018h,034h,009h,025h,004h,025h,008h,025h,01fh,02dh,019h	; e2a4  %.-.=.4.%.%.%.-.
	defb 034h,01fh,02ch,01fh,02ch,006h,025h,01fh,02dh,016h,034h,01fh,02ch,01fh,02ch,007h	; e2b4  4.,.,.%.-.4.,.,.
	defb 025h,01fh,02dh,017h,034h,01fh,02ch,020h,02ch,009h,025h,008h,025h,001h,034h,020h	; e2c4  %.-.4., ,.%.%.4 
	defb 02ch,01fh,02ch,01fh,02ch,006h,025h,01fh,02ch,01fh,02ch,01fh,02ch,00ah,025h,00bh	; e2d4  ,.,.,.%.,.,.,.%.
	defb 000h	; e2e4

; ----------------------------------------------------------------------
; DATOS lista_de_enemigos: Tres bytes cada uno: cuantas imagenes despues,
;   quien y por donde, y en que punto
;   0xe2e5..0xe493  (430 bytes)
DATA_lista_de_enemigos:
	defb 06eh,04fh,030h,022h,04dh,008h,002h,04dh,000h,001h,04dh,018h,001h,04dh,028h,03dh	; e2e5  nO0"M..M..M..M(=
	defb 04dh,008h,001h,04dh,000h,001h,04dh,020h,001h,04dh,028h,052h,04ch,000h,001h,04ch	; e2f5  M..M..M .M(RL..L
	defb 048h,008h,04dh,020h,01bh,010h,010h,023h,04eh,010h,001h,04eh,028h,001h,04eh,050h	; e305  H.M ...#N..N(.NP
	defb 021h,010h,038h,013h,04fh,008h,008h,04dh,018h,001h,04dh,018h,001h,04dh,030h,001h	; e315  !.8.O..M..M..M0.
	defb 080h,020h,017h,02ch,030h,017h,080h,010h,015h,04eh,040h,01ah,04eh,008h,010h,012h	; e325  . .,0....N@.N...
	defb 028h,027h,080h,020h,001h,080h,000h,009h,04dh,008h,030h,04eh,008h,035h,08ch,008h	; e335  ('. ....M.0N.5..
	defb 00fh,010h,018h,019h,042h,000h,017h,04fh,020h,01bh,080h,008h,00bh,04eh,010h,008h	; e345  ....B..O ....N..
	defb 04eh,010h,00bh,010h,050h,025h,04eh,008h,041h,04eh,008h,01fh,04ch,010h,042h,04eh	; e355  N...P%N.AN..L.BN
	defb 000h,001h,04eh,020h,082h,04dh,018h,001h,04dh,018h,00ch,010h,060h,001h,080h,018h	; e365  ..N .M..M...`...
	defb 03fh,04eh,018h,001h,04eh,038h,007h,04eh,060h,00bh,010h,078h,028h,04dh,030h,001h	; e375  ?N..N8.N`..x(M0.
	defb 04dh,050h,007h,04dh,068h,007h,080h,008h,03fh,02ch,020h,009h,04dh,020h,001h,04dh	; e385  MP.Mh...?, .M .M
	defb 040h,001h,04dh,058h,010h,080h,040h,010h,04eh,0f0h,019h,04dh,018h,018h,04dh,048h	; e395  @.MX..@.N..M..MH
	defb 020h,010h,038h,05eh,04dh,008h,001h,04dh,028h,001h,04dh,040h,007h,010h,090h,00ch	; e3a5   .8^M..M(.M@....
	defb 04eh,0f0h,01ah,04ch,040h,001h,080h,040h,023h,04eh,020h,001h,04eh,038h,001h,04eh	; e3b5  N..L@..@#N .N8.N
	defb 050h,03ah,04eh,028h,002h,04fh,008h,006h,04eh,040h,00dh,08ch,040h,011h,04dh,040h	; e3c5  P:N(.O..N@..@.M@
	defb 013h,04ch,068h,014h,04dh,020h,028h,04ch,000h,00fh,04eh,040h,006h,080h,050h,001h	; e3d5  .Lh.M (L..N@..P.
	defb 080h,010h,027h,04eh,020h,001h,04eh,048h,018h,010h,078h,030h,04dh,008h,001h,04dh	; e3e5  ..'N .NH..x0M..M
	defb 030h,007h,04dh,040h,00bh,080h,048h,001h,04eh,070h,035h,04eh,028h,001h,04eh,048h	; e3f5  0.M@..H.Np5N(.NH
	defb 002h,04eh,058h,030h,080h,018h,001h,04fh,040h,02fh,04dh,030h,001h,04dh,048h,00bh	; e405  .NX0...O@/M0.MH.
	defb 080h,038h,037h,04eh,0f8h,010h,04eh,068h,00ah,04dh,030h,044h,04dh,0e8h,003h,04dh	; e415  .87N..Nh.M0DM..M
	defb 028h,001h,04fh,0e8h,014h,04eh,088h,008h,04eh,060h,00bh,08ch,050h,010h,02ch,068h	; e425  (.O..N..N`..P.,h
	defb 03ah,04dh,090h,01ah,04eh,018h,015h,080h,068h,00ah,04eh,008h,031h,080h,018h,017h	; e435  :M..N...h.N.1...
	defb 04fh,010h,01fh,04dh,010h,015h,04eh,038h,014h,04eh,080h,00eh,080h,008h,024h,04eh	; e445  O..M..N8.N....$N
	defb 038h,001h,04eh,060h,02ch,04eh,038h,050h,080h,038h,00bh,04dh,070h,016h,04eh,098h	; e455  8.N`,N8P.8.Mp.N.
	defb 02ch,04eh,068h,02fh,04eh,048h,00eh,080h,070h,019h,04eh,028h,027h,04eh,008h,001h	; e465  ,Nh/NH..p.N('N..
	defb 04eh,048h,052h,010h,050h,002h,04dh,040h,017h,04eh,078h,0c4h,040h,008h,010h,04eh	; e475  NHR.P.M@.Nx.@..N
	defb 020h,00ah,04dh,008h,051h,080h,008h,07ch,02dh,060h,006h,040h,060h,0ffh	; e485   .M.Q..|-`.@`.

; ----------------------------------------------------------------------
; DATOS figuras: Enemigos, disparos y jefe
;   0xe493..0xfd65  (6354 bytes)
DATA_figuras:
	defb 04dh,040h,011h,042h,068h,001h,042h,028h,014h,08eh,030h,020h,04dh,040h,016h,011h	; e493  M@.Bh.B(..0 M@..
	defb 020h,00fh,082h,058h,01bh,04dh,030h,02bh,082h,020h,001h,082h,050h,010h,04fh,040h	; e4a3   ..X.M0+. ..P.O@
	defb 009h,04eh,068h,00dh,082h,018h,014h,04dh,040h,022h,04ch,040h,013h,042h,038h,001h	; e4b3  .Nh....M@"L@.B8.
	defb 04eh,050h,008h,082h,030h,01ah,04dh,038h,011h,04ch,030h,00bh,08eh,058h,098h,04eh	; e4c3  NP..0.M8.L0..X.N
	defb 060h,001h,02eh,030h,001h,04dh,088h,008h,04fh,048h,008h,08eh,078h,001h,082h,020h	; e4d3  `..0.M..OH..x.. 
	defb 01bh,02ch,030h,014h,08eh,070h,010h,04ch,050h,020h,04dh,070h,016h,082h,090h,017h	; e4e3  .,0..p.LP Mp....
	defb 04eh,050h,00bh,04eh,070h,00dh,080h,060h,022h,04eh,020h,001h,04eh,050h,00ch,082h	; e4f3  NP.Np..`"N .NP..
	defb 068h,020h,04ch,028h,00ah,080h,070h,021h,04eh,028h,01ah,04eh,070h,001h,04fh,030h	; e503  h L(..p!N(.Np.O0
	defb 008h,08eh,048h,00ah,04eh,060h,02ch,04eh,048h,012h,04eh,078h,019h,082h,028h,090h	; e513  ..H.N`,NH.Nx..(.
	defb 08eh,050h,0ffh,04eh,048h,009h,01dh,088h,00eh,04eh,028h,00ah,04eh,050h,006h,04dh	; e523  .P.NH....N(.NP.M
	defb 030h,00ah,04dh,010h,008h,04eh,058h,03dh,04dh,030h,001h,04dh,058h,007h,08dh,038h	; e533  0.M..NX=M0.MX..8
	defb 001h,08dh,058h,00ah,04eh,070h,008h,04ch,030h,010h,04eh,058h,00eh,021h,028h,00ch	; e543  ..X.Np.L0.NX.!(.
	defb 04eh,020h,006h,04eh,040h,007h,04eh,060h,007h,08ch,048h,00ch,04dh,020h,00ah,04eh	; e553  N .N@.N`..H.M .N
	defb 058h,009h,02dh,070h,00fh,04eh,038h,00dh,04dh,010h,009h,012h,020h,00ch,02dh,008h	; e563  X.-p.N8.M... .-.
	defb 005h,04dh,050h,008h,04eh,028h,005h,04eh,018h,008h,04fh,028h,008h,08dh,050h,008h	; e573  .MP.N(.N..O(..P.
	defb 01dh,058h,007h,04eh,018h,008h,04ch,048h,010h,04dh,020h,013h,01eh,010h,012h,04eh	; e583  .X.N..LH.M ....N
	defb 028h,00eh,08dh,050h,014h,04dh,030h,001h,010h,040h,00ah,04dh,020h,007h,08dh,048h	; e593  (..P.M0..@.M ..H
	defb 00ah,04dh,030h,00ch,08eh,020h,00ah,01dh,078h,011h,04dh,028h,00dh,04dh,020h,011h	; e5a3  .M0.. ..x.M(.M .
	defb 04dh,048h,00bh,080h,028h,010h,04dh,060h,012h,04dh,038h,006h,08dh,010h,009h,04fh	; e5b3  MH..(.M`.M8....O
	defb 020h,00dh,04dh,058h,00eh,04dh,040h,05ch,04dh,020h,006h,04dh,040h,002h,08dh,058h	; e5c3   .MX.M@\M .M@..X
	defb 0d2h,04dh,020h,001h,04ch,028h,001h,04ch,048h,004h,08dh,030h,001h,08dh,048h,0ffh	; e5d3  .M .L(.LH..0..H.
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
	defb 000h,00fh,000h,000h,000h,000h,0cfh,059h,066h,01fh,03fh,07fh,03ah,0bdh,0bah,0dfh	; e6e3  .......Yf.?.:...
	defb 064h,07bh,000h,000h,000h,000h,000h,080h,0e0h,0f8h,0fch,07eh,0bch,05dh,0bdh,0fbh	; e6f3  d{.........~.]..
	defb 026h,0deh,0b7h,0c9h,0efh,0efh,0f7h,0f5h,0f6h,07bh,07dh,078h,030h,030h,000h,030h	; e703  &........{}x00.0
	defb 030h,000h,0edh,093h,0f7h,0f7h,0efh,0afh,06fh,0deh,0beh,01eh,00ch,00ch,000h,00ch	; e713  0.......o.......
	defb 00ch,000h,000h,000h,000h,0ffh,030h,0a6h,099h,0e0h,0c0h,080h,0c5h,042h,045h,020h	; e723  ......0......BE 
	defb 09bh,084h,000h,000h,000h,080h,0c0h,070h,01ch,006h,003h,081h,043h,0a2h,042h,004h	; e733  .......p....C.B.
	defb 0d9h,021h,048h,036h,010h,010h,008h,00ah,009h,084h,082h,087h,0cch,048h,078h,048h	; e743  .!H6.........HxH
	defb 048h,078h,012h,06ch,008h,008h,010h,050h,090h,021h,041h,0e1h,033h,012h,01eh,012h	; e753  Hx.l...P.!A.3...
	defb 012h,01eh,000h,000h,000h,000h,007h,039h,046h,0dfh,03fh,07fh,07fh,03ah,0b5h,0bah	; e763  .......9F.?..:..
	defb 0dfh,064h,000h,000h,000h,000h,000h,080h,0e0h,0f8h,0fch,0feh,0deh,0ach,05dh,0adh	; e773  .d............].
	defb 0fbh,026h,07bh,0b7h,0c9h,0efh,0efh,0f7h,0f5h,076h,03bh,031h,00ch,030h,030h,000h	; e783  .&{......v;1.00.
	defb 000h,000h,0deh,0edh,093h,0f7h,0f7h,0efh,0afh,06eh,0deh,08ch,030h,00ch,00ch,000h	; e793  .........n..0...
	defb 000h,000h,000h,000h,000h,00fh,078h,0c6h,0b9h,020h,0c0h,080h,080h,0c5h,04ah,045h	; e7a3  ......x.. ....JE
	defb 020h,09bh,000h,000h,000h,080h,0c0h,070h,01ch,006h,003h,001h,021h,053h,0a2h,052h	; e7b3   ......p....!S.R
	defb 004h,0d9h,084h,048h,036h,010h,010h,008h,00ah,089h,0c4h,04eh,073h,04eh,048h,078h	; e7c3  ...H6......NsNHx
	defb 000h,000h,021h,012h,06ch,008h,008h,010h,050h,091h,021h,073h,0ceh,072h,012h,01eh	; e7d3  ..!.l...P.!s.r..
	defb 000h,000h,000h,000h,000h,000h,007h,03eh,05fh,07fh,07fh,0ffh,07fh,03ah,0b5h,0bah	; e7e3  .......>_....:..
	defb 0dfh,064h,000h,000h,000h,000h,000h,0e0h,0f8h,0fch,0feh,0feh,0deh,0ach,05dh,0adh	; e7f3  .d............].
	defb 0fbh,026h,07bh,0b7h,0c9h,0efh,0efh,0f7h,0f5h,076h,03bh,001h,034h,030h,000h,000h	; e803  .&{......v;.40..
	defb 000h,000h,0deh,0edh,093h,0f7h,0f7h,0efh,0afh,06eh,0deh,080h,02ch,00ch,000h,000h	; e813  .........n..,...
	defb 000h,000h,000h,000h,000h,00fh,078h,0c1h,0a0h,080h,080h,000h,080h,0c5h,04ah,045h	; e823  ......x.......JE
	defb 020h,09bh,000h,000h,000h,080h,0f0h,01ch,006h,003h,001h,001h,021h,053h,0a2h,052h	; e833   ...........!S.R
	defb 004h,0d9h,084h,048h,036h,010h,010h,008h,00ah,089h,0c4h,07eh,04bh,04eh,078h,000h	; e843  ...H6......~KNx.
	defb 000h,000h,021h,012h,06ch,008h,008h,010h,050h,091h,021h,07fh,0d2h,072h,01eh,000h	; e853  ..!.l...P.!..r..
	defb 000h,000h,000h,000h,000h,000h,000h,007h,059h,067h,01fh,03fh,03ah,0bdh,0bah,0dfh	; e863  ........Yg.?:...
	defb 064h,07bh,000h,000h,000h,000h,000h,000h,080h,0e0h,0f8h,07ch,0bch,05dh,0bdh,0fbh	; e873  d{.........|.]..
	defb 026h,0deh,0b7h,0c9h,0efh,0efh,0f7h,0f5h,0f6h,07bh,07dh,07ah,030h,036h,000h,030h	; e883  &........{}z06.0
	defb 030h,000h,0edh,093h,0f7h,0f7h,0efh,0afh,06fh,0deh,0beh,05eh,00ch,06ch,000h,00ch	; e893  0.......o..^.l..
	defb 00ch,000h,000h,000h,000h,000h,00fh,0f8h,0a6h,098h,0e0h,040h,0c5h,042h,045h,020h	; e8a3  ...........@.BE 
	defb 09bh,084h,000h,000h,000h,000h,080h,0c0h,070h,01ch,006h,082h,043h,0a2h,042h,004h	; e8b3  ........p...C.B.
	defb 0d9h,021h,048h,036h,010h,010h,008h,00ah,009h,084h,082h,085h,0cfh,049h,07fh,048h	; e8c3  .!H6.........I.H
	defb 048h,078h,012h,06ch,008h,008h,010h,050h,090h,021h,041h,0a1h,0f3h,092h,0feh,012h	; e8d3  Hx.l...P.!A.....
	defb 012h,01eh,000h,000h,000h,000h,007h,059h,067h,01fh,03fh,03ah,0bdh,0bah,0dfh,064h	; e8e3  .......Yg.?:...d
	defb 07bh,0b7h,000h,000h,000h,000h,000h,080h,0e0h,0f8h,07ch,0bch,05dh,0bdh,0fbh,026h	; e8f3  {.........|.]..&
	defb 0deh,0edh,0c9h,0efh,0efh,0f7h,0f5h,0f6h,07bh,07dh,07ah,036h,030h,036h,000h,030h	; e903  ........{}z606.0
	defb 030h,000h,093h,0f7h,0f7h,0efh,0afh,06fh,0deh,0beh,05eh,06ch,00ch,06ch,000h,00ch	; e913  0......o..^l.l..
	defb 00ch,000h,000h,000h,000h,00fh,0f8h,0a6h,098h,0e0h,040h,0c5h,042h,045h,020h,09bh	; e923  ..........@.BE .
	defb 084h,048h,000h,000h,000h,080h,0c0h,070h,01ch,006h,082h,043h,0a2h,042h,004h,0d9h	; e933  .H.....p...C.B..
	defb 021h,012h,036h,010h,010h,008h,00ah,009h,084h,082h,085h,0c9h,04fh,049h,07fh,048h	; e943  !.6.........OI.H
	defb 048h,078h,06ch,008h,008h,010h,050h,090h,021h,041h,0a1h,093h,0f2h,092h,0feh,012h	; e953  Hxl...P.!A......
	defb 012h,01eh,000h,003h,007h,00fh,00eh,00ch,00ch,006h,037h,03bh,07ch,07eh,07fh,06fh	; e963  ..........7;|~.o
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
	defb 000h,000h,000h,000h,001h,003h,003h,001h,006h,00fh,00dh,007h,007h,002h,05bh,0bdh	; ece3  ..............[.
	defb 0beh,0dfh,000h,000h,080h,0c0h,0c0h,080h,060h,0f0h,0b0h,0e0h,0e0h,040h,0dah,0bdh	; ecf3  ........`....@..
	defb 07dh,0fbh,0ceh,0c9h,0c7h,083h,020h,0c3h,0e7h,0eeh,04ch,01eh,00eh,000h,00ch,038h	; ed03  }..... ...L....8
	defb 000h,000h,073h,096h,0e6h,0c6h,000h,0c6h,0e4h,070h,0f0h,000h,060h,038h,000h,000h	; ed13  ..s......p..`8..
	defb 000h,000h,000h,003h,006h,004h,004h,00eh,019h,010h,012h,018h,008h,0fdh,0a4h,042h	; ed23  ...............B
	defb 041h,020h,000h,0c0h,060h,020h,020h,070h,098h,008h,048h,018h,010h,0bfh,025h,042h	; ed33  A ..`  p..H...%B
	defb 082h,004h,031h,036h,038h,07ch,0d7h,03ch,018h,011h,0b3h,0e1h,031h,01fh,072h,046h	; ed43  ..168|.<....1.rF
	defb 07ch,000h,08ch,069h,019h,039h,0efh,039h,01bh,08eh,008h,0f9h,09dh,0c5h,07fh,000h	; ed53  |..i.9.9........
	defb 000h,000h,000h,001h,003h,003h,001h,006h,00fh,00dh,007h,007h,002h,05bh,0bdh,0beh	; ed63  .............[..
	defb 0dfh,0ceh,000h,080h,0c0h,0c0h,080h,060h,0f0h,0b0h,0e0h,0e0h,040h,0dah,0bdh,07dh	; ed73  .......`....@..}
	defb 0fbh,073h,0c9h,0c7h,083h,020h,0c3h,0e7h,0eeh,04ch,01eh,00eh,000h,00ch,038h,000h	; ed83  .s... ...L....8.
	defb 000h,000h,096h,0e6h,0c6h,000h,0c6h,0e4h,070h,030h,078h,070h,000h,060h,038h,000h	; ed93  ........p0xp.`8.
	defb 000h,000h,003h,006h,004h,004h,00eh,019h,010h,012h,018h,008h,0fdh,0a4h,042h,041h	; eda3  ..............BA
	defb 020h,031h,0c0h,060h,020h,020h,070h,098h,008h,048h,018h,010h,0bfh,025h,042h,082h	; edb3   1.`  p..H...%B.
	defb 004h,08ch,036h,038h,07ch,0d7h,03ch,018h,011h,0b3h,0e1h,031h,01fh,072h,046h,07ch	; edc3  ..68|.<....1.rF|
	defb 000h,000h,069h,019h,039h,0efh,039h,01bh,08eh,0cch,084h,08ch,0f8h,09ch,0c4h,07ch	; edd3  ..i.9.9........|
	defb 000h,000h,000h,000h,001h,003h,003h,001h,006h,00fh,00dh,007h,007h,002h,05bh,0bdh	; ede3  ..............[.
	defb 0beh,0dfh,000h,000h,080h,0c0h,0c0h,080h,060h,0f0h,0b0h,0e0h,0e0h,040h,0dah,0bdh	; edf3  ........`....@..
	defb 07dh,0fbh,0ceh,0c9h,0c7h,083h,020h,0c3h,0e7h,0eeh,04fh,000h,00ch,038h,000h,000h	; ee03  }..... ...O..8..
	defb 000h,000h,072h,096h,0e0h,0c6h,004h,0c0h,0e0h,070h,030h,078h,070h,000h,060h,038h	; ee13  ..r......p0xp.`8
	defb 000h,000h,000h,003h,006h,004h,004h,00eh,019h,010h,012h,018h,008h,0fdh,0a4h,042h	; ee23  ...............B
	defb 041h,020h,000h,0c0h,060h,020h,020h,070h,098h,008h,048h,018h,010h,0bfh,025h,042h	; ee33  A ..`  p..H...%B
	defb 082h,004h,031h,036h,038h,07ch,0d7h,03ch,018h,011h,0b0h,0ffh,072h,046h,07ch,000h	; ee43  ..168|.<....rF|.
	defb 000h,000h,08dh,069h,01fh,039h,0ebh,03eh,018h,088h,0cch,084h,08ch,0f8h,09ch,0c4h	; ee53  ...i.9.>........
	defb 07ch,000h,000h,000h,001h,003h,003h,001h,006h,00fh,00dh,047h,087h,0c2h,0dbh,0bdh	; ee63  |..........G....
	defb 03eh,0dfh,000h,000h,080h,0c0h,0c0h,080h,060h,0f0h,0b0h,0e0h,0e0h,040h,0dah,0bdh	; ee73  >.......`....@..
	defb 07dh,0fbh,0eeh,069h,077h,023h,000h,003h,007h,00eh,00ch,01eh,00eh,000h,00ch,038h	; ee83  }..iw#.........8
	defb 000h,000h,073h,096h,0e6h,0c6h,000h,0c6h,0e4h,070h,030h,078h,070h,000h,060h,038h	; ee93  ..s......p0xp.`8
	defb 000h,000h,000h,003h,006h,004h,004h,00eh,019h,010h,0f2h,0b8h,068h,03dh,024h,042h	; eea3  ............h=$B
	defb 0c1h,020h,000h,0c0h,060h,020h,020h,070h,098h,008h,048h,018h,010h,0bfh,025h,042h	; eeb3  . ..`  p..H...%B
	defb 082h,004h,011h,096h,088h,0dch,077h,00ch,018h,011h,033h,021h,031h,01fh,072h,046h	; eec3  ......w...3!1.rF
	defb 07ch,000h,08ch,069h,019h,039h,0efh,039h,01bh,08eh,0cch,084h,08ch,0f8h,09ch,0c4h	; eed3  |..i.9.9........
	defb 07ch,000h,000h,001h,013h,063h,071h,076h,02fh,0cdh,0c7h,087h,0fah,0dbh,05dh,03eh	; eee3  |....cqv/.....]>
	defb 03fh,00eh,000h,080h,0c0h,0c0h,080h,060h,0f0h,0b0h,0e0h,0e0h,040h,0dah,0bdh,07dh	; eef3  ?......`....@..}
	defb 0fbh,073h,009h,007h,003h,000h,00fh,01fh,018h,03ch,01ch,000h,018h,070h,000h,000h	; ef03  .s.......<...p..
	defb 000h,000h,096h,0e6h,0c6h,000h,0c6h,0e4h,070h,030h,078h,070h,000h,060h,030h,018h	; ef13  ........p0xp.`0.
	defb 000h,000h,003h,03eh,0ech,09ch,08eh,089h,0d0h,032h,038h,078h,005h,024h,0a2h,0c1h	; ef23  ...>.....28x.$..
	defb 040h,071h,0c0h,060h,020h,020h,070h,098h,008h,048h,018h,010h,0bfh,025h,042h,082h	; ef33  @q.`  p..H...%B.
	defb 004h,08ch,016h,018h,00ch,01fh,030h,020h,067h,042h,062h,03eh,0e4h,08ch,0f8h,000h	; ef43  ......0 gBb>....
	defb 000h,000h,069h,019h,039h,0efh,039h,01bh,08eh,0cch,084h,08ch,0f8h,098h,0cch,064h	; ef53  ..i.9.9........d
	defb 03ch,000h,000h,000h,000h,001h,001h,000h,003h,007h,006h,003h,003h,001h,01dh,03eh	; ef63  <..............>
	defb 0dfh,0f7h,000h,000h,0c0h,0e0h,0e0h,0c0h,030h,0f8h,0d8h,0f0h,0f0h,02eh,0edh,0deh	; ef73  ........0.......
	defb 03fh,0fdh,047h,009h,007h,003h,03ch,03fh,037h,018h,01ch,06ch,030h,000h,000h,000h	; ef83  ?.G...<?7..l0...
	defb 000h,000h,039h,0cbh,0e7h,0c6h,018h,0cch,0e0h,0f0h,030h,078h,070h,000h,060h,038h	; ef93  ..9.......0xp.`8
	defb 000h,000h,000h,001h,003h,002h,002h,007h,00ch,008h,009h,00ch,004h,03eh,062h,0c1h	; efa3  .............>b.
	defb 020h,008h,000h,0e0h,030h,010h,010h,038h,0cch,004h,024h,00ch,00fh,0d1h,012h,021h	; efb3   ...0..8..$....!
	defb 0c0h,002h,0b8h,0f6h,018h,07ch,043h,040h,048h,067h,0e3h,092h,0ceh,078h,000h,000h	; efc3  .....|C@Hg...x..
	defb 000h,000h,0c6h,034h,018h,039h,0e7h,032h,01eh,008h,0cch,084h,08ch,0f8h,09ch,0c4h	; efd3  ...4.9.2........
	defb 07ch,000h,000h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h	; efe3  |...............
	defb 00bh,01ch,000h,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h	; eff3  ............ ...
	defb 0b0h,078h,03fh,038h,037h,039h,01eh,007h,000h,00fh,01eh,01ch,00eh,000h,00eh,01ch	; f003  .x?879..........
	defb 000h,000h,0f8h,078h,0b0h,0b0h,094h,064h,038h,0ceh,0e0h,070h,070h,070h,0e0h,000h	; f013  ...x...d8..ppp..
	defb 0e0h,070h,001h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,018h	; f023  .p..............
	defb 034h,063h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,038h	; f033  4c.@@@@@` .0..08
	defb 04ch,084h,040h,047h,048h,046h,061h,038h,01fh,030h,021h,023h,031h,01fh,031h,023h	; f043  L.@GHFa8.0!#1.1#
	defb 03fh,001h,004h,084h,04ch,04eh,06ah,09ah,0c7h,031h,01fh,088h,088h,088h,018h,0f0h	; f053  ?...LNj..1......
	defb 018h,088h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h,01bh	; f063  ................
	defb 03ch,03fh,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h,0a0h	; f073  <?......... ....
	defb 070h,0f8h,038h,037h,039h,01eh,007h,000h,00fh,00eh,01ch,00ch,00eh,000h,01ch,038h	; f083  p.879..........8
	defb 000h,000h,078h,0b8h,0b0h,094h,064h,038h,0ceh,0e0h,070h,060h,0e0h,000h,070h,038h	; f093  ..x...d8..p`..p8
	defb 000h,000h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,038h,064h	; f0a3  ..............8d
	defb 043h,040h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,030h,058h	; f0b3  C@@@@@@` .0..00X
	defb 08ch,004h,047h,048h,046h,061h,038h,01fh,010h,031h,023h,033h,011h,03fh,062h,046h	; f0c3  ..GHFa8..1#3.?bF
	defb 07ch,000h,084h,044h,04eh,06ah,09ah,0c7h,031h,01fh,088h,098h,010h,0f8h,08ch,0c4h	; f0d3  |..DNj..1.......
	defb 07ch,000h,000h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h	; f0e3  |...............
	defb 01bh,03ch,000h,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h	; f0f3  .<.......... ...
	defb 0a0h,070h,03fh,038h,037h,039h,01eh,007h,000h,00fh,00eh,01ch,01ch,01ch,00eh,000h	; f103  .p?879..........
	defb 00eh,01ch,0f0h,078h,0b8h,0b0h,094h,064h,038h,0ceh,0f0h,070h,0e0h,000h,0e0h,070h	; f113  ...x...d8..p...p
	defb 000h,000h,001h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,038h	; f123  ...............8
	defb 064h,043h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,030h	; f133  dC.@@@@@` .0..00
	defb 058h,088h,040h,047h,048h,046h,061h,038h,01fh,010h,031h,023h,023h,023h,031h,01fh	; f143  X.@GHFa8..1###1.
	defb 031h,023h,00ch,084h,044h,04eh,06ah,09ah,0c7h,031h,00fh,088h,018h,0f0h,018h,088h	; f153  1#..DNj..1......
	defb 0f8h,000h,000h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h	; f163  ................
	defb 003h,01ch,000h,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h	; f173  ............ ...
	defb 0b0h,078h,03fh,038h,037h,03bh,01dh,005h,001h,00dh,01fh,01dh,00eh,000h,00eh,01ch	; f183  .x?87;..........
	defb 000h,000h,0f8h,038h,058h,058h,0b0h,070h,0a0h,040h,060h,070h,070h,070h,0e0h,000h	; f193  ...8XX.p.@`ppp..
	defb 0e0h,070h,001h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,008h	; f1a3  .p..............
	defb 03ch,063h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,038h	; f1b3  <c.@@@@@` .0..08
	defb 04ch,084h,040h,047h,048h,044h,062h,03ah,01eh,032h,020h,022h,031h,01fh,031h,023h	; f1c3  L.@GHDb:.2 "1.1#
	defb 03fh,001h,004h,0c4h,0a4h,0a4h,04ch,088h,058h,0b0h,098h,088h,088h,088h,018h,0f0h	; f1d3  ?.....L.X.......
	defb 018h,088h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h,01bh	; f1e3  ................
	defb 03ch,03fh,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h,0b0h	; f1f3  <?......... ....
	defb 078h,0f8h,038h,037h,039h,01fh,007h,001h,00dh,00fh,01dh,00ch,00eh,000h,01ch,038h	; f203  x.879..........8
	defb 000h,000h,038h,058h,058h,0b8h,070h,0a0h,040h,0a0h,070h,060h,0e0h,000h,070h,038h	; f213  ..8XX.p.@.p`..p8
	defb 000h,000h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,038h,064h	; f223  ..............8d
	defb 043h,040h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,038h,04ch	; f233  C@@@@@@` .0..08L
	defb 084h,004h,047h,048h,046h,060h,038h,01eh,012h,030h,022h,033h,011h,03fh,062h,046h	; f243  ..GHF`8..0"3.?bF
	defb 07ch,000h,0c4h,0a4h,0a4h,044h,08ch,058h,0b0h,058h,088h,098h,010h,0f8h,08ch,0c4h	; f253  |....D.X.X......
	defb 07ch,000h,000h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h	; f263  |...............
	defb 01bh,03ch,000h,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h	; f273  .<.......... ...
	defb 080h,070h,03fh,038h,037h,039h,01fh,007h,001h,00dh,00fh,01dh,01ch,01ch,00eh,000h	; f283  .p?879..........
	defb 00eh,01ch,0f8h,038h,058h,058h,0b8h,070h,0a0h,040h,0d0h,030h,0e0h,000h,0e0h,070h	; f293  ...8XX.p.@.0...p
	defb 000h,000h,001h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,038h	; f2a3  ...............8
	defb 064h,043h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,020h	; f2b3  dC.@@@@@` .0..0 
	defb 078h,08ch,040h,047h,048h,046h,060h,038h,01eh,012h,030h,022h,023h,023h,031h,01fh	; f2c3  x.@GHF`8..0"##1.
	defb 031h,023h,004h,0c4h,0a4h,0a4h,044h,08ch,058h,0b8h,028h,0c8h,018h,0f0h,018h,088h	; f2d3  1#....D.X.(.....
	defb 0f8h,000h,000h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h	; f2e3  ................
	defb 01bh,03ch,000h,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h	; f2f3  .<.......... ...
	defb 0b0h,070h,03fh,078h,06fh,06eh,071h,027h,01ch,073h,01eh,01ch,00eh,000h,00eh,01ch	; f303  .p?xonq'.s......
	defb 000h,000h,0f8h,058h,0b8h,058h,0b8h,070h,000h,0e0h,0e0h,070h,070h,070h,0e0h,000h	; f313  ...X.X.p...ppp..
	defb 0e0h,070h,001h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,038h	; f323  .p.............8
	defb 064h,043h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,038h	; f333  dC.@@@@@` .0..08
	defb 048h,08ch,0c0h,087h,090h,091h,08eh,0d8h,0e3h,08ch,0e1h,023h,031h,01fh,031h,023h	; f343  H..........#1.1#
	defb 03fh,001h,004h,0a4h,044h,0a4h,044h,08ch,0f8h,010h,018h,088h,088h,088h,018h,0f0h	; f353  ?...D.D.........
	defb 018h,088h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,007h,01bh	; f363  ................
	defb 03ch,03fh,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h,0a0h	; f373  <?......... ....
	defb 070h,0f0h,078h,06fh,06eh,071h,027h,01ch,073h,00eh,01ch,00ch,00eh,000h,01ch,038h	; f383  p.xonq'.s......8
	defb 000h,000h,058h,0b8h,058h,0b8h,070h,000h,0e0h,0e0h,070h,060h,0e0h,000h,070h,038h	; f393  ..X.X.p...p`..p8
	defb 000h,000h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,019h,038h,064h	; f3a3  ..............8d
	defb 043h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,030h,058h	; f3b3  C.@@@@@` .0..00X
	defb 088h,00ch,087h,090h,091h,08eh,0d8h,0e3h,08ch,0f1h,023h,033h,011h,03fh,062h,046h	; f3c3  ..........#3.?bF
	defb 07ch,000h,0a4h,044h,0a4h,044h,08ch,0f8h,010h,018h,088h,098h,010h,0f8h,08ch,0c4h	; f3d3  |..D.D..........
	defb 07ch,000h,000h,000h,000h,001h,001h,001h,001h,007h,000h,007h,009h,00fh,006h,017h	; f3e3  |...............
	defb 03bh,03ch,000h,080h,080h,080h,080h,080h,080h,0c0h,000h,0c0h,020h,0e0h,0c0h,0c0h	; f3f3  ;<.......... ...
	defb 0a0h,070h,07fh,078h,06fh,06eh,071h,027h,01ch,073h,00eh,01ch,01ch,01ch,00eh,000h	; f403  .p.xonq'.s......
	defb 00eh,01ch,0f0h,058h,0b8h,058h,0b8h,070h,000h,0e0h,0f0h,070h,0e0h,000h,0e0h,070h	; f413  ...X.X.p...p...p
	defb 000h,000h,001h,001h,003h,002h,002h,002h,00eh,008h,00fh,018h,016h,010h,039h,068h	; f423  ..............9h
	defb 044h,0c3h,0c0h,040h,040h,040h,040h,040h,060h,020h,0e0h,030h,0d0h,010h,030h,030h	; f433  D..@@@@@` .0..00
	defb 058h,088h,080h,087h,090h,091h,08eh,0d8h,0e3h,08ch,0f1h,023h,023h,023h,031h,01fh	; f443  X..........###1.
	defb 031h,023h,00ch,0a4h,044h,0a4h,044h,08ch,0f8h,018h,008h,088h,018h,0f0h,018h,088h	; f453  1#..D.D.........
	defb 0f8h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,0ffh,000h,0feh,000h	; f463  ................
	defb 03eh,03eh,03fh,000h,0fch,000h,0d5h,0d5h,09fh,080h,0fdh,001h,0aah,0aah,0dfh,0c0h	; f473  >>?.............
	defb 0f9h,001h,041h,041h,04fh,040h,0e2h,002h,0a2h,0a2h,0afh,0a0h,0cfh,00fh,000h,000h	; f483  ..AAO@..........
	defb 067h,060h,091h,011h,022h,022h,053h,050h,0a1h,021h,008h,008h,049h,048h,0a4h,024h	; f493  g`..""SP.!..IH.$
	defb 080h,080h,0c5h,0c4h,0a6h,026h,063h,063h,0e4h,0e4h,0a4h,024h,0dfh,0dfh,0a2h,0a2h	; f4a3  .....&cc...$....
	defb 094h,014h,0c1h,0c1h,0a2h,0a2h,096h,016h,0c9h,0c9h,092h,092h,0b6h,036h,0c1h,0c1h	; f4b3  .............6..
	defb 094h,094h,0b6h,036h,0c9h,0c9h,0a5h,0a4h,09eh,01eh,0c1h,0c1h,0a9h,0a8h,0cdh,00dh	; f4c3  ...6............
	defb 0cfh,0cfh,0bbh,0b8h,0e6h,006h,0f5h,0f5h,0d3h,0d0h,0edh,00dh,0aeh,0aeh,0c7h,0c0h	; f4d3  ................
	defb 0cdh,00dh,07dh,07dh,05fh,040h,0d9h,019h,0b1h,0b1h,09fh,080h,0c1h,001h,075h,071h	; f4e3  ..}}_@........uq
	defb 0bfh,080h,0fdh,001h,0a1h,0a1h,0bfh,080h,0fch,000h,0cbh,0c3h,09fh,080h,0feh,000h	; f4f3  ................
	defb 0d9h,0c1h,0cfh,0c0h,0feh,000h,0cch,0c0h,0efh,0e0h,0fch,000h,0eeh,0e0h,00fh,000h	; f503  ................
	defb 0f9h,001h,0cfh,0c0h,0ffh,000h,0fbh,003h,09fh,080h,0ffh,000h,0f8h,000h,03fh,000h	; f513  ..............?.
	defb 0ffh,000h,0ffh,000h,080h,000h,0ffh,000h,0feh,000h,03eh,03eh,03fh,000h,0fch,000h	; f523  ..........>>?...
	defb 0d5h,0d5h,09fh,080h,0fdh,001h,0aah,0aah,0dfh,0c0h,0f9h,001h,041h,041h,04fh,040h	; f533  ............AAO@
	defb 0fah,002h,0a2h,0a2h,0afh,0a0h,0e3h,003h,000h,000h,063h,060h,0cdh,00dh,022h,022h	; f543  ..........c`..""
	defb 059h,058h,0d1h,011h,008h,008h,044h,044h,090h,010h,080h,080h,0c2h,0c2h,0a2h,022h	; f553  YX....DD......."
	defb 063h,063h,0e2h,0e2h,0a2h,022h,0dfh,0dfh,0a2h,0a2h,0a4h,024h,0c1h,0c1h,092h,092h	; f563  cc...".....$....
	defb 0a4h,024h,0c9h,0c9h,094h,094h,096h,016h,0c1h,0c1h,0a5h,0a4h,096h,016h,0c9h,0c9h	; f573  .$..............
	defb 0a9h,0a8h,0b5h,035h,0c1h,0c1h,0fbh,0f8h,0bch,03ch,0ffh,0ffh,093h,090h,099h,019h	; f583  ...5.....<......
	defb 055h,055h,0c7h,0c0h,0cdh,00dh,0beh,0beh,0dfh,0c0h,0edh,00dh,075h,075h,05fh,040h	; f593  UU..........uu_@
	defb 0cdh,00dh,0e3h,0e3h,0dfh,0c0h,098h,018h,0c9h,0c1h,09fh,080h,0b2h,030h,0ddh,0c1h	; f5a3  .............0..
	defb 0bfh,080h,086h,000h,0c9h,0c1h,0bfh,080h,0fch,000h,0ebh,0e3h,09fh,080h,0f9h,001h	; f5b3  ................
	defb 0c9h,0c1h,0cfh,0c0h,0fbh,003h,09ch,080h,0efh,0e0h,0f8h,000h,03eh,000h,00fh,000h	; f5c3  ............>...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f5d3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,0ffh,000h,0feh,000h	; f5e3  ................
	defb 03eh,03eh,03fh,000h,0fch,000h,0d5h,0d5h,09fh,080h,0fdh,001h,0aah,0aah,0dfh,0c0h	; f5f3  >>?.............
	defb 0f9h,001h,041h,041h,04fh,040h,0fah,002h,0a2h,0a2h,0a3h,0a0h,0f3h,003h,000h,000h	; f603  ..AAO@..........
	defb 079h,078h,0e5h,005h,022h,022h,044h,044h,0c9h,009h,008h,008h,042h,042h,0d0h,010h	; f613  yx..""DD....BB..
	defb 080h,080h,0c2h,0c2h,092h,012h,063h,063h,0d2h,0d2h,0a2h,022h,0dfh,0dfh,094h,094h	; f623  ......cc..."....
	defb 0a4h,024h,0c1h,0c1h,095h,094h,0a4h,024h,0c9h,0c9h,0b5h,0b4h,096h,016h,0c1h,0c1h	; f633  .$.....$........
	defb 0a5h,0a4h,096h,016h,0c9h,0c9h,0b9h,0b8h,0b5h,035h,0c1h,0c1h,0d3h,0d0h,0bch,03ch	; f643  .........5.....<
	defb 0f9h,0f9h,087h,080h,0b1h,031h,057h,057h,0bfh,080h,099h,019h,0bah,0bah,09fh,080h	; f653  .....1WW........
	defb 0d9h,019h,075h,075h,0dfh,0c0h,098h,018h,0e2h,0e2h,0dfh,0c0h,032h,030h,0c5h,0c5h	; f663  ..uu........20..
	defb 05fh,040h,066h,060h,0c2h,0c2h,0dfh,0c0h,00ch,000h,0e9h,0e1h,09fh,080h,0f9h,001h	; f673  _@f`............
	defb 0cdh,0c1h,0bfh,080h,0fbh,003h,099h,081h,0bfh,080h,0f8h,000h,03bh,003h,09fh,080h	; f683  ............;...
	defb 0ffh,000h,0f9h,001h,0cfh,0c0h,0ffh,000h,0fch,000h,0efh,0e0h,0ffh,000h,0feh,000h	; f693  ................
	defb 00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,07fh,000h,0ffh,000h	; f6a3  ................
	defb 03fh,03fh,03fh,000h,0feh,000h,06ah,06ah,09fh,080h,0feh,000h,0d5h,0d5h,05fh,040h	; f6b3  ???...jj......_@
	defb 0fch,000h,0aah,0aah,09fh,080h,0fdh,001h,050h,050h,047h,040h,0fch,000h,0a1h,0a1h	; f6c3  ........PPG@....
	defb 033h,030h,0f1h,001h,048h,048h,029h,028h,0e6h,006h,0a0h,0a0h,065h,064h,0c8h,008h	; f6d3  30..HH)(....ed..
	defb 0a2h,0a2h,045h,044h,091h,011h,0d9h,0d9h,0e5h,0e4h,0a3h,023h,04fh,04fh,0a9h,0a8h	; f6e3  ..ED.......#OO..
	defb 0a4h,024h,061h,061h,0abh,0a8h,092h,012h,065h,065h,08bh,088h,0cbh,00bh,020h,020h	; f6f3  .$aa....ee....  
	defb 0d3h,0d0h,0ebh,00bh,032h,032h,0d7h,0d0h,0efh,00fh,0b0h,0b0h,0e7h,0e0h,0e3h,003h	; f703  ....22..........
	defb 07fh,07fh,0cfh,0c0h,0fbh,003h,0aah,0aah,0dfh,0c0h,0f9h,001h,0dfh,0dfh,05fh,040h	; f713  .............._@
	defb 0fdh,001h,0abh,0abh,09fh,080h,0fdh,001h,07bh,07bh,03fh,000h,0fch,000h,066h,066h	; f723  ........{{?...ff
	defb 07fh,000h,0ffh,000h,037h,037h,01fh,000h,0ffh,000h,0b7h,037h,0dfh,0c0h,0ffh,000h	; f733  ....77.....7....
	defb 0b1h,031h,09fh,080h,0ffh,000h,030h,030h,03fh,000h,0ffh,000h,078h,078h,0ffh,000h	; f743  .1....00?...xx..
	defb 0ffh,000h,03eh,03eh,0ffh,000h,0ffh,000h,08ch,00ch,0ffh,000h,0ffh,000h,0e1h,000h	; f753  ..>>............
	defb 0ffh,000h,0ffh,000h,080h,000h,07fh,000h,0ffh,000h,03fh,03fh,03fh,000h,0feh,000h	; f763  ..........???...
	defb 06ah,06ah,09fh,080h,0feh,000h,0d5h,0d5h,05fh,040h,0fch,000h,0aah,0aah,09fh,080h	; f773  jj......_@......
	defb 0fdh,001h,050h,050h,047h,040h,0fch,000h,0a1h,0a1h,033h,030h,0f1h,001h,048h,048h	; f783  ..PPG@....30..HH
	defb 029h,028h,0e6h,006h,0a0h,0a0h,065h,064h,0e8h,008h,0a2h,0a2h,045h,044h,0c9h,009h	; f793  )(....ed....ED..
	defb 0d9h,0d9h,0e5h,0e4h,0d1h,011h,04fh,04fh,0a9h,0a8h,0d2h,012h,061h,061h,0abh,0a8h	; f7a3  ......OO....aa..
	defb 0d2h,012h,065h,065h,08bh,088h,0cbh,00bh,020h,020h,0d3h,0d0h,0cbh,00bh,032h,032h	; f7b3  ..ee....  ....22
	defb 0d7h,0d0h,0dah,01ah,0b0h,0b0h,0e7h,0e0h,0cfh,00fh,07fh,07fh,0cfh,0c0h,0e6h,006h	; f7c3  ................
	defb 0aah,0aah,0dfh,0c0h,0f3h,003h,05fh,05fh,05fh,040h,0f6h,006h,0abh,0abh,09fh,080h	; f7d3  ......___@......
	defb 0f6h,006h,07bh,07bh,03fh,000h,0f4h,004h,060h,060h,09fh,080h,0f1h,000h,06bh,063h	; f7e3  ..{{?...``....kc
	defb 0c7h,0c0h,0feh,000h,061h,061h,0f7h,0f0h,0feh,000h,0f0h,0f0h,067h,060h,0feh,000h	; f7f3  ....aa......g`..
	defb 07dh,07ch,00fh,000h,0ffh,000h,019h,018h,0ffh,000h,0ffh,000h,0c3h,000h,0ffh,000h	; f803  }|..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f813  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,07fh,000h,0ffh,000h	; f823  ................
	defb 03fh,03fh,03fh,000h,0feh,000h,06ah,06ah,09fh,080h,0feh,000h,0d5h,0d5h,05fh,040h	; f833  ???...jj......_@
	defb 0fch,000h,0aah,0aah,09fh,080h,0fdh,001h,050h,050h,047h,040h,0fch,000h,0a1h,0a1h	; f843  ........PPG@....
	defb 033h,030h,0f1h,001h,048h,048h,029h,028h,0e6h,006h,0a0h,0a0h,065h,064h,0e8h,008h	; f853  30..HH)(....ed..
	defb 0a2h,0a2h,045h,044h,0c9h,009h,0d9h,0d9h,0e9h,0e8h,0d1h,011h,04fh,04fh,0abh,0a8h	; f863  ..ED........OO..
	defb 0d2h,012h,061h,061h,093h,090h,0d2h,012h,065h,065h,097h,090h,0cbh,00bh,020h,020h	; f873  ..aa....ee....  
	defb 0d7h,0d0h,0cbh,00bh,032h,032h,0e7h,0e0h,0dah,01ah,0b0h,0b0h,0cfh,0c0h,0ceh,00eh	; f883  ....22..........
	defb 07fh,07fh,0dfh,0c0h,0ech,00ch,0aah,0aah,0dfh,0c0h,0cch,00ch,0dfh,0dfh,05fh,040h	; f893  .............._@
	defb 0d8h,018h,0abh,0abh,09fh,080h,0dah,018h,07bh,07bh,05fh,040h,0d2h,010h,0e1h,0e1h	; f8a3  ........{{_@....
	defb 09fh,080h,0c6h,000h,0cdh,0c1h,09fh,080h,0fch,000h,0cch,0c0h,0cfh,0c0h,0fdh,001h	; f8b3  ................
	defb 0e1h,0e1h,0e3h,0e0h,0fch,000h,0f8h,0f8h,0fbh,0f8h,0feh,000h,032h,030h,033h,030h	; f8c3  ............2030
	defb 0ffh,000h,087h,000h,087h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f8d3  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,001h,000h,0ffh,000h,0fch,000h	; f8e3  ................
	defb 0fch,0fch,0ffh,000h,0f9h,001h,056h,056h,07fh,000h,0fah,002h,0abh,0abh,07fh,000h	; f8f3  ......VV........
	defb 0f9h,001h,055h,055h,03fh,000h,0e2h,002h,00ah,00ah,0bfh,080h,0cch,00ch,085h,085h	; f903  ..UU?...........
	defb 03fh,000h,094h,014h,012h,012h,08fh,080h,0a2h,022h,005h,005h,067h,060h,0a2h,022h	; f913  ?........"..g`."
	defb 047h,047h,017h,010h,0a5h,025h,09fh,09fh,093h,090h,094h,014h,0f6h,0f6h,08bh,088h	; f923  GG...%..........
	defb 0c9h,009h,086h,086h,04bh,048h,0e9h,009h,0a6h,0a6h,04bh,048h,0ebh,00bh,004h,004h	; f933  ....KH....KH....
	defb 0d3h,0d0h,0e7h,007h,04ch,04ch,0d3h,0d0h,0f3h,003h,00dh,00dh,05bh,058h,0fbh,003h	; f943  ....LL......[X..
	defb 0feh,0feh,073h,070h,0fbh,003h,055h,055h,067h,060h,0fah,002h,0fbh,0fbh,00fh,000h	; f953  ..sp..UUg`......
	defb 0f9h,001h,0d7h,0d7h,07fh,000h,0fah,002h,0deh,0deh,07fh,000h,0f9h,001h,087h,087h	; f963  ................
	defb 07fh,000h,0f9h,001h,0b3h,083h,07fh,000h,0f3h,003h,033h,003h,03fh,000h,0c7h,007h	; f973  ..........3.?...
	defb 087h,087h,0bfh,080h,0dfh,01fh,01fh,01fh,03fh,000h,0cch,00ch,04ch,00ch,07fh,000h	; f983  ........?...L...
	defb 0e1h,000h,0e1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f993  ................
	defb 0ffh,000h,0feh,000h,001h,000h,0ffh,000h,0fch,000h,0fch,0fch,0ffh,000h,0f9h,001h	; f9a3  ................
	defb 056h,056h,07fh,000h,0fah,002h,0abh,0abh,07fh,000h,0f9h,001h,055h,055h,03fh,000h	; f9b3  VV..........UU?.
	defb 0e2h,002h,00ah,00ah,0bfh,080h,0cch,00ch,085h,085h,03fh,000h,094h,014h,012h,012h	; f9c3  ..........?.....
	defb 08fh,080h,0a2h,022h,005h,005h,067h,060h,0a2h,022h,047h,047h,017h,010h,0a5h,025h	; f9d3  ..."..g`."GG...%
	defb 09fh,09fh,093h,090h,094h,014h,0f6h,0f6h,08bh,088h,0d5h,015h,086h,086h,04bh,048h	; f9e3  ..............KH
	defb 0d1h,011h,0a6h,0a6h,04bh,048h,0cbh,00bh,004h,004h,0d3h,0d0h,0ebh,00bh,04ch,04ch	; f9f3  ....KH........LL
	defb 0d3h,0d0h,0efh,00fh,00dh,00dh,05bh,058h,0efh,00fh,0feh,0feh,0f3h,0f0h,0e7h,007h	; fa03  ......[X........
	defb 055h,055h,0e7h,0e0h,0eeh,00eh,0fbh,0fbh,08fh,080h,0edh,00dh,0d5h,0d5h,03fh,000h	; fa13  UU............?.
	defb 0e8h,008h,0deh,0deh,07fh,000h,0e1h,001h,006h,006h,0ffh,000h,0e3h,003h,0d6h,0c6h	; fa23  ................
	defb 0ffh,000h,0efh,00fh,086h,086h,07fh,000h,0e6h,006h,00fh,00fh,07fh,000h,0f0h,000h	; fa33  ................
	defb 0beh,03eh,07fh,000h,0ffh,000h,098h,018h,0ffh,000h,0ffh,000h,0c3h,000h,0ffh,000h	; fa43  .>..............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fa53  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0feh,000h,001h,000h,0ffh,000h,0fch,000h	; fa63  ................
	defb 0fch,0fch,0ffh,000h,0f9h,001h,056h,056h,07fh,000h,0fah,002h,0abh,0abh,07fh,000h	; fa73  ......VV........
	defb 0f9h,001h,055h,055h,03fh,000h,0e2h,002h,00ah,00ah,0bfh,080h,0cch,00ch,085h,085h	; fa83  ..UU?...........
	defb 03fh,000h,094h,014h,012h,012h,08fh,080h,0a2h,022h,005h,005h,067h,060h,0a2h,022h	; fa93  ?........"..g`."
	defb 047h,047h,013h,010h,0a5h,025h,09fh,09fh,089h,088h,094h,014h,0f6h,0f6h,0c5h,0c4h	; faa3  GG...%..........
	defb 0d5h,015h,086h,086h,025h,024h,0d1h,011h,0a6h,0a6h,049h,048h,093h,013h,004h,004h	; fab3  ....%$....IH....
	defb 0d3h,0d0h,0bbh,03bh,04ch,04ch,0d7h,0d0h,0bfh,03fh,00dh,00dh,0f7h,0f0h,09bh,01bh	; fac3  ...;LL...?......
	defb 0feh,0feh,0c7h,0c0h,09bh,01bh,055h,055h,09fh,080h,0b2h,032h,0fbh,0fbh,0bfh,080h	; fad3  ......UU...2....
	defb 0b1h,031h,0d5h,0d5h,03fh,000h,0a4h,020h,0dfh,0dfh,07fh,000h,08eh,000h,066h,066h	; fae3  .1..?.. ......ff
	defb 07fh,000h,0f8h,000h,0ech,0ech,0ffh,000h,0fbh,003h,0edh,0ech,0ffh,000h,0f9h,001h	; faf3  ................
	defb 08dh,08ch,0ffh,000h,0fch,000h,00ch,00ch,0ffh,000h,0ffh,000h,01eh,01eh,0ffh,000h	; fb03  ................
	defb 0ffh,000h,07ch,07ch,0ffh,000h,0ffh,000h,031h,030h,0ffh,000h,0ffh,000h,087h,000h	; fb13  ..||....10......
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,0ffh,000h,0feh,000h	; fb23  ................
	defb 03eh,03eh,03fh,000h,0fch,000h,0d5h,0d5h,09fh,080h,0fdh,001h,0aah,0aah,0dfh,0c0h	; fb33  >>?.............
	defb 0f9h,001h,041h,041h,04fh,040h,0fah,002h,0a2h,0a2h,0afh,0a0h,0e3h,003h,000h,000h	; fb43  ..AAO@..........
	defb 063h,060h,0cdh,00dh,022h,022h,059h,058h,0d1h,011h,008h,008h,044h,044h,090h,010h	; fb53  c`..""YX....DD..
	defb 080h,080h,0c2h,0c2h,0a2h,022h,063h,063h,0e2h,0e2h,0a2h,022h,0dfh,0dfh,0a2h,0a2h	; fb63  ....."cc..."....
	defb 0a4h,024h,0c1h,0c1h,092h,092h,0ach,02ch,0c9h,0c9h,094h,094h,09ah,01ah,0c1h,0c1h	; fb73  .$.....,........
	defb 0a5h,0a4h,0ceh,00eh,0c9h,0c9h,0a9h,0a8h,0edh,00dh,0c1h,0c1h,0fbh,0f8h,0e4h,004h	; fb83  ................
	defb 0ffh,0ffh,093h,090h,0f1h,001h,055h,055h,0c7h,0c0h,0fdh,001h,0beh,0beh,0dfh,0c0h	; fb93  ......UU........
	defb 0fdh,001h,075h,075h,05fh,040h,0fdh,001h,0e3h,0e3h,0dfh,0c0h,0fch,000h,0c9h,0c1h	; fba3  ..uu_@..........
	defb 09fh,080h,0feh,000h,0d9h,0c1h,0bfh,080h,0feh,000h,0cbh,0c3h,09fh,080h,0fch,000h	; fbb3  ................
	defb 0e9h,0e1h,0cfh,0c0h,0f9h,001h,0cch,0c0h,0efh,0e0h,0fbh,003h,09eh,080h,00fh,000h	; fbc3  ................
	defb 0f8h,000h,03fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fbd3  ..?.............
	defb 0ffh,000h,0dbh,018h,0c0h,000h,07fh,000h,0d9h,018h,01fh,01fh,01fh,000h,0cch,00ch	; fbe3  ................
	defb 06ah,06ah,0cfh,0c0h,08ch,00ch,0d5h,0d5h,06fh,060h,03ch,03ch,0a0h,0a0h,0a7h,0a0h	; fbf3  jj......o`<<....
	defb 059h,059h,051h,051h,057h,050h,071h,071h,080h,080h,031h,030h,057h,057h,091h,091h	; fc03  YYQQWPqq..10WW..
	defb 02ch,02ch,048h,048h,084h,084h,022h,022h,060h,060h,040h,040h,061h,061h,021h,021h	; fc13  ,,HH..""``@@aa!!
	defb 031h,031h,0f1h,0f1h,0b1h,031h,06fh,06fh,0d1h,0d1h,09eh,01eh,060h,060h,0c9h,0c9h	; fc23  11...1oo....``..
	defb 0c2h,002h,064h,064h,0cah,0cah,0f9h,001h,060h,060h,0d2h,0d2h,0fdh,001h,064h,064h	; fc33  ..dd....``....dd
	defb 0d4h,0d4h,0f8h,000h,0e0h,0e0h,0fdh,0fch,0fbh,003h,05fh,05fh,0c9h,0c8h,0fah,002h	; fc43  ..........__....
	defb 0eah,0eah,0e3h,0e0h,0e3h,003h,0ffh,0ffh,06fh,060h,0cah,00ah,09ah,09ah,0afh,0a0h	; fc53  ........o`......
	defb 0ddh,01dh,001h,001h,0efh,0e0h,0dfh,01fh,07ch,000h,0cfh,0c0h,0cfh,00fh,07dh,001h	; fc63  ........|.....}.
	defb 0dfh,0c0h,0e3h,003h,079h,001h,09fh,080h,0f8h,000h,07bh,003h,09fh,080h,0ffh,000h	; fc73  ....y.....{.....
	defb 0f9h,001h,0cfh,0c0h,0ffh,000h,0fch,000h,0efh,0e0h,0ffh,000h,0feh,000h,00fh,000h	; fc83  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fc93  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,080h,000h,0ffh,000h,0feh,000h	; fca3  ................
	defb 03eh,03eh,03fh,000h,0fch,000h,0d5h,0d5h,09fh,080h,0fdh,001h,0aah,0aah,0dfh,0c0h	; fcb3  >>?.............
	defb 0f9h,001h,041h,041h,04fh,040h,0e2h,002h,0a2h,0a2h,0afh,0a0h,0cfh,00fh,000h,000h	; fcc3  ..AAO@..........
	defb 067h,060h,091h,011h,022h,022h,053h,050h,0a1h,021h,008h,008h,049h,048h,0a4h,024h	; fcd3  g`..""SP.!..IH.$
	defb 080h,080h,0c5h,0c4h,0a6h,026h,063h,063h,0e4h,0e4h,0a4h,024h,0dfh,0dfh,0a2h,0a2h	; fce3  .....&cc...$....
	defb 094h,014h,0c1h,0c1h,0a2h,0a2h,096h,016h,0c9h,0c9h,092h,092h,0b6h,036h,0c1h,0c1h	; fcf3  .............6..
	defb 094h,094h,0b6h,036h,0c9h,0c9h,0a5h,0a4h,09eh,01eh,0c1h,0c1h,0a9h,0a8h,0cdh,00dh	; fd03  ...6............
	defb 0cfh,0cfh,0bbh,0b8h,0e0h,000h,0f5h,0f5h,0d3h,0d0h,0fdh,001h,0aeh,0aeh,0c7h,0c0h	; fd13  ................
	defb 0fdh,001h,07dh,07dh,05fh,040h,0fdh,001h,0b1h,0b1h,09fh,080h,0fdh,001h,075h,071h	; fd23  ..}}_@........uq
	defb 0bfh,080h,0fdh,001h,0a1h,0a1h,0bfh,080h,0fch,000h,0cbh,0c3h,09fh,080h,0feh,000h	; fd33  ................
	defb 0d9h,0c1h,0cfh,0c0h,0feh,000h,0cch,0c0h,0efh,0e0h,0fch,000h,0eeh,0e0h,00fh,000h	; fd43  ................
	defb 0f9h,001h,0cfh,0c0h,0ffh,000h,0fbh,003h,09fh,080h,0ffh,000h,0f8h,000h,03fh,000h	; fd53  ..............?.
	defb 0ffh,000h	; fd63

; ----------------------------------------------------------------------
; DATOS recompensa: En BCD
;   0xfd65..0xfd67  (2 bytes)
DATA_recompensa:
	defb 090h,000h	; fd65

; ----------------------------------------------------------------------
; DATOS color_del_suelo: Lo que se puede pisar
;   0xfd67..0xfd68  (1 bytes)
DATA_color_del_suelo:
	defb 01ch	; fd67

; ----------------------------------------------------------------------
; DATOS ficha_del_jefe: Donde sale, como entra y lo que aguanta
;   0xfd68..0xfd78  (16 bytes)
DATA_ficha_del_jefe:
	defb 000h,040h,0ech,000h,002h,000h,000h,01eh,000h,000h,000h,000h,000h,00dh,040h,0ech	; fd68  .@............@.

; ----------------------------------------------------------------------
; DATOS final_del_bloque: Hasta donde llega lo cargado
;   0xfd78..0xfd99  (33 bytes)
DATA_final_del_bloque:
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,0e1h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd78  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd88  ................
	defb 005h	; fd98
