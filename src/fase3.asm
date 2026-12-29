; ==========================================================================
; DESPERADO - MSX (Topo Soft) - la fase 3, la via del tren
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0acf8


; ======================================================================
; CODIGO 0xacf8..0xad0d  (21 bytes)
; ======================================================================


enemigo_1:		; Tipo 1
	jp cambia_de_idea		;acf8   ; cada siete imagenes elige que hace
enemigo_2:		; Tipo 2
	jp anda_y_dispara		;acfb   ; va en linea recta, se para, tira cinco veces y se marcha
enemigo_3:		; Tipo 3
	jp baja_sin_parar		;acfe   ; dos puntos hacia abajo en cada imagen, sin tirar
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
; CODIGO 0xad0e..0xadfe  (240 bytes)
; ======================================================================


anda_y_dispara:		; Va en linea recta, se para, tira cinco veces y se marcha
	ld a,001h		;ad0e   ; 1, para si hay un jinete en pantalla
	ld (090a6h),a		;ad10   ; guarda si hay un jinete en pantalla
	ld a,(ix+001h)		;ad13   ; X
	ld (0901ch),a		;ad16   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;ad19   ; Y
	ld (0901dh),a		;ad1c   ; guarda la Y de lo que se pinta
	ld a,001h		;ad1f   ; 1, para una marca que nadie lee
	ld (090a4h),a		;ad21   ; guarda una marca que nadie lee
	ld a,(ix+00ah)		;ad24   ; si esta andando
	and a			;ad27   ; es cero? (si esta andando)
	jr z,esta_parado		;ad28   ; si: cuenta hasta el tiro siguiente
	ld a,(ix+009h)		;ad2a   ; lo que tarda en pararse
	cp 0ffh		;ad2d   ; es 0xFF? (lo que tarda en pararse)
	jr z,sigue_andando		;ad2f   ; si: un paso mas
	dec a			;ad31   ; lo que tarda en pararse - 1
	ld (ix+009h),a		;ad32   ; guarda lo que tarda en pararse
	jr z,se_para		;ad35   ; si: coge la velocidad con la que se ira
sigue_andando:		; Un paso mas
	ld a,(ix+001h)		;ad37   ; X
	add a,(ix+003h)		;ad3a   ; velocidad en X
	ld (ix+001h),a		;ad3d   ; guarda X
	ld a,(ix+002h)		;ad40   ; Y
	add a,(ix+004h)		;ad43   ; velocidad en Y
	ld (ix+002h),a		;ad46   ; guarda Y
	jr coloca_y_pinta_A		;ad49   ; choques, limites y el dibujo que toca
se_para:		; Coge la velocidad con la que se ira
	ld (ix+00ah),000h		;ad4b   ; si esta andando, a cero
	ld a,(ix+005h)		;ad4f   ; velocidad en X para irse
	ld (ix+003h),a		;ad52   ; guarda velocidad en X
	ld a,(ix+006h)		;ad55   ; velocidad en Y para irse
	ld (ix+004h),a		;ad58   ; guarda velocidad en Y
	jr coloca_y_pinta_A		;ad5b   ; choques, limites y el dibujo que toca
esta_parado:		; Cuenta hasta el tiro siguiente
	ld a,(ix+00bh)		;ad5d   ; lo que falta para tirar
	dec a			;ad60   ; lo que falta para tirar - 1
	ld (ix+00bh),a		;ad61   ; guarda lo que falta para tirar
	jr nz,coloca_y_pinta_A		;ad64   ; no: choques, limites y el dibujo que toca
	ld a,(ix+00ch)		;ad66   ; cada cuanto tira
	ld (ix+00bh),a		;ad69   ; guarda lo que falta para tirar
	ld h,004h		;ad6c
	ld l,004h		;ad6e
	ld (09021h),hl		;ad70   ; guarda la velocidad del disparo
	ld a,014h		;ad73   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;ad75   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,005h		;ad78
	push ix		;ad7a   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;ad7c   ; busca un hueco y pone un disparo de la clase A
	ld (ix+004h),004h		;ad7f   ; velocidad en Y: 4
	pop ix		;ad83   ; IX otra vez: los tiros que le quedan
	ld a,(ix+007h)		;ad85   ; los tiros que le quedan
	dec a			;ad88   ; los tiros que le quedan - 1
	ld (ix+007h),a		;ad89   ; guarda los tiros que le quedan
	jr nz,coloca_y_pinta_A		;ad8c   ; no: choques, limites y el dibujo que toca
	ld (ix+00ah),001h		;ad8e   ; si esta andando: 1
	ld (ix+009h),0ffh		;ad92   ; lo que tarda en pararse: 0xFF
	jr coloca_y_pinta_A		;ad96   ; choques, limites y el dibujo que toca
coloca_y_pinta_A:		; Choques, limites y el dibujo que toca
	ld a,(ix+001h)		;ad98   ; X
	ld (09018h),a		;ad9b   ; guarda la X nueva
	ld a,(ix+002h)		;ad9e   ; Y
	ld (09019h),a		;ada1   ; guarda la Y nueva
	call 09eb0h		;ada4   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;ada7   ; tipo
	and a			;adaa   ; es cero? (tipo)
	ret z			;adab   ; sale de coloca_y_pinta_A si es cero: tipo
	call 092d6h		;adac   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;adaf   ; la X nueva
	ld (ix+001h),l		;adb2   ; guarda X
	ld (ix+002h),h		;adb5   ; guarda Y
	ld a,l			;adb8   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;adb9   ; guarda la X de lo que se pinta
	ld a,h			;adbc   ; la X nueva, byte alto, a A
	ld (0901dh),a		;adbd   ; guarda la Y de lo que se pinta
	ld hl,0adfch		;adc0
	ld a,(ix+004h)		;adc3   ; velocidad en Y
	cp 003h		;adc6   ; velocidad en Y: 3?
	jr c,coloca_y_pinta_A_1		;adc8   ; si: adelante, a 0xADCD: que dibujo lleva
	ld hl,0ae04h		;adca
coloca_y_pinta_A_1:
	ld a,(ix+008h)		;adcd   ; que dibujo lleva
	inc a			;add0   ; que dibujo lleva + 1
	and 003h		;add1   ; que dibujo lleva: solo los bits de 3
	ld (ix+008h),a		;add3   ; guarda que dibujo lleva
	inc a			;add6   ; que dibujo lleva + 1
coloca_y_pinta_A_2:
	inc hl			;add7   ; HL al byte siguiente, para la proxima
	inc hl			;add8   ; HL al byte siguiente, que es el que toca
	dec a			;add9   ; que dibujo lleva - 1
	jr nz,coloca_y_pinta_A_2		;adda   ; no: atras, a 0xADD7
	ld a,(hl)			;addc   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;addd   ; guarda el dibujo que toca
	inc hl			;ade0   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;ade1   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;ade2   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;ade5   ; sus sprites
	ld (09023h),a		;ade8   ; guarda el primer sprite de la figura
	ld a,001h		;adeb   ; 1, para el primer color
	ld (09024h),a		;aded   ; guarda el primer color
	ld (09025h),a		;adf0   ; guarda el segundo color
	ld a,00fh		;adf3   ; 0x0F, para el tercer color
	ld (09026h),a		;adf5   ; guarda el tercer color
	ld (09027h),a		;adf8   ; guarda el cuarto color
	jp 09c04h		;adfb   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_2: Donde esta cada dibujo, y sus colores si los lleva
;   0xadfe..0xae0e  (16 bytes)
DATA_dibujos_2:
	defb 0e5h,0efh,065h,0f0h,0e5h,0f0h,065h,0f0h,065h,0f1h,0e5h,0f1h,065h,0f2h,0e5h,0f1h	; adfe  ..e...e.e...e...

; ======================================================================
; CODIGO 0xae0e..0xaf91  (387 bytes)
; ======================================================================


cambia_de_idea:		; Cada siete imagenes elige que hace: seguir, acercarse, huir o quedarse
	ld a,(ix+001h)		;ae0e   ; X
	ld (0901ch),a		;ae11   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;ae14   ; Y
	ld (0901dh),a		;ae17   ; guarda la Y de lo que se pinta
	ld a,(ix+003h)		;ae1a   ; lo que hace
	cp 001h		;ae1d   ; lo que hace: 1?
	jr z,entra_en_la_pantalla		;ae1f   ; si: con su velocidad de entrada, veinte pasos
	ld a,(ix+004h)		;ae21   ; lo que le queda de hacerlo
	dec a			;ae24   ; lo que le queda de hacerlo - 1
	ld (ix+004h),a		;ae25   ; guarda lo que le queda de hacerlo
	jr z,elige_y_dispara		;ae28   ; si: si venia de acercarse, tira antes
	ld a,(ix+003h)		;ae2a   ; lo que hace
	cp 000h		;ae2d   ; lo que hace: 0?
	jr z,camina_a_su_salida		;ae2f   ; si: con su velocidad de salida
	cp 001h		;ae31   ; lo que hace: 1?
	jr z,entra_en_la_pantalla		;ae33   ; si: con su velocidad de entrada, veinte pasos
	cp 002h		;ae35   ; lo que hace: 2?
	jp z,se_acerca		;ae37   ; si: hacia el protagonista
	cp 003h		;ae3a   ; lo que hace: 3?
	jp z,se_aleja		;ae3c   ; si: al contrario
	cp 004h		;ae3f   ; lo que hace: 4?
	jp z,se_acerca_bajando		;ae41   ; si: de lado hacia el, y hacia abajo
	cp 005h		;ae44   ; lo que hace: 5?
	jp z,se_acerca_subiendo		;ae46   ; si: de lado hacia el, y hacia arriba
	cp 006h		;ae49   ; lo que hace: 6?
	jp z,sigue_igual		;ae4b   ; si: como al entrar
	cp 007h		;ae4e   ; lo que hace: 7?
	jp z,sube		;ae50   ; si: dos puntos por imagen
	cp 008h		;ae53   ; lo que hace: 8?
	jp z,no_se_mueve		;ae55   ; si: se queda
	ret			;ae58   ; fin de cambia_de_idea
elige_y_dispara:		; Si venia de acercarse, tira antes
	ld a,(ix+003h)		;ae59   ; lo que hace
	cp 002h		;ae5c   ; lo que hace: 2?
	call z,tira_un_disparo		;ae5e   ; si hay hueco
	ld (ix+004h),007h		;ae61   ; lo que le queda de hacerlo: 7
	ld a,(ix+005h)		;ae65   ; las ideas que le quedan
	dec a			;ae68   ; las ideas que le quedan - 1
	ld (ix+005h),a		;ae69   ; guarda las ideas que le quedan
	jr z,se_va_de_la_pantalla		;ae6c   ; si: se le acaban las ideas
una_idea_al_azar:		; De 1 a 7
	ld a,r		;ae6e   ; un numero al azar: el registro R
	and 007h		;ae70   ; un numero al azar: solo los bits de 7
	jr z,una_idea_al_azar		;ae72   ; si: de 1 a 7
	inc a			;ae74   ; un numero al azar + 1
	ld (ix+003h),a		;ae75   ; guarda lo que hace
	jp coloca_y_pinta_B		;ae78   ; choques, y el dibujo segun hacia donde va
se_va_de_la_pantalla:		; Se le acaban las ideas: camina hasta salir
	ld (ix+003h),000h		;ae7b   ; lo que hace, a cero
	ld (ix+004h),050h		;ae7f   ; lo que le queda de hacerlo: 0x50
	ld (ix+005h),005h		;ae83   ; las ideas que le quedan: 5
	jp coloca_y_pinta_B		;ae87   ; choques, y el dibujo segun hacia donde va
camina_a_su_salida:		; Con su velocidad de salida
	ld a,(ix+001h)		;ae8a   ; X
	add a,(ix+006h)		;ae8d   ; velocidad en X para irse
	ld (ix+001h),a		;ae90   ; guarda X
	ld a,(ix+002h)		;ae93   ; Y
	add a,(ix+007h)		;ae96   ; velocidad en Y para irse
	ld (ix+002h),a		;ae99   ; guarda Y
	jp coloca_y_pinta_B		;ae9c   ; choques, y el dibujo segun hacia donde va
entra_en_la_pantalla:		; Con su velocidad de entrada, veinte pasos
	ld a,(ix+001h)		;ae9f   ; X
	add a,(ix+008h)		;aea2   ; velocidad en X al entrar, y luego el dibujo
	ld (ix+001h),a		;aea5   ; guarda X
	ld a,(ix+002h)		;aea8   ; Y
	add a,(ix+009h)		;aeab   ; velocidad en Y al entrar
	ld (ix+002h),a		;aeae   ; guarda Y
	ld a,(ix+00ah)		;aeb1   ; los pasos que le quedan para entrar
	dec a			;aeb4   ; los pasos que le quedan para entrar - 1
	ld (ix+00ah),a		;aeb5   ; guarda los pasos que le quedan para entrar
	jr z,ya_esta_dentro		;aeb8   ; si: Y empieza a acercarse
	jp coloca_y_pinta_B		;aeba   ; choques, y el dibujo segun hacia donde va
ya_esta_dentro:		; Y empieza a acercarse
	ld (ix+003h),002h		;aebd   ; lo que hace: 2
	jp coloca_y_pinta_B		;aec1   ; choques, y el dibujo segun hacia donde va
se_acerca:		; Hacia el protagonista
	call 0924ah		;aec4   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;aec7   ; X
	add a,d			;aeca   ; X + D
	ld (ix+001h),a		;aecb   ; guarda X
	ld a,(ix+002h)		;aece   ; Y
	add a,e			;aed1   ; Y + E
	ld (ix+002h),a		;aed2   ; guarda Y
	jp coloca_y_pinta_B		;aed5   ; choques, y el dibujo segun hacia donde va
se_aleja:		; Al contrario
	call 09290h		;aed8   ; D y E, el paso que lo aleja
	ld a,(ix+001h)		;aedb   ; X
	add a,d			;aede   ; X + D
	ld (ix+001h),a		;aedf   ; guarda X
	ld a,(ix+002h)		;aee2   ; Y
	add a,e			;aee5   ; Y + E
	ld (ix+002h),a		;aee6   ; guarda Y
	jr coloca_y_pinta_B		;aee9   ; choques, y el dibujo segun hacia donde va
se_acerca_bajando:		; De lado hacia el, y hacia abajo
	call 0924ah		;aeeb   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;aeee   ; X
	add a,d			;aef1   ; X + D
	ld (ix+001h),a		;aef2   ; guarda X
	ld a,(ix+002h)		;aef5   ; Y
	inc a			;aef8   ; Y + 1
	inc a			;aef9   ; Y + 1
	ld (ix+002h),a		;aefa   ; guarda Y
	jr coloca_y_pinta_B		;aefd   ; choques, y el dibujo segun hacia donde va
se_acerca_subiendo:		; De lado hacia el, y hacia arriba
	call 0924ah		;aeff   ; D y E, el paso que acerca al enemigo
	ld a,(ix+001h)		;af02   ; X
	add a,d			;af05   ; X + D
	ld (ix+001h),a		;af06   ; guarda X
	ld a,(ix+002h)		;af09   ; Y
	dec a			;af0c   ; Y - 1
	dec a			;af0d   ; Y - 1
	ld (ix+002h),a		;af0e   ; guarda Y
	jr coloca_y_pinta_B		;af11   ; choques, y el dibujo segun hacia donde va
sigue_igual:		; Como al entrar
	jr entra_en_la_pantalla		;af13   ; con su velocidad de entrada, veinte pasos
sube:		; Dos puntos por imagen
	ld a,(ix+002h)		;af15   ; Y
	dec a			;af18   ; Y - 1
	dec a			;af19   ; Y - 1
	ld (ix+002h),a		;af1a   ; guarda Y
no_se_mueve:		; Se queda
	jr coloca_y_pinta_B		;af1d   ; choques, y el dibujo segun hacia donde va
tira_un_disparo:		; Si hay hueco
	ld h,003h		;af1f
	ld l,003h		;af21
	ld (09021h),hl		;af23   ; guarda la velocidad del disparo
	ld a,028h		;af26   ; 0x28, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;af28   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,006h		;af2b
	push ix		;af2d   ; guarda IX: hace falta para otra cosa (busca un hueco y pone un disparo)
	call 09536h		;af2f   ; busca un hueco y pone un disparo de la clase A
	pop ix		;af32   ; IX otra vez, como en 0xAF2D
	ret			;af34   ; fin de tira_un_disparo
coloca_y_pinta_B:		; Choques, y el dibujo segun hacia donde va
	ld a,(ix+001h)		;af35   ; X
	ld (09018h),a		;af38   ; guarda la X nueva
	ld a,(ix+002h)		;af3b   ; Y
	ld (09019h),a		;af3e   ; guarda la Y nueva
	call 09eb0h		;af41   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;af44   ; tipo
	and a			;af47   ; es cero? (tipo)
	ret z			;af48   ; sale de coloca_y_pinta_B si es cero: tipo
	call 092d6h		;af49   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;af4c   ; la X nueva
	ld (ix+001h),l		;af4f   ; guarda X
	ld (ix+002h),h		;af52   ; guarda Y
	ld a,l			;af55   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;af56   ; guarda la X de lo que se pinta
	ld a,h			;af59   ; la X nueva, byte alto, a A
	ld (0901dh),a		;af5a   ; guarda la Y de lo que se pinta
	ld hl,0af9eh		;af5d
	ld a,(ix+008h)		;af60   ; velocidad en X al entrar, y luego el dibujo
	inc a			;af63   ; velocidad en X al entrar, y luego el dibujo + 1
	and 003h		;af64   ; velocidad en X al entrar, y luego el dibujo: solo los bits de 3
	ld (ix+008h),a		;af66   ; guarda velocidad en X al entrar, y luego el dibujo
	inc a			;af69   ; velocidad en X al entrar, y luego el dibujo + 1
coloca_y_pinta_B_1:
	inc hl			;af6a   ; HL al byte siguiente, para la proxima
	inc hl			;af6b   ; HL al byte siguiente, que es el que toca
	dec a			;af6c   ; velocidad en X al entrar, y luego el dibujo - 1
	jr nz,coloca_y_pinta_B_1		;af6d   ; no: atras, a 0xAF6A
	ld a,(hl)			;af6f   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;af70   ; guarda el dibujo que toca
	inc hl			;af73   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;af74   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;af75   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;af78   ; sus sprites
	ld (09023h),a		;af7b   ; guarda el primer sprite de la figura
	ld a,006h		;af7e   ; 6, para el primer color
	ld (09024h),a		;af80   ; guarda el primer color
	ld (09025h),a		;af83   ; guarda el segundo color
	ld a,00fh		;af86   ; 0x0F, para el tercer color
	ld (09026h),a		;af88   ; guarda el tercer color
	ld (09027h),a		;af8b   ; guarda el cuarto color
	jp 09c04h		;af8e   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS ramas_que_sobran: Tres saltos que en las otras fases eligen dibujo
;   segun hacia donde anda; aqui nada llega
;   0xaf91..0xafa0  (15 bytes)
DATA_ramas_que_sobran:
	defb 021h,09eh,0afh,018h,0cah,021h,09eh,0afh,018h,0c5h,021h,09eh,0afh,018h,0c0h	; af91  !....!....!....

; ----------------------------------------------------------------------
; DATOS dibujos_3: Donde esta cada dibujo
;   0xafa0..0xafa8  (8 bytes)
DATA_dibujos_3:
	defb 0e5h,0e6h,065h,0e7h,0e5h,0e7h,065h,0e7h	; afa0  ..e...e.

; ======================================================================
; CODIGO 0xafa8..0xb019  (113 bytes)
; ======================================================================


baja_sin_parar:		; Dos puntos hacia abajo en cada imagen, sin tirar
	ld a,(ix+001h)		;afa8   ; X
	ld (0901ch),a		;afab   ; guarda la X de lo que se pinta
	ld l,a			;afae   ; X, a L
	ld a,(ix+002h)		;afaf   ; Y
	ld (0901dh),a		;afb2   ; guarda la Y de lo que se pinta
	add a,002h		;afb5   ; Y + 2
	ld (ix+002h),a		;afb7   ; guarda Y
	ld (09019h),a		;afba   ; guarda la Y nueva
	ld a,l			;afbd   ; X, a A
	ld (09018h),a		;afbe   ; guarda la X nueva
	call 09eb0h		;afc1   ; si ha salido de la pantalla, suelta sus sprites
	ld a,(ix+000h)		;afc4   ; tipo
	and a			;afc7   ; es cero? (tipo)
	ret z			;afc8   ; sale de baja_sin_parar si es cero: tipo
	call 092d6h		;afc9   ; choca con el decorado y con los demas enemigos
	ld hl,(09018h)		;afcc   ; la X nueva
	ld (ix+001h),l		;afcf   ; guarda X
	ld (ix+002h),h		;afd2   ; guarda Y
	ld a,l			;afd5   ; la X nueva, byte bajo, a A
	ld (0901ch),a		;afd6   ; guarda la X de lo que se pinta
	ld a,h			;afd9   ; la X nueva, byte alto, a A
	ld (0901dh),a		;afda   ; guarda la Y de lo que se pinta
	ld a,(ix+008h)		;afdd   ; que dibujo lleva
	inc a			;afe0   ; que dibujo lleva + 1
	and 007h		;afe1   ; que dibujo lleva: solo los bits de 7
	jr nz,baja_sin_parar_1		;afe3   ; no: adelante, a 0xAFE7: que dibujo lleva
	inc a			;afe5   ; que dibujo lleva + 1
	inc a			;afe6   ; que dibujo lleva + 1
baja_sin_parar_1:
	ld (ix+008h),a		;afe7   ; guarda que dibujo lleva
	srl a		;afea   ; que dibujo lleva: entre 2
	jr nz,baja_sin_parar_2		;afec   ; no: adelante, a 0xAFEF
	inc a			;afee   ; que dibujo lleva + 1
baja_sin_parar_2:
	ld hl,0b017h		;afef
baja_sin_parar_3:
	inc hl			;aff2   ; HL al byte siguiente, para la proxima
	inc hl			;aff3   ; HL al byte siguiente, que es el que toca
	dec a			;aff4   ; que dibujo lleva - 1
	jr nz,baja_sin_parar_3		;aff5   ; no: atras, a 0xAFF2
	ld a,(hl)			;aff7   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;aff8   ; guarda el dibujo que toca
	inc hl			;affb   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;affc   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;affd   ; guarda el dibujo que toca, byte alto
	ld a,(ix+00dh)		;b000   ; sus sprites
	ld (09023h),a		;b003   ; guarda el primer sprite de la figura
	ld a,001h		;b006   ; 1, para el primer color
	ld (09024h),a		;b008   ; guarda el primer color
	ld (09025h),a		;b00b   ; guarda el segundo color
	ld a,00ah		;b00e   ; 0x0A, para el tercer color
	ld (09026h),a		;b010   ; guarda el tercer color
	ld (09027h),a		;b013   ; guarda el cuarto color
	jp 09c04h		;b016   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_4: Donde esta cada dibujo, y sus colores si los lleva
;   0xb019..0xb01f  (6 bytes)
DATA_dibujos_4:
	defb 0e5h,0ech,065h,0edh,0e5h,0edh	; b019

; ======================================================================
; CODIGO 0xb01f..0xb28c  (621 bytes)
; ======================================================================


sale_uno_al_azar:		; Con el jefe en pantalla siguen saliendo enemigos
	ld hl,(09010h)		;b01f   ; la lista de los enemigos que salen
	ld a,(hl)			;b022   ; lee la lista de los enemigos que salen
	inc a			;b023   ; la lista de los enemigos que salen + 1
	ret nz			;b024   ; sale de sale_uno_al_azar si no es cero
	ld a,(09013h)		;b025   ; la cuenta hasta el enemigo siguiente
	inc a			;b028   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;b029   ; guarda la cuenta hasta el enemigo siguiente
	cp 005h		;b02c   ; la cuenta hasta el enemigo siguiente: 5?
	ret c			;b02e   ; sale de sale_uno_al_azar si es menor
	xor a			;b02f   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;b030   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;b033   ; los enemigos
	ld b,006h		;b037   ; 6 vueltas
sale_uno_al_azar_1:
	ld a,(ix+000h)		;b039   ; tipo
	and a			;b03c   ; es cero? (tipo)
	jr z,elige_su_tipo		;b03d   ; si: de tres
	ld de,0000eh		;b03f   ; 14: para sumarlo
	add ix,de		;b042   ; IX, 14 mas: a lo que sigue
	djnz sale_uno_al_azar_1		;b044   ; repite desde 0xB039, 6 vueltas: tipo
	ret			;b046   ; fin de sale_uno_al_azar
elige_su_tipo:		; De tres
	ld a,r		;b047   ; un numero al azar: el registro R
	and 003h		;b049   ; un numero al azar: solo los bits de 3
	ld (ix+000h),a		;b04b   ; guarda tipo
	cp 001h		;b04e   ; un numero al azar: 1?
	jr z,nace_B		;b050   ; si: ficha del que cambia de idea
	cp 002h		;b052   ; un numero al azar: 2?
	jr z,nace_A		;b054   ; si: ficha del que se para y tira
	cp 003h		;b056   ; un numero al azar: 3?
	jr z,nace_C		;b058   ; si: ficha del tercero
	ret			;b05a   ; fin de elige_su_tipo
nace_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;b05b   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;b05f   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;b063   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;b067   ; si esta andando: 1
	ld (ix+00bh),00ah		;b06b   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;b06f   ; cada cuanto tira: 0x0A
	call sitio_al_azar		;b073   ; de cuatro sitios
	ld (ix+001h),b		;b076   ; guarda X
	ld (ix+002h),c		;b079   ; guarda Y
	ld (ix+003h),d		;b07c   ; guarda velocidad en X
	ld (ix+004h),e		;b07f   ; guarda velocidad en Y
	ld (ix+005h),h		;b082   ; guarda velocidad en X para irse
	ld (ix+006h),l		;b085   ; guarda velocidad en Y para irse
	jp 095beh		;b088   ; uno de los cuatro grupos libres
nace_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;b08b   ; lo que hace: 1
	ld (ix+004h),00fh		;b08f   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;b093   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;b097   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;b09b
	ld (ix+00ch),000h		;b09f   ; hacia donde mira, a cero
	call sitio_al_azar		;b0a3   ; de cuatro sitios
	ld (ix+001h),b		;b0a6   ; guarda X
	ld (ix+002h),c		;b0a9   ; guarda Y
	ld (ix+006h),h		;b0ac   ; guarda velocidad en X para irse
	ld (ix+007h),l		;b0af   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;b0b2   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;b0b5   ; guarda velocidad en Y al entrar
	jp 095beh		;b0b8   ; uno de los cuatro grupos libres
nace_C:		; Ficha del tercero
	ld (ix+007h),001h		;b0bb   ; dato 7 de la ficha, segun el tipo: 1
	ld (ix+008h),014h		;b0bf   ; dato 8 de la ficha, segun el tipo: 0x14
	ld (ix+009h),005h		;b0c3   ; dato 9 de la ficha, segun el tipo: 5
	ld (ix+00ah),00ah		;b0c7   ; dato 10 de la ficha, segun el tipo: 0x0A
	ld (ix+00bh),000h		;b0cb   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;b0cf   ; dato 12 de la ficha, segun el tipo, a cero
	call sitio_al_azar		;b0d3   ; de cuatro sitios
	ld (ix+001h),b		;b0d6   ; guarda X
	ld (ix+002h),c		;b0d9   ; guarda Y
	ld (ix+003h),d		;b0dc   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;b0df   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;b0e2   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;b0e5   ; guarda dato 6 de la ficha, segun el tipo
	jp 095beh		;b0e8   ; uno de los cuatro grupos libres
sitio_al_azar:		; De cuatro sitios
	ld a,r		;b0eb   ; un numero al azar: el registro R
	and 006h		;b0ed   ; un numero al azar: solo los bits de 6
	ld h,000h		;b0ef
	ld l,a			;b0f1   ; un numero al azar, a L
	ld de,0b28ch		;b0f2   ; cuatro
	add hl,de			;b0f5   ; HL + cuatro
	inc hl			;b0f6   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b0f7   ; lee el byte que toca
	dec hl			;b0f8   ; HL, al byte de antes de cuatro
	cp 001h		;b0f9   ; cuatro: 1?
	jr z,sale_por_la_derecha		;b0fb   ; si: B, C el sitio
	cp 002h		;b0fd   ; cuatro: 2?
	jr z,sale_por_la_izquierda		;b0ff   ; si: B, C el sitio
	cp 003h		;b101   ; cuatro: 3?
	jr z,sale_por_abajo		;b103   ; si: B, C el sitio
	cp 004h		;b105   ; cuatro: 4?
	jr z,sale_por_arriba		;b107   ; si: B, C el sitio
	ret			;b109   ; fin de sitio_al_azar
sale_por_la_derecha:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;b10a   ; lee el byte que toca: 162 vueltas
	ld b,0a2h		;b10b   ; 162 vueltas
	ld c,a			;b10d   ; cuatro, a C
	ld d,0feh		;b10e
	ld e,000h		;b110
	ld h,002h		;b112
	ld l,000h		;b114
	ret			;b116   ; fin de sale_por_la_derecha
sale_por_la_izquierda:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;b117   ; lee el byte que toca: 236 vueltas
	ld b,0ech		;b118   ; 236 vueltas
	ld c,a			;b11a   ; cuatro, a C
	ld d,002h		;b11b
	ld e,000h		;b11d
	ld h,0feh		;b11f
	ld l,000h		;b121
	ret			;b123   ; fin de sale_por_la_izquierda
sale_por_abajo:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;b124   ; lee el byte que toca
	ld b,a			;b125   ; cuatro, a B
	ld c,0ech		;b126
	ld d,000h		;b128
	ld e,002h		;b12a
	ld h,000h		;b12c
	ld l,0feh		;b12e
	ret			;b130   ; fin de sale_por_abajo
sale_por_arriba:		; B, C el sitio; D, E como entra; H, L como se va
	ld a,(hl)			;b131   ; lee el byte que toca
	ld b,a			;b132   ; cuatro, a B
	ld c,0c0h		;b133
	ld d,000h		;b135
	ld e,0feh		;b137
	ld h,000h		;b139
	ld l,002h		;b13b
	ret			;b13d   ; fin de sale_por_arriba
sale_el_de_la_lista:		; Cuando pasan las imagenes que dice, mete el siguiente
	ld hl,(09010h)		;b13e   ; la lista de los enemigos que salen
	ld a,(hl)			;b141   ; lee la lista de los enemigos que salen
	cp 0ffh		;b142   ; es 0xFF?
	jp z,avisa_al_jefe		;b144   ; si: se acabo la lista
	ld a,(09013h)		;b147   ; la cuenta hasta el enemigo siguiente
	cp (hl)			;b14a   ; la cuenta hasta el enemigo siguiente, contra la lista de los enemigos que salen
	jr z,sale_el_de_la_lista_1		;b14b   ; si: adelante, a 0xB152: la cuenta hasta el enemigo siguiente
	inc a			;b14d   ; la cuenta hasta el enemigo siguiente + 1
	ld (09013h),a		;b14e   ; guarda la cuenta hasta el enemigo siguiente
	ret			;b151   ; fin de sale_el_de_la_lista
sale_el_de_la_lista_1:
	xor a			;b152   ; A a cero, para la cuenta hasta el enemigo siguiente
	ld (09013h),a		;b153   ; guarda la cuenta hasta el enemigo siguiente
	ld ix,072cfh		;b156   ; los enemigos
	ld b,006h		;b15a   ; 6 vueltas
busca_ficha_libre:		; Si no hay, se lo salta
	ld a,(ix+000h)		;b15c   ; tipo
	and a			;b15f   ; es cero? (tipo)
	jr z,mete_al_de_la_lista		;b160   ; si: los dos bits de abajo dicen que es
	ld de,0000eh		;b162   ; 14: para sumarlo
	add ix,de		;b165   ; IX, 14 mas: a lo que sigue
	djnz busca_ficha_libre		;b167   ; repite desde 0xB15C, 6 vueltas: tipo
	ld de,00003h		;b169   ; 3: para sumarlo
	add hl,de			;b16c   ; HL + 3: para sumarlo
	ld (09010h),hl		;b16d   ; guarda la lista de los enemigos que salen
	ret			;b170   ; fin de busca_ficha_libre
mete_al_de_la_lista:		; Los dos bits de abajo dicen que es
	inc hl			;b171   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b172   ; lee el byte que toca
	and 003h		;b173   ; A: solo los bits de 3
	inc a			;b175
	ld (ix+000h),a		;b176   ; guarda tipo
	cp 001h		;b179   ; 1?
	jr z,nace_de_la_lista_B		;b17b   ; si: ficha del que cambia de idea
	cp 002h		;b17d   ; 2?
	jr z,nace_de_la_lista_A		;b17f   ; si: ficha del que se para y tira
	cp 003h		;b181   ; 3?
	jp z,nace_de_la_lista_C		;b183   ; si: ficha del tercero
	cp 004h		;b186   ; 4?
	jr z,suelta_una_estrella		;b188   ; si: el tipo 4 es el objeto
	ret			;b18a   ; fin de mete_al_de_la_lista
suelta_una_estrella:		; El tipo 4 es el objeto
	ld (ix+000h),000h		;b18b   ; tipo, a cero
	ld (0902dh),a		;b18f   ; guarda que objeto hay
	inc hl			;b192   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b193   ; lee el byte que toca: la X del objeto
	ld (0902eh),a		;b194   ; guarda la X del objeto
	ld a,0f5h		;b197   ; 0xF5, para la Y del objeto
	ld (0902fh),a		;b199   ; guarda la Y del objeto
	inc hl			;b19c   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;b19d   ; guarda la lista de los enemigos que salen
	ret			;b1a0   ; fin de suelta_una_estrella
nace_de_la_lista_B:		; Ficha del que cambia de idea
	ld (ix+003h),001h		;b1a1   ; lo que hace: 1
	ld (ix+004h),00fh		;b1a5   ; lo que le queda de hacerlo: 0x0F
	ld (ix+005h),00ah		;b1a9   ; las ideas que le quedan: 0x0A
	ld (ix+00ah),010h		;b1ad   ; los pasos que le quedan para entrar: 0x10
	ld (ix+00bh),000h		;b1b1
	ld (ix+00ch),000h		;b1b5   ; hacia donde mira, a cero
	push hl			;b1b9   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;b1ba   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;b1bd   ; guarda X
	ld (ix+002h),c		;b1c0   ; guarda Y
	ld (ix+006h),h		;b1c3   ; guarda velocidad en X para irse
	ld (ix+007h),l		;b1c6   ; guarda velocidad en Y para irse
	ld (ix+008h),d		;b1c9   ; guarda velocidad en X al entrar, y luego el dibujo
	ld (ix+009h),e		;b1cc   ; guarda velocidad en Y al entrar
	pop hl			;b1cf   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;b1d0   ; HL al byte siguiente, para la proxima
	inc hl			;b1d1   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;b1d2   ; guarda la lista de los enemigos que salen
	jp 095beh		;b1d5   ; uno de los cuatro grupos libres
nace_de_la_lista_A:		; Ficha del que se para y tira
	ld (ix+007h),00ah		;b1d8   ; los tiros que le quedan: 0x0A
	ld (ix+008h),000h		;b1dc   ; que dibujo lleva, a cero
	ld (ix+009h),028h		;b1e0   ; lo que tarda en pararse: 0x28
	ld (ix+00ah),001h		;b1e4   ; si esta andando: 1
	ld (ix+00bh),00ah		;b1e8   ; lo que falta para tirar: 0x0A
	ld (ix+00ch),00ah		;b1ec   ; cada cuanto tira: 0x0A
guarda_su_ficha:		; Sitio, entrada y salida
	push hl			;b1f0   ; guarda HL mientras llama a por_donde_sale
	call por_donde_sale		;b1f1   ; los bits 4 a 6 dicen por que lado
	ld (ix+001h),b		;b1f4   ; guarda X
	ld (ix+002h),c		;b1f7   ; guarda Y
	ld (ix+003h),d		;b1fa   ; guarda dato 3 de la ficha, segun el tipo
	ld (ix+004h),e		;b1fd   ; guarda dato 4 de la ficha, segun el tipo
	ld (ix+005h),h		;b200   ; guarda dato 5 de la ficha, segun el tipo
	ld (ix+006h),l		;b203   ; guarda dato 6 de la ficha, segun el tipo
	pop hl			;b206   ; HL otra vez: la lista de los enemigos que salen
	inc hl			;b207   ; HL al byte siguiente, para la proxima
	inc hl			;b208   ; HL al byte siguiente, para la proxima
	ld (09010h),hl		;b209   ; guarda la lista de los enemigos que salen
	jp 095beh		;b20c   ; uno de los cuatro grupos libres
nace_de_la_lista_C:		; Ficha del tercero
	ld (ix+007h),000h		;b20f   ; dato 7 de la ficha, segun el tipo, a cero
	ld (ix+008h),000h		;b213   ; dato 8 de la ficha, segun el tipo, a cero
	ld (ix+009h),000h		;b217   ; dato 9 de la ficha, segun el tipo, a cero
	ld (ix+00ah),000h		;b21b   ; dato 10 de la ficha, segun el tipo, a cero
	ld (ix+00bh),000h		;b21f   ; dato 11 de la ficha, segun el tipo, a cero
	ld (ix+00ch),000h		;b223   ; dato 12 de la ficha, segun el tipo, a cero
	jr guarda_su_ficha		;b227   ; sitio, entrada y salida
por_donde_sale:		; Los bits 4 a 6 dicen por que lado
	ld a,(hl)			;b229   ; lee el byte que toca
	bit 4,a		;b22a   ; bit 4 de A?
	jr nz,por_donde_sale_4		;b22c   ; si: adelante, a 0xB25E
	bit 5,a		;b22e   ; bit 5 de A?
	jr nz,por_donde_sale_6		;b230   ; si: adelante, a 0xB272
	bit 6,a		;b232   ; bit 6 de A?
	jr nz,por_donde_sale_2		;b234   ; si: adelante, a 0xB24A
	ld c,0c0h		;b236
	inc hl			;b238   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;b239
	ld d,000h		;b23a
	ld e,0feh		;b23c
	ld h,000h		;b23e
	bit 3,a		;b240   ; bit 3 de A?
	jr z,por_donde_sale_1		;b242   ; no: adelante, a 0xB247
	ld l,002h		;b244
	ret			;b246   ; fin de por_donde_sale
por_donde_sale_1:
	ld l,0feh		;b247
	ret			;b249   ; fin de por_donde_sale
por_donde_sale_2:
	ld c,0ech		;b24a
	inc hl			;b24c   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;b24d
	ld d,000h		;b24e
	ld e,002h		;b250
	ld h,000h		;b252
	bit 3,a		;b254   ; bit 3 de A?
	jr z,por_donde_sale_3		;b256   ; no: adelante, a 0xB25B
	ld l,0feh		;b258
	ret			;b25a   ; fin de por_donde_sale
por_donde_sale_3:
	ld l,002h		;b25b
	ret			;b25d   ; fin de por_donde_sale
por_donde_sale_4:
	ld b,0ech		;b25e
	inc hl			;b260   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b261
	ld d,002h		;b262
	ld e,000h		;b264
	ld l,000h		;b266
	bit 2,a		;b268   ; bit 2 de A?
	jr z,por_donde_sale_5		;b26a   ; no: adelante, a 0xB26F
	ld h,0feh		;b26c
	ret			;b26e   ; fin de por_donde_sale
por_donde_sale_5:
	ld h,002h		;b26f
	ret			;b271   ; fin de por_donde_sale
por_donde_sale_6:
	ld b,0a2h		;b272
	inc hl			;b274   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b275
	ld d,0feh		;b276
	ld e,000h		;b278
	ld l,000h		;b27a
	bit 2,a		;b27c   ; bit 2 de A?
	jr z,por_donde_sale_7		;b27e   ; no: adelante, a 0xB283
	ld h,002h		;b280
	ret			;b282   ; fin de por_donde_sale
por_donde_sale_7:
	ld h,0feh		;b283
	ret			;b285   ; fin de por_donde_sale
avisa_al_jefe:		; Se acabo la lista: sale el jefe
	ld a,001h		;b286   ; 1, para si ha salido el jefe
	ld (0fd68h),a		;b288   ; guarda si ha salido el jefe
	ret			;b28b   ; fin de avisa_al_jefe

; ----------------------------------------------------------------------
; DATOS sitios_de_salida: Cuatro: donde y por que lado
;   0xb28c..0xb294  (8 bytes)
DATA_sitios_de_salida:
	defb 038h,003h,020h,002h,058h,002h,018h,003h	; b28c  8. .X...

; ======================================================================
; CODIGO 0xb294..0xb332  (158 bytes)
; ======================================================================


pinta_los_muertos:		; Los cuatro huecos, cinco imagenes cada uno
	ld ix,07323h		;b294   ; los muertos que hay que pintar
	ld b,004h		;b298   ; 4 vueltas
pinta_los_muertos_1:
	ld a,(ix+000h)		;b29a   ; lo que le queda al muerto
	and a			;b29d   ; es cero? (lo que le queda al muerto)
	jr z,pinta_los_muertos_2		;b29e   ; si: adelante, a 0xB2BC
	dec a			;b2a0
	ld (ix+000h),a		;b2a1   ; guarda lo que le queda al muerto
	ld a,(ix+001h)		;b2a4   ; X del muerto
	ld (0901ch),a		;b2a7   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;b2aa   ; Y del muerto
	ld (0901dh),a		;b2ad   ; guarda la Y de lo que se pinta
	call pinta_los_muertos_3		;b2b0   ; adelante, a 0xB2C4: lo que le queda al muerto
	push ix		;b2b3   ; guarda IX: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	push bc			;b2b5   ; guarda BC: hace falta para otra cosa (cuatro sprites de 16 por 16 y sus)
	call 09c04h		;b2b6   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
	pop bc			;b2b9   ; BC otra vez, como en 0xB2B5
	pop ix		;b2ba   ; IX otra vez, como en 0xB2B3
pinta_los_muertos_2:
	ld de,00005h		;b2bc   ; 5: para sumarlo
	add ix,de		;b2bf   ; IX, 5 mas: a lo que sigue
	djnz pinta_los_muertos_1		;b2c1   ; repite desde 0xB29A, 4 vueltas: lo que le queda al muerto
	ret			;b2c3   ; fin de pinta_los_muertos
pinta_los_muertos_3:
	ld a,(ix+000h)		;b2c4   ; lo que le queda al muerto
	and a			;b2c7   ; es cero? (lo que le queda al muerto)
	jr nz,dibujo_del_muerto		;b2c8   ; no: parpadea
quita_el_muerto:		; Suelta sus sprites
	ld (ix+000h),000h		;b2ca   ; lo que le queda al muerto, a cero
	ld l,(ix+004h)		;b2ce   ; sus sprites
	ld h,069h		;b2d1
	call quita_el_muerto_1		;b2d3   ; adelante, a 0xB2E0
	ld de,00021h		;b2d6   ; 33: para sumarlo
	add hl,de			;b2d9   ; HL + 33: para sumarlo
	call quita_el_muerto_1		;b2da   ; adelante, a 0xB2E0
	pop de			;b2dd   ; saca DE, que se guardo antes de llegar aqui
	jr pinta_los_muertos_2		;b2de   ; atras, a 0xB2BC
quita_el_muerto_1:
	ld d,h			;b2e0
	ld e,l			;b2e1
	inc e			;b2e2
	push bc			;b2e3   ; guarda BC: el bucle lo gasta
	ld bc,00007h		;b2e4   ; 7 bytes
	ld (hl),0d1h		;b2e7
	ldir		;b2e9   ; copia BC bytes de HL a DE
	pop bc			;b2eb   ; BC otra vez, como en 0xB2E3
	ret			;b2ec   ; fin de quita_el_muerto
dibujo_del_muerto:		; Parpadea: una imagen en negro y otra en color
	ld a,(ix+003h)		;b2ed   ; de que tipo era
	cp 002h		;b2f0   ; de que tipo era: 2?
	jr nc,quita_el_muerto		;b2f2   ; no: suelta sus sprites
	push af			;b2f4   ; guarda A y banderas: hace falta para otra cosa (sus sprites)
	ld a,(ix+004h)		;b2f5   ; sus sprites
	ld (09023h),a		;b2f8   ; guarda el primer sprite de la figura
	pop af			;b2fb   ; A y banderas otra vez, como en 0xB2F4
	ld hl,0b32ch		;b2fc
dibujo_del_muerto_1:
	inc hl			;b2ff   ; HL al byte siguiente, para la proxima
	inc hl			;b300   ; HL al byte siguiente, para la proxima
	inc hl			;b301   ; HL al byte siguiente, para la proxima
	inc hl			;b302   ; HL al byte siguiente, para la proxima
	inc hl			;b303   ; HL al byte siguiente, para la proxima
	inc hl			;b304   ; HL al byte siguiente, que es el que toca
	dec a			;b305
	jr nz,dibujo_del_muerto_1		;b306   ; no: atras, a 0xB2FF
	ld a,(hl)			;b308   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b309   ; guarda el dibujo que toca
	inc hl			;b30c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b30d   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b30e   ; guarda el dibujo que toca, byte alto
	ld a,(ix+000h)		;b311   ; lo que le queda al muerto
	and 001h		;b314   ; lo que le queda al muerto: solo los bits de 1
	jr nz,dibujo_del_muerto_2		;b316   ; no: adelante, a 0xB326: el primer color
	xor a			;b318   ; A a cero, para el primer color
	ld (09024h),a		;b319   ; guarda el primer color
	ld (09025h),a		;b31c   ; guarda el segundo color
	ld (09026h),a		;b31f   ; guarda el tercer color
	ld (09027h),a		;b322   ; guarda el cuarto color
	ret			;b325   ; fin de dibujo_del_muerto
dibujo_del_muerto_2:
	inc hl			;b326   ; HL al byte siguiente, para la proxima
	ld de,09024h		;b327   ; el primer color
	push bc			;b32a   ; guarda BC: el bucle lo gasta
	ld bc,00004h		;b32b   ; 4 bytes
	ldir		;b32e   ; copia BC bytes de HL a DE en: el primer color
	pop bc			;b330   ; BC otra vez, como en 0xB32A
	ret			;b331   ; fin de dibujo_del_muerto

; ----------------------------------------------------------------------
; DATOS dibujos_6: Donde esta cada dibujo, y sus colores si los lleva
;   0xb332..0xb344  (18 bytes)
DATA_dibujos_6:
	defb 065h,0e7h,006h,006h,00fh,00fh,065h,0f0h,001h,001h,00fh,00fh,001h,001h,00ah,00ah	; b332  e.....e.........
	defb 001h,001h	; b342

; ======================================================================
; CODIGO 0xb344..0xb4f9  (437 bytes)
; ======================================================================


mueve_al_jefe:		; Quince imagenes cada cosa que hace, al azar
	call balas_contra_el_jefe		;b344   ; las doce, con su caja
	ld ix,0fd68h		;b347   ; si ha salido el jefe
	ld a,(0fd6fh)		;b34b   ; lo que le queda de hacerlo
	dec a			;b34e   ; lo que le queda de hacerlo - 1
	ld (0fd6fh),a		;b34f   ; guarda lo que le queda de hacerlo
	jr z,elige_otra_cosa		;b352   ; si: un numero al azar
	ld a,(0fd6eh)		;b354   ; lo que hace el jefe
	and a			;b357   ; es cero? (lo que hace el jefe)
	jp z,el_jefe_entra		;b358   ; si: con la velocidad que trae
	dec a			;b35b
	jp z,el_jefe_a_la_derecha		;b35c   ; si: dos puntos
	dec a			;b35f
	jp z,el_jefe_a_la_derecha_1		;b360   ; si: adelante, a 0xB42C: la X del jefe
	dec a			;b363
	jp z,el_jefe_a_la_izquierda		;b364   ; si: dos puntos
	dec a			;b367
	jp z,el_jefe_a_la_izquierda_1		;b368   ; si: adelante, a 0xB44C: la X del jefe
	dec a			;b36b
	jp z,el_jefe_de_frente_a_la_derecha		;b36c   ; si: dos puntos
	dec a			;b36f
	jp z,el_jefe_de_frente_a_la_izquierda		;b370   ; si: dos puntos
	dec a			;b373
	jp z,el_jefe_se_para		;b374   ; si: quieto
	dec a			;b377
	jp z,el_jefe_corre_a_la_izquierda		;b378   ; si: cuatro puntos
	dec a			;b37b
	jp z,el_jefe_corre_a_la_derecha		;b37c   ; si: cuatro puntos
	jp el_jefe_tira_dinamita		;b37f   ; A la septima imagen
elige_otra_cosa:		; Un numero al azar
	ld a,r		;b382   ; un numero al azar: el registro R
	and 00fh		;b384   ; un numero al azar: solo los bits de 0x0F
	inc a			;b386   ; un numero al azar + 1
	ld (0fd6eh),a		;b387   ; guarda lo que hace el jefe
	ld a,00fh		;b38a   ; 0x0F, para lo que le queda de hacerlo
	ld (0fd6fh),a		;b38c   ; guarda lo que le queda de hacerlo
	ld hl,0b4f9h		;b38f   ; donde esta cada dibujo, y sus colores si los lleva
	jp coloca_al_jefe		;b392   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_entra:		; Con la velocidad que trae
	ld a,(0fd6bh)		;b395   ; como entra el jefe, de lado
	ld c,a			;b398   ; como entra el jefe, de lado, a C
	ld a,(0fd69h)		;b399   ; la X del jefe
	add a,c			;b39c   ; la X del jefe + como entra el jefe, de lado
	ld (0fd69h),a		;b39d   ; guarda la X del jefe
	ld a,(0fd6ch)		;b3a0   ; como entra el jefe, a lo alto
	ld c,a			;b3a3   ; como entra el jefe, a lo alto, a C
	ld a,(0fd6ah)		;b3a4   ; la Y del jefe
	add a,c			;b3a7   ; la Y del jefe + como entra el jefe, a lo alto
	ld (0fd6ah),a		;b3a8   ; guarda la Y del jefe
	ld hl,0b4f9h		;b3ab   ; donde esta cada dibujo, y sus colores si los lleva
	jp dibujo_del_jefe		;b3ae   ; de cuatro, el que toca
el_jefe_tira_dinamita:		; A la septima imagen
	ld a,(0fd6ah)		;b3b1   ; la Y del jefe
	ld a,(0fd6fh)		;b3b4   ; lo que le queda de hacerlo
	cp 001h		;b3b7   ; lo que le queda de hacerlo: 1?
	jr z,jefe_agachado		;b3b9   ; si: un dibujo
	cp 002h		;b3bb   ; lo que le queda de hacerlo: 2?
	jr z,jefe_levantado		;b3bd   ; si: otro dibujo
	cp 00eh		;b3bf   ; lo que le queda de hacerlo: 0x0E?
	jr z,jefe_levantado		;b3c1   ; si: otro dibujo
	cp 00dh		;b3c3   ; lo que le queda de hacerlo: 0x0D?
	jr z,jefe_agachado		;b3c5   ; si: un dibujo
	cp 007h		;b3c7   ; lo que le queda de hacerlo: 7?
	jr nz,jefe_levantado		;b3c9   ; no: otro dibujo
	ld hl,(0901ch)		;b3cb   ; la X de lo que se pinta
	push hl			;b3ce   ; guarda HL: hace falta para otra cosa (la X de lo que se pinta)
	ld a,l			;b3cf   ; la X de lo que se pinta, byte bajo, a A
	sub 008h		;b3d0   ; la X de lo que se pinta, byte bajo - 8
	ld (0901ch),a		;b3d2   ; guarda la X de lo que se pinta
	ld hl,00303h		;b3d5
	ld (09021h),hl		;b3d8   ; guarda la velocidad del disparo
	ld a,014h		;b3db   ; 0x14, para lo cerca que tiene que estar para tirar recto
	ld (09087h),a		;b3dd   ; guarda lo cerca que tiene que estar para tirar recto
	ld a,002h		;b3e0
	call 09536h		;b3e2   ; busca un hueco y pone un disparo de la clase A
	pop hl			;b3e5   ; HL otra vez: la X de lo que se pinta
	ld (0901ch),hl		;b3e6   ; guarda la X de lo que se pinta
	ld hl,0fa65h		;b3e9
	jr pinta_al_jefe_tirando		;b3ec   ; con el dibujo HL
jefe_agachado:		; Un dibujo
	ld hl,0f8e5h		;b3ee
	jr pinta_al_jefe_tirando		;b3f1   ; con el dibujo HL
jefe_levantado:		; Otro dibujo
	ld hl,0f9a5h		;b3f3
pinta_al_jefe_tirando:		; Con el dibujo HL
	ld (0901fh),hl		;b3f6   ; guarda el dibujo que toca
	ld hl,(0fd69h)		;b3f9   ; la X del jefe
	ld (09018h),hl		;b3fc   ; guarda la X nueva
	ld a,078h		;b3ff   ; 0x78, para el limite de abajo
	ld (09b47h),a		;b401   ; guarda el limite de abajo
	call 09b38h		;b404   ; recorta X e Y
	call 09b7ch		;b407   ; prueba el sitio nuevo
	ld a,0a8h		;b40a   ; 0xA8, para el limite de abajo
	ld (09b47h),a		;b40c   ; guarda el limite de abajo
	ld hl,(09018h)		;b40f   ; la X nueva
	ld (0901ch),hl		;b412   ; guarda la X de lo que se pinta
	ld (0fd69h),hl		;b415   ; guarda la X del jefe
	jp dibujo_del_jefe_2		;b418   ; adelante, a 0xB4D4: parpadea cuatro imagenes
el_jefe_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b41b   ; la X del jefe
	inc a			;b41e   ; la X del jefe + 1
	inc a			;b41f   ; la X del jefe + 1
	ld (0fd69h),a		;b420   ; guarda la X del jefe
	ld a,(0fd6ah)		;b423   ; la Y del jefe
	ld hl,0b509h		;b426
	jp coloca_al_jefe		;b429   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_derecha_1:
	ld a,(0fd69h)		;b42c   ; la X del jefe
	inc a			;b42f   ; la X del jefe + 1
	inc a			;b430   ; la X del jefe + 1
	ld (0fd69h),a		;b431   ; guarda la X del jefe
	ld a,(0fd6ah)		;b434   ; la Y del jefe
	ld hl,0b509h		;b437
	jr coloca_al_jefe		;b43a   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b43c   ; la X del jefe
	dec a			;b43f   ; la X del jefe - 1
	dec a			;b440   ; la X del jefe - 1
	ld (0fd69h),a		;b441   ; guarda la X del jefe
	ld a,(0fd6ah)		;b444   ; la Y del jefe
	ld hl,0b501h		;b447
	jr coloca_al_jefe		;b44a   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_a_la_izquierda_1:
	ld a,(0fd69h)		;b44c   ; la X del jefe
	dec a			;b44f   ; la X del jefe - 1
	dec a			;b450   ; la X del jefe - 1
	ld (0fd69h),a		;b451   ; guarda la X del jefe
	ld a,(0fd6ah)		;b454   ; la Y del jefe
	ld hl,0b501h		;b457
	jr coloca_al_jefe		;b45a   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_de_frente_a_la_derecha:		; Dos puntos
	ld a,(0fd69h)		;b45c   ; la X del jefe
	inc a			;b45f   ; la X del jefe + 1
	inc a			;b460   ; la X del jefe + 1
	ld (0fd69h),a		;b461   ; guarda la X del jefe
	ld hl,0b4f9h		;b464   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b467   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_de_frente_a_la_izquierda:		; Dos puntos
	ld a,(0fd69h)		;b469   ; la X del jefe
	dec a			;b46c   ; la X del jefe - 1
	dec a			;b46d   ; la X del jefe - 1
	ld (0fd69h),a		;b46e   ; guarda la X del jefe
	ld hl,0b4f9h		;b471   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b474   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_se_para:		; Quieto
	ld hl,0b4f9h		;b476   ; donde esta cada dibujo, y sus colores si los lleva
	jr coloca_al_jefe		;b479   ; sin pasar de la linea 120 ni pisar el decorado
el_jefe_corre_a_la_izquierda:		; Cuatro puntos
	ld a,(0fd69h)		;b47b   ; la X del jefe
	sub 004h		;b47e   ; la X del jefe - 4
	ld (0fd69h),a		;b480   ; guarda la X del jefe
	ld a,(0fd6ah)		;b483   ; la Y del jefe
	jr dibujo_corriendo		;b486   ; el mismo en los dos sentidos
el_jefe_corre_a_la_derecha:		; Cuatro puntos
	ld a,(0fd69h)		;b488   ; la X del jefe
	add a,004h		;b48b   ; la X del jefe + 4
	ld (0fd69h),a		;b48d   ; guarda la X del jefe
	ld a,(0fd6ah)		;b490   ; la Y del jefe
dibujo_corriendo:		; El mismo en los dos sentidos
	ld hl,0b50fh		;b493
	jp coloca_al_jefe		;b496   ; sin pasar de la linea 120 ni pisar el decorado
coloca_al_jefe:		; Sin pasar de la linea 120 ni pisar el decorado
	push hl			;b499   ; guarda HL: hace falta para otra cosa (la X del jefe)
	ld hl,(0fd69h)		;b49a   ; la X del jefe
	ld (09018h),hl		;b49d   ; guarda la X nueva
	ld a,078h		;b4a0   ; 0x78, para el limite de abajo
	ld (09b47h),a		;b4a2   ; guarda el limite de abajo
	call 09b38h		;b4a5   ; recorta X e Y
	call 09b7ch		;b4a8   ; prueba el sitio nuevo
	ld a,0a8h		;b4ab   ; 0xA8, para el limite de abajo
	ld (09b47h),a		;b4ad   ; guarda el limite de abajo
	ld hl,(09018h)		;b4b0   ; la X nueva
	ld (0fd69h),hl		;b4b3   ; guarda la X del jefe
	ld (0901ch),hl		;b4b6   ; guarda la X de lo que se pinta
	pop hl			;b4b9   ; HL otra vez: el paso del jefe
dibujo_del_jefe:		; De cuatro, el que toca
	dec hl			;b4ba   ; HL, al byte de antes de donde esta cada dibujo, y sus colores si los lleva
	dec hl			;b4bb   ; HL, al byte de antes de donde esta cada dibujo, y sus colores si los lleva
	ld a,(0fd6dh)		;b4bc   ; el paso del jefe
	inc a			;b4bf   ; el paso del jefe + 1
	and 003h		;b4c0   ; el paso del jefe: solo los bits de 3
	ld (0fd6dh),a		;b4c2   ; guarda el paso del jefe
	inc a			;b4c5   ; el paso del jefe + 1
dibujo_del_jefe_1:
	inc hl			;b4c6   ; HL al byte siguiente, para la proxima
	inc hl			;b4c7   ; HL al byte siguiente, que es el que toca
	dec a			;b4c8   ; el paso del jefe - 1
	jr nz,dibujo_del_jefe_1		;b4c9   ; no: atras, a 0xB4C6
	ld a,(hl)			;b4cb   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;b4cc   ; guarda el dibujo que toca
	inc hl			;b4cf   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b4d0   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;b4d1   ; guarda el dibujo que toca, byte alto
dibujo_del_jefe_2:
	call le_dan_al_jefe		;b4d4   ; parpadea cuatro imagenes
	ld b,004h		;b4d7
	ld c,020h		;b4d9
	jp 09d81h		;b4db   ; con mascara, en el bufer
le_dan_al_jefe:		; Parpadea cuatro imagenes; al acabar, un golpe menos. Si le dan antes, vuelve a empezar
	ld a,(0fd73h)		;b4de   ; lo que le queda de parpadear
	and a			;b4e1   ; es cero? (lo que le queda de parpadear)
	ret z			;b4e2   ; sale de le_dan_al_jefe si es cero: lo que le queda de parpadear
	dec a			;b4e3
	ld (0fd73h),a		;b4e4   ; guarda lo que le queda de parpadear
	call z,un_golpe_menos		;b4e7   ; con el quinto, muere
	rra			;b4ea   ; A: a la derecha: el bit 0 sale al acarreo
	ret nc			;b4eb   ; sale de le_dan_al_jefe si no hay acarreo: con el quinto, muere
	pop bc			;b4ec   ; saca BC, que se guardo antes de llegar aqui
	ret			;b4ed   ; fin de le_dan_al_jefe
un_golpe_menos:		; Con el quinto, muere
	ld a,(0fd75h)		;b4ee   ; los golpes que aguanta
	dec a			;b4f1   ; los golpes que aguanta - 1
	ld (0fd75h),a		;b4f2   ; guarda los golpes que aguanta
	jp z,0a075h		;b4f5   ; si: cuarenta imagenes, el cartel con sus tiros, la recompensa y la fase siguiente
	ret			;b4f8   ; fin de un_golpe_menos

; ----------------------------------------------------------------------
; DATOS dibujos_7: Donde esta cada dibujo, y sus colores si los lleva
;   0xb4f9..0xb519  (32 bytes)
DATA_dibujos_7:
	defb 065h,0f4h,025h,0f5h,0e5h,0f5h,025h,0f5h,0a5h,0f6h,065h,0f7h,025h,0f8h,065h,0f7h	; b4f9  e.%...%...e.%.e.
	defb 0e5h,0f8h,0a5h,0f9h,065h,0fah,0a5h,0f9h,025h,0fbh,0e5h,0fbh,0a5h,0fch,0e5h,0fbh	; b509  ....e...%.......

; ======================================================================
; CODIGO 0xb519..0xb554  (59 bytes)
; ======================================================================


balas_contra_el_jefe:		; Las doce, con su caja
	ld hl,(0fd69h)		;b519   ; la X del jefe
	ld e,h			;b51c   ; la X del jefe, byte alto, a E
	ld d,l			;b51d   ; la X del jefe, byte bajo, a D
	ld a,004h		;b51e
	add a,d			;b520   ; A + la X del jefe, byte bajo
	ld d,a			;b521
	ld a,008h		;b522
	add a,e			;b524   ; A + la X del jefe, byte alto
	ld e,a			;b525
	ld hl,09032h		;b526   ; las balas del protagonista
	ld b,00ch		;b529   ; 12 vueltas
balas_contra_el_jefe_1:
	push bc			;b52b   ; guarda BC mientras llama a jefe_alcanzado
	ld a,(hl)			;b52c   ; lee las balas del protagonista
	and a			;b52d   ; mira si A es cero
	jr z,balas_contra_el_jefe_2		;b52e   ; si: adelante, a 0xB546
	inc hl			;b530   ; HL al byte siguiente de las balas del protagonista
	ld b,(hl)			;b531   ; B, de las balas del protagonista
	inc hl			;b532   ; HL al byte siguiente de las balas del protagonista
	ld c,(hl)			;b533   ; C, de las balas del protagonista
	push hl			;b534   ; guarda HL mientras llama a jefe_alcanzado
	ld hl,00204h		;b535
	ld ix,01010h		;b538
	call 09575h		;b53c   ; A=1 si dos cajas se tocan
	and a			;b53f   ; es cero? (A=1 si dos cajas se tocan)
	call nz,jefe_alcanzado		;b540   ; empieza a parpadear
	pop hl			;b543   ; HL otra vez, como en 0xB534
	dec hl			;b544   ; HL, al byte de antes
	dec hl			;b545   ; HL, al byte de antes
balas_contra_el_jefe_2:
	ld de,00005h		;b546   ; 5: para sumarlo
	add hl,de			;b549   ; HL + 5: para sumarlo
	pop bc			;b54a   ; BC otra vez, como en 0xB52B
	djnz balas_contra_el_jefe_1		;b54b   ; repite desde 0xB52B, 12 vueltas
	ret			;b54d   ; fin de balas_contra_el_jefe
jefe_alcanzado:		; Empieza a parpadear
	ld a,005h		;b54e   ; 5, para lo que le queda de parpadear
	ld (0fd73h),a		;b550   ; guarda lo que le queda de parpadear
	ret			;b553   ; fin de jefe_alcanzado

; ----------------------------------------------------------------------
; DATOS resto_de_otro_uso: Lo que habia en la memoria al grabar la cinta
;   0xb554..0xb734  (480 bytes)
DATA_resto_de_otro_uso:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b554  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b564  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b574  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b584  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b594  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b5a4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b5b4  ................
	defb 0ffh,000h,0ffh,000h,0b8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b5c4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b5d4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b5e4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b5f4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b604  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b614  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b624  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b634  ................
	defb 000h,0ffh,000h,0ffh,047h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b644  ....G...........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b654  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b664  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b674  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b684  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b694  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b6a4  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; b6b4  ................
	defb 0ffh,000h,0ffh,000h,0b8h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b6c4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0e5h,05fh	; b6d4  ..............._
	defb 0e5h,05fh,0b1h,05fh,026h,060h,09ch,09fh,092h,0f3h,014h,05ch,0e5h,05fh,0e5h,05fh	; b6e4  ._._&`.....\._._
	defb 0b1h,05fh,026h,060h,05ch,00fh,09dh,00dh,001h,000h,03fh,001h,07fh,004h,0ech,0fbh	; b6f4  ._&`\.....?.....
	defb 0e1h,0fbh,05eh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b704  ..^.............
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; b714  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0bfh,000h,0ffh,000h,0bfh,000h,0ffh	; b724  ................

; ----------------------------------------------------------------------
; DATOS colores_del_cartel: Los del cartel grande, 20 casillas por 24 filas
;   0xb734..0xb914  (480 bytes)
DATA_colores_del_cartel:
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,051h,051h,051h,051h,0e1h,0e1h,0e1h,0e1h	; b734  ........QQQQ....
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,051h,051h,051h,0e1h,0e1h,051h	; b744  ..........QQQ..Q
	defb 051h,051h,051h,0e1h,051h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,051h,0b1h	; b754  QQQ.QQ........Q.
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,051h,051h,051h,051h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b764  ......QQQQ......
	defb 0e1h,051h,051h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0a1h,051h,051h,0e1h,0e1h,0e1h	; b774  .QQ........QQ...
	defb 0e1h,0e1h,0e1h,0e1h,051h,051h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b784  ....QQ..........
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,051h,051h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b794  ........QQ......
	defb 0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,051h,051h,0e1h,0b1h	; b7a4  ............QQ..
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b7b4  ................
	defb 051h,051h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7c4  QQ..............
	defb 0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7d4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0e1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b7e4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0b1h,0b1h,0e1h,0e1h,0b1h,0a1h,0a1h,0b1h,0b1h,0b1h	; b7f4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0a1h,0b1h,0b1h,0e1h,0e1h,0b1h,0b1h	; b804  ................
	defb 0a1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b814  ................
	defb 0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b824  ................
	defb 0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b834  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h	; b844  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b854  ................
	defb 0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h	; b864  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b874  ................
	defb 0a1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b884  ................
	defb 0b1h,0b1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0b1h,0b1h	; b894  ................
	defb 0b1h,0b1h,0b1h,0b1h,0a1h,0a1h,0b1h,0b1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h	; b8a4  ................
	defb 0e1h,0e1h,0f1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0a1h,0e1h,0e1h,0e1h,0e1h	; b8b4  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0f1h,0a1h,0a1h,0a1h,0a1h,0b1h,0b1h,0b1h,0f1h,0e1h	; b8c4  ................
	defb 0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,0e1h,091h,0f1h,0f1h,0b1h,0b1h,0b1h,0b1h,0b1h	; b8d4  ................
	defb 0b1h,0b1h,0f1h,0e1h,0e1h,0e1h,0e1h,0e1h,091h,091h,0e1h,0e1h,091h,0f1h,0f1h,0f1h	; b8e4  ................
	defb 0b1h,0b1h,0b1h,0b1h,0b1h,0b1h,0f1h,091h,091h,0e1h,091h,091h,091h,091h,091h,091h	; b8f4  ................
	defb 091h,0f1h,0f1h,0f1h,0f1h,0b1h,0b1h,0b1h,0f1h,0f1h,0f1h,091h,091h,091h,091h,091h	; b904  ................

; ----------------------------------------------------------------------
; DATOS retrato: El buscado de esta fase, 48 por 48 puntos
;   0xb914..0xba34  (288 bytes)
DATA_retrato:
	defb 000h,000h,003h,080h,000h,000h,000h,000h,00ch,060h,000h,000h,000h,000h,010h,01ch	; b914  .........`......
	defb 003h,000h,000h,000h,020h,003h,085h,000h,000h,000h,040h,000h,07ah,000h,000h,000h	; b924  .... .....@.z...
	defb 080h,000h,004h,000h,000h,001h,0bfh,000h,018h,000h,000h,002h,01fh,0c0h,020h,000h	; b934  .............. .
	defb 000h,002h,01fh,0f1h,0c0h,000h,000h,004h,01fh,0efh,0e0h,000h,000h,004h,01fh,0efh	; b944  ................
	defb 0e0h,000h,000h,004h,01fh,0efh,0f0h,000h,000h,004h,031h,0bbh,030h,000h,000h,004h	; b954  ..........1.0...
	defb 020h,07ch,010h,000h,000h,004h,06fh,0efh,0d0h,000h,000h,00ah,07fh,075h,0e3h,080h	; b964   |....o......u..
	defb 000h,03ch,07fh,0f7h,0e7h,0c0h,000h,077h,07fh,0fbh,0f6h,0c0h,000h,0ebh,07fh,0fbh	; b974  .<.....w........
	defb 0f5h,0c0h,000h,05bh,0ffh,0bbh,0edh,0c0h,000h,07dh,0ffh,07ah,0ebh,080h,000h,07bh	; b984  ...[.....}.z...{
	defb 0fah,0fah,05dh,080h,000h,07dh,0f6h,0f9h,05dh,080h,000h,03fh,0efh,01bh,0bbh,000h	; b994  ..]..}..]..?....
	defb 000h,03eh,0dfh,0ffh,0deh,000h,000h,01eh,0deh,018h,0ech,000h,000h,00ch,0b8h,03ch	; b9a4  .>.............<
	defb 028h,000h,000h,001h,0bfh,0ffh,0e0h,000h,000h,001h,0bfh,000h,000h,000h,000h,001h	; b9b4  (...............
	defb 0fch,07fh,0f8h,000h,000h,001h,0f9h,0ffh,0f8h,000h,000h,001h,0fbh,0ffh,0f8h,000h	; b9c4  ................
	defb 000h,001h,0dfh,0ffh,0f0h,000h,000h,000h,0dfh,0ffh,0f0h,000h,000h,000h,06fh,0ffh	; b9d4  ..............o.
	defb 0f0h,000h,000h,000h,06fh,0ffh,0f0h,000h,000h,000h,02fh,0f9h,0f0h,000h,000h,000h	; b9e4  ....o...../.....
	defb 00eh,006h,070h,000h,000h,000h,001h,0ffh,080h,000h,000h,000h,0cfh,0ffh,000h,000h	; b9f4  ..p.............
	defb 000h,000h,0dfh,0f7h,000h,000h,000h,000h,0dfh,0f7h,000h,000h,000h,000h,0dfh,0ceh	; ba04  ................
	defb 0c0h,000h,000h,001h,0dfh,0feh,0c0h,001h,018h,001h,0efh,0feh,0d8h,00bh,03ch,00dh	; ba14  ..............<.
	defb 0e7h,0feh,0dch,03fh,07fh,03bh,0fbh,0f9h,0ddh,0ffh,0fdh,0fbh,0f4h,007h,0beh,0fbh	; ba24  ...?.;..........

; ----------------------------------------------------------------------
; DATOS losetas: Sesenta y cuatro, de 32 por 32 puntos
;   0xba34..0xda34  (8192 bytes)
DATA_losetas:
	defb 095h,0bfh,0fdh,069h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,005h,080h,001h,060h	; ba34  ...i...o...o...`
	defb 075h,0bfh,0fdh,06eh,005h,080h,001h,060h,005h,082h,005h,060h,085h,090h,021h,062h	; ba44  u..n...`...`..!b
	defb 015h,080h,001h,068h,005h,084h,009h,060h,005h,080h,081h,062h,025h,0a0h,021h,060h	; ba54  ...h...`...b%.!`
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; ba64  ...`...o...o...m
	defb 095h,0bfh,0fdh,069h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,005h,080h,001h,060h	; ba74  ...i...o...o...`
	defb 075h,0bfh,0fdh,06eh,005h,080h,001h,060h,005h,0a0h,091h,064h,095h,082h,005h,060h	; ba84  u..n...`...d...`
	defb 005h,080h,001h,060h,015h,084h,021h,069h,005h,0a0h,001h,060h,045h,081h,009h,064h	; ba94  ...`..!i...`E..d
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; baa4  ...`...o...o...m
	defb 09dh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh	; bab4  ............?...
	defb 0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac4  ................
	defb 0ffh,0f8h,001h,0ffh,0ffh,0c7h,0feh,03fh,0feh,03fh,0bfh,0c7h,0f9h,0edh,0b6h,0f9h	; bad4  .......?.?......
	defb 0f7h,0efh,0beh,0feh,0edh,06fh,0beh,0d7h,0edh,0efh,0beh,0f7h,0edh,0efh,0beh,0f7h	; bae4  .....o..........
	defb 0adh,0efh,0feh,0f7h,0edh,0eeh,002h,0f7h,0edh,0eeh,0f2h,0f7h,06dh,0ech,0fah,0f7h	; baf4  ............m...
	defb 08dh,0ech,0fah,0f7h,0adh,0ech,002h,0f7h,0adh,0edh,0feh,0f7h,0adh,0ech,006h,0f7h	; bb04  ................
	defb 06dh,0efh,0feh,0f7h,06dh,0efh,0beh,0f7h,06dh,0efh,0beh,0f7h,0edh,0edh,0b6h,0f7h	; bb14  m...m...m.......
	defb 0edh,0efh,0beh,0f7h,0edh,06fh,0beh,0d7h,0cdh,0edh,0b6h,0f7h,0cdh,0efh,0beh,0f7h	; bb24  .....o..........
	defb 0cdh,0efh,0beh,0f7h,0cdh,06fh,0feh,0d7h,0cdh,0fch,003h,0f7h,0cdh,0e3h,0fch,077h	; bb34  .....o.........w
	defb 0cfh,000h,000h,00fh,0dch,0ffh,0ffh,0f7h,0d0h,000h,000h,008h,0fbh,0ffh,0ffh,0fbh	; bb44  ................
	defb 0f3h,0ffh,0ffh,0f3h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb54  ................
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; bb64  ................
	defb 0a0h,000h,000h,001h,0efh,0ffh,0ffh,0f9h,0cfh,0ffh,0ffh,0f5h,04fh,0ffh,0ffh,0edh	; bb74  ............O...
	defb 08fh,0ffh,0ffh,0edh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh	; bb84  ................
	defb 0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh	; bb94  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh	; bba4  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh	; bbb4  ................
	defb 0afh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh,0a0h,000h,000h,001h,0a7h,0ffh,0ffh,0f9h	; bbc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; bbd4  ................
	defb 03fh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; bbe4  ?...............
	defb 0a0h,002h,032h,001h,0efh,0fch,046h,0f9h,0efh,0c6h,0b2h,035h,06fh,013h,03bh,0edh	; bbf4  ..2...F....5o.;.
	defb 08eh,0e6h,0feh,03dh,0afh,0deh,033h,0bdh,0afh,0c9h,0cbh,0c5h,0afh,07fh,0dfh,035h	; bc04  ...=..3........5
	defb 0afh,0e6h,071h,0fdh,0afh,08ch,093h,02dh,0aeh,0f3h,0dfh,09dh,0afh,0afh,0fch,0e5h	; bc14  ..q....-........
	defb 0afh,088h,0cdh,085h,0afh,0ffh,007h,065h,0aeh,066h,07eh,095h,0afh,0c7h,0e7h,0ddh	; bc24  .......e.f~.....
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
	defb 095h,0bfh,0fdh,069h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,005h,080h,001h,060h	; bd34  ...i...o...o...`
	defb 075h,0bfh,0fdh,06eh,005h,080h,001h,060h,015h,090h,009h,060h,005h,080h,081h,064h	; bd44  u..n...`...`...d
	defb 045h,080h,001h,060h,005h,088h,021h,060h,015h,080h,009h,062h,045h,0a1h,001h,068h	; bd54  E..`..!`...bE..h
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; bd64  ...`...o...o...m
	defb 095h,0bfh,0fdh,069h,0e5h,0bfh,0f9h,06fh,0e9h,0bfh,0fah,06fh,00bh,080h,002h,0e0h	; bd74  ...i...o...o....
	defb 06bh,0bfh,0fah,0eeh,00bh,080h,002h,0e0h,02bh,080h,082h,0e0h,00bh,088h,00ah,0e4h	; bd84  k.......+.......
	defb 053h,080h,002h,0e0h,017h,0a1h,012h,0e2h,017h,084h,004h,0e8h,067h,080h,085h,0e1h	; bd94  S...........g...
	defb 06fh,080h,005h,0e0h,0cdh,0bfh,0e9h,0efh,0ddh,0bfh,0ebh,0efh,09dh,0bfh,0cbh,06dh	; bda4  o..............m
	defb 0cdh,06fh,0beh,0d7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h	; bdb4  .o..............
	defb 0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0edh,0efh,0beh,0f7h,0edh,0efh,0beh,0f7h	; bdc4  ................
	defb 0edh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h	; bdd4  ................
	defb 0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0edh,0b6h,0f7h,0cdh,0efh,0beh,0f7h	; bde4  ................
	defb 0cdh,06fh,0beh,0d7h,0edh,0edh,0b6h,0f7h,0edh,0efh,0beh,0f7h,0edh,06fh,0beh,0d7h	; bdf4  .o...........o..
	defb 0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h	; be04  ................
	defb 0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h,0cdh,0efh,0beh,0f7h	; be14  ................
	defb 0edh,0efh,0beh,0f7h,0edh,0efh,0beh,0f7h,0edh,0efh,0beh,0f7h,0cdh,0edh,0b6h,0f7h	; be24  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh	; be34  ................
	defb 0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh	; be44  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh	; be54  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh	; be64  ................
	defb 0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh	; be74  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh	; be84  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh	; be94  ................
	defb 0afh,080h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,080h,000h,01dh	; bea4  ................
	defb 0afh,0ffh,03eh,07dh,0afh,0a4h,068h,0cdh,0afh,0c3h,0cfh,0bdh,0afh,0fbh,067h,03dh	; beb4  ..>}..h.......g=
	defb 0afh,0ffh,0bfh,0edh,0afh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh	; bec4  ................
	defb 0a0h,000h,000h,001h,0a7h,0ffh,0ffh,0fbh,0a0h,000h,000h,00bh,08eh,049h,024h,0bbh	; bed4  .............I$.
	defb 0e6h,000h,000h,036h,0dfh,0ffh,0ffh,0f7h,0fch,000h,000h,07fh,0bfh,0ffh,0ffh,0ffh	; bee4  ...6............
	defb 0a0h,000h,000h,001h,0efh,0ffh,0ffh,0fdh,0ebh,0deh,0deh,0f5h,06fh,0ffh,0ffh,0fdh	; bef4  ............o...
	defb 08eh,000h,000h,01dh,0aeh,0ffh,0ffh,0ddh,0aeh,0ffh,0ffh,0ddh,0aah,0ffh,0ffh,0d5h	; bf04  ................
	defb 0aeh,0ffh,0ffh,0ddh,0aeh,0ffh,0ffh,0ddh,0aeh,0ffh,0ffh,0ddh,0aeh,000h,000h,01dh	; bf14  ................
	defb 0afh,0ffh,0ffh,0fdh,0abh,0deh,0deh,0f5h,0afh,0ffh,0ffh,0fdh,0a0h,000h,000h,001h	; bf24  ................
	defb 001h,0bfh,0f9h,000h,040h,0ffh,0feh,000h,001h,0ffh,0fch,020h,00bh,0ffh,0ech,000h	; bf34  ....@...... ....
	defb 001h,0ffh,074h,000h,003h,0ffh,042h,000h,020h,0ffh,0e0h,008h,003h,0ffh,080h,000h	; bf44  ..t...B. .......
	defb 001h,0ffh,0e1h,010h,040h,0ffh,070h,000h,001h,0ffh,0c0h,000h,00bh,0ffh,0c8h,000h	; bf54  ....@.p.........
	defb 007h,0ffh,0b0h,000h,002h,0ffh,0e2h,000h,009h,0ffh,0f8h,000h,000h,0ffh,0feh,001h	; bf64  ................
	defb 001h,03fh,0ffh,001h,080h,05eh,0fdh,040h,000h,003h,0ffh,000h,008h,009h,0ffh,088h	; bf74  .?...^.@........
	defb 000h,003h,0ffh,0c0h,002h,003h,0ffh,002h,020h,024h,0feh,0a0h,000h,003h,0ffh,0e0h	; bf84  ........ $......
	defb 001h,003h,0ffh,081h,000h,04fh,0ffh,0c0h,000h,027h,0ffh,080h,008h,07bh,0ffh,088h	; bf94  .....O...'...{..
	defb 000h,09fh,0ffh,000h,002h,027h,0fch,002h,021h,0bfh,0ffh,020h,000h,0ffh,0ffh,000h	; bfa4  .....'..!.. ....
	defb 001h,003h,0ffh,0e1h,000h,046h,0ffh,040h,000h,00fh,0ffh,0e0h,040h,00bh,0ffh,0c8h	; bfb4  .....F.@....@...
	defb 000h,001h,0ffh,050h,002h,007h,0ffh,0a2h,000h,023h,0ffh,0a8h,000h,006h,0ffh,080h	; bfc4  ...P.....#......
	defb 000h,00fh,0ffh,0d1h,000h,047h,0ffh,068h,000h,000h,0ffh,0f0h,010h,009h,0ffh,0e8h	; bfd4  .....G.h........
	defb 000h,000h,0ffh,0feh,000h,003h,0ffh,0fah,000h,02fh,0ffh,0f0h,000h,005h,0ffh,0dah	; bfe4  ........./......
	defb 001h,001h,0ffh,0ffh,000h,042h,05fh,0ffh,000h,000h,0ffh,0feh,000h,008h,08fh,0ffh	; bff4  .....B_.........
	defb 000h,000h,037h,0fdh,002h,002h,0afh,0fdh,000h,020h,07fh,0feh,000h,000h,0ffh,0ffh	; c004  ..7...... ......
	defb 000h,003h,0ffh,0ddh,000h,041h,0ffh,078h,040h,002h,0ffh,0f0h,000h,009h,0ffh,0c8h	; c014  .....A.x@.......
	defb 000h,000h,0ffh,0e0h,002h,003h,0ffh,0c2h,000h,02dh,0ffh,060h,000h,007h,0ffh,0c0h	; c024  .........-.`....
	defb 0bdh,0bfh,0d3h,069h,035h,0bfh,097h,06fh,075h,0bfh,0a7h,06fh,0e5h,0bch,02fh,060h	; c034  ...i5..ou..o../`
	defb 0d5h,0bfh,04dh,06eh,085h,0beh,05dh,060h,005h,0beh,099h,062h,005h,0bch,0b9h,068h	; c044  ..Mn..]`...b...h
	defb 025h,0bdh,031h,060h,005h,099h,075h,064h,005h,082h,065h,060h,025h,084h,0edh,061h	; c054  %.1`..ud..e`%..a
	defb 005h,089h,0cdh,060h,0f5h,093h,09dh,06fh,0f5h,097h,03dh,06fh,0b5h,0a6h,07dh,06dh	; c064  ...`...o..=o..}m
	defb 0d5h,0ceh,0fdh,069h,0f5h,09ch,0fdh,06fh,0f5h,039h,0fdh,06fh,0f5h,070h,001h,060h	; c074  ...i...o.9.o.p.`
	defb 0f4h,067h,0fdh,06eh,0e4h,0e0h,001h,060h,0c9h,0c8h,085h,060h,0d1h,080h,001h,068h	; c084  .g.n...`...`...h
	defb 015h,0b4h,011h,060h,025h,0a0h,041h,060h,04dh,0a0h,001h,062h,09dh,081h,009h,068h	; c094  ...`%.A`M..b...h
	defb 03dh,080h,001h,060h,075h,0bfh,0fdh,06fh,065h,0bfh,0fdh,06fh,0e5h,0bfh,0fdh,06dh	; c0a4  =..`u..oe..o...m
	defb 0cdh,0efh,0beh,0f7h,0cdh,06fh,0feh,0d7h,0cdh,0fch,003h,0f7h,0cdh,0e3h,0fch,077h	; c0b4  .....o.........w
	defb 0cfh,000h,000h,00fh,0dch,0ffh,0ffh,0f7h,0d0h,000h,000h,008h,0fbh,0ffh,0ffh,0fbh	; c0c4  ................
	defb 0f8h,078h,001h,0e3h,0f7h,0c7h,0feh,03fh,0f6h,03fh,0bfh,0c7h,0f9h,0edh,0b6h,0f9h	; c0d4  .x.....?.?......
	defb 077h,0efh,0beh,0feh,0edh,06fh,0beh,0d7h,0edh,0efh,0beh,0f7h,0adh,0efh,0beh,0f7h	; c0e4  w....o..........
	defb 0adh,0efh,0feh,0f7h,0edh,0eeh,002h,0f7h,0edh,0eeh,0f2h,0f7h,06dh,0ech,0fah,0f7h	; c0f4  ............m...
	defb 08dh,0ech,0fah,0f7h,0adh,0ech,002h,0f7h,0adh,0edh,0feh,0f7h,0adh,0ech,006h,0f7h	; c104  ................
	defb 06dh,0efh,0feh,0f7h,06dh,0efh,0beh,0f7h,06dh,0efh,0beh,0f7h,0edh,0edh,0b6h,0f7h	; c114  m...m...m.......
	defb 0edh,0efh,0beh,0f7h,0edh,06fh,0beh,0d7h,0cdh,0edh,0b6h,0f7h,0cdh,0efh,0beh,0f7h	; c124  .....o..........
	defb 0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh	; c134  ................
	defb 0afh,0ffh,0ffh,0fdh,0afh,0ffh,0ffh,0fdh,0a0h,000h,000h,001h,0a7h,0ffh,0ffh,0f9h	; c144  ................
	defb 0a0h,000h,000h,001h,0a7h,0ffh,0ffh,0fbh,0a0h,002h,000h,0bbh,08fh,0ffh,0ffh,0fbh	; c154  ................
	defb 087h,0ffh,0ffh,0f6h,0dfh,0ffh,0ffh,0f7h,0ffh,0ffh,0ffh,0ffh,0bfh,0ffh,0ffh,0ffh	; c164  ................
	defb 0a0h,000h,000h,001h,0efh,0ffh,0ffh,0f9h,0efh,0ffh,0ffh,0f5h,06fh,0ffh,0ffh,0edh	; c174  ............o...
	defb 08fh,0ffh,0ffh,0edh,0afh,0c0h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh	; c184  ................
	defb 0afh,0c0h,000h,01dh,0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,0c0h,000h,01dh	; c194  ................
	defb 0afh,0ffh,0ffh,0ddh,0afh,0ffh,0ffh,0ddh,0afh,0c0h,000h,01dh,0afh,0ffh,0ffh,0ddh	; c1a4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0e7h,000h,000h,01bh,0f6h,03fh,0ffh,093h	; c1b4  .............?..
	defb 0e6h,07fh,0ffh,0b7h,0efh,083h,0f8h,07fh,0ech,07fh,07fh,0c7h,0fbh,0cbh,07ah,07bh	; c1c4  ..............z{
	defb 0c4h,08bh,07ah,025h,0b8h,08bh,07ah,027h,0a8h,08bh,07ah,027h,088h,08bh,07ah,027h	; c1d4  ..z%..z'..z'..z'
	defb 0b8h,08bh,07ah,025h,088h,08bh,0feh,025h,0a8h,0bch,007h,0e5h,0a9h,0c3h,0f8h,07dh	; c1e4  ..z%...%.......}
	defb 0aah,00bh,07fh,08dh,0bch,089h,043h,0f7h,0c8h,08ah,07dh,0e7h,0f8h,008h,0feh,0c5h	; c1f4  ......C...}.....
	defb 0f8h,088h,0feh,0e5h,0e8h,088h,07dh,0a7h,0e8h,088h,083h,0a7h,0f8h,08ah,07fh,027h	; c204  ......}........'
	defb 0f8h,08ah,002h,027h,0e8h,08bh,07ah,027h,0e8h,08bh,07ah,027h,0e8h,08bh,07ah,027h	; c214  ...'..z'..z'..z'
	defb 0e8h,08bh,07ah,027h,0e8h,08bh,0feh,027h,0e8h,0bch,007h,0e7h,0f9h,0c3h,078h,07fh	; c224  ..z'...'......x.
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; c234  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; c244  ................
	defb 000h,000h,010h,000h,081h,001h,000h,000h,0e0h,040h,000h,000h,080h,000h,000h,040h	; c254  .........@.....@
	defb 0eah,000h,000h,000h,0fch,000h,000h,000h,0beh,082h,010h,002h,0f7h,0a0h,001h,000h	; c264  ................
	defb 0ffh,0c0h,000h,000h,0ffh,0b5h,001h,000h,0ffh,0f7h,000h,020h,0ffh,0afh,000h,000h	; c274  ........... ....
	defb 0ffh,0feh,008h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,080h,008h,0ffh,0eeh,0a0h,000h	; c284  ................
	defb 07fh,0ffh,080h,010h,07bh,0ffh,0e1h,000h,04fh,0ffh,0c0h,000h,01fh,0ffh,0e0h,000h	; c294  ....{...O.......
	defb 00ah,0ffh,078h,000h,001h,0ffh,0f8h,004h,002h,0ffh,0eeh,000h,020h,0ffh,0fch,001h	; c2a4  ..x......... ...
	defb 001h,007h,0ffh,089h,000h,042h,0ffh,0d0h,000h,001h,0ffh,0c2h,008h,00ah,0ffh,0e8h	; c2b4  .....B..........
	defb 000h,003h,0ffh,0d8h,000h,003h,0ffh,0fah,000h,027h,0ffh,0fch,000h,006h,0ffh,0eeh	; c2c4  .........'......
	defb 001h,001h,0ffh,0ffh,000h,042h,0ffh,0ffh,000h,000h,0bfh,0ffh,000h,009h,0ffh,0ffh	; c2d4  .....B..........
	defb 008h,000h,07dh,0ffh,000h,002h,02fh,0ffh,000h,020h,037h,0ffh,000h,000h,008h,0ffh	; c2e4  ..}.../.. 7.....
	defb 000h,000h,017h,077h,000h,000h,043h,0feh,020h,000h,004h,09fh,000h,000h,008h,03fh	; c2f4  ...w..C. ......?
	defb 000h,008h,000h,039h,000h,000h,002h,003h,008h,000h,020h,022h,000h,000h,000h,000h	; c304  ...9...... "....
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h,040h,000h,000h	; c314  .......... ..@..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,002h,008h,000h,001h,000h,000h,000h	; c324  ................
	defb 000h,080h,002h,001h,020h,019h,000h,011h,004h,008h,010h,082h,000h,000h,000h,004h	; c334  .... ...........
	defb 000h,000h,004h,049h,040h,081h,00eh,013h,008h,000h,01fh,027h,000h,000h,032h,04eh	; c344  ...I@......'..2N
	defb 000h,010h,076h,09dh,00eh,000h,03ch,0b8h,046h,008h,059h,032h,000h,000h,022h,070h	; c354  ..v...<.F.Y2.."p
	defb 000h,000h,004h,0e4h,001h,001h,009h,0ceh,000h,000h,013h,09fh,010h,004h,017h,03fh	; c364  ...............?
	defb 000h,040h,026h,07fh,000h,000h,04eh,0bfh,004h,004h,09ch,05fh,000h,0c1h,038h,02fh	; c374  .@&...N...._..8/
	defb 041h,0f1h,070h,017h,001h,0b2h,064h,04bh,003h,034h,0e0h,005h,013h,0e5h,0c2h,002h	; c384  A.p...dK.4......
	defb 001h,0e9h,080h,021h,022h,0cbh,0b0h,004h,001h,013h,03ch,040h,000h,097h,07eh,000h	; c394  ...!".....<@..~.
	defb 000h,026h,07fh,089h,042h,02eh,0ffh,0c1h,000h,04ch,0ffh,0f2h,010h,05dh,07fh,0e4h	; c3a4  .&..B....L...]..
	defb 095h,0ffh,0ffh,069h,0f5h,0ffh,0ffh,06fh,0f5h,0ffh,0ffh,06fh,005h,0ffh,0ffh,060h	; c3b4  ...i...o...o...`
	defb 075h,0ffh,0ffh,06eh,005h,0ffh,0ffh,060h,004h,0ffh,0ffh,068h,021h,0ffh,0ffh,080h	; c3c4  u..n...`...h!...
	defb 003h,003h,0c0h,0c4h,046h,0f9h,09fh,060h,015h,0fdh,0bfh,0a1h,005h,0fdh,0bfh,0a8h	; c3d4  ....F..`........
	defb 0e2h,001h,080h,047h,0efh,077h,0eeh,0f7h,0efh,000h,000h,0f7h,0abh,0ffh,0ffh,0d5h	; c3e4  ...G.w..........
	defb 0ebh,09ch,0e7h,0d7h,0efh,0b9h,0cfh,0f7h,0efh,0f3h,09dh,0f7h,0e3h,0e7h,039h,0c7h	; c3f4  ..............9.
	defb 0ebh,0ceh,071h,0d7h,0ebh,0ffh,0ffh,0d7h,0ebh,000h,000h,0d7h,0ebh,000h,000h,0d7h	; c404  ..q.............
	defb 0e9h,0ffh,0ffh,097h,0e8h,0ffh,0ffh,017h,0eah,0ffh,0ffh,017h,0e0h,0ffh,0ffh,007h	; c414  ................
	defb 0efh,0ffh,0ffh,0f7h,0ebh,0ffh,0ffh,0d7h,0abh,0ffh,0ffh,0d5h,0efh,0ffh,0ffh,0f7h	; c424  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,000h	; c434  ................
	defb 000h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c444  ................
	defb 000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c454  ................
	defb 000h,004h,000h,000h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c464  .... ...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h	; c474  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,000h,000h,000h	; c484  ................
	defb 000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c494  ................
	defb 000h,000h,000h,004h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h	; c4a4  ................
	defb 0cah,00bh,07ah,00fh,08ch,08bh,07ah,025h,0b8h,08bh,07ah,025h,0c8h,08bh,07ah,025h	; c4b4  ..z...z%..z%..z%
	defb 0f8h,08bh,07ah,025h,0c8h,08bh,07fh,0a7h,0b8h,08bh,07fh,0e5h,0b8h,08bh,0ffh,0f5h	; c4c4  ..z%............
	defb 0c8h,08bh,0ffh,0f7h,0c8h,08bh,007h,0f7h,0c8h,088h,071h,0f7h,0c8h,089h,0fch,0f5h	; c4d4  ..........q.....
	defb 0f8h,08bh,0feh,0e5h,0c8h,083h,0feh,0e7h,088h,083h,0feh,0e5h,0a8h,081h,0fch,0e5h	; c4e4  ................
	defb 0a8h,004h,071h,0c5h,0a8h,083h,007h,0a5h,0a8h,080h,0feh,025h,088h,00ah,006h,005h	; c4f4  ..q........%....
	defb 0c8h,08bh,07ah,027h,0f8h,08bh,07ah,027h,088h,0bfh,0ffh,027h,0e9h,0fch,01fh,0e7h	; c504  ..z'..z'...'....
	defb 097h,0e3h,0e7h,0c9h,0f5h,09fh,0f9h,05fh,0f5h,0a3h,0c5h,06fh,005h,080h,001h,061h	; c514  ......._...o...a
	defb 07fh,0ffh,0ffh,0fdh,019h,026h,0dbh,071h,0edh,026h,0dbh,06fh,0f7h,026h,0dbh,0dfh	; c524  .....&.q.&.o.&..
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; c534  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; c544  ..........@.....
	defb 000h,008h,000h,000h,000h,000h,080h,081h,000h,000h,002h,007h,002h,000h,000h,001h	; c554  ................
	defb 000h,000h,000h,057h,000h,000h,000h,03fh,040h,008h,041h,07dh,000h,080h,005h,0efh	; c564  ...W...?@.A}....
	defb 000h,000h,003h,0ffh,000h,080h,0adh,0ffh,004h,000h,0efh,0ffh,000h,000h,0f5h,0ffh	; c574  ................
	defb 000h,010h,07fh,0ffh,000h,000h,0ffh,0ffh,010h,001h,0ffh,0ffh,000h,005h,077h,0ffh	; c584  ..............w.
	defb 008h,001h,0ffh,0feh,000h,087h,0ffh,0deh,000h,003h,0ffh,0f2h,000h,007h,0ffh,0f8h	; c594  ................
	defb 000h,01eh,0ffh,050h,020h,01fh,0ffh,080h,000h,077h,0ffh,040h,080h,03fh,0ffh,004h	; c5a4  ...P ....w.@.?..
	defb 091h,0ffh,0e0h,080h,00bh,0ffh,042h,000h,043h,0ffh,080h,000h,017h,0ffh,050h,010h	; c5b4  ......B.C.....P.
	defb 01bh,0ffh,0c0h,000h,05fh,0ffh,0c0h,000h,03fh,0ffh,0e4h,000h,077h,0ffh,060h,000h	; c5c4  ...._...?...w.`.
	defb 0ffh,0ffh,080h,080h,0ffh,0ffh,042h,000h,0ffh,0fdh,000h,000h,0ffh,0ffh,090h,000h	; c5d4  ......B.........
	defb 0ffh,0beh,000h,010h,0ffh,0f4h,040h,000h,0ffh,0ech,004h,000h,0ffh,010h,000h,000h	; c5e4  ......@.........
	defb 0eeh,0e8h,000h,000h,07fh,0c2h,000h,000h,0f9h,020h,000h,004h,0fch,010h,000h,000h	; c5f4  ......... ......
	defb 09ch,000h,010h,000h,0c0h,040h,000h,000h,044h,004h,000h,010h,000h,000h,000h,000h	; c604  .....@..D.......
	defb 000h,000h,000h,008h,000h,000h,000h,000h,000h,004h,000h,000h,000h,000h,002h,000h	; c614  ................
	defb 010h,000h,000h,000h,000h,000h,000h,000h,000h,010h,040h,000h,000h,000h,000h,080h	; c624  ..........@.....
	defb 000h,058h,09fh,0e9h,000h,098h,06fh,0cbh,004h,0b8h,013h,0d3h,040h,0b1h,00dh,097h	; c634  .X....o.....@...
	defb 001h,030h,002h,026h,009h,072h,021h,0aeh,001h,060h,000h,02ch,011h,061h,002h,04dh	; c644  .0.&.r!..`.,.a.M
	defb 002h,060h,000h,05dh,03ah,0e0h,010h,058h,03ah,0c1h,000h,058h,06ah,0d8h,004h,098h	; c654  .`.]:..X:..Xj...
	defb 04ah,0dfh,0c0h,0b8h,07ah,0dfh,0fch,0b3h,072h,0dfh,0feh,0b7h,034h,0dfh,0fch,0b7h	; c664  J...z...r...4...
	defb 045h,0dfh,0fdh,037h,035h,09fh,0fdh,077h,005h,0a1h,0fdh,067h,005h,09eh,01dh,06ah	; c674  E..75..w...g...j
	defb 025h,081h,0e1h,06eh,005h,080h,01dh,06eh,005h,088h,001h,060h,045h,080h,089h,06ch	; c684  %..n...n...`E..l
	defb 005h,0a0h,001h,060h,005h,080h,021h,060h,005h,084h,001h,060h,015h,080h,011h,060h	; c694  ...`..!`...`...`
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; c6a4  ...`...o...o...m
	defb 000h,000h,002h,010h,000h,000h,000h,000h,080h,080h,000h,000h,008h,008h,040h,0c0h	; c6b4  ..............@.
	defb 000h,000h,000h,0c2h,000h,000h,000h,080h,04ch,040h,000h,000h,00ch,000h,000h,000h	; c6c4  ........L@......
	defb 004h,002h,002h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,040h,000h	; c6d4  .............@@.
	defb 000h,002h,000h,002h,000h,003h,000h,080h,040h,000h,000h,000h,002h,000h,000h,000h	; c6e4  ........@.......
	defb 000h,002h,010h,010h,000h,000h,000h,000h,080h,000h,000h,000h,008h,040h,000h,000h	; c6f4  .............@..
	defb 000h,000h,002h,002h,000h,018h,080h,080h,040h,038h,000h,000h,002h,000h,000h,000h	; c704  ........@8......
	defb 000h,002h,010h,000h,000h,000h,000h,060h,080h,000h,000h,0a0h,008h,040h,000h,008h	; c714  .......`.....@..
	defb 000h,000h,002h,000h,000h,000h,080h,000h,041h,000h,000h,040h,000h,000h,000h,000h	; c724  ........A..@....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,002h,002h,00ch,008h,040h,010h	; c734  ........ .....@.
	defb 01eh,000h,000h,000h,01eh,000h,000h,000h,008h,000h,004h,000h,000h,000h,000h,0c0h	; c744  ................
	defb 000h,000h,000h,0e0h,000h,000h,080h,004h,000h,046h,000h,000h,040h,00fh,084h,000h	; c754  .........F..@...
	defb 000h,00fh,0c0h,000h,001h,00fh,0c0h,000h,000h,003h,0c0h,044h,000h,000h,000h,000h	; c764  ...........D....
	defb 008h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,008h,000h,008h,000h,000h	; c774  ................
	defb 000h,000h,010h,000h,000h,000h,000h,080h,026h,040h,000h,002h,007h,000h,000h,000h	; c784  ........&@......
	defb 003h,002h,030h,010h,000h,000h,078h,000h,000h,000h,07eh,000h,000h,040h,008h,000h	; c794  ..0...x...~..@..
	defb 040h,000h,000h,002h,008h,000h,000h,080h,000h,000h,080h,000h,000h,000h,000h,000h	; c7a4  @...............
	defb 0fbh,026h,0dbh,0bfh,0fdh,0a6h,0dbh,07fh,0feh,0e6h,0deh,0ffh,07fh,066h,0ddh,0ffh	; c7b4  .&...........f..
	defb 0ffh,0b6h,0dbh,0ffh,0ffh,0deh,0f7h,0ffh,0ffh,0eeh,0efh,0ffh,0ffh,0f6h,0dfh,0ffh	; c7c4  ................
	defb 0ffh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fdh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; c7d4  ................
	defb 01dh,0ffh,0ffh,0feh,0fdh,0ffh,0ffh,0ffh,0f7h,0bfh,0ffh,07fh,0b7h,0bfh,0fdh,06dh	; c7e4  ...............m
	defb 095h,0bfh,0fdh,069h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,005h,080h,001h,060h	; c7f4  ...i...o...o...`
	defb 075h,0bfh,0fdh,06eh,005h,080h,001h,060h,005h,0a0h,091h,064h,095h,082h,005h,060h	; c804  u..n...`...d...`
	defb 005h,080h,001h,060h,015h,084h,021h,069h,005h,0a0h,001h,060h,045h,081h,009h,064h	; c814  ...`..!i...`E..d
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; c824  ...`...o...o...m
	defb 095h,0bfh,0fdh,069h,0f5h,0bfh,0fdh,06dh,0f5h,0bfh,0fdh,06ah,005h,080h,001h,064h	; c834  ...i...m...j...d
	defb 075h,0bfh,0fdh,069h,005h,080h,00dh,073h,005h,080h,01dh,067h,005h,080h,031h,04eh	; c844  u..i...s...g..1N
	defb 005h,090h,075h,01dh,005h,080h,03dh,038h,045h,088h,059h,032h,005h,080h,022h,070h	; c854  ..u...=8E.Y2.."p
	defb 005h,080h,004h,064h,0f5h,0bfh,0e9h,06eh,0f5h,0bfh,0d3h,07fh,0b5h,0bfh,0d7h,07fh	; c864  ...d...n........
	defb 095h,0bfh,0a7h,07fh,0f5h,0bfh,04fh,07fh,0f5h,0beh,09dh,07fh,005h,0c1h,039h,06fh	; c874  ......O.......9o
	defb 075h,0fdh,075h,077h,005h,0b2h,061h,06bh,005h,0b4h,0e1h,065h,015h,0e5h,0c3h,062h	; c884  u.uw..ak...e...b
	defb 005h,0e9h,081h,061h,025h,0cbh,0b1h,064h,005h,093h,03dh,060h,005h,097h,07dh,060h	; c894  ...a%..d..=`..}`
	defb 005h,0a6h,07dh,061h,0f5h,0aeh,0fdh,06dh,0f5h,0cch,0fdh,07ah,0b5h,0ddh,0fdh,064h	; c8a4  ..}a...m...z...d
	defb 095h,0d9h,0fdh,069h,0f5h,09bh,0fdh,06bh,0f5h,0bbh,0fdh,073h,005h,0b0h,00dh,077h	; c8b4  ...i...k...s...w
	defb 075h,037h,0f1h,066h,005h,070h,00dh,06eh,005h,060h,001h,06ch,015h,061h,001h,04dh	; c8c4  u7.f.p.n.`.l.a.M
	defb 005h,060h,001h,05dh,035h,0e0h,011h,058h,035h,0c1h,001h,058h,075h,0d8h,005h,058h	; c8d4  .`.]5..X5..Xu..X
	defb 075h,0dfh,0c1h,078h,0f5h,0dfh,0fdh,073h,0f5h,0dfh,0fdh,077h,0b5h,0dfh,0fdh,077h	; c8e4  u..x...s...w...w
	defb 095h,0dfh,0fdh,077h,0f5h,09fh,0fdh,077h,0f5h,0bfh,0fdh,067h,005h,080h,01dh,06ah	; c8f4  ...w...w...g...j
	defb 075h,0bfh,0e1h,06eh,005h,080h,01dh,06eh,005h,088h,001h,060h,045h,080h,089h,06ch	; c904  u..n...n...`E..l
	defb 005h,0a0h,001h,060h,005h,080h,021h,060h,005h,084h,001h,060h,015h,080h,011h,060h	; c914  ...`..!`...`...`
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; c924  ...`...o...o...m
	defb 010h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,009h,0ffh,0ffh,0ffh	; c934  ................
	defb 021h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,043h,0ffh,0ffh,0ffh	; c944  !...........C...
	defb 007h,083h,011h,011h,007h,09fh,055h,055h,007h,05dh,011h,011h,017h,05dh,011h,011h	; c954  ......UU.]...]..
	defb 007h,04bh,011h,011h,007h,03bh,011h,011h,067h,017h,011h,011h,047h,0f5h,055h,055h	; c964  .K...;..g...G.UU
	defb 007h,0edh,011h,011h,001h,0ebh,0ffh,0ffh,001h,0fbh,080h,003h,001h,0f4h,078h,007h	; c974  ..............x.
	defb 011h,0f4h,007h,087h,001h,0ebh,080h,07fh,001h,0e8h,078h,00fh,041h,0efh,0ffh,0ffh	; c984  ..........x.A...
	defb 000h,0f8h,000h,003h,002h,0ffh,0ffh,0ffh,006h,0e8h,000h,003h,000h,0fah,004h,00bh	; c994  ................
	defb 010h,0a8h,000h,003h,001h,0efh,0ffh,0ffh,000h,0a8h,000h,003h,004h,0bah,004h,00bh	; c9a4  ................
	defb 010h,0a8h,000h,003h,000h,0efh,0ffh,0ffh,001h,0a8h,000h,003h,009h,0bah,004h,00bh	; c9b4  ................
	defb 021h,0a8h,000h,003h,001h,0efh,0ffh,0ffh,001h,0a8h,07fh,0ffh,041h,0afh,0ffh,0ffh	; c9c4  !...........A...
	defb 001h,0b3h,011h,091h,003h,0ffh,055h,0d5h,003h,045h,011h,091h,013h,04dh,011h,091h	; c9d4  ......U..E...M..
	defb 007h,04bh,011h,091h,007h,03bh,011h,095h,067h,017h,011h,0d1h,047h,0f5h,055h,0ffh	; c9e4  .K...;..g...G.U.
	defb 007h,0edh,011h,081h,001h,0ebh,0ffh,0ffh,001h,0fbh,083h,003h,001h,0f4h,07bh,0ffh	; c9f4  ..............{.
	defb 011h,0f4h,007h,0ffh,001h,0ebh,087h,0ffh,001h,0e8h,07fh,0ffh,041h,0f0h,00fh,0ffh	; ca04  ............A...
	defb 000h,0ffh,0ffh,0f8h,002h,0ffh,0ffh,0e1h,006h,0ffh,0ffh,0e8h,000h,0ffh,0ffh,0c0h	; ca14  ................
	defb 010h,0ffh,0ffh,098h,001h,0ffh,0ffh,011h,000h,0ffh,0ffh,040h,004h,0ffh,0ffh,004h	; ca24  ...........@....
	defb 010h,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,001h,0ffh,0ffh,0ffh,009h,0ffh,0ffh,0ffh	; ca34  ................
	defb 021h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,043h,0ffh,0ffh,0ffh	; ca44  !...........C...
	defb 007h,083h,011h,011h,007h,09fh,055h,055h,007h,05dh,011h,011h,017h,05dh,011h,011h	; ca54  ......UU.]...]..
	defb 007h,04bh,011h,011h,007h,03bh,011h,011h,067h,017h,011h,011h,047h,0f5h,055h,055h	; ca64  .K...;..g...G.UU
	defb 007h,0edh,011h,011h,001h,0ebh,0ffh,0ffh,001h,0fbh,080h,003h,001h,0f4h,078h,007h	; ca74  ..............x.
	defb 011h,0f4h,007h,087h,001h,0ebh,080h,07fh,001h,0e8h,078h,00fh,041h,0efh,0ffh,0ffh	; ca84  ..........x.A...
	defb 000h,0f8h,000h,003h,002h,0ffh,0ffh,0ffh,006h,0e8h,000h,003h,000h,0fah,004h,00bh	; ca94  ................
	defb 010h,0a8h,000h,003h,001h,0efh,0ffh,0ffh,000h,0a8h,000h,003h,004h,0bah,004h,00bh	; caa4  ................
	defb 0ffh,0ffh,0ffh,002h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0f2h	; cab4  ................
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,0f6h,0ffh,0ffh,0ffh,0f2h	; cac4  ................
	defb 083h,011h,011h,0f0h,09fh,055h,055h,0f0h,05dh,011h,011h,0f4h,05dh,011h,011h,0e0h	; cad4  .....UU.]...]...
	defb 04bh,011h,011h,0e0h,03bh,011h,011h,0e2h,017h,011h,011h,0e8h,0f5h,055h,055h,0c0h	; cae4  K...;........UU.
	defb 0edh,011h,011h,0c1h,0ebh,0ffh,0ffh,0c0h,0fbh,080h,003h,0c4h,0f4h,078h,007h,080h	; caf4  .............x..
	defb 0f4h,007h,087h,0e0h,0ebh,080h,07fh,0ech,0e8h,078h,00fh,0e8h,0efh,0ffh,0ffh,0e0h	; cb04  .........x......
	defb 0f8h,000h,003h,0e2h,0ffh,0ffh,0ffh,0e8h,0e8h,000h,003h,0e0h,0fah,004h,00bh,0e0h	; cb14  ................
	defb 0a8h,000h,003h,0e1h,0efh,0ffh,0ffh,0e0h,0a8h,000h,003h,0e8h,0bah,004h,00bh,0e0h	; cb24  ................
	defb 0a8h,000h,003h,0e0h,0efh,0ffh,0ffh,0e2h,0a8h,000h,003h,0e0h,0bah,004h,00bh,0c8h	; cb34  ................
	defb 0a8h,000h,003h,0c0h,0efh,0ffh,0ffh,0c0h,0a8h,07fh,0ffh,0c0h,0afh,0ffh,0ffh,0c0h	; cb44  ................
	defb 0b3h,011h,091h,0d0h,0ffh,055h,0d5h,0c0h,045h,011h,091h,0c1h,04dh,011h,091h,0c0h	; cb54  .....U..E...M...
	defb 04bh,011h,091h,0c8h,03bh,011h,095h,0c0h,017h,011h,0d1h,080h,0f5h,055h,0ffh,080h	; cb64  K...;........U..
	defb 0edh,011h,081h,086h,0ebh,0ffh,0ffh,084h,0fbh,083h,003h,000h,0f4h,07bh,0ffh,000h	; cb74  .............{..
	defb 0f4h,007h,0ffh,020h,0ebh,087h,0ffh,004h,0e8h,07fh,0ffh,000h,0f0h,00fh,0ffh,000h	; cb84  ... ............
	defb 0ffh,0ffh,0f8h,021h,0ffh,0ffh,0e1h,000h,0ffh,0ffh,0e8h,000h,0ffh,0ffh,0c0h,008h	; cb94  ...!............
	defb 0ffh,0ffh,080h,000h,0ffh,0ffh,001h,000h,0ffh,0ffh,040h,002h,0ffh,0ffh,004h,020h	; cba4  ..........@.... 
	defb 095h,0bfh,0fdh,069h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,005h,080h,001h,060h	; cbb4  ...i...o...o...`
	defb 075h,0bfh,0fdh,06eh,005h,080h,001h,060h,005h,082h,005h,060h,085h,090h,021h,062h	; cbc4  u..n...`...`..!b
	defb 015h,080h,001h,068h,005h,084h,009h,060h,005h,080h,081h,062h,025h,0a0h,021h,060h	; cbd4  ...h...`...b%.!`
	defb 005h,080h,001h,060h,0f5h,0bfh,0fdh,06fh,0f5h,0bfh,0fdh,06fh,0b5h,0bfh,0fdh,06dh	; cbe4  ...`...o...o...m
	defb 095h,0ffh,0ffh,069h,0f5h,0ffh,0ffh,06fh,0f5h,0ffh,0ffh,06fh,005h,0ffh,0ffh,060h	; cbf4  ...i...o...o...`
	defb 075h,0ffh,0ffh,06eh,005h,0ffh,0ffh,060h,005h,0ffh,0ffh,064h,095h,0ffh,0ffh,060h	; cc04  u..n...`...d...`
	defb 005h,080h,001h,060h,015h,0a0h,005h,069h,000h,080h,001h,000h,049h,0ffh,0ffh,024h	; cc14  ...`...i....I..$
	defb 00fh,040h,003h,0e0h,0efh,057h,0ebh,0efh,0cfh,041h,083h,0e7h,09fh,07dh,0bfh,0f5h	; cc24  .@...W...A...}..
	defb 07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0c8h,001h,010h,013h,0c1h,004h,040h,083h	; cc34  ..............@.
	defb 0d0h,000h,000h,00bh,0c2h,012h,020h,043h,0c0h,080h,001h,003h,0bfh,0ffh,0ffh,0fdh	; cc44  ...... C........
	defb 048h,044h,042h,012h,0c2h,000h,000h,043h,0d0h,092h,029h,00bh,0c0h,000h,000h,003h	; cc54  HDB....C..).....
	defb 0d1h,004h,048h,08bh,0c0h,050h,002h,003h,0c4h,000h,000h,023h,0bfh,0ffh,0ffh,0fdh	; cc64  ..H..P.....#....
	defb 040h,000h,000h,002h,0e1h,001h,010h,087h,0c8h,005h,050h,013h,0e0h,020h,000h,007h	; cc74  @.........P.. ..
	defb 0c2h,002h,020h,043h,0d0h,048h,08ah,00bh,0c1h,000h,000h,083h,0bfh,0ffh,0ffh,0fdh	; cc84  .. C.H..........
	defb 040h,041h,012h,002h,0d2h,000h,000h,04bh,0c8h,092h,021h,013h,0c0h,000h,008h,003h	; cc94  @A.....K..!.....
	defb 0c2h,008h,080h,043h,0d0h,022h,020h,00bh,0c0h,080h,005h,003h,0bfh,0ffh,0ffh,0fdh	; cca4  ...C." .........
	defb 042h,000h,004h,042h,0d0h,048h,082h,00bh,0c8h,001h,010h,013h,0c1h,004h,040h,083h	; ccb4  B..B.H........@.
	defb 0d0h,000h,000h,00bh,0c2h,012h,020h,043h,0c0h,080h,001h,003h,0bfh,0ffh,0ffh,0fdh	; ccc4  ...... C........
	defb 048h,044h,042h,012h,0c2h,000h,000h,043h,0d0h,092h,029h,00bh,0c0h,000h,000h,003h	; ccd4  HDB....C..).....
	defb 0d1h,004h,048h,08bh,0c0h,050h,002h,003h,0c4h,000h,000h,023h,0bfh,0ffh,0ffh,0fdh	; cce4  ..H..P.....#....
	defb 040h,000h,000h,002h,0e1h,001h,010h,087h,0c8h,005h,050h,013h,0e0h,020h,000h,007h	; ccf4  @.........P.. ..
	defb 0c2h,002h,020h,043h,0d0h,048h,08ah,00bh,0c1h,000h,000h,083h,0bfh,0ffh,0ffh,0fdh	; cd04  .. C.H..........
	defb 040h,041h,012h,002h,0d2h,000h,000h,04bh,0c8h,092h,021h,013h,0c0h,000h,008h,003h	; cd14  @A.....K..!.....
	defb 0c2h,008h,080h,043h,0d0h,022h,020h,00bh,0c0h,080h,005h,003h,0bfh,0ffh,0ffh,0fdh	; cd24  ...C." .........
	defb 042h,000h,004h,042h,0d0h,048h,082h,00bh,0c8h,001h,010h,013h,0c1h,004h,040h,083h	; cd34  B..B.H........@.
	defb 0d0h,000h,000h,00bh,0c2h,012h,020h,043h,0c0h,080h,001h,003h,0bfh,0ffh,0ffh,0fdh	; cd44  ...... C........
	defb 048h,044h,042h,012h,0c2h,000h,000h,043h,0d0h,092h,029h,00bh,0c0h,000h,000h,003h	; cd54  HDB....C..).....
	defb 0d1h,004h,048h,08bh,0c0h,050h,002h,003h,0c4h,000h,000h,023h,0bfh,0ffh,0ffh,0fdh	; cd64  ..H..P.....#....
	defb 040h,000h,000h,002h,0e1h,001h,010h,087h,0c8h,005h,050h,013h,0e0h,020h,000h,007h	; cd74  @.........P.. ..
	defb 0c2h,002h,020h,043h,0d0h,048h,08ah,00bh,0c1h,000h,000h,083h,0bfh,0ffh,0ffh,0fdh	; cd84  .. C.H..........
	defb 040h,041h,012h,002h,0d2h,000h,000h,04bh,0c8h,092h,021h,013h,0c0h,000h,008h,003h	; cd94  @A.....K..!.....
	defb 0c2h,008h,080h,043h,0d0h,022h,020h,00bh,0ffh,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0fdh	; cda4  ...C." .........
	defb 000h,09fh,0c4h,0ffh,030h,03fh,0fbh,0ffh,020h,0f8h,0ffh,0ffh,004h,0c0h,03fh,0ffh	; cdb4  ....0?.. .....?.
	defb 000h,0c0h,03fh,0ffh,07dh,0efh,0c7h,0ffh,0ffh,0bah,0ffh,0ffh,0c7h,0d7h,0ffh,0ffh	; cdc4  ..?.}...........
	defb 0abh,0ffh,0ffh,01fh,0d5h,0ffh,0ffh,021h,07fh,0ffh,0ffh,026h,00fh,0ffh,0ffh,041h	; cdd4  .......!...&...A
	defb 0bfh,0ffh,0ffh,0b3h,03fh,0ffh,0ffh,0dfh,07fh,0ffh,0ffh,0c7h,07fh,0ffh,0ffh,0d5h	; cde4  ....?...........
	defb 0ffh,0ceh,078h,06ah,0ffh,087h,0e0h,025h,0ffh,02bh,0c0h,01ch,0ffh,057h,000h,003h	; cdf4  ..xj...%.+...W..
	defb 0ffh,0beh,007h,080h,0ffh,0ffh,084h,0e1h,0ffh,07bh,086h,0e0h,0ffh,0f5h,0c1h,0c6h	; ce04  .........{......
	defb 0c3h,0eah,0c0h,01fh,095h,0d5h,0c0h,013h,0abh,0aeh,0e0h,023h,0f7h,05dh,060h,03eh	; ce14  ...........#.]`>
	defb 0feh,0aah,0f0h,000h,07fh,0d5h,07ch,000h,0ffh,0abh,0bfh,0e7h,0fdh,075h,057h,0ffh	; ce24  ......|......uW.
	defb 0ffh,018h,00fh,0e0h,0ffh,0c7h,09fh,0ffh,0ffh,0efh,0f8h,0ffh,0ffh,0ech,0f8h,00fh	; ce34  ................
	defb 0ffh,0fah,0b6h,000h,0ffh,0fdh,07bh,0e1h,0ffh,0ffh,0f5h,05eh,0ffh,0ffh,0fah,0aah	; ce44  ......{....^....
	defb 0ffh,0ffh,0ffh,055h,0ffh,0ffh,0ffh,0ebh,03fh,0ffh,0ffh,0ffh,017h,0ffh,0ffh,0f8h	; ce54  ...U....?.......
	defb 019h,0ffh,0ffh,0f5h,0f4h,0ffh,0ffh,0fch,0b7h,0ffh,0ffh,0ffh,01fh,0ffh,0ffh,0ffh	; ce64  ................
	defb 09fh,0ffh,0ffh,0ffh,05eh,0bfh,0ffh,0ffh,0b8h,007h,0ffh,0ffh,0c0h,00bh,0ffh,0ffh	; ce74  ....^...........
	defb 005h,08dh,07fh,0ffh,080h,006h,0bfh,0ffh,033h,007h,05fh,0ffh,078h,006h,0afh,0ffh	; ce84  ........3._.x...
	defb 048h,00dh,05fh,0ffh,070h,01ah,0afh,0ffh,000h,03dh,057h,0cfh,000h,07ah,0abh,0b1h	; ce94  H._.p....=W..z..
	defb 01fh,0ffh,075h,0e8h,0ffh,0ffh,0ebh,0d1h,0f0h,001h,0ffh,06ah,000h,000h,03fh,0f7h	; cea4  ..u........j..?.
	defb 0fah,0eah,0bah,0b0h,0fdh,057h,075h,0e0h,0feh,0eah,0bbh,0c0h,0fdh,0d5h,0d7h,000h	; ceb4  .....Wu.........
	defb 06bh,0abh,0aeh,000h,07dh,05fh,05ch,000h,07bh,0bah,0b0h,001h,077h,077h,060h,000h	; cec4  k...}_\.{...ww`.
	defb 06ah,0aeh,0c0h,000h,077h,075h,062h,010h,07bh,0eah,0a0h,018h,055h,05dh,0e0h,02ch	; ced4  j...wub.{...U].,
	defb 07bh,0eah,0b0h,024h,055h,05dh,0f0h,01ch,0ebh,0aeh,0b0h,000h,05dh,075h,0d8h,000h	; cee4  {..$U]......]u..
	defb 06ah,0afh,0b8h,000h,075h,077h,0d8h,000h,0eeh,0ebh,0ach,000h,07dh,075h,05ch,000h	; cef4  j...uw......}u\.
	defb 07ah,0ebh,0a4h,020h,075h,0d7h,054h,000h,07bh,0aah,0aeh,000h,03fh,057h,056h,000h	; cf04  z.. u.T.{...?WV.
	defb 09bh,0aeh,0aah,000h,01dh,0ddh,076h,002h,01eh,0fah,0aah,003h,06fh,05dh,056h,000h	; cf14  ......v.....o]V.
	defb 04fh,0bah,0eeh,000h,03fh,055h,054h,010h,076h,0bah,0a4h,001h,0f7h,055h,0dch,001h	; cf24  O...?UT.v....U..
	defb 000h,030h,00fh,0bfh,000h,070h,003h,0ffh,000h,060h,000h,0ffh,010h,000h,0c0h,03fh	; cf34  .0...p...`.....?
	defb 001h,000h,000h,01fh,000h,038h,003h,007h,000h,06eh,004h,083h,000h,042h,004h,041h	; cf44  .....8...n...B.A
	defb 000h,0c2h,004h,0c1h,000h,0f6h,002h,087h,001h,0ddh,001h,08eh,001h,0abh,008h,00dh	; cf54  ................
	defb 021h,055h,004h,00eh,002h,0aah,080h,00dh,003h,055h,081h,00eh,006h,0a9h,080h,00dh	; cf64  !U.......U......
	defb 007h,056h,000h,00eh,003h,0b9h,080h,00dh,064h,067h,000h,01eh,093h,09fh,004h,01fh	; cf74  .V......dg......
	defb 091h,0ffh,006h,01bh,060h,07fh,080h,035h,000h,00fh,0c0h,03ah,000h,003h,080h,035h	; cf84  ....`..5...:...5
	defb 000h,000h,080h,07ah,000h,000h,004h,07dh,000h,0c0h,070h,0eah,000h,0c0h,07fh,0ddh	; cf94  ...z...}..p.....
	defb 000h,000h,07eh,0eeh,078h,001h,01eh,0d7h,0b8h,000h,006h,0eah,020h,000h,007h,0d7h	; cfa4  ..~.x....... ...
	defb 0eeh,0fah,0a8h,001h,07fh,05dh,0d8h,000h,01eh,0aah,0e8h,000h,08dh,0fdh,05ch,010h	; cfb4  .....]........\.
	defb 00eh,0aeh,0a4h,000h,01dh,077h,076h,000h,07bh,0beh,0aah,000h,0fdh,057h,057h,000h	; cfc4  .....wv.{....WW.
	defb 0ceh,0aah,0bbh,080h,09fh,057h,055h,0ffh,0f1h,0feh,0bah,0bfh,005h,0fdh,075h,055h	; cfd4  .....WU.......uU
	defb 027h,0fah,0aah,0fah,0cfh,0fdh,055h,055h,08fh,07eh,0eah,0eah,018h,03dh,055h,0d7h	; cfe4  '.....UU.~...=U.
	defb 058h,0feh,0abh,0afh,015h,07fh,055h,07ch,01bh,0c7h,0abh,0f0h,03eh,0c3h,057h,0f0h	; cff4  X.....U|....>.W.
	defb 03dh,0bfh,0beh,0e0h,067h,0ffh,07dh,0c0h,0e8h,0ffh,0ebh,001h,097h,0ffh,0d6h,022h	; d004  =...g.}........"
	defb 06fh,0ffh,0ach,061h,07bh,0fdh,058h,000h,077h,0fah,0b8h,002h,07fh,0f5h,060h,000h	; d014  o..a{.X.w.....`.
	defb 0efh,0ebh,0e1h,0f8h,0dfh,0dfh,061h,07dh,0ffh,0bah,0e1h,03ch,09fh,057h,041h,008h	; d024  ......a}...<.WA.
	defb 0c0h,000h,00fh,0eah,000h,040h,03dh,0d5h,020h,000h,06ah,0eah,040h,000h,0d5h,07fh	; d034  .....@=. .j.@...
	defb 000h,003h,0eah,0bah,000h,007h,075h,05dh,000h,01eh,0beh,0beh,000h,0fdh,057h,077h	; d044  ......u]......Ww
	defb 007h,0eah,0bah,0bah,0ffh,075h,055h,075h,0bah,0bah,0abh,0afh,05dh,055h,0f7h,0fdh	; d054  .....uUu....]U..
	defb 0aah,0afh,0ffh,0fbh,055h,05fh,0c0h,07fh,0fbh,0feh,000h,01fh,0ffh,0fch,001h,007h	; d064  ....U_..........
	defb 0ffh,0e0h,070h,078h,000h,000h,078h,05ch,000h,020h,098h,028h,000h,003h,020h,018h	; d074  ..px..x\. .(.. .
	defb 0e0h,001h,0c3h,0c0h,0f0h,000h,00fh,0e4h,031h,000h,008h,0f4h,060h,078h,018h,060h	; d084  ........1...`x.`
	defb 081h,0feh,050h,0e0h,002h,03eh,00bh,044h,00ch,01eh,005h,09eh,010h,00ch,046h,012h	; d094  ..P..>.D......F.
	defb 020h,03ch,000h,02eh,043h,0d1h,031h,034h,03ch,030h,070h,000h,01fh,0c0h,052h,000h	; d0a4   <..C.14<0p...R.
	defb 0beh,0aeh,0c0h,098h,0fdh,05dh,0c0h,060h,0bfh,0aah,08ch,000h,07fh,055h,080h,007h	; d0b4  .....].`.....U..
	defb 03ah,0abh,020h,03eh,075h,075h,0b0h,0fdh,07ah,0aeh,0f7h,0fah,075h,05dh,07fh,055h	; d0c4  :. >uu..z...u].U
	defb 06ah,0aah,0eah,0bbh,075h,0d5h,0d5h,05fh,06eh,0abh,0aah,0f8h,05dh,0d5h,055h,040h	; d0d4  j...u.._n...].U@
	defb 0eah,0abh,0abh,080h,0ddh,0d7h,05fh,000h,0bah,0abh,0bch,000h,0d5h,057h,070h,018h	; d0e4  ......_......Wp.
	defb 0aah,0aeh,0e0h,060h,0f7h,05dh,0c0h,082h,0aah,0abh,000h,000h,0f7h,057h,008h,00fh	; d0f4  ...`.].......W..
	defb 0bfh,0eeh,000h,04eh,0ddh,0dch,000h,0c8h,0aah,0b8h,000h,01ch,0ddh,0f0h,000h,01ch	; d104  ...N............
	defb 0ebh,0a0h,030h,036h,0d5h,060h,020h,02bh,0eah,0c0h,002h,035h,0d7h,044h,000h,06bh	; d114  ..06.` +...5.D.k
	defb 0eah,0c0h,000h,055h,075h,080h,000h,06eh,06bh,080h,004h,05bh,075h,081h,0c4h,031h	; d124  ...Uu..nk..[u..1
	defb 000h,000h,020h,03fh,000h,000h,000h,0f5h,00fh,0e0h,00fh,0aah,0fdh,07ch,07dh,075h	; d134  .. ?.........|}u
	defb 0aah,0bfh,0eah,0bah,05dh,075h,075h,055h,0bah,0bah,0bah,0bah,055h,055h,055h,05dh	; d144  ....]uuU....UUU]
	defb 0ffh,0fah,0bah,0aeh,080h,01fh,05dh,055h,000h,003h,0fah,0afh,000h,000h,0ffh,057h	; d154  ......]U.......W
	defb 000h,000h,03fh,0feh,01ch,000h,00dh,0ffh,038h,000h,006h,0afh,000h,000h,003h,0d5h	; d164  ..?.....8.......
	defb 003h,0f0h,000h,0eah,03dh,0fch,000h,035h,0e6h,0feh,000h,01ah,093h,03eh,008h,01fh	; d174  ....=..5.....>..
	defb 009h,0deh,000h,08fh,010h,06fh,000h,0c5h,02ah,037h,000h,006h,066h,017h,001h,0c2h	; d184  .....o..*7..f...
	defb 048h,077h,007h,0c3h,000h,0ffh,087h,0c1h,003h,0dbh,00ch,041h,086h,0aah,009h,081h	; d194  Hw.........A....
	defb 0ddh,07ah,00eh,001h,0fah,0d6h,000h,001h,055h,09ah,000h,023h,0ebh,02ah,000h,002h	; d1a4  .z......U..#.*..
	defb 07bh,001h,040h,03ch,035h,001h,040h,02fh,03bh,000h,0a0h,035h,07dh,0c0h,000h,03ah	; d1b4  {.@<5.@/;..5}..:
	defb 07eh,0e0h,000h,015h,0c7h,070h,000h,01dh,0b6h,0bch,000h,087h,0afh,057h,000h,000h	; d1c4  ~....p.......W..
	defb 0ffh,0a9h,0c0h,001h,0ffh,0f7h,0f0h,007h,0ffh,03ch,01ch,00dh,0ffh,030h,007h,03ah	; d1d4  .........<...0.:
	defb 0ffh,0eah,003h,0d5h,0ffh,0d4h,041h,06ah,0ffh,0fah,0a8h,0b5h,0ffh,0fdh,053h,0ceh	; d1e4  ......Aj......S.
	defb 07fh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,081h,0ffh,0ffh,0ffh,0a9h,0ffh,0ffh,0ffh	; d1f4  ................
	defb 0d5h,0ffh,0ffh,0ffh,07ah,0ffh,0ffh,0ffh,00fh,0ffh,0ffh,0ffh,080h,0ffh,0ffh,0ffh	; d204  ....z...........
	defb 003h,07ch,0f3h,0c3h,03eh,034h,01eh,001h,06fh,078h,01eh,0a3h,04fh,0d5h,055h,055h	; d214  .|..>4..ox..O.UU
	defb 0d7h,07ah,0afh,0abh,06fh,065h,07eh,0feh,03ch,03fh,0e2h,07fh,000h,080h,008h,0dbh	; d224  .z..oe~.<?......
	defb 057h,0d8h,060h,007h,0ebh,0b0h,040h,006h,077h,074h,000h,00dh,0e9h,0c0h,003h,01eh	; d234  W.`...@.wt......
	defb 040h,000h,000h,03fh,0c2h,001h,000h,03bh,030h,020h,000h,035h,060h,000h,000h,07ah	; d244  @..?...;0 .5`..z
	defb 0f8h,000h,010h,0e5h,0feh,000h,001h,0ebh,077h,0e0h,003h,0f5h,0bah,0fch,00fh,0bbh	; d254  ........w.......
	defb 05dh,057h,07dh,057h,0aah,0abh,0eeh,0bfh,05dh,055h,057h,057h,0aeh,0aeh,0abh,0afh	; d264  ]W}W....]UWW....
	defb 057h,057h,055h,0ffh,0aah,0abh,0aah,0ffh,0d5h,055h,055h,0ffh,0eah,0eah,0eah,0ffh	; d274  WWU......UU.....
	defb 0f5h,075h,075h,0ffh,0feh,0bah,0aah,0ffh,0ffh,055h,05fh,0ffh,0ffh,0ffh,0ffh,0ffh	; d284  .uu......U_.....
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0ffh,0ffh,0ffh,0f5h,0ffh,0ffh,0ffh,0cah	; d294  ................
	defb 0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,09eh,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0ffh,0feh	; d2a4  ................
	defb 08fh,041h,083h,0e1h,0efh,051h,08bh,0efh,0efh,07dh,0ffh,0efh,009h,0fdh,0ffh,020h	; d2b4  .A...Q...}..... 
	defb 061h,085h,0e1h,08eh,005h,00dh,0f0h,0e0h,005h,01bh,0f8h,0e0h,085h,017h,0f8h,0e2h	; d2c4  a...............
	defb 015h,01bh,0f8h,0e8h,005h,015h,0b8h,0e0h,005h,00bh,0f0h,0e2h,021h,085h,0a1h,080h	; d2d4  ............!...
	defb 009h,0fdh,0ffh,020h,0efh,041h,083h,0efh,0efh,051h,08bh,0efh,08fh,041h,083h,0e5h	; d2e4  ... .A...Q...A..
	defb 09fh,07dh,0bfh,0f1h,0cfh,041h,083h,0e7h,0efh,057h,0ebh,0efh,00fh,040h,003h,0e0h	; d2f4  .}...A...W...@..
	defb 069h,0ffh,0ffh,02eh,000h,080h,001h,000h,005h,0a0h,005h,064h,085h,080h,001h,060h	; d304  i..........d...`
	defb 005h,0ffh,0ffh,060h,015h,0ffh,0ffh,069h,005h,0ffh,0ffh,060h,045h,0ffh,0ffh,064h	; d314  ...`...i...`E..d
	defb 005h,0ffh,0ffh,060h,0f5h,0ffh,0ffh,06fh,0f5h,0ffh,0ffh,06fh,0b5h,0ffh,0ffh,06dh	; d324  ...`...o...o...m
	defb 007h,0f0h,018h,0ffh,0ffh,0f9h,0e3h,0ffh,0ffh,01fh,0f7h,0ffh,0f0h,01fh,037h,0ffh	; d334  ..............7.
	defb 000h,06dh,05fh,0ffh,087h,0deh,0bfh,0ffh,07ah,0afh,0ffh,0ffh,055h,05fh,0ffh,0ffh	; d344  .m_.....z...U_..
	defb 0aah,0ffh,0ffh,0ffh,0d7h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,01fh,0ffh,0ffh,0e8h	; d354  ................
	defb 0afh,0ffh,0ffh,098h,03fh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh,0edh,0ffh,0ffh,0ffh,0f8h	; d364  ....?../........
	defb 0ffh,0ffh,0ffh,0f9h,0ffh,0ffh,0fdh,07ah,0ffh,0ffh,0e0h,01dh,0ffh,0ffh,0d0h,003h	; d374  .......z........
	defb 0ffh,0feh,0b1h,0a0h,0ffh,0fdh,060h,001h,0ffh,0fah,0e0h,0cch,0ffh,0f5h,060h,01eh	; d384  ......`.......`.
	defb 0ffh,0fah,0b0h,012h,0ffh,0f5h,058h,00eh,0f3h,0eah,0bch,000h,08dh,0d5h,05eh,000h	; d394  ......X.......^.
	defb 017h,0aeh,0ffh,0f8h,08bh,0d7h,0ffh,0ffh,056h,0ffh,080h,00fh,0efh,0fch,000h,000h	; d3a4  ........V.......
	defb 0ffh,023h,0f9h,000h,0ffh,0dfh,0fch,00ch,0ffh,0ffh,01fh,004h,0ffh,0fch,003h,020h	; d3b4  .#............. 
	defb 0ffh,0fch,003h,000h,0ffh,0e3h,0f7h,0beh,0ffh,0ffh,05dh,0ffh,0ffh,0ffh,0ebh,0e3h	; d3c4  ..........].....
	defb 0f8h,0ffh,0ffh,0d5h,084h,0ffh,0ffh,0abh,064h,0ffh,0ffh,0feh,082h,0ffh,0ffh,0f0h	; d3d4  ........d.......
	defb 0cdh,0ffh,0ffh,0fdh,0fbh,0ffh,0ffh,0fch,0e3h,0ffh,0ffh,0feh,0abh,0ffh,0ffh,0feh	; d3e4  ................
	defb 056h,01eh,073h,0ffh,0a4h,007h,0e1h,0ffh,038h,003h,0d4h,0ffh,0c0h,000h,0eah,0ffh	; d3f4  V.s.....8.......
	defb 001h,0e0h,07dh,0ffh,087h,021h,0ffh,0ffh,007h,061h,0deh,0ffh,063h,083h,0afh,0ffh	; d404  ..}..!...a..c...
	defb 0f8h,003h,057h,0c3h,0c8h,003h,0abh,0a9h,0c4h,007h,075h,0d5h,07ch,006h,0bah,0efh	; d414  ..W.......u.|...
	defb 000h,00fh,055h,07fh,000h,03eh,0abh,0feh,0e7h,0fdh,0d5h,0ffh,0ffh,0eah,0aeh,0bfh	; d424  ..U..>..........
	defb 0fdh,0f0h,00ch,000h,0ffh,0c0h,00eh,000h,0ffh,000h,006h,000h,0fch,003h,000h,008h	; d434  ................
	defb 0f8h,000h,000h,080h,0e0h,0c0h,01ch,000h,0c1h,020h,076h,000h,082h,020h,042h,000h	; d444  ......... v.. B.
	defb 083h,020h,043h,000h,0e1h,040h,06fh,000h,071h,080h,0bbh,080h,0b0h,010h,0d5h,080h	; d454  . C..@o.q.......
	defb 070h,020h,0aah,084h,0b0h,001h,055h,040h,070h,081h,0aah,0c0h,0b0h,001h,095h,060h	; d464  p ....U@p......`
	defb 070h,000h,06ah,0e0h,0b0h,001h,09dh,0c0h,078h,000h,0e6h,026h,0f8h,020h,0f9h,0c9h	; d474  p.j.....x..&. ..
	defb 0d8h,060h,0ffh,089h,0ach,001h,0feh,006h,05ch,003h,0f0h,000h,0ach,001h,0c0h,000h	; d484  .`......\.......
	defb 05eh,001h,000h,000h,0beh,020h,000h,000h,057h,00eh,003h,000h,0bbh,0feh,003h,000h	; d494  ^.... ..W.......
	defb 077h,07eh,000h,000h,0ebh,078h,080h,01eh,057h,060h,000h,01dh,0ebh,0e0h,000h,004h	; d4a4  w~...x..W`......
	defb 00dh,05dh,057h,05fh,007h,0aeh,0eah,0bfh,003h,0ddh,057h,07fh,000h,0ebh,0abh,0bfh	; d4b4  .]W_......W.....
	defb 000h,075h,0d5h,0d6h,000h,03ah,0fah,0beh,080h,00dh,05dh,0deh,000h,006h,0eeh,0eeh	; d4c4  .u...:....].....
	defb 000h,003h,075h,056h,008h,046h,0aeh,0eeh,018h,005h,057h,0deh,034h,007h,0bah,0aah	; d4d4  ..uV.F....W.4...
	defb 024h,00dh,057h,0deh,038h,00fh,0bah,0aah,000h,00dh,075h,0d7h,000h,01bh,0aeh,0bah	; d4e4  $.W.8.....u.....
	defb 000h,01dh,0f5h,056h,000h,01bh,0eeh,0aeh,000h,035h,0d7h,077h,000h,03ah,0aeh,0beh	; d4f4  ...V.....5.w.:..
	defb 004h,025h,0d7h,05eh,000h,02ah,0ebh,0aeh,000h,075h,055h,0deh,000h,06ah,0eah,0fch	; d504  .%.^.*...uU..j..
	defb 000h,055h,075h,0d9h,040h,06eh,0bbh,0b8h,0c0h,055h,05fh,078h,000h,06ah,0bah,0f6h	; d514  .Uu.@n...U_x.j..
	defb 000h,077h,05dh,0f2h,008h,02ah,0aah,0fch,080h,025h,05dh,06eh,080h,03bh,0aah,0efh	; d524  .w]..*...%]n.;..
	defb 057h,0f0h,000h,003h,0abh,0bch,002h,000h,057h,056h,000h,004h,0feh,0abh,000h,002h	; d534  W.......WV......
	defb 05dh,057h,0c0h,000h,0bah,0aeh,0e0h,000h,07dh,07dh,078h,000h,0eeh,0eah,0bfh,000h	; d544  ]W......}}x.....
	defb 05dh,05dh,057h,0e0h,0aeh,0aah,0aeh,0ffh,0f5h,0d5h,05dh,05dh,0bfh,0efh,0aah,0bah	; d554  ]]W.......]]....
	defb 0dfh,0ffh,0f5h,055h,0feh,003h,0fah,0aah,0f8h,000h,07fh,0dfh,0e0h,080h,03fh,0ffh	; d564  ...U..........?.
	defb 01eh,00eh,007h,0ffh,03ah,01eh,000h,000h,014h,019h,004h,000h,018h,004h,0c0h,000h	; d574  ....:...........
	defb 003h,0c3h,080h,007h,027h,0f0h,000h,00fh,02fh,010h,000h,08ch,006h,018h,01eh,006h	; d584  ....'.../.......
	defb 007h,00ah,07fh,081h,022h,0d0h,07ch,040h,079h,0a0h,078h,030h,048h,062h,030h,008h	; d594  ....".|@y.x0Hb0.
	defb 074h,000h,03ch,004h,02ch,08ch,08bh,0c2h,000h,00eh,00ch,03ch,000h,04ah,003h,0f8h	; d5a4  t.<.,......<.J..
	defb 080h,015h,05fh,077h,000h,01bh,0bah,0feh,000h,017h,055h,078h,008h,03ah,0bfh,0b1h	; d5b4  .._w......Ux.:..
	defb 000h,025h,075h,070h,000h,06eh,0eeh,0b8h,000h,055h,07dh,0deh,000h,0eah,0eah,0bfh	; d5c4  .%up.n...U}.....
	defb 001h,0ddh,055h,073h,0ffh,0aah,0eah,0f9h,0fdh,05dh,07fh,08fh,0aah,0aeh,0bfh,0a0h	; d5d4  ..Us.....]......
	defb 05fh,055h,05fh,0e4h,0aah,0aah,0bfh,0f3h,057h,057h,07eh,0f1h,0ebh,0aah,0bch,018h	; d5e4  _U_.....WW~.....
	defb 0f5h,0d5h,07fh,01ah,03eh,0aah,0feh,0a8h,00fh,0d5h,0e3h,0d8h,00fh,0eah,0c3h,07ch	; d5f4  ....>..........|
	defb 007h,07dh,0fdh,0bch,003h,0beh,0ffh,0e6h,080h,0d7h,0ffh,017h,044h,06bh,0ffh,0e9h	; d604  .}..........Dk..
	defb 086h,035h,0ffh,0f6h,000h,01ah,0bfh,0deh,040h,01dh,05fh,0eeh,000h,006h,0afh,0feh	; d614  .5......@._.....
	defb 01fh,087h,0d7h,0f7h,0beh,086h,0fbh,0fbh,03ch,087h,05dh,0ffh,010h,082h,0eah,0f9h	; d624  ........<.].....
	defb 0fch,004h,000h,000h,0afh,000h,000h,000h,055h,0f0h,007h,0f0h,0aeh,0beh,03eh,0bfh	; d634  ........U.....>.
	defb 05dh,057h,0fdh,055h,0aah,0aeh,0aeh,0bah,05dh,05dh,05dh,05dh,0bah,0aah,0aah,0aah	; d644  ]W.U....]]]]....
	defb 075h,05dh,05fh,0ffh,0aah,0bah,0f8h,001h,0f5h,05fh,0c0h,000h,0eah,0ffh,000h,000h	; d654  u]_......_......
	defb 07fh,0fch,000h,000h,0ffh,0b0h,000h,038h,0f5h,060h,000h,01ch,0abh,0c0h,000h,000h	; d664  .......8.`......
	defb 057h,000h,00fh,0c0h,0ach,000h,03fh,0bch,058h,000h,07fh,067h,0f8h,010h,07ch,0c9h	; d674  W.....?.X..g..|.
	defb 0f1h,000h,07bh,090h,0a3h,000h,0f6h,008h,060h,000h,0ech,054h,043h,080h,0e8h,066h	; d684  ..{.....`..TC..f
	defb 0c3h,0e0h,0eeh,012h,083h,0e1h,0ffh,000h,082h,030h,0dbh,0c0h,081h,090h,055h,061h	; d694  .........0....Ua
	defb 080h,070h,05eh,0bbh,080h,000h,06bh,05fh,0c4h,000h,059h,0aah,040h,000h,054h,0d7h	; d6a4  .p^...k_..Y.@.T.
	defb 019h,003h,075h,07dh,006h,003h,0bah,0bfh,000h,031h,055h,0fdh,0e0h,001h,0aah,0feh	; d6b4  ..u}.....1U.....
	defb 07ch,004h,0d5h,05ch,0bfh,00dh,0aeh,0aeh,05fh,0efh,075h,05eh,0aah,0feh,0bah,0aeh	; d6c4  |..\...._.u^....
	defb 0ddh,057h,055h,056h,0fah,0abh,0abh,0aeh,01fh,055h,0d5h,076h,002h,0aah,0abh,0bah	; d6d4  .WUV.....U.v....
	defb 001h,0d5h,0d5h,057h,000h,0fah,0ebh,0bbh,000h,03dh,0d5h,05dh,018h,00eh,0eah,0abh	; d6e4  ...W.....=.]....
	defb 006h,007h,075h,055h,041h,003h,0bah,0efh,000h,000h,0d5h,055h,0f0h,010h,0eah,0efh	; d6f4  ..uUA......U....
	defb 072h,000h,077h,0fdh,013h,000h,03bh,0bbh,038h,000h,01dh,055h,038h,000h,00fh,0bbh	; d704  r.w...;.8..U8...
	defb 06ch,00ch,005h,0d7h,0d4h,004h,006h,0abh,0ach,040h,003h,057h,0d6h,000h,022h,0ebh	; d714  l........@.W..".
	defb 0aah,000h,003h,057h,076h,000h,001h,0aeh,0dah,020h,001h,0d6h,08ch,023h,081h,0aeh	; d724  ...Wv.... ...#..
	defb 0e0h,006h,01bh,0eah,060h,002h,00dh,0d7h,0b0h,000h,02eh,0eeh,078h,0c0h,003h,097h	; d734  ....`.......x...
	defb 0fch,000h,000h,002h,0dch,000h,080h,043h,0ach,000h,004h,00ch,05eh,000h,000h,006h	; d744  .......C....^...
	defb 0a7h,008h,000h,01fh,0d7h,080h,000h,07fh,0afh,0c0h,007h,0eeh,0ddh,0f0h,03fh,05dh	; d754  ..............?]
	defb 0eah,0beh,0eah,0bah,0fdh,077h,0d5h,055h,0eah,0eah,0aah,0bah,0f5h,0d5h,075h,075h	; d764  .....w.U......uu
	defb 0ffh,0aah,0eah,0eah,0ffh,055h,0d5h,055h,0ffh,0aah,0aah,0abh,0ffh,057h,057h,057h	; d774  .....U.U.....WWW
	defb 0ffh,0aeh,0aeh,0afh,0ffh,055h,05dh,07fh,0ffh,0fah,0aah,0ffh,0ffh,0ffh,0ffh,0ffh	; d784  .....U].........
	defb 0ffh,0ffh,0ffh,0ffh,03fh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,053h,0ffh,0ffh,0ffh	; d794  ....?.......S...
	defb 00fh,0ffh,0ffh,0ffh,079h,0ffh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,07fh,0ffh,0ffh,0ffh	; d7a4  ....y...........
	defb 03ch,002h,080h,0deh,0f4h,002h,080h,0ach,0ach,005h,000h,0dch,05ch,000h,003h,0beh	; d7b4  <...........\...
	defb 0a8h,000h,007h,07eh,0b8h,000h,00eh,0e3h,0e1h,000h,03dh,06dh,000h,000h,0eah,0f5h	; d7c4  ...~......=m....
	defb 080h,003h,095h,0ffh,0e0h,00fh,0efh,0ffh,0b0h,038h,03ch,0ffh,05ch,0e0h,00ch,0ffh	; d7d4  .........8<.\...
	defb 0abh,0c0h,057h,0ffh,056h,082h,02bh,0ffh,0adh,015h,05fh,0ffh,073h,0cah,0bfh,0ffh	; d7e4  ..W.V.+..._.s...
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0e7h,0ffh,0ffh,0ffh,081h,0ffh,0ffh,0ffh,095h	; d7f4  ................
	defb 0ffh,0ffh,0ffh,0abh,0ffh,0ffh,0ffh,05eh,0ffh,0ffh,0ffh,0f0h,0ffh,0ffh,0ffh,001h	; d804  .......^........
	defb 0c3h,0cfh,03eh,0c0h,080h,078h,02ch,07ch,0c5h,078h,01eh,0f6h,0aah,0aah,0abh,0f2h	; d814  ..>..x,|.x......
	defb 0d5h,0f5h,05eh,0ebh,07fh,07eh,0a6h,0f6h,0feh,047h,0fch,03ch,0dbh,010h,001h,000h	; d824  ..^..~...G.<....
	defb 03fh,0e0h,000h,000h,0e1h,0fch,080h,000h,0a0h,01eh,002h,002h,002h,00fh,050h,010h	; d834  ?.............P.
	defb 051h,057h,0e0h,000h,0aah,0aah,030h,000h,055h,05eh,014h,000h,0aah,0f8h,07ch,0c0h	; d844  QW....0.U^....|.
	defb 0ffh,0ffh,0ffh,0e0h,0ffh,0ffh,0e7h,0c4h,0ffh,0ffh,0a9h,0e0h,0ffh,0ffh,0d4h,0e0h	; d854  ................
	defb 0ffh,0ffh,0bch,060h,0ffh,0ffh,0ffh,0c0h,0ffh,0ffh,0cfh,0c4h,0ffh,0ffh,023h,000h	; d864  ...`..........#.
	defb 020h,0ffh,0dfh,000h,000h,03fh,0ffh,080h,000h,087h,0ffh,0c8h,000h,00fh,0ffh,0e0h	; d874   ....?..........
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
	defb 0ffh,0dfh,000h,000h,03fh,0ffh,080h,000h,087h,0ffh,0c8h,080h,00fh,0ffh,0e0h,008h	; d974  ....?...........
	defb 001h,0ffh,0fch,000h,000h,0ffh,0f6h,000h,040h,0ffh,0e2h,040h,001h,0ffh,0feh,002h	; d984  ........@..@....
	defb 003h,07fh,0ffh,000h,003h,0bfh,0ffh,000h,00fh,07fh,0ffh,080h,05ah,0afh,0ffh,008h	; d994  ............Z...
	defb 00dh,057h,0ffh,000h,007h,0abh,0ffh,000h,007h,0d7h,0ffh,041h,006h,0ebh,0ffh,000h	; d9a4  .W.........A....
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
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da34  ................
	defb 008h,008h,008h,008h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; da44  ....XPPPXPPPXPPP
	defb 058h,050h,050h,050h,058h,050h,050h,050h,048h,008h,008h,008h,048h,008h,008h,008h	; da54  XPPPXPPPH...H...
	defb 048h,008h,008h,008h,048h,008h,008h,008h,050h,010h,010h,010h,050h,010h,010h,010h	; da64  H...H...P...P...
	defb 008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; da74  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,010h,010h,010h	; da84  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; da94  ................
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; daa4  XPPPXPPPXPPPXPPP
	defb 048h,008h,008h,008h,048h,008h,008h,008h,048h,008h,008h,008h,048h,008h,008h,008h	; dab4  H...H...H...H...
	defb 050h,010h,010h,010h,050h,010h,010h,010h,050h,010h,010h,010h,050h,010h,010h,010h	; dac4  P...P...P...P...
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,008h,008h	; dad4  ................
	defb 010h,010h,008h,008h,010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,008h	; dae4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; daf4  ................
	defb 058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h,058h,050h,050h,050h	; db04  XPPPXPPPXPPPXPPP
	defb 048h,008h,008h,008h,048h,008h,008h,008h,048h,008h,008h,008h,048h,008h,008h,008h	; db14  H...H...H...H...
	defb 050h,010h,010h,010h,050h,010h,010h,010h,050h,010h,010h,010h,050h,010h,010h,010h	; db24  P...P...P...P...
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,010h,008h,008h,008h	; db34  ................
	defb 010h,010h,008h,008h,010h,010h,010h,008h,010h,010h,010h,010h,010h,010h,010h,010h	; db44  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; db54  ................
	defb 008h,008h,008h,008h,008h,050h,050h,008h,008h,050h,050h,008h,008h,050h,050h,008h	; db64  .....PP..PP..PP.
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; db74  ................
	defb 050h,010h,010h,010h,050h,010h,010h,010h,050h,010h,010h,010h,050h,010h,010h,010h	; db84  P...P...P...P...
	defb 010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,010h,008h	; db94  ................
	defb 010h,010h,008h,008h,010h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dba4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dbb4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dbc4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dbd4  ................
	defb 050h,010h,010h,010h,050h,010h,010h,010h,008h,008h,008h,008h,008h,008h,008h,008h	; dbe4  P...P...........
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dbf4  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc04  ................
	defb 008h,008h,008h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h	; dc14  .....PPP.PPP.PPP
	defb 008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,008h	; dc24  .PPP.PPP.PPP.PP.
	defb 008h,050h,050h,050h,008h,058h,058h,058h,008h,058h,058h,058h,008h,058h,058h,058h	; dc34  .PPP.XXX.XXX.XXX
	defb 008h,008h,008h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h	; dc44  ....PPP.PPP.PPP.
	defb 050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,050h,008h,050h,050h,008h,008h	; dc54  PPP.PPP.PPP.PP..
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,050h,050h,008h	; dc64  .............PP.
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc74  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc84  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h,008h	; dc94  ................
	defb 008h,008h,008h,008h,008h,008h,008h,050h,008h,050h,050h,050h,050h,050h,050h,050h	; dca4  .......P.PPPPPPP
	defb 008h,008h,008h,008h,050h,008h,008h,008h,050h,050h,050h,008h,050h,050h,050h,050h	; dcb4  ....P...PPP.PPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dcc4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dcd4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dce4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dcf4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd04  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd14  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,008h,050h,050h,050h,008h,008h,008h,008h	; dd24  PPPPPPPP.PPP....
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,008h	; dd34  PPPPPPPPPPPPPPP.
	defb 008h,050h,050h,008h,008h,050h,050h,008h,008h,050h,050h,008h,008h,050h,050h,008h	; dd44  .PP..PP..PP..PP.
	defb 008h,008h,008h,008h,008h,008h,008h,050h,008h,050h,050h,050h,050h,050h,050h,050h	; dd54  .......P.PPPPPPP
	defb 008h,008h,008h,008h,050h,008h,008h,008h,050h,050h,050h,008h,050h,050h,050h,050h	; dd64  ....P...PPP.PPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd74  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd84  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dd94  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; dda4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; ddb4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h	; ddc4  PPPPPPPPPPPPPPPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,008h,050h,050h,050h	; ddd4  PPPPPPPPPPPP.PPP
	defb 050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,050h,008h,008h,008h,008h,008h	; dde4  PPPPPPPPPPP.....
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
	defb 0ffh,019h,02eh,019h,02eh,011h,075h,010h,075h,014h,075h,019h,02eh,01ah,0eeh,019h	; de34  ......u.u.u.....
	defb 02eh,00bh,075h,014h,075h,019h,0b6h,019h,02eh,019h,02eh,011h,075h,010h,075h,019h	; de44  ..u.u.......u.u.
	defb 0b6h,019h,0b6h,01ah,0eeh,019h,02eh,00ah,075h,03ch,0b6h,019h,0b6h,016h,075h,005h	; de54  ........u<....u.
	defb 06eh,017h,075h,03dh,0b6h,019h,02eh,00ah,075h,014h,075h,014h,075h,03eh,0b6h,016h	; de64  n.u=....u.u.u>..
	defb 075h,017h,075h,014h,075h,014h,075h,03fh,0b6h,011h,075h,010h,075h,014h,075h,016h	; de74  u.u.u.u?..u.u.u.
	defb 06ch,03ch,0b6h,019h,02eh,00bh,075h,014h,075h,00bh,06ch,037h,076h,03eh,0b6h,00bh	; de84  l<....u.u.l7v>..
	defb 075h,014h,075h,011h,06ch,037h,076h,03fh,0b6h,00ah,075h,014h,075h,014h,075h,02eh	; de94  u.u.l7v?..u.u.u.
	defb 076h,03ch,0b6h,011h,075h,005h,075h,010h,075h,034h,076h,037h,076h,01ah,0eeh,019h	; dea4  v<..u.u.u4v7v...
	defb 02eh,00bh,075h,036h,076h,037h,076h,03ch,0b6h,019h,02eh,011h,075h,038h,076h,038h	; deb4  ..u6v7v<....u8v8
	defb 076h,039h,076h,03eh,0b6h,019h,02eh,037h,076h,037h,076h,035h,0b6h,03fh,0b6h,019h	; dec4  v9v>...7v7v5.?..
	defb 02eh,035h,076h,039h,076h,03dh,0b6h,019h,02eh,019h,02eh,02ah,076h,035h,076h,03ch	; ded4  .5v9v=.....*v5v<
	defb 0b6h,019h,02eh,01ah,0eeh,038h,076h,038h,0b6h,039h,0b6h,03eh,0b6h,019h,02eh,037h	; dee4  .....8v8.9.>...7
	defb 0b6h,035h,0b6h,03bh,0b6h,03fh,0b6h,019h,02eh,037h,0b6h,03dh,0b6h,016h,075h,005h	; def4  .5.;.?...7.=..u.
	defb 06eh,004h,06eh,03dh,0b6h,019h,02eh,00ah,075h,014h,075h,014h,075h,03eh,0b6h,016h	; df04  n.n=....u.u.u>..
	defb 075h,017h,075h,014h,075h,016h,06eh,03fh,0b6h,00ah,075h,016h,06ch,010h,065h,00ah	; df14  u.u.u.n?..u.l.e.
	defb 06eh,019h,02eh,00bh,075h,00bh,06ch,00bh,065h,011h,06eh,024h,06eh,017h,075h,00ah	; df24  n...u.l.e.n$n.u.
	defb 06ch,00bh,065h,016h,06eh,025h,06eh,016h,06ch,017h,06ch,00ah,065h,00bh,06eh,026h	; df34  l.e.n%n.l.l.e.n&
	defb 06eh,017h,06ch,01ah,06ch,00ah,065h,00ah,06eh,024h,06eh,005h,06ch,005h,06ch,017h	; df44  n.l.l.e.n$n.l.l.
	defb 065h,00ah,06eh,025h,06eh,005h,035h,004h,035h,010h,035h,011h,02eh,026h,06eh,019h	; df54  e.n%n.5.5.5..&n.
	defb 02eh,01ah,02eh,011h,035h,010h,035h,019h,02eh,019h,02eh,016h,035h,024h,02eh,017h	; df64  ....5.5.....5$..
	defb 035h,019h,02eh,016h,075h,017h,035h,025h,02eh,016h,02eh,019h,076h,00ah,075h,016h	; df74  5...u.5%....v.u.
	defb 06eh,026h,02eh,017h,02eh,016h,075h,017h,075h,00bh,06eh,01ah,0eeh,019h,02eh,00bh	; df84  n&....u.u.n.....
	defb 075h,016h,06eh,017h,06eh,019h,02eh,019h,02eh,00bh,035h,011h,06eh,024h,076h,010h	; df94  u.n.n.....5.n$v.
	defb 06eh,019h,02eh,011h,075h,004h,075h,025h,076h,011h,06eh,010h,06eh,019h,02eh,019h	; dfa4  n...u.u%v.n.n...
	defb 02eh,026h,076h,010h,075h,00ah,06eh,01ah,0eeh,019h,02eh,019h,02eh,00ah,075h,00ah	; dfb4  .&v.u.n.......u.
	defb 02eh,03ch,066h,019h,02eh,016h,075h,017h,075h,00ah,06eh,03dh,066h,01ah,0eeh,00ah	; dfc4  .<f...u.u.n=f...
	defb 075h,016h,02eh,017h,02eh,03eh,066h,016h,075h,017h,075h,00bh,02eh,019h,02eh,03fh	; dfd4  u....>f.u.u....?
	defb 066h,00ah,075h,016h,06eh,017h,02eh,01ah,02eh,019h,02eh,00ah,075h,00bh,06eh,019h	; dfe4  f.u.n.......u.n.
	defb 02eh,019h,02eh,019h,02eh,00bh,075h,00ah,06eh,019h,02eh,012h,06eh,019h,02eh,00bh	; dff4  ......u.n...n...
	defb 075h,011h,06eh,010h,06eh,018h,06eh,01ah,0eeh,00ah,075h,014h,075h,00ah,06eh,000h	; e004  u.n.n.n...u.u.n.
	defb 02eh,019h,02eh,011h,075h,010h,075h,00ah,06eh,000h,02eh,019h,02eh,019h,02eh,00ah	; e014  ....u.u.n.......
	defb 075h,00bh,06eh,000h,02eh,016h,075h,005h,06eh,017h,075h,00ah,06eh,000h,02eh,00bh	; e024  u.n...u.n.u.n...
	defb 075h,014h,075h,014h,075h,00ah,06eh,000h,02eh,011h,075h,010h,075h,016h,06eh,017h	; e034  u.u.u.n...u.u.n.
	defb 06eh,000h,02eh,019h,02eh,00ah,075h,00bh,06eh,01ah,0eeh,000h,02eh,019h,02eh,00ah	; e044  n.....u.n.......
	defb 075h,00ah,06eh,019h,02eh,000h,02eh,019h,02eh,00ah,075h,00bh,06eh,019h,02eh,000h	; e054  u.n.......u.n...
	defb 02eh,019h,02eh,00bh,075h,011h,06eh,010h,06eh,000h,02eh,01ah,0eeh,011h,075h,010h	; e064  ....u.n.n.....u.
	defb 075h,00bh,06eh,000h,02eh,019h,02eh,019h,02eh,00ah,075h,00ah,06eh,000h,02eh,016h	; e074  u.n.......u.n...
	defb 075h,024h,076h,017h,075h,00ah,06eh,000h,02eh,017h,075h,025h,076h,014h,075h,00bh	; e084  u$v.u.n...u%v.u.
	defb 06eh,000h,02eh,016h,06eh,026h,076h,005h,075h,017h,06eh,006h,066h,00ah,06eh,019h	; e094  n...n&v.u.n.f.n.
	defb 02eh,019h,02eh,012h,066h,00ch,066h,011h,06eh,010h,06eh,019h,02eh,018h,066h,000h	; e0a4  ....f.f.n.n...f.
	defb 06eh,014h,075h,00ah,06eh,01ah,0eeh,023h,07eh,01ch,06eh,016h,06eh,017h,06eh,019h	; e0b4  n.u.n..#~.n.n.n.
	defb 02eh,031h,07eh,01dh,06eh,00bh,06eh,019h,02eh,019h,02eh,000h,02eh,000h,02eh,00ah	; e0c4  .1~.n.n.........
	defb 06eh,01eh,0a6h,021h,026h,000h,02eh,000h,02eh,00ah,06eh,020h,066h,022h,026h,000h	; e0d4  n..!&.....n f"&.
	defb 02eh,000h,02eh,00bh,06eh,01fh,02eh,019h,02eh,000h,02eh,000h,02eh,00ah,06eh,019h	; e0e4  ....n.........n.
	defb 02eh,019h,02eh,000h,02eh,000h,02eh,00bh,06eh,019h,02eh,019h,02eh,000h,02eh,000h	; e0f4  ........n.......
	defb 02eh,00bh,06eh,019h,02eh,019h,02eh,000h,02eh,001h,066h,00ah,06eh,019h,02eh,01ah	; e104  ..n.......f.n...
	defb 0eeh,000h,02eh,007h,067h,011h,06eh,010h,06eh,019h,02eh,000h,02eh,00dh,067h,014h	; e114  ....g.n.n.....g.
	defb 075h,00bh,06eh,019h,02eh,000h,02eh,007h,067h,014h,075h,00ah,06eh,019h,02eh,000h	; e124  u.n.....g.u.n...
	defb 02eh,00dh,067h,014h,075h,00ah,06eh,019h,02eh,000h,02eh,007h,067h,016h,06eh,017h	; e134  ..g.u.n.....g.n.
	defb 06eh,019h,02eh,000h,02eh,00dh,067h,00ah,06eh,019h,02eh,019h,02eh,000h,02eh,007h	; e144  n.....g.n.......
	defb 067h,00bh,06eh,01ah,0eeh,019h,02eh,000h,02eh,00dh,067h,00bh,06eh,019h,02eh,019h	; e154  g.n.......g.n...
	defb 02eh,000h,02eh,007h,067h,00ah,06eh,019h,02eh,01ah,0eeh,000h,02eh,00dh,067h,017h	; e164  ....g.n.......g.
	defb 06eh,019h,02eh,019h,02eh,000h,02eh,007h,067h,03ch,03eh,019h,02eh,019h,02eh,000h	; e174  n.......g<>.....
	defb 02eh,00dh,067h,037h,03eh,03eh,03eh,019h,02eh,000h,02eh,007h,067h,039h,03eh,03fh	; e184  ..g7>>>.....g9>?
	defb 03eh,019h,02eh,000h,02eh,00dh,067h,02ch,03eh,03ch,03eh,019h,02eh,000h,02eh,007h	; e194  >.....g,><>.....
	defb 067h,034h,03eh,037h,03eh,03eh,03eh,000h,02eh,002h,067h,037h,03eh,039h,03eh,03fh	; e1a4  g4>7>>>...g7>9>?
	defb 03eh,000h,02eh,008h,0efh,038h,03eh,039h,03eh,03ch,03eh,000h,02eh,00eh,0efh,037h	; e1b4  >....8>9><>....7
	defb 03eh,034h,03eh,035h,03eh,000h,02eh,008h,0efh,02ch,03eh,036h,03eh,037h,03eh,000h	; e1c4  >4>5>....,>6>7>.
	defb 02eh,00eh,0efh,039h,03eh,034h,03eh,039h,03eh,000h,02eh,008h,0efh,037h,07eh,038h	; e1d4  ...9>4>9>....7~8
	defb 03eh,039h,03eh,000h,02eh,00eh,0efh,039h,07eh,037h,03eh,037h,03eh,000h,02eh,008h	; e1e4  >9>....9~7>7>...
	defb 0efh,02dh,03eh,037h,03eh,02eh,03eh,000h,02eh,00eh,0efh,036h,03eh,036h,03eh,037h	; e1f4  .->7>.>....6>6>7
	defb 03eh,000h,02eh,008h,0efh,035h,07eh,034h,03eh,039h,03eh,000h,02eh,00eh,0efh,037h	; e204  >....5~4>9>....7
	defb 07eh,035h,07eh,037h,07eh,000h,02eh,008h,0efh,037h,07eh,02ah,07eh,035h,07eh,000h	; e214  ~5~7~....7~*~5~.
	defb 02eh,00eh,0efh,039h,07eh,037h,07eh,035h,07eh,000h,02eh,008h,0efh,036h,07eh,037h	; e224  ...9~7~5~....6~7
	defb 07eh,037h,07eh,000h,02eh,003h,0efh,034h,07eh,039h,07eh,03dh,03eh,000h,02eh,009h	; e234  ~7~....4~9~=>...
	defb 02eh,038h,07eh,039h,07eh,03eh,03eh,000h,02eh,00fh,02eh,037h,07eh,03bh,07eh,03fh	; e244  .8~9~>>....7~;~?
	defb 03eh,000h,02eh,015h,02eh,039h,07eh,033h,07eh,019h,02eh,000h,02eh,01bh,02eh,03ah	; e254  >....9~3~......:
	defb 07eh,03dh,03eh,019h,02eh,000h,02eh,000h,02eh,033h,07eh,03eh,03eh,019h,02eh,000h	; e264  ~=>......3~>>...
	defb 02eh,006h,02eh,039h,07eh,03fh,03eh,019h,02eh,01ch,02eh,00ch,02eh,03dh,03eh,019h	; e274  ...9~?>......=>.
	defb 02eh,019h,02eh,01dh,02eh,000h,02eh,03ch,03eh,019h,02eh,019h,02eh,000h,02eh,000h	; e284  .......<>.......
	defb 02eh,03dh,03eh,019h,02eh,019h,02eh,000h,02eh,000h,02eh,03eh,03eh,019h,02eh,01ah	; e294  .=>........>>...
	defb 0eeh,000h,02eh,000h,02eh,03fh,03eh,019h,02eh,019h,02eh,000h,02eh,000h,02eh,019h	; e2a4  .....?>.........
	defb 02eh,019h,02eh,019h,02eh,000h,02eh,000h,02eh,01ah,0eeh,019h,02eh,019h,02eh,000h	; e2b4  ................
	defb 02eh,000h,02eh,019h,02eh,019h,02eh,019h,02eh,000h,02eh,000h,02eh,019h,02eh,019h	; e2c4  ................
	defb 02eh,019h,02eh,000h,02eh,000h,02eh,019h,02eh,019h,02eh,01ah,0eeh,000h,02eh,000h	; e2d4  ................
	defb 000h	; e2e4

; ----------------------------------------------------------------------
; DATOS lista_de_enemigos: Tres bytes cada uno: cuantas imagenes despues,
;   quien y por donde, y en que punto
;   0xe2e5..0xe505  (544 bytes)
DATA_lista_de_enemigos:
	defb 066h,04eh,028h,001h,04eh,020h,001h,04eh,040h,002h,04eh,060h,00bh,04fh,038h,00bh	; e2e5  fN(.N .N@.N`.O8.
	defb 04ch,040h,011h,04ch,020h,019h,02ch,0a0h,03fh,04eh,040h,00bh,08ch,030h,001h,080h	; e2f5  L@.L .,.?N@..0..
	defb 058h,014h,04ch,038h,01ah,081h,048h,01ch,04eh,048h,00dh,080h,050h,017h,04ch,040h	; e305  X.L8..H.NH..P.L@
	defb 02dh,04eh,048h,00ah,04fh,048h,021h,04ch,048h,017h,04dh,048h,025h,04eh,040h,029h	; e315  -NH.OH!LH.MH%N@)
	defb 04ch,048h,01eh,04eh,048h,01fh,04ch,048h,024h,04eh,048h,030h,04eh,048h,021h,04dh	; e325  LH.NH.LH$NH0NH!M
	defb 048h,00ch,08dh,040h,001h,04ch,040h,01bh,04eh,050h,027h,04ch,020h,017h,04eh,040h	; e335  H..@.L@.NP'L .N@
	defb 00dh,08ch,048h,019h,04dh,038h,001h,04ch,040h,01fh,08ch,048h,015h,04dh,030h,015h	; e345  ..H.M8.L@..H.M0.
	defb 08ch,040h,016h,04ch,040h,018h,04ch,020h,001h,08ch,020h,03dh,04dh,040h,01bh,08ch	; e355  .@.L@.L .. =M@..
	defb 020h,01eh,04ch,030h,007h,08ch,030h,020h,04eh,038h,01bh,04dh,020h,078h,04fh,070h	; e365   .L0..0 N8.M xOp
	defb 00fh,04dh,028h,009h,08ch,028h,00ch,04dh,020h,009h,04dh,038h,024h,04dh,058h,001h	; e375  .M(..(.M .M8$MX.
	defb 08ch,038h,00bh,04ch,070h,00dh,04dh,038h,00ah,04eh,058h,001h,04eh,068h,00ch,021h	; e385  .8.Lp.M8.NX.Nh.!
	defb 018h,007h,08ch,038h,00ch,04ch,040h,010h,02ch,040h,009h,08ch,060h,012h,04ch,020h	; e395  ...8.L@.,@..`.L 
	defb 010h,04ch,080h,00ah,08ch,048h,001h,021h,060h,018h,04ch,038h,00dh,08ch,070h,009h	; e3a5  .L...H.!`.L8..p.
	defb 02ch,048h,014h,04ch,028h,007h,04ch,068h,009h,04ch,088h,00dh,08ch,068h,001h,08ch	; e3b5  ,H.L(.Lh.L...h..
	defb 020h,00bh,04eh,078h,001h,04fh,028h,00eh,04eh,088h,00bh,08ch,020h,006h,04ch,028h	; e3c5   .Nx.O(.N... .L(
	defb 00ah,021h,090h,012h,04dh,078h,012h,04ch,028h,00ah,041h,070h,00eh,04ch,008h,00dh	; e3d5  .!..Mx.L(.Ap.L..
	defb 08ch,070h,00dh,04ch,010h,001h,04ch,050h,001h,04eh,080h,025h,04ch,008h,007h,08ch	; e3e5  .p.L..LP.N.%L...
	defb 028h,001h,08ch,078h,00bh,01ch,028h,001h,020h,028h,010h,04dh,008h,001h,04dh,060h	; e3f5  (..x..(. (.M..M`
	defb 0b0h,04ch,010h,001h,04ch,070h,001h,08ch,008h,001h,02ch,058h,001h,08ch,068h,018h	; e405  .L..Lp....,X..h.
	defb 04ch,008h,001h,04ch,068h,027h,04ch,008h,006h,04dh,068h,01eh,02ch,0a0h,001h,08ch	; e415  L..Lh'L..Mh.,...
	defb 008h,006h,04ch,008h,001h,04ch,048h,001h,04eh,078h,015h,04ch,018h,007h,04ch,088h	; e425  ..L..LH.Nx.L..L.
	defb 009h,08ch,078h,001h,010h,078h,013h,04eh,088h,014h,04fh,020h,001h,04ch,030h,001h	; e435  ..x..x.N..O .L0.
	defb 04ch,080h,001h,081h,078h,002h,08dh,018h,00eh,04ch,030h,001h,02ch,008h,00ah,04eh	; e445  L...x....L0.,..N
	defb 020h,027h,04dh,080h,009h,04dh,020h,00ch,081h,088h,001h,02ch,040h,001h,010h,018h	; e455   'M..M ....,@...
	defb 00bh,04ch,028h,010h,04eh,078h,022h,04ch,028h,015h,04dh,068h,001h,08ch,028h,001h	; e465  .L(.Nx"L(.Mh..(.
	defb 08ch,088h,027h,04ch,010h,00ah,04eh,078h,001h,041h,058h,066h,010h,038h,011h,04ch	; e475  ..'L..Nx.AXf.8.L
	defb 010h,007h,01ch,078h,007h,04ch,088h,001h,08dh,088h,014h,04ch,008h,008h,04ch,080h	; e485  ...x.L.....L..L.
	defb 032h,04ch,008h,011h,02ch,028h,009h,04eh,008h,001h,04eh,088h,01ah,08ch,088h,001h	; e495  2L..,(.N..N.....
	defb 01ch,0a0h,01ch,04ch,008h,001h,04ch,088h,013h,081h,088h,001h,081h,008h,01eh,04ch	; e4a5  ...L..L........L
	defb 088h,002h,04ch,028h,030h,04ch,038h,001h,04ch,088h,02fh,04ch,060h,001h,04ch,088h	; e4b5  ..L(0L8.L./L`.L.
	defb 028h,04ch,050h,00bh,08ch,088h,00dh,04ch,080h,014h,08ch,080h,013h,04eh,058h,001h	; e4c5  (LP....L.....NX.
	defb 04eh,078h,00ah,02dh,060h,013h,04dh,068h,001h,04ch,078h,00fh,081h,070h,017h,02ch	; e4d5  Nx.-`.Mh.Lx..p.,
	defb 088h,014h,04ch,040h,001h,08ch,058h,034h,08ch,058h,001h,04fh,028h,001h,04ch,038h	; e4e5  ..L@..X4.X.O(.L8
	defb 01dh,08ch,060h,096h,04ch,028h,090h,08ch,020h,00dh,04dh,028h,017h,08ch,028h,0ffh	; e4f5  ..`.L(.. .M(..(.

; ----------------------------------------------------------------------
; DATOS figuras: Enemigos, disparos y jefe
;   0xe505..0xfd65  (6240 bytes)
DATA_figuras:
	defb 04dh,038h,014h,08ch,040h,0a8h,04dh,028h,001h,04dh,038h,0ffh,04dh,030h,001h,04dh	; e505  M8..@.M(.M8.M0.M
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
	defb 020h,001h,04ch,028h,001h,04ch,048h,004h,08dh,030h,001h,08dh,048h,0ffh,000h,000h	; e5d5   .L(.LH..0..H...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5e5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e5f5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e605  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e615  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e625  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e635  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e645  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e655  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e665  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e675  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e685  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e695  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e6b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; e6c5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh	; e6d5  ................
	defb 000h,006h,01ah,02ah,04ah,06ah,0a8h,0d7h,02bh,0cfh,04fh,034h,017h,023h,018h,037h	; e6e5  ...*Jj..+.O4.#.7
	defb 000h,080h,0a0h,0b0h,0a8h,0a8h,058h,0b4h,04ch,0d8h,0d0h,0a8h,0b0h,010h,060h,0f0h	; e6f5  ......X.L.....`.
	defb 038h,03fh,028h,017h,020h,047h,0cfh,0cch,098h,018h,018h,00dh,000h,01ch,038h,000h	; e705  8?(. G........8.
	defb 030h,0f8h,058h,088h,028h,090h,0c8h,0e4h,066h,0c6h,002h,0c0h,0e0h,000h,000h,000h	; e715  0.X.(...f.......
	defb 00fh,039h,065h,0d5h,0b5h,095h,057h,028h,0d4h,030h,0b0h,0cbh,068h,05ch,067h,048h	; e725  .9e...W(.0..h\gH
	defb 0c0h,070h,058h,04ch,054h,054h,0a6h,04ah,0b2h,026h,02ch,054h,04ch,0e8h,098h,008h	; e735  .pXLTT.J.&,TL...
	defb 047h,040h,057h,068h,0dfh,0b8h,030h,033h,067h,0e5h,027h,032h,03fh,063h,046h,07ch	; e745  G@Wh..03g.'2?cF|
	defb 0cch,004h,0a4h,074h,0d4h,06ch,036h,01bh,099h,039h,0edh,037h,010h,0f0h,000h,000h	; e755  ...t.l6..9.7....
	defb 003h,00dh,015h,025h,035h,054h,06bh,015h,067h,027h,01ah,00bh,011h,00ch,01fh,018h	; e765  ...%5Tk.g'......
	defb 040h,050h,058h,054h,054h,02ch,0dah,0a6h,0ech,0e8h,054h,0d8h,088h,030h,0f8h,018h	; e775  @PXTT,....T..0..
	defb 03fh,034h,023h,028h,013h,027h,04eh,0cch,0c6h,080h,007h,00eh,000h,000h,000h,000h	; e785  ?4#(.'N.........
	defb 0fch,02ch,0c4h,014h,0c8h,0e4h,072h,033h,063h,001h,0e0h,070h,000h,000h,000h,000h	; e795  .,....r3c..p....
	defb 01ch,032h,06ah,05ah,0cah,0abh,094h,0eah,098h,0d8h,065h,034h,02eh,033h,020h,067h	; e7a5  .2jZ......e4.3 g
	defb 0b8h,0ach,0a6h,0aah,0aah,0d3h,025h,059h,013h,016h,0aah,026h,074h,0cch,004h,0e6h	; e7b5  ......%Y...&t...
	defb 040h,04bh,05ch,057h,06ch,0d8h,0b1h,033h,039h,06fh,0d8h,011h,01fh,000h,000h,000h	; e7c5  @K\Wl..39o......
	defb 002h,0d2h,03ah,0eah,036h,01bh,08dh,0cch,09ch,0f6h,01bh,088h,0f8h,000h,000h,000h	; e7d5  ..:.6...........
	defb 000h,001h,006h,00ah,012h,01ah,02ah,035h,00ah,033h,013h,00dh,005h,008h,006h,00fh	; e7e5  ......*5.3......
	defb 000h,0a0h,0a8h,0ach,0aah,0aah,016h,0edh,0d3h,0f6h,0f4h,02ah,0ech,0c4h,018h,0ech	; e7f5  ...........*....
	defb 00ch,01fh,01ah,011h,014h,009h,013h,027h,066h,063h,040h,003h,007h,000h,000h,000h	; e805  .......'fc@.....
	defb 01ch,0fch,014h,0e8h,004h,0e2h,0f3h,033h,019h,018h,018h,0b0h,000h,038h,01ch,000h	; e815  .......3.....8..
	defb 003h,00eh,019h,035h,02dh,065h,055h,04ah,075h,04ch,06ch,032h,01ah,017h,019h,010h	; e825  ...5-eUJuLl2....
	defb 0f0h,05ch,056h,053h,055h,055h,0e9h,012h,02ch,009h,00bh,0d5h,013h,03ah,0e6h,012h	; e835  .\VSUU..,....:..
	defb 033h,020h,025h,02eh,02bh,036h,06ch,0d8h,099h,09ch,0b7h,0ech,008h,00fh,000h,000h	; e845  3 %.+6l.........
	defb 0e2h,002h,0eah,016h,0fbh,01dh,00ch,0cch,0e6h,0a7h,0e4h,04ch,0fch,0c6h,062h,03eh	; e855  ...........L..b>
	defb 000h,003h,007h,00fh,00eh,00ch,00ch,006h,007h,01bh,01ch,03eh,03fh,037h,037h,039h	; e865  ...........>?779
	defb 000h,0e0h,0f0h,0f8h,048h,0a8h,008h,0e8h,014h,0b4h,0e4h,00eh,01eh,0fah,0fah,0f4h	; e875  ....H...........
	defb 01eh,00dh,001h,00eh,007h,00bh,00fh,018h,01eh,007h,000h,000h,000h,000h,000h,000h	; e885  ................
	defb 034h,0c0h,034h,0f8h,0b8h,0a0h,01ch,00ch,018h,01eh,003h,000h,000h,000h,000h,000h	; e895  4.4.............
	defb 007h,00ch,018h,010h,011h,013h,013h,019h,038h,024h,063h,041h,040h,048h,048h,046h	; e8a5  ........8$cA@HHF
	defb 0f0h,018h,00ch,004h,0b4h,054h,0f4h,016h,0eah,04ah,01bh,0f1h,0e1h,005h,005h,00bh	; e8b5  .....T...J......
	defb 061h,032h,01eh,011h,018h,014h,030h,027h,021h,038h,00fh,000h,000h,000h,000h,000h	; e8c5  a2....0'!8......
	defb 0cah,03eh,0cah,006h,044h,05eh,0e2h,0b2h,0a7h,0a1h,0bch,007h,000h,000h,000h,000h	; e8d5  .>..D^..........
	defb 000h,003h,007h,00fh,00eh,00ch,00ch,006h,007h,01bh,03ch,03eh,03fh,037h,037h,039h	; e8e5  ..........<>?779
	defb 000h,0e0h,0f0h,0f8h,048h,0a8h,008h,0e8h,014h,0b4h,0e6h,00eh,01eh,0fah,0fah,0f6h	; e8f5  ....H...........
	defb 01eh,00dh,001h,006h,007h,001h,002h,003h,006h,007h,001h,000h,000h,000h,000h,000h	; e905  ................
	defb 036h,0c0h,036h,0fah,0b8h,0c0h,058h,0b0h,03ch,08eh,0c0h,000h,000h,000h,000h,000h	; e915  6.6...X.<.......
	defb 007h,00ch,018h,010h,011h,013h,013h,019h,038h,064h,043h,041h,040h,048h,048h,046h	; e925  ........8dCA@HHF
	defb 0f0h,018h,00ch,004h,0b4h,054h,0f4h,016h,0eah,04bh,019h,0f1h,0e1h,005h,005h,009h	; e935  .....T...K......
	defb 061h,032h,01eh,009h,008h,00eh,005h,00ch,009h,008h,00eh,003h,000h,000h,000h,000h	; e945  a2..............
	defb 0c9h,03fh,0c9h,005h,047h,03ch,0a4h,04eh,0c3h,071h,03fh,0e0h,000h,000h,000h,000h	; e955  .?..G<.N.q?.....
	defb 000h,003h,007h,00fh,00eh,00ch,00ch,006h,037h,03bh,07ch,07eh,07fh,06fh,073h,07ch	; e965  ........7;|~.os|
	defb 000h,0e0h,0f0h,0f8h,048h,0a8h,008h,0e8h,014h,0b4h,0e6h,00eh,01eh,0fah,0fbh,077h	; e975  ....H..........w
	defb 03bh,002h,005h,007h,007h,003h,000h,001h,001h,003h,003h,000h,000h,000h,000h,000h	; e985  ;...............
	defb 0b3h,000h,0f3h,0f1h,0b8h,0d0h,0e0h,028h,0dch,000h,0c0h,0e0h,000h,000h,000h,000h	; e995  .......(........
	defb 007h,00ch,018h,010h,011h,013h,013h,079h,048h,0c4h,083h,081h,080h,090h,08ch,083h	; e9a5  .......yH.......
	defb 0f0h,018h,00ch,004h,0b4h,054h,0f4h,016h,0eah,04bh,019h,0f1h,0e1h,005h,004h,088h	; e9b5  .....T...K......
	defb 0c4h,07dh,00ah,008h,008h,00ch,007h,002h,006h,004h,004h,007h,001h,000h,000h,000h	; e9c5  .}..............
	defb 04ch,0ffh,00ch,00eh,047h,02ch,01ch,0d6h,022h,0feh,030h,010h,0f0h,000h,000h,000h	; e9d5  L...G,..".0.....
	defb 000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,02fh,077h,078h,07fh,05fh,05fh,02fh	; e9e5  ........./wx.__/
	defb 000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0dch,03eh,07eh,0feh,0eeh,0cch,0c0h	; e9f5  ..........>~....
	defb 02fh,000h,00fh,00fh,00bh,004h,00fh,00ch,000h,000h,000h,000h,000h,000h,000h,000h	; ea05  /...............
	defb 08ch,004h,080h,0c0h,0e0h,0c0h,020h,040h,0c0h,0f0h,0c0h,000h,000h,000h,000h,000h	; ea15  ...... @........
	defb 00fh,018h,030h,020h,020h,020h,020h,020h,070h,0d0h,088h,087h,080h,0a0h,0a0h,0d0h	; ea25  ..0     p.......
	defb 0e0h,030h,018h,008h,008h,008h,008h,018h,01eh,023h,0c1h,081h,001h,011h,033h,03eh	; ea35  .0.......#....3>
	defb 050h,07fh,010h,010h,014h,01bh,010h,013h,01fh,001h,001h,001h,000h,000h,000h,000h	; ea45  P...............
	defb 072h,0dah,06eh,030h,010h,030h,0d0h,0b0h,038h,008h,038h,0e0h,000h,000h,000h,000h	; ea55  r.n0.0..8.8.....
	defb 000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,02fh,077h,078h,07fh,05fh,05fh,02fh	; ea65  ........./wx.__/
	defb 000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0c0h,038h,078h,0fch,0fch,0cch,0dch	; ea75  ..........8x....
	defb 00fh,000h,00fh,01fh,01bh,004h,018h,01eh,018h,000h,000h,000h,000h,000h,000h,000h	; ea85  ................
	defb 080h,018h,088h,0c0h,0e0h,0c0h,020h,060h,078h,060h,000h,000h,000h,000h,000h,000h	; ea95  ...... `x`......
	defb 00fh,018h,030h,020h,020h,020h,020h,020h,070h,0d0h,088h,087h,080h,0a0h,0a0h,0d0h	; eaa5  ..0     p.......
	defb 0e0h,030h,018h,008h,008h,008h,008h,018h,010h,03ch,0c4h,086h,002h,002h,032h,022h	; eab5  .0.......<....2"
	defb 070h,01fh,030h,020h,024h,03bh,027h,021h,027h,03ch,000h,000h,000h,000h,000h,000h	; eac5  p.0 $;'!'<......
	defb 07eh,0e4h,074h,03ch,010h,030h,0d0h,09ch,084h,09ch,0f0h,000h,000h,000h,000h,000h	; ead5  ~.t<.0..........
	defb 000h,007h,00fh,01fh,01fh,01fh,01fh,01fh,00fh,02fh,077h,078h,07fh,05fh,01fh,00fh	; eae5  ........./wx._..
	defb 000h,0c0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h,0c0h,030h,078h,0f8h,0f8h,0d8h,0d8h	; eaf5  ..........0x....
	defb 00fh,000h,00fh,01fh,019h,03ch,008h,030h,03ch,030h,000h,000h,000h,000h,000h,000h	; eb05  .....<.0<0......
	defb 0b8h,000h,0b0h,0d0h,0e0h,0d0h,030h,03ch,030h,000h,000h,000h,000h,000h,000h,000h	; eb15  ......0<0.......
	defb 00fh,018h,030h,020h,020h,020h,020h,020h,070h,0d0h,088h,087h,080h,0a0h,0e0h,030h	; eb25  ..0     p......0
	defb 0e0h,030h,018h,008h,008h,008h,008h,018h,010h,038h,0cch,084h,004h,004h,024h,024h	; eb35  .0.......8....$$
	defb 010h,01fh,030h,020h,066h,043h,077h,04eh,042h,04eh,078h,000h,000h,000h,000h,000h	; eb45  ..0 fCwNBNx.....
	defb 044h,0fch,048h,028h,018h,028h,0ceh,042h,04eh,078h,000h,000h,000h,000h,000h,000h	; eb55  D.H(.(.BNx......
	defb 000h,003h,007h,00fh,00fh,00fh,00fh,007h,007h,003h,00ch,01eh,01fh,01fh,01bh,01bh	; eb65  ................
	defb 000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f4h,0eeh,01eh,0feh,0fah,0f8h,0f0h	; eb75  ................
	defb 01dh,000h,00dh,00bh,007h,00bh,00ch,03ch,00ch,000h,000h,000h,000h,000h,000h,000h	; eb85  .......<........
	defb 0f0h,000h,0f0h,0f8h,098h,03ch,010h,00ch,03ch,00ch,000h,000h,000h,000h,000h,000h	; eb95  .....<..<.......
	defb 007h,00ch,018h,010h,010h,010h,010h,018h,008h,01ch,033h,021h,020h,020h,024h,024h	; eba5  ..........3!  $$
	defb 0f0h,018h,00ch,004h,004h,004h,004h,004h,00eh,00bh,011h,0e1h,001h,005h,007h,00ch	; ebb5  ................
	defb 022h,03fh,012h,014h,018h,014h,073h,042h,072h,01eh,000h,000h,000h,000h,000h,000h	; ebc5  "?....sBr.......
	defb 008h,0f8h,00ch,004h,066h,0c2h,0eeh,072h,042h,072h,01eh,000h,000h,000h,000h,000h	; ebd5  ....f..rBr......
	defb 000h,003h,007h,00fh,00fh,00fh,00fh,007h,007h,003h,01ch,01eh,03fh,03fh,033h,03bh	; ebe5  ............??3;
	defb 000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f4h,0eeh,01eh,0feh,0fah,0fah,0f4h	; ebf5  ................
	defb 001h,018h,011h,003h,007h,003h,004h,006h,01eh,006h,000h,000h,000h,000h,000h,000h	; ec05  ................
	defb 0f0h,000h,0f0h,0f8h,0d8h,020h,018h,078h,018h,000h,000h,000h,000h,000h,000h,000h	; ec15  ..... .x........
	defb 007h,00ch,018h,010h,010h,010h,010h,018h,008h,03ch,023h,061h,040h,040h,04ch,044h	; ec25  .........<#a@@LD
	defb 0f0h,018h,00ch,004h,004h,004h,004h,004h,00eh,00bh,011h,0e1h,001h,005h,005h,00bh	; ec35  ................
	defb 07eh,027h,02eh,03ch,008h,00ch,00bh,039h,021h,039h,00fh,000h,000h,000h,000h,000h	; ec45  ~'.<...9!9......
	defb 00eh,0f8h,00ch,004h,024h,0dch,0e4h,084h,0e4h,03ch,000h,000h,000h,000h,000h,000h	; ec55  ....$....<......
	defb 000h,003h,007h,00fh,00fh,00fh,00fh,007h,007h,03bh,07ch,07eh,07fh,077h,033h,003h	; ec65  .........;|~.w3.
	defb 000h,0e0h,0f0h,0f8h,0f8h,0f8h,0f8h,0f8h,0f0h,0f4h,0eeh,01eh,0feh,0fah,0fah,0f4h	; ec75  ................
	defb 031h,020h,001h,003h,007h,003h,004h,002h,003h,00fh,003h,000h,000h,000h,000h,000h	; ec85  1 ..............
	defb 0f4h,000h,0f0h,0f0h,0d0h,020h,0f0h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; ec95  ..... .0........
	defb 007h,00ch,018h,010h,010h,010h,010h,018h,078h,0c4h,083h,081h,080h,088h,0cch,07ch	; eca5  ........x......|
	defb 0f0h,018h,00ch,004h,004h,004h,004h,004h,00eh,00bh,011h,0e1h,001h,005h,005h,00bh	; ecb5  ................
	defb 04eh,05bh,076h,00ch,008h,00ch,00bh,00dh,01ch,010h,01ch,007h,000h,000h,000h,000h	; ecc5  N[v.............
	defb 00ah,0feh,008h,008h,028h,0d8h,008h,0c8h,0f8h,080h,080h,080h,000h,000h,000h,000h	; ecd5  ....(...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00ch,002h,01ah,065h,05fh,00dh,017h	; ece5  ............e_..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0c0h,050h,058h,048h,0b0h,0bch,0e4h	; ecf5  ..........PXH...
	defb 015h,02fh,016h,008h,009h,000h,000h,000h,000h,005h,02ah,010h,020h,015h,002h,000h	; ed05  ./........*. ...
	defb 0f8h,058h,0ech,060h,0c0h,000h,000h,000h,000h,040h,088h,014h,008h,054h,0a0h,000h	; ed15  .X.`.....@...T..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,01fh,013h,03dh,0e5h,09ah,0a0h,0f2h,028h	; ed25  ..........=....(
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e0h,038h,0ach,0a4h,0b4h,04eh,042h,01ah	; ed35  .........8...NB.
	defb 06ah,050h,069h,037h,016h,01fh,000h,000h,00fh,07eh,05fh,06fh,05fh,06fh,03dh,007h	; ed45  jPi7.....~_o_o=.
	defb 006h,0a6h,012h,09eh,030h,0e0h,000h,000h,0e0h,0bch,0f6h,0fah,0feh,0fah,0deh,0f0h	; ed55  ....0...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,017h,02ch,042h,01fh	; ed65  .............,B.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,0c8h,050h,09ch	; ed75  ..............P.
	defb 025h,037h,04fh,013h,01dh,02bh,017h,009h,000h,000h,002h,010h,020h,014h,00ah,000h	; ed85  %7O..+...... ...
	defb 0e0h,0f4h,0d8h,0f4h,054h,0d8h,028h,060h,000h,000h,080h,050h,008h,010h,080h,000h	; ed95  ....T.(`...P....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,03dh,068h,0d3h,0bdh,0e0h	; eda5  ...........=h...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,09ch,0f4h,034h,0aeh,062h	; edb5  .............4.b
	defb 05ah,0c8h,0b0h,0ech,062h,054h,068h,036h,01fh,007h,03fh,06fh,05fh,06fh,035h,01fh	; edc5  Z...bTh6..?o_o5.
	defb 01eh,00ah,026h,00ah,0aah,026h,0d4h,09ch,0f0h,0c0h,078h,0ech,0f4h,0ech,0f8h,0c0h	; edd5  ..&..&....x.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ede5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; edf5  ................
	defb 024h,026h,051h,02dh,04fh,05eh,005h,02fh,04fh,05bh,01ch,02bh,010h,000h,000h,000h	; ee05  $&Q-O^./O[.+....
	defb 040h,050h,0a8h,048h,0d0h,09ah,0eah,074h,0fch,064h,0f8h,050h,020h,080h,000h,000h	; ee15  @P.H...t.d.P ...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07eh	; ee25  ...............~
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e0h	; ee35  ................
	defb 05bh,0d9h,0aeh,0d2h,0b0h,0a1h,0fah,0d0h,0b0h,0a4h,0e3h,074h,06fh,03fh,001h,000h	; ee45  [..........to?..
	defb 0b8h,0ach,054h,0b4h,02fh,065h,015h,08bh,002h,09ah,006h,0fch,0d8h,0f0h,0c0h,000h	; ee55  ..T./e..........
	defb 000h,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh	; ee65  .....?;<.gX??3X?
	defb 000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch	; ee75  ..`....<........
	defb 078h,060h,0c0h,040h,0a0h,062h,046h,0a7h,02dh,015h,019h,00ch,01dh,018h,000h,000h	; ee85  x`.@.bF.-.......
	defb 03eh,006h,003h,002h,084h,086h,0c2h,045h,0a8h,0a8h,098h,0b0h,038h,018h,000h,000h	; ee95  >......E....8...
	defb 007h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h	; eea5  ...8l@DC....@...
	defb 0e0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h	; eeb5  .0..6.".........
	defb 087h,09fh,03fh,0bfh,05fh,09dh,0b9h,058h,0d2h,06ah,026h,033h,022h,027h,03ch,000h	; eec5  ..?._..X.j&3"'<.
	defb 0c1h,0f9h,0fch,0fdh,07bh,079h,03dh,0bah,057h,054h,064h,04ch,0c4h,0e4h,03ch,000h	; eed5  ....{y=.WTdL..<.
	defb 000h,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh	; eee5  .....?;<.gX??3X?
	defb 000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch	; eef5  ..`....<........
	defb 078h,060h,0c0h,040h,0a2h,066h,046h,0a7h,02dh,015h,015h,018h,00dh,01ch,018h,000h	; ef05  x`.@.fF.-.......
	defb 03eh,006h,003h,082h,084h,0c6h,0c2h,045h,0a4h,0a8h,0a8h,098h,030h,038h,018h,000h	; ef15  >......E....08..
	defb 007h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h	; ef25  ...8l@DC....@...
	defb 0e0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h	; ef35  .0..6.".........
	defb 087h,09fh,03fh,0bfh,05dh,099h,0b9h,058h,0d2h,06ah,02ah,027h,032h,023h,026h,03ch	; ef45  ..?.]..X.j*'2#&<
	defb 0c1h,0f9h,0fch,07dh,07bh,039h,03dh,0bah,05bh,056h,054h,064h,0cch,0c4h,064h,03ch	; ef55  ...}{9=.[VTd..d<
	defb 003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh,03fh	; ef65  ....?;<.gX??3X??
	defb 0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch,0fch	; ef75  .`....<.........
	defb 078h,0e0h,040h,080h,062h,046h,0a7h,025h,02dh,015h,014h,019h,018h,00ch,01ch,018h	; ef85  x.@.bF.%-.......
	defb 03eh,007h,002h,082h,086h,0c2h,043h,0a4h,0a4h,0a8h,0a8h,018h,018h,030h,038h,018h	; ef95  >.....C......08.
	defb 00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h,0c0h	; efa5  ..8l@DC....@....
	defb 030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h,003h	; efb5  0..6."..........
	defb 087h,01fh,0bfh,07fh,09dh,0b9h,058h,0dah,052h,06ah,02bh,026h,027h,032h,022h,026h	; efc5  ......X.Rj+&'2"&
	defb 0c1h,0f8h,0fdh,07dh,079h,03dh,0bch,05bh,05ah,056h,054h,0e4h,0e4h,04ch,044h,064h	; efd5  ...}y=.[ZVT..LDd
	defb 007h,00ch,009h,039h,06ch,040h,044h,043h,060h,058h,047h,041h,044h,062h,071h,0cch	; efe5  ...9l@DC`XGADbq.
	defb 0e0h,030h,090h,01ch,036h,002h,022h,0c2h,006h,01bh,0e1h,083h,00dh,018h,0c5h,083h	; eff5  .0..6.".........
	defb 08dh,09bh,0f1h,08eh,097h,033h,0d7h,051h,065h,02bh,063h,045h,07ch,005h,006h,003h	; f005  .....3.Qe+cE|...
	defb 0b1h,0d9h,08fh,071h,0e9h,0cch,0ebh,08ah,0a6h,0d4h,0c6h,0a2h,03eh,0a0h,060h,0c0h	; f015  ...q........>.`.
	defb 000h,003h,006h,006h,013h,03fh,03bh,03ch,01fh,027h,038h,03eh,03bh,01dh,00eh,033h	; f025  .....?;<.'8>;..3
	defb 000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e4h,01eh,07ch,0f2h,0e7h,03ah,07ch	; f035  ..`....<...|..:|
	defb 072h,064h,00eh,071h,068h,0cch,028h,02eh,01ah,014h,01ch,03ah,003h,002h,001h,000h	; f045  rd.qh.(....:....
	defb 04eh,026h,070h,08eh,016h,033h,014h,074h,058h,028h,038h,05ch,0c0h,040h,080h,000h	; f055  N&p..3.tX(8\.@..
	defb 007h,00ch,009h,039h,06ch,040h,044h,043h,060h,058h,047h,041h,044h,062h,071h,0cch	; f065  ...9l@DC`XGADbq.
	defb 0e0h,030h,090h,01ch,036h,002h,022h,0c2h,006h,01bh,0e1h,083h,00dh,018h,0c5h,083h	; f075  .0..6.".........
	defb 08bh,091h,0eeh,097h,093h,037h,0d1h,055h,053h,063h,02dh,02ch,065h,046h,07fh,000h	; f085  .....7.USc-,eF..
	defb 0d1h,089h,077h,0e9h,0c9h,0ech,08bh,0aah,0cah,0c6h,0b4h,034h,0a6h,062h,0feh,000h	; f095  ..w........4.b..
	defb 000h,003h,006h,006h,013h,03fh,03bh,03ch,01fh,027h,038h,03eh,03bh,01dh,00eh,033h	; f0a5  .....?;<.'8>;..3
	defb 000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e4h,01eh,07ch,0f2h,0e7h,03ah,07ch	; f0b5  ..`....<...|..:|
	defb 074h,06eh,011h,068h,06ch,0c8h,02eh,02ah,02ch,01ch,012h,013h,01ah,039h,000h,000h	; f0c5  tn.hl..*,....9..
	defb 02eh,076h,088h,016h,036h,013h,074h,054h,034h,038h,048h,0c8h,058h,09ch,000h,000h	; f0d5  .v..6.tT48H.X...
	defb 00ch,009h,039h,06ch,040h,044h,043h,060h,058h,047h,041h,044h,062h,031h,06ch,046h	; f0e5  ..9l@DC`XGADb1lF
	defb 030h,090h,01ch,036h,002h,022h,0c2h,006h,01bh,0e1h,083h,00dh,018h,0c5h,083h,0a2h	; f0f5  0..6."..........
	defb 0cdh,08bh,091h,0eeh,097h,093h,037h,0d1h,055h,05bh,063h,02dh,02ch,02dh,066h,047h	; f105  ......7.U[c-,-fG
	defb 0b3h,0d1h,089h,077h,0e9h,0c9h,0ech,08bh,0aah,0dah,0c6h,0b4h,034h,0b4h,066h,0e2h	; f115  ...w........4.f.
	defb 003h,006h,006h,013h,03fh,03bh,03ch,01fh,027h,038h,03eh,03bh,01dh,00eh,013h,039h	; f125  ....?;<.'8>;...9
	defb 0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e4h,01eh,07ch,0f2h,0e7h,03ah,07ch,05ch	; f135  .`....<...|..:|\
	defb 032h,074h,06eh,011h,068h,06ch,0c8h,02eh,02ah,024h,01ch,012h,013h,012h,019h,038h	; f145  2tn.hl..*$.....8
	defb 04ch,02eh,076h,088h,016h,036h,013h,074h,054h,024h,038h,048h,0c8h,048h,098h,01ch	; f155  L.v..6.tT$8H.H..
	defb 007h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h	; f165  ...8l@DC....@...
	defb 0e0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h	; f175  .0..6.".........
	defb 087h,09fh,03fh,0bfh,05fh,09dh,0b9h,058h,0d2h,06ah,026h,033h,022h,027h,03ch,000h	; f185  ..?._..X.j&3"'<.
	defb 0c1h,0f9h,0fch,0fdh,07bh,079h,03dh,0bah,057h,054h,064h,04ch,0c4h,0e4h,03ch,000h	; f195  ....{y=.WTdL..<.
	defb 000h,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh	; f1a5  .....?;<.gX??3X?
	defb 000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch	; f1b5  ..`....<........
	defb 078h,060h,0c0h,040h,0a0h,062h,046h,0a7h,02dh,015h,019h,00ch,01dh,018h,000h,000h	; f1c5  x`.@.bF.-.......
	defb 03eh,006h,003h,002h,084h,086h,0c2h,045h,0a8h,0a8h,098h,0b0h,038h,018h,000h,000h	; f1d5  >......E....8...
	defb 007h,00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h	; f1e5  ...8l@DC....@...
	defb 0e0h,030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h	; f1f5  .0..6.".........
	defb 087h,09fh,03fh,0bfh,05dh,099h,0b9h,058h,0d2h,06ah,02ah,027h,032h,023h,026h,03ch	; f205  ..?.]..X.j*'2#&<
	defb 0c1h,0f9h,0fch,07dh,07bh,039h,03dh,0bah,05bh,056h,054h,064h,0cch,0c4h,064h,03ch	; f215  ...}{9=.[VTd..d<
	defb 000h,003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh	; f225  .....?;<.gX??3X?
	defb 000h,0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch	; f235  ..`....<........
	defb 078h,060h,0c0h,040h,0a2h,066h,046h,0a7h,02dh,015h,015h,018h,00dh,01ch,018h,000h	; f245  x`.@.fF.-.......
	defb 03eh,006h,003h,082h,084h,0c6h,0c2h,045h,0a4h,0a8h,0a8h,098h,030h,038h,018h,000h	; f255  >......E....08..
	defb 00ch,009h,038h,06ch,040h,044h,043h,0e0h,098h,0a7h,0c0h,040h,0cch,0a7h,0c0h,0c0h	; f265  ..8l@DC....@....
	defb 030h,090h,01ch,036h,002h,022h,0c2h,007h,019h,0e9h,005h,003h,013h,0f5h,003h,003h	; f275  0..6."..........
	defb 087h,01fh,0bfh,07fh,09dh,0b9h,058h,0dah,052h,06ah,02bh,026h,027h,032h,022h,026h	; f285  ......X.Rj+&'2"&
	defb 0c1h,0f8h,0fdh,07dh,079h,03dh,0bch,05bh,05ah,056h,054h,0e4h,0e4h,04ch,044h,064h	; f295  ...}y=.[ZVT..LDd
	defb 003h,006h,007h,013h,03fh,03bh,03ch,01fh,067h,058h,03fh,03fh,033h,058h,03fh,03fh	; f2a5  ....?;<.gX??3X??
	defb 0c0h,060h,0e0h,0c8h,0fch,0dch,03ch,0f8h,0e6h,016h,0fah,0fch,0ech,00ah,0fch,0fch	; f2b5  .`....<.........
	defb 078h,0e0h,040h,080h,062h,046h,0a7h,025h,02dh,015h,014h,019h,018h,00ch,01ch,018h	; f2c5  x.@.bF.%-.......
	defb 03eh,007h,002h,082h,086h,0c2h,043h,0a4h,0a4h,0a8h,0a8h,018h,018h,030h,038h,018h	; f2d5  >.....C......08.
	defb 000h,000h,001h,001h,001h,001h,007h,00dh,00eh,007h,003h,004h,00fh,00dh,01ah,01dh	; f2e5  ................
	defb 000h,0c0h,020h,0e0h,0e0h,0e0h,0f8h,0ech,01ch,0f8h,0f0h,00ch,0feh,0f6h,076h,08eh	; f2f5  .. ...........v.
	defb 00eh,000h,001h,003h,007h,003h,000h,003h,007h,000h,000h,000h,000h,000h,000h,000h	; f305  ................
	defb 0e4h,038h,0ceh,0b0h,018h,098h,01ch,0b8h,000h,038h,01ch,000h,000h,000h,000h,000h	; f315  .8.......8......
	defb 001h,003h,002h,002h,002h,00eh,018h,012h,011h,018h,00ch,01bh,010h,032h,025h,022h	; f325  .............2%"
	defb 0e0h,030h,0d0h,010h,010h,01ch,006h,012h,0e2h,006h,00eh,0f3h,001h,009h,089h,071h	; f335  .0.............q
	defb 031h,01fh,006h,00ch,008h,00ch,007h,00ch,008h,00fh,000h,000h,000h,000h,000h,000h	; f345  1...............
	defb 01bh,0c7h,031h,04fh,0e4h,066h,0e2h,046h,0fch,0c6h,062h,03eh,000h,000h,000h,000h	; f355  ..1O.f.F..b>....
	defb 000h,001h,002h,003h,003h,003h,00fh,01bh,01ch,00fh,007h,008h,01fh,01bh,034h,03bh	; f365  ..............4;
	defb 000h,080h,040h,0c0h,0c0h,0c0h,0f0h,0d8h,038h,0f0h,0e0h,018h,0fch,0ech,0ech,01ch	; f375  ..@.....8.......
	defb 01dh,000h,007h,00eh,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h,000h,000h,000h	; f385  ................
	defb 0c8h,070h,09ch,066h,030h,038h,070h,000h,070h,038h,000h,000h,000h,000h,000h,000h	; f395  .p.f08p.p8......
	defb 003h,006h,005h,004h,004h,01ch,030h,024h,023h,030h,018h,037h,020h,064h,04bh,044h	; f3a5  ......0$#0.7 dKD
	defb 0c0h,060h,0a0h,020h,020h,038h,00ch,024h,0c4h,00ch,01ch,0e6h,002h,012h,012h,0e2h	; f3b5  .`.  8.$........
	defb 062h,03fh,018h,011h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h,000h,000h,000h	; f3c5  b?..3#1.1#>.....
	defb 036h,08eh,063h,099h,0cfh,0c4h,08ch,0f8h,08ch,0c4h,07ch,000h,000h,000h,000h,000h	; f3d5  6.c.......|.....
	defb 000h,003h,004h,007h,007h,007h,01fh,037h,038h,01fh,00fh,010h,03fh,037h,069h,076h	; f3e5  .......78...?7iv
	defb 000h,000h,080h,080h,080h,080h,0e0h,0b0h,070h,0e0h,0c0h,030h,0f8h,0d8h,0d8h,038h	; f3f5  ........p..0...8
	defb 03bh,000h,007h,00eh,00ch,00ch,01ch,00eh,000h,00eh,01ch,000h,000h,000h,000h,000h	; f405  ;...............
	defb 090h,0e0h,038h,0c0h,070h,0e0h,000h,0e0h,070h,000h,000h,000h,000h,000h,000h,000h	; f415  ..8.p...p.......
	defb 007h,00ch,00bh,008h,008h,038h,060h,048h,047h,060h,030h,06fh,040h,0c8h,096h,089h	; f425  .....8`HG`0o@...
	defb 080h,0c0h,040h,040h,040h,070h,018h,048h,088h,018h,038h,0cch,004h,024h,024h,0c4h	; f435  ..@@@p.H..8..$$.
	defb 0c4h,07fh,018h,011h,013h,033h,023h,031h,01fh,031h,023h,03eh,000h,000h,000h,000h	; f445  .....3#1.1#>....
	defb 06ch,01ch,0c4h,03ch,088h,018h,0f0h,018h,088h,0f8h,000h,000h,000h,000h,000h,000h	; f455  l..<............
	defb 0ffh,000h,016h,016h,03fh,000h,0feh,000h,077h,077h,09fh,080h,0feh,000h,0f7h,0f7h	; f465  ....?...ww......
	defb 0dfh,0c0h,0feh,000h,0f7h,0f7h,0dfh,0c0h,0feh,000h,080h,080h,05fh,040h,0f8h,000h	; f475  ............_@..
	defb 080h,080h,05fh,040h,0f3h,003h,080h,080h,04fh,040h,0e4h,004h,052h,052h,0a7h,0a0h	; f485  .._@....O@..RR..
	defb 0e8h,008h,040h,040h,093h,090h,0e8h,008h,02dh,02dh,009h,008h,0e8h,008h,012h,012h	; f495  ..@@....--......
	defb 005h,004h,0e8h,008h,00ch,00ch,005h,004h,0e4h,004h,092h,092h,024h,024h,0e5h,005h	; f4a5  ............$$..
	defb 012h,012h,012h,012h,029h,009h,02dh,02dh,012h,012h,089h,089h,02dh,02dh,024h,024h	; f4b5  ....).--....--$$
	defb 05ah,05ah,0adh,0adh,045h,044h,03eh,03eh,0a1h,0a1h,089h,088h,0bch,03ch,040h,040h	; f4c5  ZZ..ED>>.....<@@
	defb 0cbh,0c8h,0bdh,03ch,07fh,07fh,0f3h,0f0h,098h,018h,07fh,07fh,0e7h,0e0h,0c2h,000h	; f4d5  ...<............
	defb 080h,080h,04fh,040h,0feh,000h,08eh,08eh,02fh,020h,0feh,000h,091h,091h,02fh,020h	; f4e5  ..O@..../ ..../ 
	defb 0fch,000h,095h,091h,02fh,020h,0fdh,001h,024h,020h,0cfh,0c0h,0fdh,001h,02dh,021h	; f4f5  ..../ ..$ ....-!
	defb 0e7h,0e0h,0fdh,001h,02ch,020h,0f7h,0f0h,0fch,000h,0ceh,0c0h,077h,070h,0f9h,001h	; f505  ...., ......wp..
	defb 0efh,0e0h,007h,000h,0fbh,003h,0cfh,0c0h,0ffh,000h,0fbh,003h,09fh,080h,0ffh,000h	; f515  ................
	defb 0ffh,000h,016h,016h,03fh,000h,0feh,000h,077h,077h,09fh,080h,0feh,000h,0f7h,0f7h	; f525  ....?...ww......
	defb 0dfh,0c0h,0feh,000h,0f7h,0f7h,0dfh,0c0h,0feh,000h,080h,080h,05fh,040h,0feh,000h	; f535  ............_@..
	defb 080h,080h,05fh,040h,0f8h,000h,080h,080h,047h,040h,0f3h,003h,052h,052h,0b3h,0b0h	; f545  .._@....G@..RR..
	defb 0e4h,004h,040h,040h,089h,088h,0e8h,008h,02dh,02dh,005h,004h,0e8h,008h,012h,012h	; f555  ..@@....--......
	defb 005h,004h,0e8h,008h,00ch,00ch,005h,004h,0e4h,004h,092h,092h,044h,044h,0e5h,005h	; f565  ............DD..
	defb 012h,012h,022h,022h,029h,009h,01eh,01eh,022h,022h,089h,089h,02dh,02dh,022h,022h	; f575  .."")...""..--""
	defb 05ah,05ah,0adh,0adh,042h,042h,03eh,03eh,0a1h,0a1h,06ch,06ch,0bch,03ch,040h,040h	; f585  ZZ..BB>>..ll.<@@
	defb 0b9h,0b8h,0bdh,03ch,07fh,07fh,0b3h,0b0h,098h,018h,07fh,07fh,087h,080h,0c2h,000h	; f595  ...<............
	defb 080h,080h,05fh,040h,0fch,000h,08ch,08ch,04fh,040h,0fdh,001h,012h,012h,02fh,020h	; f5a5  .._@....O@..../ 
	defb 0fdh,001h,021h,021h,02fh,020h,0fdh,001h,02dh,021h,02fh,020h,0fch,000h,0cch,0c0h	; f5b5  ..!!/ ..-!/ ....
	defb 0cfh,0c0h,0f9h,001h,0edh,0e1h,0e7h,0e0h,0fbh,003h,0cch,0c0h,0f7h,0f0h,0fbh,003h	; f5c5  ................
	defb 09eh,080h,077h,070h,0f8h,000h,03fh,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f5d5  ..wp..?.........
	defb 0ffh,000h,016h,016h,03fh,000h,0feh,000h,077h,077h,09fh,080h,0feh,000h,0f7h,0f7h	; f5e5  ....?...ww......
	defb 0dfh,0c0h,0feh,000h,0f7h,0f7h,0dfh,0c0h,0feh,000h,080h,080h,05fh,040h,0feh,000h	; f5f5  ............_@..
	defb 080h,080h,047h,040h,0fch,000h,080h,080h,073h,070h,0f9h,001h,052h,052h,089h,088h	; f605  ..G@....sp..RR..
	defb 0f2h,002h,040h,040h,085h,084h,0e4h,004h,02dh,02dh,005h,004h,0e8h,008h,012h,012h	; f615  ..@@....--......
	defb 005h,004h,0e8h,008h,00ch,00ch,005h,004h,0e8h,008h,092h,092h,044h,044h,0e5h,005h	; f625  ............DD..
	defb 012h,012h,02ah,02ah,0e5h,005h,02dh,02dh,022h,022h,029h,009h,02dh,02dh,022h,022h	; f635  ..**..--"").--""
	defb 089h,089h,0adh,0adh,052h,052h,05ah,05ah,0a1h,0a1h,05ch,05ch,03ch,03ch,040h,040h	; f645  ....RRZZ..\\<<@@
	defb 099h,098h,0bdh,03ch,07fh,07fh,083h,080h,0bch,03ch,07fh,07fh,09fh,080h,098h,018h	; f655  ...<.....<......
	defb 080h,080h,05fh,040h,0c0h,000h,08ch,08ch,05fh,040h,0fdh,001h,014h,014h,05fh,040h	; f665  .._@...._@...._@
	defb 0fdh,001h,022h,022h,04fh,040h,0fch,000h,0cah,0c2h,02fh,020h,0f9h,001h,0e9h,0e1h	; f675  ..""O@..../ ....
	defb 02fh,020h,0fbh,003h,0cdh,0c1h,02fh,020h,0fbh,003h,09ch,080h,0cfh,0c0h,0f8h,000h	; f685  / ..../ ........
	defb 03dh,001h,0e7h,0e0h,0ffh,000h,0fch,000h,0f7h,0f0h,0ffh,000h,0feh,000h,077h,070h	; f695  =.............wp
	defb 0ffh,000h,080h,000h,0ffh,000h,0feh,000h,03eh,03eh,07fh,000h,0fch,000h,0f9h,0f9h	; f6a5  ........>>......
	defb 03fh,000h,0fdh,001h,0e7h,0e7h,0bfh,080h,0fdh,001h,05fh,05fh,0bfh,080h,0fdh,001h	; f6b5  ?.........__....
	defb 003h,003h,0bfh,080h,0f1h,001h,001h,001h,0bfh,080h,0e7h,007h,043h,043h,0bfh,080h	; f6c5  ............CC..
	defb 0e9h,009h,00bh,00bh,01fh,000h,0e8h,008h,082h,082h,0cfh,0c0h,0e8h,008h,0a4h,0a4h	; f6d5  ................
	defb 02fh,020h,0c8h,008h,048h,048h,02fh,020h,0d2h,012h,0b0h,0b0h,02fh,020h,0d1h,011h	; f6e5  / ..HH/ ..../ ..
	defb 049h,049h,02fh,020h,0d5h,015h,069h,069h,02fh,020h,096h,016h,069h,069h,02fh,020h	; f6f5  II/ ..ii/ ..ii/ 
	defb 0bah,03ah,063h,063h,02fh,020h,0bah,03ah,074h,074h,04fh,040h,0bbh,03bh,096h,096h	; f705  .:cc/ .:ttO@.;..
	defb 05fh,040h,095h,015h,0e3h,0e3h,09fh,080h,0c5h,005h,0ffh,0ffh,03fh,000h,0f2h,002h	; f715  _@..........?...
	defb 07fh,07fh,07fh,000h,0fah,002h,01eh,01eh,07fh,000h,0f2h,002h,041h,041h,07fh,000h	; f725  ............AA..
	defb 0f4h,004h,0a2h,0a2h,07fh,000h,0f4h,004h,092h,092h,0ffh,000h,0f5h,005h,00ah,00ah	; f735  ................
	defb 0ffh,000h,0e6h,006h,066h,006h,07fh,000h,08fh,00fh,00fh,00fh,07fh,000h,0beh,03eh	; f745  ....f..........>
	defb 03eh,03eh,07fh,000h,098h,018h,098h,018h,0ffh,000h,0c3h,000h,0c3h,000h,0ffh,000h	; f755  >>..............
	defb 0feh,000h,03eh,03eh,07fh,000h,0fch,000h,0f9h,0f9h,03fh,000h,0fdh,001h,0e7h,0e7h	; f765  ..>>......?.....
	defb 0bfh,080h,0fdh,001h,05fh,05fh,0bfh,080h,0f1h,001h,003h,003h,0bfh,080h,0e5h,005h	; f775  ....__..........
	defb 001h,001h,0bfh,080h,0cbh,00bh,043h,043h,0bfh,080h,0d1h,011h,00bh,00bh,01fh,000h	; f785  ......CC........
	defb 0d0h,010h,082h,082h,0cfh,0c0h,0d0h,010h,0a4h,0a4h,027h,020h,0d4h,014h,048h,048h	; f795  ..........' ..HH
	defb 017h,010h,0d4h,014h,0b0h,0b0h,017h,010h,0d5h,015h,048h,048h,093h,090h,0d5h,015h	; f7a5  ..........HH....
	defb 068h,068h,04bh,048h,0d6h,016h,068h,068h,08bh,088h,09ah,01ah,064h,064h,093h,090h	; f7b5  hhKH..hh....dd..
	defb 0beh,03eh,075h,075h,057h,050h,0bfh,03fh,094h,094h,097h,090h,0bdh,03dh,0e3h,0e3h	; f7c5  .>uuWP.?.....=..
	defb 067h,060h,099h,019h,0feh,0feh,00fh,000h,0c2h,002h,07eh,07eh,0ffh,000h,0fah,002h	; f7d5  g`........~~....
	defb 01ch,01ch,0ffh,000h,0fah,002h,042h,042h,0ffh,000h,0f9h,001h,0a2h,0a2h,0ffh,000h	; f7e5  ......BB........
	defb 0f2h,002h,022h,022h,0ffh,000h,0c7h,007h,094h,094h,0ffh,000h,0dfh,01fh,00ch,00ch	; f7f5  ..""............
	defb 0ffh,000h,0cch,00ch,01eh,01eh,0ffh,000h,0e1h,000h,07ch,07ch,0ffh,000h,0ffh,000h	; f805  ..........||....
	defb 031h,030h,0ffh,000h,0ffh,000h,087h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; f815  10..............
	defb 0ffh,000h,080h,000h,0ffh,000h,0feh,000h,03eh,03eh,07fh,000h,0fch,000h,0f9h,0f9h	; f825  ........>>......
	defb 03fh,000h,0fdh,001h,0e7h,0e7h,0bfh,080h,0fdh,001h,05fh,05fh,0bfh,080h,0fdh,001h	; f835  ?.........__....
	defb 003h,003h,0bfh,080h,0f1h,001h,001h,001h,0bfh,080h,0e7h,007h,043h,043h,0bfh,080h	; f845  ............CC..
	defb 0c9h,009h,00bh,00bh,01fh,000h,0d0h,010h,082h,082h,0c7h,0c0h,0d0h,010h,0a4h,0a4h	; f855  ................
	defb 037h,030h,090h,010h,048h,048h,017h,010h,0a4h,024h,0b0h,0b0h,017h,010h,0a5h,025h	; f865  70..HH...$.....%
	defb 049h,049h,027h,020h,025h,025h,069h,069h,0a7h,0a0h,04ah,04ah,068h,068h,097h,090h	; f875  II' %%ii..JJhh..
	defb 0eah,0eah,064h,064h,093h,090h,0f2h,0f2h,075h,075h,06bh,068h,0f3h,0f3h,095h,095h	; f885  ..dd....uukh....
	defb 04bh,048h,065h,065h,0e2h,0e2h,03bh,038h,005h,005h,0feh,0feh,083h,000h,0f2h,002h	; f895  KHee..;8........
	defb 07eh,07eh,0ffh,000h,0fah,002h,01ch,01ch,0ffh,000h,0f9h,001h,042h,042h,0ffh,000h	; f8a5  ~~..........BB..
	defb 0fdh,001h,022h,022h,0ffh,000h,0f1h,001h,0a4h,0a4h,0ffh,000h,0f7h,007h,0a5h,0a4h	; f8b5  ..""............
	defb 0ffh,000h,0f3h,003h,025h,024h,0ffh,000h,0f8h,000h,029h,028h,0ffh,000h,0feh,000h	; f8c5  ....%$....)(....
	defb 03dh,03ch,0ffh,000h,0feh,000h,0f9h,0f8h,0ffh,000h,0feh,000h,063h,060h,0ffh,000h	; f8d5  =<..........c`..
	defb 0ffh,000h,001h,000h,0ffh,000h,0feh,000h,07ch,07ch,07fh,000h,0fch,000h,09fh,09fh	; f8e5  ........||......
	defb 03fh,000h,0fdh,001h,0e7h,0e7h,0bfh,080h,0fdh,001h,0fah,0fah,0bfh,080h,0fdh,001h	; f8f5  ?...............
	defb 0c0h,0c0h,0bfh,080h,0fdh,001h,080h,080h,08fh,080h,0fdh,001h,0c2h,0c2h,0e7h,0e0h	; f905  ................
	defb 0f8h,000h,0d0h,0d0h,093h,090h,0e3h,003h,041h,041h,00bh,008h,0ech,00ch,025h,025h	; f915  ........AA....%%
	defb 00bh,008h,0e8h,008h,012h,012h,009h,008h,0e8h,008h,00dh,00dh,025h,024h,0e4h,004h	; f925  ............%$..
	defb 092h,092h,0a5h,0a4h,0e5h,005h,096h,096h,0a4h,0a4h,029h,009h,016h,016h,052h,052h	; f935  ..........)...RR
	defb 089h,089h,026h,026h,056h,056h,05ah,05ah,0aeh,0aeh,04eh,04eh,03eh,03eh,0a9h,0a9h	; f945  ..&&VVZZ..NN>>..
	defb 0c4h,0c4h,0bch,03ch,047h,047h,0a1h,0a0h,0bdh,03ch,07fh,07fh,0afh,0a0h,099h,018h	; f955  ...<GG...<......
	defb 07eh,07eh,04fh,040h,0c3h,000h,038h,038h,05fh,040h,0ffh,000h,042h,042h,09fh,080h	; f965  ~~O@..88_@..BB..
	defb 0ffh,000h,044h,044h,0bfh,080h,0ffh,000h,025h,025h,08fh,080h,0ffh,000h,0a5h,025h	; f975  ..DD....%%.....%
	defb 0efh,0e0h,0ffh,000h,0a4h,024h,0cfh,0c0h,0ffh,000h,094h,014h,01fh,000h,0ffh,000h	; f985  .....$..........
	defb 0bch,03ch,07fh,000h,0ffh,000h,09fh,01fh,07fh,000h,0ffh,000h,0c6h,006h,07fh,000h	; f995  .<..............
	defb 0feh,000h,07ch,07ch,07fh,000h,0fch,000h,09fh,09fh,03fh,000h,0fdh,001h,0e7h,0e7h	; f9a5  ..||......?.....
	defb 0bfh,080h,0fdh,001h,0fah,0fah,0bfh,080h,0fdh,001h,0c0h,0c0h,08fh,080h,0fdh,001h	; f9b5  ................
	defb 080h,080h,0a7h,0a0h,0fdh,001h,0c2h,0c2h,0d3h,0d0h,0f8h,000h,0d0h,0d0h,08bh,088h	; f9c5  ................
	defb 0f3h,003h,041h,041h,00bh,008h,0e4h,004h,025h,025h,00bh,008h,0e8h,008h,012h,012h	; f9d5  ..AA....%%......
	defb 02bh,028h,0e8h,008h,00dh,00dh,02bh,028h,0c9h,009h,012h,012h,0abh,0a8h,0d2h,012h	; f9e5  +(....+(........
	defb 016h,016h,0abh,0a8h,0d1h,011h,016h,016h,07bh,078h,089h,009h,026h,026h,05bh,058h	; f9f5  ........{x..&&[X
	defb 0b6h,036h,0aeh,0aeh,043h,040h,08fh,00fh,029h,029h,0cfh,0c0h,0efh,00fh,047h,047h	; fa05  .6..C@..))....GG
	defb 0afh,0a0h,0efh,00fh,07fh,07fh,0afh,0a0h,0e6h,006h,07eh,07eh,04fh,040h,0f0h,000h	; fa15  ..........~~O@..
	defb 038h,038h,05fh,040h,0ffh,000h,042h,042h,05fh,040h,0ffh,000h,045h,045h,09fh,080h	; fa25  88_@..BB_@..EE..
	defb 0ffh,000h,044h,044h,04fh,040h,0ffh,000h,029h,029h,0e3h,0e0h,0ffh,000h,030h,030h	; fa35  ..DDO@..))....00
	defb 0fbh,0f8h,0ffh,000h,078h,078h,033h,030h,0ffh,000h,03eh,03eh,087h,000h,0ffh,000h	; fa45  ....xx30..>>....
	defb 08ch,00ch,0ffh,000h,0ffh,000h,0e1h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fa55  ................
	defb 0ffh,000h,001h,000h,0ffh,000h,0feh,000h,07ch,07ch,07fh,000h,0fch,000h,09fh,09fh	; fa65  ........||......
	defb 03fh,000h,0fdh,001h,0e7h,0e7h,0bfh,080h,0fdh,001h,0fah,0fah,0bfh,080h,0fdh,001h	; fa75  ?...............
	defb 0c0h,0c0h,0bfh,080h,0fdh,001h,080h,080h,08fh,080h,0fdh,001h,0c2h,0c2h,0e7h,0e0h	; fa85  ................
	defb 0f8h,000h,0d0h,0d0h,097h,090h,0f3h,003h,041h,041h,017h,010h,0f4h,004h,025h,025h	; fa95  ........AA....%%
	defb 017h,010h,0f4h,004h,012h,012h,013h,010h,0f4h,004h,00dh,00dh,04bh,048h,0f4h,004h	; faa5  ............KH..
	defb 092h,092h,08bh,088h,0f4h,004h,096h,096h,0abh,0a8h,0f4h,004h,096h,096h,069h,068h	; fab5  ..............ih
	defb 0f4h,004h,0c6h,0c6h,05dh,05ch,0f2h,002h,02eh,02eh,05dh,05ch,0fah,002h,069h,069h	; fac5  ....]\....]\..ii
	defb 0c9h,0c8h,0f9h,001h,0f7h,0f7h,0a3h,0a0h,0fah,002h,0f7h,0f7h,0afh,0a0h,0f8h,000h	; fad5  ................
	defb 0f6h,0f6h,04fh,040h,0feh,000h,068h,068h,05fh,040h,0feh,000h,082h,082h,04fh,040h	; fae5  ..O@..hh_@....O@
	defb 0feh,000h,045h,045h,02fh,020h,0ffh,000h,049h,049h,02fh,020h,0ffh,000h,050h,050h	; faf5  ..EE/ ..II/ ..PP
	defb 0afh,0a0h,0feh,000h,066h,060h,067h,060h,0feh,000h,0f0h,0f0h,0f1h,0f0h,0feh,000h	; fb05  ....f`g`........
	defb 07ch,07ch,07dh,07ch,0ffh,000h,019h,018h,019h,018h,0ffh,000h,0c3h,000h,0c3h,000h	; fb15  ||}|............
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fb25  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fb35  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fb45  ................
	defb 0feh,000h,000h,000h,01fh,000h,0fch,000h,0f3h,0f3h,0c7h,0c0h,0f9h,001h,00ch,00ch	; fb55  ................
	defb 037h,030h,0f2h,002h,02fh,02fh,013h,010h,0f4h,004h,06fh,06fh,08bh,088h,0e4h,004h	; fb65  70..//....oo....
	defb 0efh,0efh,0c9h,0c8h,0e8h,008h,0efh,0efh,0c5h,0c4h,0e8h,008h,0f7h,0f7h,0c4h,0c4h	; fb75  ................
	defb 0e9h,009h,077h,077h,0a2h,0a2h,009h,009h,0b7h,0b7h,052h,052h,04eh,04eh,056h,056h	; fb85  ..ww......RRNNVV
	defb 092h,092h,02ch,02ch,061h,061h,024h,024h,09eh,01eh,07fh,07fh,0bdh,0bch,0deh,01eh	; fb95  ..,,aa$$........
	defb 080h,080h,0d9h,0d8h,0deh,01eh,08ch,08ch,043h,040h,0cdh,00dh,012h,012h,02fh,020h	; fba5  ........C@..../ 
	defb 0e1h,001h,021h,021h,02fh,020h,0fdh,001h,02dh,021h,02fh,020h,0fch,000h,0cch,0c0h	; fbb5  ..!!/ ..-!/ ....
	defb 0cfh,0c0h,0f9h,001h,0edh,0e1h,0e7h,0e0h,0fbh,003h,0cch,0c0h,0f7h,0f0h,0fbh,003h	; fbc5  ................
	defb 09eh,080h,077h,070h,0f8h,000h,03fh,000h,007h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fbd5  ..wp..?.........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f0h,000h,0ffh,000h	; fbe5  ................
	defb 0c3h,000h,0e6h,006h,0ffh,000h,0d9h,018h,0eeh,00eh,0ffh,000h,0ddh,01ch,0ech,00ch	; fbf5  ................
	defb 07fh,000h,08dh,00ch,0edh,00dh,01eh,000h,02dh,02ch,0ech,00ch,0cch,0c0h,0cdh,0cch	; fc05  ........-,......
	defb 0e8h,008h,02dh,021h,005h,004h,0e6h,006h,021h,021h,019h,018h,0f1h,001h,012h,012h	; fc15  ..-!....!!......
	defb 023h,020h,0fdh,001h,012h,012h,02fh,020h,0fch,000h,08ch,08ch,04fh,040h,0feh,000h	; fc25  # ..../ ....O@..
	defb 080h,080h,05fh,040h,0feh,000h,040h,040h,09fh,080h,0ffh,000h,07fh,07fh,0bfh,080h	; fc35  .._@..@@........
	defb 0fch,000h,07fh,07fh,08fh,080h,039h,001h,080h,080h,067h,060h,09ah,082h,000h,000h	; fc45  ......9...g`....
	defb 017h,010h,042h,042h,01eh,01eh,013h,010h,034h,034h,05fh,05fh,009h,008h,079h,079h	; fc55  ..BB....44__..yy
	defb 05fh,05fh,085h,084h,07ah,07ah,0dfh,0dfh,0c5h,0c4h,07ch,07ch,0efh,0efh,0c5h,0c4h	; fc65  __..zz....||....
	defb 030h,030h,06fh,06fh,0a5h,0a4h,087h,000h,02fh,02fh,049h,048h,0ffh,000h,096h,016h	; fc75  00oo....//IH....
	defb 08bh,088h,0ffh,000h,0c0h,000h,093h,090h,0ffh,000h,0fdh,001h,0d7h,0d0h,0ffh,000h	; fc85  ................
	defb 0fdh,001h,0e7h,0e0h,0ffh,000h,0fch,000h,00fh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fc95  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fca5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fcb5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fcc5  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f1h,000h,0f0h,000h,081h,000h	; fcd5  ................
	defb 004h,004h,0e6h,006h,02ch,02ch,06eh,06eh,0e9h,009h,06eh,06eh,096h,096h,0c8h,008h	; fce5  ....,,nn..nn....
	defb 081h,081h,014h,014h,0d0h,010h,07eh,07eh,009h,008h,010h,010h,03ch,03ch,00bh,008h	; fcf5  ......~~....<<..
	defb 091h,091h,000h,000h,08bh,088h,051h,051h,000h,000h,08bh,088h,029h,029h,042h,042h	; fd05  ......QQ....))BB
	defb 093h,090h,0a8h,028h,0bdh,0bdh,017h,010h,0b4h,034h,042h,042h,027h,020h,084h,004h	; fd15  ...(.....4BB' ..
	defb 024h,024h,02fh,020h,0f2h,002h,042h,042h,04fh,040h,0f9h,001h,0e7h,0e7h,09fh,080h	; fd25  $$/ ..BBO@......
	defb 0fah,002h,0e7h,0e7h,05fh,040h,0fbh,003h,0c3h,0c3h,0dfh,0c0h,0f8h,000h,018h,000h	; fd35  ...._@..........
	defb 01fh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd45  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd55  ................

; ----------------------------------------------------------------------
; DATOS recompensa: En BCD
;   0xfd65..0xfd67  (2 bytes)
DATA_recompensa:
	defb 040h,000h	; fd65

; ----------------------------------------------------------------------
; DATOS color_del_suelo: Lo que se puede pisar
;   0xfd67..0xfd68  (1 bytes)
DATA_color_del_suelo:
	defb 01ah	; fd67

; ----------------------------------------------------------------------
; DATOS ficha_del_jefe: Donde sale, como entra y lo que aguanta
;   0xfd68..0xfd78  (16 bytes)
DATA_ficha_del_jefe:
	defb 000h,064h,0ech,000h,002h,000h,000h,00fh,000h,000h,000h,000h,000h,005h,064h,0ech	; fd68  .d............d.

; ----------------------------------------------------------------------
; DATOS final_del_bloque: Hasta donde llega lo cargado
;   0xfd78..0xfd99  (33 bytes)
DATA_final_del_bloque:
	defb 000h,000h,000h,000h,0ffh,000h,0ffh,0e1h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd78  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; fd88  ................
	defb 003h	; fd98
