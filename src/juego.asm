; ==========================================================================
; DESPERADO - MSX (Topo Soft) - el programa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x07e00


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l945ch:	equ 0x0945c
l947dh:	equ 0x0947d

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: El color del MSX para cada uno de los ocho del
;   Spectrum
;   0x7e00..0x7e08  (8 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,007h,00ah,00eh	; 7e00  ........

; ----------------------------------------------------------------------
; DATOS colores_con_brillo: Los mismos con brillo; tambien los que paran los
;   disparos
;   0x7e08..0x7e10  (8 bytes)
DATA_colores_con_brillo:
	defb 001h,005h,009h,00dh,003h,005h,00bh,00fh	; 7e08  ........

; ======================================================================
; CODIGO 0x7e10..0x7fba  (426 bytes)
; ======================================================================


arranque:		; Pone la pila, la RAM y la interrupcion, y ensenia el menu
	di			;7e10   ; sin interrupciones mientras: el gancho H.KEYI, que se queda en un ret
	ld sp,07d00h		;7e11
	ld a,054h		;7e14   ; 0x54, para el gancho H.KEYI, que se queda en un ret
	nop			;7e16
	nop			;7e17
	ld a,0c9h		;7e18   ; 0xC9, para el gancho H.KEYI, que se queda en un ret
	ld (0fd9ah),a		;7e1a   ; guarda el gancho H.KEYI, que se queda en un ret
	ld a,0c3h		;7e1d   ; 0xC3, para el gancho del reloj, H.TIMI
	ld (0fd9fh),a		;7e1f   ; guarda el gancho del reloj, H.TIMI
	ld hl,interrupcion		;7e22   ; la rutina: toca la musica cincuenta veces por segundo y vuelve sin pasar por la BIOS
	ld (0fda0h),hl		;7e25   ; guarda a donde salta el gancho del reloj
	ld hl,091a9h		;7e28   ; la rutina: musica, el dibujo pequenio que se mueve y el color del titulo
	ld (07f34h),hl		;7e2b   ; guarda lo que llama la interrupcion
	call creditos_y_menu		;7e2e   ; quien lo ha hecho, una tecla, y el menu
	ld hl,08008h		;7e31   ; la rutina: las tres voces, la envolvente del ruido y al PSG
	ld (07f34h),hl		;7e34   ; guarda lo que llama la interrupcion
	ld hl,05280h		;7e37
	ld (0900ch),hl		;7e3a   ; guarda donde empieza el bufer de puntos
	ld hl,061d0h		;7e3d
	ld (0900eh),hl		;7e40   ; guarda donde empieza el bufer de colores
	call carga_la_fase		;7e43   ; pinta el aviso y lee de la cinta la fase que toca
	call enciende_la_pantalla		;7e46   ; registro 1 del VDP
	ei			;7e49   ; vuelven las interrupciones, y con ellas la musica
	ld a,010h		;7e4a   ; 0x10, para el record
	ld (0909ch),a		;7e4c   ; guarda el record
	xor a			;7e4f   ; A a cero, para el record, cifras de en medio
	ld (0909dh),a		;7e50   ; guarda el record, cifras de en medio
partida_nueva:		; Cuatro vidas y el marcador a cero
	call vacia_las_listas		;7e53   ; muertos, enemigos, disparos y el bufer de los sprites
	ld a,004h		;7e56   ; 4, para las vidas
	ld (09015h),a		;7e58   ; guarda las vidas
	call pinta_las_vidas		;7e5b   ; tres
	call pinta_el_marcador		;7e5e   ; record y puntos a cero
empieza_la_fase:		; Vacia las listas y monta el primer trozo de decorado
	ld a,(08cach)		;7e61   ; la fase en que va
	cp 006h		;7e64   ; la fase en que va: 6?
	jp z,0acf8h		;7e66   ; si: el enemigo de tipo 1 de esta fase
	ld hl,09032h		;7e69   ; las balas del protagonista
	ld de,09033h		;7e6c
	ld bc,0003bh		;7e6f   ; 59 bytes
	ld (hl),000h		;7e72   ; 0, en las balas del protagonista
	ldir		;7e74   ; copia las balas del protagonista
	ld hl,0e2a9h		;7e76
	ld (0900ah),hl		;7e79   ; guarda por donde va el mapa
	ld hl,05280h		;7e7c
	ld (0900ch),hl		;7e7f   ; guarda donde empieza el bufer de puntos
	ld hl,061d0h		;7e82
	ld (0900eh),hl		;7e85   ; guarda donde empieza el bufer de colores
	ld a,064h		;7e88   ; 0x64, para la Y del protagonista
	ld (09017h),a		;7e8a   ; guarda la Y del protagonista
	ld a,054h		;7e8d   ; 0x54, para la X del protagonista
	ld (09016h),a		;7e8f   ; guarda la X del protagonista
	ld hl,06a70h		;7e92
	ld (09095h),hl		;7e95   ; guarda el final de la lista de fondos
	ld hl,06a73h		;7e98
	ld (09098h),hl		;7e9b   ; guarda donde se guarda el fondo
	ld a,0ffh		;7e9e   ; 0xFF, para la marca de lista de fondos vacia
	ld (06a72h),a		;7ea0   ; guarda la marca de lista de fondos vacia
	ld hl,0e2e5h		;7ea3
	ld (09010h),hl		;7ea6   ; guarda la lista de los enemigos que salen
	xor a			;7ea9   ; A a cero, para que objeto hay
	ld (0902dh),a		;7eaa   ; guarda que objeto hay
	ld (09091h),a		;7ead   ; guarda una marca que solo se borra
	ld (09013h),a		;7eb0   ; guarda la cuenta hasta el enemigo siguiente
	call limpia_el_bufer		;7eb3   ; dibujos a cero y colores a blanco sobre negro
	call esconde_los_sprites		;7eb6   ; todos a la linea 209
	ld a,011h		;7eb9
	call cartel_de_la_fase		;7ebb   ; el cartel de Wanted se compone, espera una tecla y se deshace
	call pinta_la_recompensa		;7ebe   ; las cuatro cifras del cartel
	xor a			;7ec1   ; A a cero, para linea del decorado, de 0 a 7
	ld (09012h),a		;7ec2   ; guarda linea del decorado, de 0 a 7
	call fila_siguiente_del_mapa		;7ec5   ; prepara de donde leer las cinco losetas que entran
	call monta_el_decorado		;7ec8   ; las seis primeras filas de losetas, en el bufer
	call llena_todos_los_colores		;7ecb   ; los tres tercios
	call ensenia_los_puntos		;7ece   ; los tres tercios del bufer, a la VRAM
una_imagen:		; Vuelta entera de la partida: decorado, enemigos, protagonista y a la pantalla
	call ensenia_los_colores		;7ed1   ; los tres tercios, a la VRAM
	ld hl,(0900ah)		;7ed4   ; por donde va el mapa
	dec hl			;7ed7   ; HL, al byte de antes de por donde va el mapa
	ld a,(hl)			;7ed8   ; lee por donde va el mapa
	cp 0ffh		;7ed9   ; es 0xFF?
	call nz,avanza_el_decorado		;7edb   ; una linea hacia abajo, y cada ocho tambien los colores
	call pinta_la_balsa		;7ede   ; solo en la fase 4
	call mueve_el_objeto		;7ee1   ; la estrella que baja con el decorado y lo que sale de ella
	call mueve_los_enemigos		;7ee4   ; los cuatro huecos, cada uno con la rutina de su tipo
	call 0ad04h		;7ee7   ; en la fase: sale el siguiente de la lista
	call 0ad01h		;7eea   ; en la fase: con el jefe fuera, sale uno al azar
	call 0ad07h		;7eed   ; en la fase: pinta los muertos
	call maneja_al_protagonista		;7ef0   ; moverse, disparar y sus balas
	call mueve_los_disparos		;7ef3   ; los veinte huecos de los disparos enemigos
	call sonido_de_la_fase		;7ef6   ; pone y quita el ruido de los jinetes, en las fases 1 y 3
	ld hl,(0fd69h)		;7ef9   ; la X del jefe
	ld (0901ch),hl		;7efc   ; guarda la X de lo que se pinta
	ld a,(0fd68h)		;7eff   ; si ha salido el jefe
	and a			;7f02   ; es cero? (si ha salido el jefe)
	call nz,0ad0ah		;7f03   ; en la fase: mueve al jefe
	call ensenia_los_puntos		;7f06   ; los tres tercios del bufer, a la VRAM
	call ensenia_los_sprites		;7f09   ; los 32 y sus dibujos, a la VRAM
	call repone_el_fondo		;7f0c   ; deshace lo pintado, de lo ultimo a lo primero
	call mira_si_lo_matan		;7f0f   ; enemigos y disparos contra el protagonista
fin_de_la_vuelta:		; Mira los aciertos, la pausa y otra vez
	call mira_los_aciertos		;7f12   ; cada bala con cada enemigo
	call mira_la_pausa		;7f15   ; si esta pulsada la tecla de parar, espera a que se suelte y a que se pulse otra
	jr una_imagen		;7f18   ; vuelta entera de la partida
mira_la_pausa:		; Si esta pulsada la tecla de parar, espera a que se suelte y a que se pulse otra
	ld hl,08ff8h		;7f1a
	ld a,(08ff9h)		;7f1d
	out (0aah),a		;7f20
	in a,(0a9h)		;7f22
	and (hl)			;7f24
	ret nz			;7f25   ; sale de mira_la_pausa si no es cero
mira_la_pausa_1:
	call hay_alguna_tecla		;7f26   ; Z si no hay ninguna
	jr nz,mira_la_pausa_1		;7f29   ; no: atras, a 0x7F26: Z si no hay ninguna
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;7f2b   ; Z si no hay ninguna
	ret nz			;7f2e   ; sale de espera_una_tecla si hay_alguna_tecla vuelve con NZ
	jr espera_una_tecla		;7f2f   ; hasta que haya alguna
interrupcion:		; Toca la musica cincuenta veces por segundo y vuelve sin pasar por la BIOS
	di			;7f31   ; sin interrupciones: va a usar la pila o el VDP
	pop hl			;7f32   ; saca HL, que se guardo antes de llegar aqui
	call 00000h		;7f33   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT]
	pop ix		;7f36   ; saca IX, que se guardo antes de llegar aqui
	pop iy		;7f38   ; saca IY, que se guardo antes de llegar aqui
	pop af			;7f3a   ; saca A y banderas, que se guardo antes de llegar aqui
	pop bc			;7f3b   ; saca BC, que se guardo antes de llegar aqui
	pop de			;7f3c   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;7f3d   ; saca HL, que se guardo antes de llegar aqui
	exx			;7f3e   ; cambia al otro juego de registros
	ex af,af'			;7f3f   ; guarda A en el otro juego
	pop af			;7f40   ; saca A y banderas, que se guardo antes de llegar aqui
	pop bc			;7f41   ; saca BC, que se guardo antes de llegar aqui
	pop de			;7f42   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;7f43   ; saca HL, que se guardo antes de llegar aqui
	ei			;7f44   ; vuelven las interrupciones, y con ellas la musica
	ret			;7f45   ; fin de interrupcion
espera_BC:		; BC esperas de mil vueltas
	push bc			;7f46   ; guarda BC: hace falta para otra cosa
	ld bc,003e8h		;7f47
espera_BC_1:
	dec bc			;7f4a   ; BC, una vuelta menos
	ld a,b			;7f4b   ; queda algo en BC?
	or c			;7f4c   ; cero si los dos bytes de BC lo son
	jr nz,espera_BC_1		;7f4d   ; no: atras, a 0x7F4A
	pop bc			;7f4f   ; BC otra vez, como en 0x7F46
	dec bc			;7f50   ; BC, una vuelta menos
	ld a,b			;7f51   ; queda algo en BC?
	or c			;7f52   ; cero si los dos bytes de BC lo son
	jr nz,espera_BC		;7f53   ; no: BC esperas de mil vueltas
	ret			;7f55   ; fin de espera_BC
copia_la_rom:		; Pasa 15 KB de la ROM a 0xB734; no se ha visto quien la llame
	di			;7f56   ; sin interrupciones mientras: las ranuras de las cuatro paginas
	ld a,055h		;7f57
	out (0a8h),a		;7f59   ; las ranuras de las cuatro paginas
	ld hl,00000h		;7f5b
	ld de,0b734h		;7f5e
	ld bc,03d30h		;7f61   ; 15664 bytes
	ldir		;7f64   ; copia BC bytes de HL a DE
	ld a,054h		;7f66
	out (0a8h),a		;7f68   ; las ranuras de las cuatro paginas
	ret			;7f6a   ; fin de copia_la_rom
calla_las_tres_voces:		; Apunta las tres a una partitura vacia
	di			;7f6b   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	xor a			;7f6c   ; A a cero, para borra la ficha de la voz A y le apunta
	ld d,a			;7f6d
	ld e,a			;7f6e
	call prepara_la_voz		;7f6f   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;7f72
	call prepara_la_voz		;7f73   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;7f76
	call prepara_la_voz		;7f77   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;7f7a   ; vuelven las interrupciones, y con ellas la musica
	halt			;7f7b
	ret			;7f7c   ; fin de calla_las_tres_voces
sonido_de_la_fase:		; Pone y quita el ruido de los jinetes, en las fases 1 y 3
	ld a,(08cach)		;7f7d   ; la fase en que va
	cp 001h		;7f80   ; la fase en que va: 1?
	jr z,sonido_de_la_fase_1		;7f82   ; si: adelante, a 0x7F87: si hay un jinete en pantalla
	cp 003h		;7f84   ; la fase en que va: 3?
	ret nz			;7f86   ; sale de sonido_de_la_fase si no es igual
sonido_de_la_fase_1:
	ld a,(090a6h)		;7f87   ; si hay un jinete en pantalla
	and a			;7f8a   ; es cero? (si hay un jinete en pantalla)
	jr z,quita_el_ruido		;7f8b   ; si: deja la voz callada
	ld a,(090a7h)		;7f8d   ; si suena el ruido de los jinetes
	and a			;7f90   ; es cero? (si suena el ruido de los jinetes)
	jr nz,sonido_de_la_fase_2		;7f91   ; no: adelante, a 0x7F9E: si hay un jinete en pantalla
	inc a			;7f93
	ld (090a7h),a		;7f94   ; guarda si suena el ruido de los jinetes
	inc a			;7f97
	ld de,08bd9h		;7f98   ; el ruido de los jinetes, en las fases 1 y 3
	call pon_sonido		;7f9b   ; el sonido DE en la voz A, aunque pise a otro
sonido_de_la_fase_2:
	xor a			;7f9e   ; A a cero, para si hay un jinete en pantalla
	ld (090a6h),a		;7f9f   ; guarda si hay un jinete en pantalla
	ret			;7fa2   ; fin de sonido_de_la_fase
quita_el_ruido:		; Deja la voz callada
	ld (090a7h),a		;7fa3   ; guarda si suena el ruido de los jinetes
	ld d,a			;7fa6
	ld e,a			;7fa7
	ld a,002h		;7fa8
	call pon_sonido		;7faa   ; el sonido DE en la voz A, aunque pise a otro
	ret			;7fad   ; fin de quita_el_ruido
pon_efecto_si_libre:		; El sonido DE en la voz A, si no esta tocando otro
	di			;7fae   ; sin interrupciones mientras: mira la voz A y las siguientes
	call busca_voz_libre		;7faf   ; mira la voz A y las siguientes
	ei			;7fb2   ; vuelven las interrupciones, y con ellas la musica
	ret			;7fb3   ; fin de pon_efecto_si_libre
pon_sonido:		; El sonido DE en la voz A, aunque pise a otro
	di			;7fb4   ; sin interrupciones mientras: borra la ficha de la voz A y le apunta
	call prepara_la_voz		;7fb5   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;7fb8   ; vuelven las interrupciones, y con ellas la musica
	ret			;7fb9   ; fin de pon_sonido

; ----------------------------------------------------------------------
; DATOS suelto_7FBA: Tres ceros entre dos rutinas
;   0x7fba..0x7fbd  (3 bytes)
DATA_suelto_7FBA:
	defb 000h,000h,000h	; 7fba

; ======================================================================
; CODIGO 0x7fbd..0x83fb  (1086 bytes)
; ======================================================================


busca_voz_libre:		; Mira la voz A y las siguientes
	push af			;7fbd   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;7fbe   ; guarda DE mientras llama a multiplica
	and 07fh		;7fbf   ; A: solo los bits de 0x7F
	ld de,0002eh		;7fc1
	call multiplica		;7fc4   ; HL = A por DE
	ld de,084e6h		;7fc7   ; las fichas de las voces
	add hl,de			;7fca   ; HL + las fichas de las voces
	push hl			;7fcb   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;7fcc   ; lee el byte que toca
	inc hl			;7fcd   ; HL al byte siguiente, que es el que toca
	or (hl)			;7fce   ; las fichas de las voces, junto con las fichas de las voces
	jr z,busca_voz_libre_2		;7fcf   ; si: adelante, a 0x7FE3
	ld d,003h		;7fd1
	ld hl,084e6h		;7fd3   ; las fichas de las voces
	ld bc,0002eh		;7fd6   ; 46: para sumarlo
busca_voz_libre_1:
	inc hl			;7fd9   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;7fda   ; lee las fichas de las voces
	dec hl			;7fdb   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;7fdc   ; las fichas de las voces, junto con las fichas de las voces
	jr z,busca_voz_libre_3		;7fdd   ; si: adelante, a 0x7FE6
	add hl,bc			;7fdf   ; las fichas de las voces + 46: para sumarlo
	dec d			;7fe0
	jr nz,busca_voz_libre_1		;7fe1   ; no: atras, a 0x7FD9
busca_voz_libre_2:
	pop hl			;7fe3   ; HL otra vez, como en 0x7FCB
	jr prepara_la_voz_1		;7fe4   ; adelante, a 0x7FF5: 46 vueltas
busca_voz_libre_3:
	pop de			;7fe6   ; DE otra vez, como en 0x7FBE
	jr prepara_la_voz_1		;7fe7   ; adelante, a 0x7FF5: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;7fe9   ; guarda A y banderas mientras llama a multiplica
	push de			;7fea   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;7feb
	call multiplica		;7fee   ; HL = A por DE
	ld de,084e6h		;7ff1   ; las fichas de las voces
	add hl,de			;7ff4   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;7ff5   ; guarda HL: el bucle lo gasta
	xor a			;7ff6   ; A a cero, y sin acarreo
	ld b,02eh		;7ff7   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;7ff9   ; lo guarda donde apunta HL
	inc hl			;7ffa   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;7ffb   ; repite desde 0x7FF9, 46 vueltas
	pop hl			;7ffd   ; HL otra vez, como en 0x7FF5
	pop de			;7ffe   ; DE otra vez, como en 0x7FEA
	ld (hl),e			;7fff
	inc hl			;8000   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8001
	inc hl			;8002   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;8003
	inc hl			;8004   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8005
	pop af			;8006   ; A y banderas otra vez, como en 0x7FE9
	ret			;8007   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;8008   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;8009
	xor a			;800b   ; A a cero, y sin acarreo
	ld ix,084e6h		;800c   ; las fichas de las voces
	ld de,084dbh		;8010   ; la copia de los registros del PSG
	ld hl,084e3h		;8013   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;8016   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;8017   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;8018   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;8019   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (084d9h),a		;801a   ; guarda que voz es
	ld a,(ix+004h)		;801d   ; lo que queda de la nota
	or (ix+005h)		;8020   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;8023   ; no: un cuadro menos de esta nota
	xor a			;8026   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;8027   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;802a   ; por donde va la partitura
	ld b,(ix+003h)		;802d   ; por donde va, byte alto
	ld a,b			;8030   ; BC es cero? (por donde va, byte alto)
	or c			;8031   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;8032   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;8035
	cp 080h		;8036   ; 0x80?
	jp c,es_una_nota		;8038   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;803b   ; A - 0x80
	ld hl,084bbh		;803d   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;8040   ; HL, la palabra A de la tabla HL
	jp (hl)			;8043   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;8044   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;8045   ; HL, donde se guarda
	pop af			;8048   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;8049
	ld hl,083fbh		;804a   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;804d   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;8050   ; guarda el periodo
	ld (ix+00bh),h		;8053   ; guarda el periodo, byte alto
	inc bc			;8056   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;8057   ; si hay tono o ruido
	call mezcla_del_canal		;805a   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;805d   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;8060   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;8064   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;8067   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;806b   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;806f   ; guarda por donde va la partitura
	ld (ix+003h),b		;8072   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;8075   ; la duracion de las notas
	ld h,(ix+007h)		;8078   ; la duracion, byte alto
	ld (ix+004h),l		;807b   ; guarda lo que queda de la nota
	ld (ix+005h),h		;807e   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;8081   ; lo que queda de la nota
	ld h,(ix+005h)		;8084   ; lo que queda, byte alto
	dec hl			;8087   ; HL, al byte de antes
	ld (ix+004h),l		;8088   ; guarda lo que queda de la nota
	ld (ix+005h),h		;808b   ; guarda lo que queda, byte alto
	push ix		;808e   ; IX pasa a IY
	pop iy		;8090   ; y ya esta en IY
	ld d,002h		;8092
	ld c,000h		;8094
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;8096   ; espera del volumen
	or a			;8099   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;809a   ; si: adelante, a 0x80A3: escalones de volumen que quedan
	dec a			;809c   ; espera del volumen - 1
	ld (iy+00ch),a		;809d   ; guarda espera del volumen
	inc c			;80a0
	jr paso_de_volumen_3		;80a1   ; adelante, a 0x80C4: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;80a3   ; escalones de volumen que quedan
	or a			;80a6   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;80a7   ; si: adelante, a 0x80BF
	dec a			;80a9   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;80aa   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;80ad   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;80b0   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;80b3   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;80b6   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;80b9   ; guarda espera del volumen
	inc c			;80bc
	jr paso_de_volumen_3		;80bd   ; adelante, a 0x80C4: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;80bf   ; IY al byte siguiente
	dec d			;80c1
	jr nz,paso_de_volumen		;80c2   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;80c4
	or a			;80c5   ; A es cero?
	jr nz,paso_de_volumen_4		;80c6   ; no: adelante, a 0x80CF: espera del tono
	bit 0,(ix+02dh)		;80c8   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;80cc   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;80cf   ; IX pasa a IY
	pop iy		;80d1   ; y ya esta en IY
	ld d,003h		;80d3
	ld c,000h		;80d5
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;80d7   ; espera del tono
	or a			;80da   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;80db   ; si: adelante, a 0x80E4: escalones de tono que quedan
	dec a			;80dd   ; espera del tono - 1
	ld (iy+010h),a		;80de   ; guarda espera del tono
	inc c			;80e1
	jr paso_de_tono_5		;80e2   ; adelante, a 0x812F: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;80e4   ; escalones de tono que quedan
	or a			;80e7   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;80e8   ; si: adelante, a 0x812A
	dec a			;80ea   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;80eb   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;80ee   ; lo que suma cada escalon de tono
	or a			;80f1   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;80f2   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;80f5   ; lo que suma cada escalon de tono
	cpl			;80f8
	inc a			;80f9   ; lo que suma cada escalon de tono + 1
	ld e,a			;80fa   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;80fb   ; lo que suma la envolvente al periodo
	sub e			;80fe   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;80ff   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;8102   ; lo que suma al periodo, byte alto
	sbc a,000h		;8105   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;8107   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;8109   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;810c   ; adelante, a 0x8121: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;810e   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;8111   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;8114   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;8117   ; lo que suma al periodo, byte alto
	adc a,000h		;811a   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;811c   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;811e   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;8121   ; cuadros por escalon de tono
	ld (iy+010h),a		;8124   ; guarda espera del tono
	inc c			;8127
	jr paso_de_tono_5		;8128   ; adelante, a 0x812F: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;812a   ; IY al byte siguiente
	dec d			;812c
	jr nz,paso_de_tono		;812d   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;812f
	or a			;8130   ; A es cero?
	jr nz,saca_la_voz		;8131   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;8133   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;8137   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;813a   ; BC otra vez: el volumen
	pop de			;813b   ; DE otra vez: el volumen
	pop hl			;813c   ; HL otra vez: el volumen
	ld a,(ix+009h)		;813d   ; el volumen
	add a,(ix+02ah)		;8140   ; lo que suma la envolvente al volumen
	and 00fh		;8143   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;8145   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;8146   ; el periodo
	add a,(ix+02bh)		;8149   ; lo que suma la envolvente al periodo
	ld (de),a			;814c   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;814d   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;814e   ; el periodo, byte alto
	adc a,(ix+02ch)		;8151   ; lo que suma al periodo, byte alto
	ld (de),a			;8154   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;8155   ; DE al byte siguiente, para la proxima
	push de			;8156   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;8157   ; 46: para sumarlo
	add ix,de		;815a   ; IX, 46 mas: a lo que sigue
	pop de			;815c   ; DE otra vez, como en 0x8156
	pop af			;815d   ; A y banderas otra vez, como en 0x8016
	inc a			;815e
	inc hl			;815f   ; HL al byte siguiente, para la proxima
	dec b			;8160
	jp nz,una_voz		;8161   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,08570h		;8164   ; las cuentas del ruido
	ld d,002h		;8168
	ld c,000h		;816a
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;816c   ; espera del ruido
	or a			;816f   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;8170   ; si: adelante, a 0x8179: escalones del ruido que quedan
	dec a			;8172   ; espera del ruido - 1
	ld (iy+000h),a		;8173   ; guarda espera del ruido
	inc c			;8176
	jr envolvente_del_ruido_3		;8177   ; adelante, a 0x819A: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;8179   ; escalones del ruido que quedan
	or a			;817c   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;817d   ; si: adelante, a 0x8195
	dec a			;817f   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;8180   ; guarda escalones del ruido que quedan
	ld a,(0857ch)		;8183   ; lo que suma su envolvente
	add a,(iy+006h)		;8186   ; lo que suma cada escalon de ruido
	ld (0857ch),a		;8189   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;818c   ; cuadros por escalon de ruido
	ld (iy+000h),a		;818f   ; guarda espera del ruido
	inc c			;8192
	jr envolvente_del_ruido_3		;8193   ; adelante, a 0x819A: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;8195   ; IY al byte siguiente
	dec d			;8197
	jr nz,envolvente_del_ruido		;8198   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;819a
	or a			;819b   ; A es cero?
	jr nz,envolvente_del_ruido_4		;819c   ; no: adelante, a 0x81A6: el ruido de base
	ld a,(0857ah)		;819e   ; que envolventes se repiten
	bit 2,a		;81a1   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;81a3   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(0857bh)		;81a6   ; el ruido de base
	ld e,a			;81a9   ; el ruido de base, a E
	ld a,(0857ch)		;81aa   ; lo que suma su envolvente
	add a,e			;81ad   ; lo que suma su envolvente + el ruido de base
	ld (084e1h),a		;81ae   ; guarda el periodo del ruido
	call manda_al_psg		;81b1   ; los once primeros registros, de la copia al PSG
	pop af			;81b4   ; A y banderas otra vez, como en 0x8008
	ret			;81b5   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;81b6   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;81b8
arranca_el_volumen_1:
	ld a,(ix+020h)		;81ba   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;81bd   ; guarda espera del volumen
	ld a,(ix+016h)		;81c0   ; cuantos escalones de volumen
	ld (ix+00eh),a		;81c3   ; guarda escalones de volumen que quedan
	inc ix		;81c6   ; IX al byte siguiente
	dec d			;81c8
	jr nz,arranca_el_volumen_1		;81c9   ; no: atras, a 0x81BA: cuadros por escalon de volumen
	pop ix		;81cb   ; IX otra vez, como en 0x81B6
	ret			;81cd   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;81ce
	push ix		;81d0   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;81d2   ; cuadros por escalon de tono
	ld (ix+010h),a		;81d5   ; guarda espera del tono
	ld a,(ix+018h)		;81d8   ; cuantos escalones de tono
	ld (ix+013h),a		;81db   ; guarda escalones de tono que quedan
	inc ix		;81de   ; IX al byte siguiente
	dec d			;81e0
	jr nz,arranca_el_tono_1		;81e1   ; no: atras, a 0x81D2: cuadros por escalon de tono
	pop ix		;81e3   ; IX otra vez, como en 0x81D0
	ret			;81e5   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;81e6
	push iy		;81e8   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,08570h		;81ea   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;81ee   ; cuadros por escalon de ruido
	ld (iy+000h),a		;81f1   ; guarda espera del ruido
	ld a,(iy+004h)		;81f4   ; cuantos escalones de ruido
	ld (iy+002h),a		;81f7   ; guarda escalones del ruido que quedan
	inc iy		;81fa   ; IY al byte siguiente
	dec d			;81fc
	jr nz,arranca_el_ruido_1		;81fd   ; no: atras, a 0x81EE: cuadros por escalon de ruido
	pop iy		;81ff   ; IY otra vez, como en 0x81E8
	ret			;8201   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;8202   ; BC, uno mas
	ld a,(bc)			;8203
	ld (ix+009h),a		;8204   ; guarda el volumen
	inc bc			;8207   ; BC, uno mas
	jp lee_la_partitura		;8208   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;820b   ; BC, uno mas
	ld a,(bc)			;820c
	ld de,(084dah)		;820d   ; el tempo
	ld d,000h		;8211
	call multiplica		;8213   ; HL = A por DE
	ld (ix+006h),l		;8216   ; guarda la duracion de las notas
	ld (ix+007h),h		;8219   ; guarda la duracion, byte alto
	inc bc			;821c   ; BC, uno mas
	jp lee_la_partitura		;821d   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;8220   ; BC, uno mas
	ld a,(bc)			;8221
	and 009h		;8222   ; A: solo los bits de 9
	ld (ix+008h),a		;8224   ; guarda si hay tono o ruido
	inc bc			;8227   ; BC, uno mas
	jp lee_la_partitura		;8228   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;822b   ; IX pasa a HL
	pop hl			;822d   ; y ya esta en HL
	xor a			;822e   ; A a cero, y sin acarreo
	ld b,02eh		;822f   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;8231   ; lo guarda donde apunta HL
	inc hl			;8232   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;8233   ; repite desde 0x8231, 46 vueltas: que voz es
	ld a,(084d9h)		;8235   ; que voz es
	ld hl,0857dh		;8238   ; que voz lleva el ruido
	xor (hl)			;823b   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;823c   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,08570h		;823f   ; las cuentas del ruido
	ld de,08571h		;8242
	ld bc,0000ah		;8245   ; 10 bytes
	ld (hl),a			;8248   ; lo guarda en las cuentas del ruido
	ldir		;8249   ; copia las cuentas del ruido
	inc de			;824b   ; DE al byte siguiente, que es el que toca
	ld (de),a			;824c   ; lo guarda donde apunta DE
	jp saca_la_voz		;824d   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;8250   ; BC, uno mas
	ld a,(bc)			;8251
	push bc			;8252   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;8253
	call multiplica		;8256   ; HL = A por DE
	ld bc,00bb8h		;8259
	push hl			;825c   ; HL pasa a DE
	pop de			;825d   ; y ya esta en DE
	call divide		;825e   ; BC entre DE
	ld a,c			;8261
	ld (084dah),a		;8262   ; guarda el tempo
	pop bc			;8265   ; BC otra vez, como en 0x8252
	inc bc			;8266   ; BC, uno mas
	jp lee_la_partitura		;8267   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;826a   ; BC, uno mas
	ld a,(bc)			;826b
	push af			;826c   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;826d   ; A: solo los bits de 0x1F
	ld (0857bh),a		;826f   ; guarda el ruido de base
	call arranca_el_ruido		;8272   ; carga las dos partes de la envolvente del ruido
	pop af			;8275   ; A y banderas otra vez: salta
	inc bc			;8276   ; BC, uno mas
	or a			;8277   ; sin acarreo
	jp m,lee_la_partitura		;8278   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;827b   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;827e   ; BC, uno mas
	jp deja_la_partitura		;827f   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;8282   ; el principio de la partitura
	ld b,(ix+001h)		;8285   ; el principio, byte alto
	ld (ix+002h),c		;8288   ; guarda por donde va la partitura
	ld (ix+003h),b		;828b   ; guarda por donde va, byte alto
	jp lee_la_partitura		;828e   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;8291   ; BC, uno mas
	ld a,(bc)			;8292
	inc bc			;8293   ; BC, uno mas
	ld de,00000h		;8294
orden_ligadura_1:
	push af			;8297   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;8298
	push de			;8299   ; guarda DE mientras llama a multiplica
	ld de,(084dah)		;829a   ; el tempo
	ld d,000h		;829e
	call multiplica		;82a0   ; HL = A por DE
	pop de			;82a3   ; DE otra vez, como en 0x8299
	add hl,de			;82a4   ; HL + DE
	ex de,hl			;82a5   ; HL pasa a DE, y al reves
	inc bc			;82a6   ; BC, uno mas
	pop af			;82a7   ; A y banderas otra vez: la duracion de las notas
	dec a			;82a8
	jr nz,orden_ligadura_1		;82a9   ; no: atras, a 0x8297: el tempo
	ld (ix+006h),l		;82ab   ; guarda la duracion de las notas
	ld (ix+007h),h		;82ae   ; guarda la duracion, byte alto
	jp lee_la_partitura		;82b1   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;82b4   ; BC, uno mas
	ld a,(bc)			;82b5
	ld e,a			;82b6
	or (ix+02dh)		;82b7   ; que envolventes dan vueltas
	ld (ix+02dh),a		;82ba   ; guarda que envolventes dan vueltas
	ld a,(0857ah)		;82bd   ; que envolventes se repiten
	or e			;82c0   ; que envolventes se repiten, junto con E
	ld (0857ah),a		;82c1   ; guarda que envolventes se repiten
	inc bc			;82c4   ; BC, uno mas
	jp lee_la_partitura		;82c5   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;82c8   ; BC, uno mas
	res 0,(ix+02dh)		;82c9   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;82cd   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;82d1
	ld de,0000fh		;82d2
	call multiplica		;82d5   ; HL = A por DE
	ld de,08587h		;82d8   ; los de la musica
	add hl,de			;82db   ; HL + los de la musica
	push ix		;82dc   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;82de
orden_instrumento_1:
	ld a,(hl)			;82e0   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;82e1   ; guarda cuantos escalones de volumen
	inc hl			;82e4   ; HL al byte siguiente, para la proxima
	inc ix		;82e5   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;82e7
	jp nz,orden_instrumento_1		;82e8   ; no: atras, a 0x82E0: cuantos escalones de volumen
	pop ix		;82eb   ; IX otra vez: espera del volumen, a cero
	inc bc			;82ed   ; BC, uno mas
	ld (ix+00ch),000h		;82ee   ; espera del volumen, a cero
	ld (ix+00dh),000h		;82f2   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;82f6   ; espera del tono, a cero
	ld (ix+011h),000h		;82fa   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;82fe   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;8302   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;8306   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;830a   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;830e   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;8311   ; BC, uno mas
	ld a,(0857ah)		;8312   ; que envolventes se repiten
	res 2,a		;8315   ; quita el bit 2 de que envolventes se repiten
	ld (0857ah),a		;8317   ; guarda que envolventes se repiten
	ld a,(bc)			;831a
	ld de,00006h		;831b
	call multiplica		;831e   ; HL = A por DE
	ld de,08659h		;8321   ; los del ruido
	add hl,de			;8324   ; HL + los del ruido
	ld iy,08570h		;8325   ; las cuentas del ruido
	ld (iy+000h),000h		;8329   ; espera del ruido, a cero
	ld (iy+001h),000h		;832d   ; espera del ruido, parte 2, a cero
	ld d,006h		;8331
orden_instrumento_de_ruido_1:
	ld a,(hl)			;8333   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;8334   ; guarda cuantos escalones de ruido
	inc hl			;8337   ; HL al byte siguiente, para la proxima
	inc iy		;8338   ; IY al byte siguiente
	dec d			;833a
	jr nz,orden_instrumento_de_ruido_1		;833b   ; no: atras, a 0x8333: cuantos escalones de ruido
	xor a			;833d   ; A a cero, para lo que suma su envolvente
	ld (0857ch),a		;833e   ; guarda lo que suma su envolvente
	inc bc			;8341   ; BC, uno mas
	ld a,(084d9h)		;8342   ; que voz es
	ld (0857dh),a		;8345   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;8348   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;834b   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;834c
	ld e,a			;834d
	ld d,009h		;834e
	ld a,(084d9h)		;8350   ; que voz es
mezcla_del_canal_1:
	dec a			;8353   ; que voz es - 1
	jp m,mezcla_del_canal_2		;8354   ; ya esta en el bit de esta voz
	scf			;8357   ; acarreo: mezcla_del_canal dice que no
	rl e		;8358   ; E: a la izquierda, con el acarreo
	sla d		;835a   ; el bit de tono y el de ruido van juntos, un canal mas alla
	jr mezcla_del_canal_1		;835c   ; atras, a 0x8353: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(084e2h)		;835e   ; la mezcla de los canales
	or d			;8361   ; la mezcla de los canales, junto con D
	and e			;8362   ; la mezcla de los canales, solo lo comun con E
	ld (084e2h),a		;8363   ; guarda la mezcla de los canales
	pop de			;8366   ; DE otra vez, como en 0x834B
	ret			;8367   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(084d9h)		;8368   ; que voz es
	inc bc			;836b   ; BC, uno mas
	add a,a			;836c   ; x 2: que voz es
	ld l,a			;836d   ; que voz es + que voz es, a L
	ld h,000h		;836e
	ld a,(bc)			;8370
	inc bc			;8371   ; BC, uno mas
	ld de,0857eh		;8372   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;8375   ; HL + por donde seguir tras cada frase
	ld (hl),c			;8376   ; guarda C en por donde seguir tras cada frase
	inc hl			;8377   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;8378   ; guarda B en por donde seguir tras cada frase
	ld hl,08665h		;8379   ; donde empieza cada una
	call elemento_de_la_tabla		;837c   ; HL, la palabra A de la tabla HL
	ld b,h			;837f
	ld c,l			;8380
	jp lee_la_partitura		;8381   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(084d9h)		;8384   ; que voz es
	add a,a			;8387   ; x 2: que voz es
	ld l,a			;8388   ; que voz es + que voz es, a L
	ld h,000h		;8389
	ld de,0857eh		;838b   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;838e   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;838f   ; C, byte bajo de la direccion leida
	inc hl			;8390   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;8391   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;8392   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;8395   ; BC, uno mas
	call transporte_de_la_voz		;8396   ; HL, donde se guarda
	ld a,(bc)			;8399
	inc bc			;839a   ; BC, uno mas
	ld (hl),a			;839b   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;839c   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(084d9h)		;839f   ; que voz es
	ld l,a			;83a2   ; que voz es, a L
	ld h,000h		;83a3
	ld de,08584h		;83a5   ; 31356 menos, al sumarlo
	add hl,de			;83a8   ; HL + 31356 menos, al sumarlo
	ret			;83a9   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;83aa
	and a			;83ad   ; mira si A es cero
	ret z			;83ae   ; sale de multiplica si es cero
	push bc			;83af   ; guarda BC: el bucle lo gasta
	ld b,008h		;83b0   ; 8 vueltas
multiplica_1:
	srl a		;83b2   ; A: entre 2
	jr nc,multiplica_2		;83b4   ; no: adelante, a 0x83B7: el sumando, el doble para el bit siguiente
	add hl,de			;83b6   ; HL + DE
multiplica_2:
	sla e		;83b7   ; el sumando, el doble para el bit siguiente
	rl d		;83b9   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;83bb   ; repite desde 0x83B2, 8 vueltas: el sumando
	pop bc			;83bd   ; BC otra vez, como en 0x83AF
	ret			;83be   ; fin de multiplica
divide:		; BC entre DE
	push af			;83bf   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;83c0
	ld a,b			;83c3
	ld b,010h		;83c4   ; 16 vueltas
divide_1:
	rl c		;83c6   ; C: a la izquierda, con el acarreo
	rla			;83c8   ; A: a la izquierda, con el acarreo
	adc hl,hl		;83c9   ; HL + HL
	sbc hl,de		;83cb   ; HL - DE
	jr nc,divide_2		;83cd   ; no: adelante, a 0x83D0
	add hl,de			;83cf   ; HL + DE
divide_2:
	ccf			;83d0   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;83d1   ; repite desde 0x83C6, 16 vueltas
	rl c		;83d3   ; C: a la izquierda, con el acarreo
	rla			;83d5   ; A: a la izquierda, con el acarreo
	ld b,a			;83d6
	pop af			;83d7   ; A y banderas otra vez, como en 0x83BF
	ret			;83d8   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;83d9   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;83da   ; dos bytes por elemento
	add a,l			;83db
	ld l,a			;83dc
	jr nc,elemento_de_la_tabla_1		;83dd   ; no: adelante, a 0x83E0
	inc h			;83df
elemento_de_la_tabla_1:
	ld a,(hl)			;83e0   ; lee el byte que toca
	inc hl			;83e1   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;83e2
	ld l,a			;83e3
	pop af			;83e4   ; A y banderas otra vez, como en 0x83D9
	ret			;83e5   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,084dbh		;83e6   ; la copia de los registros del PSG
	ld a,000h		;83e9
	ld d,00bh		;83eb
manda_al_psg_1:
	push af			;83ed   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;83ee   ; C, de la copia de los registros del PSG
	out (0a0h),a		;83ef   ; elige el registro del PSG
	ld a,c			;83f1   ; la copia de los registros del PSG, a A
	out (0a1h),a		;83f2   ; su valor
	pop af			;83f4   ; A y banderas otra vez, como en 0x83ED
	inc a			;83f5
	inc hl			;83f6   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;83f7
	jr nz,manda_al_psg_1		;83f8   ; no: atras, a 0x83ED: elige el registro del PSG
	ret			;83fa   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x83fb..0x84bb  (192 bytes)
DATA_periodos:
	defb 05dh,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,003h,00ah,073h,009h,0ebh,008h	; 83fb  ].....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h,0aeh,006h,04eh,006h,0f4h,005h,09eh,005h	; 840b  k.........N.....
	defb 04dh,005h,001h,005h,0b9h,004h,075h,004h,035h,004h,0f9h,003h,0c0h,003h,08ah,003h	; 841b  M.....u.5.......
	defb 057h,003h,027h,003h,0fah,002h,0cfh,002h,0a7h,002h,081h,002h,05dh,002h,03bh,002h	; 842b  W.'.........].;.
	defb 01bh,002h,0fch,001h,0e0h,001h,0c5h,001h,0ach,001h,094h,001h,07dh,001h,068h,001h	; 843b  ............}.h.
	defb 053h,001h,040h,001h,02eh,001h,01dh,001h,00dh,001h,0feh,000h,0f0h,000h,0e2h,000h	; 844b  S.@.............
	defb 0d6h,000h,0cah,000h,0beh,000h,0b4h,000h,0aah,000h,0a0h,000h,097h,000h,08fh,000h	; 845b  ................
	defb 087h,000h,07fh,000h,078h,000h,071h,000h,06bh,000h,065h,000h,05fh,000h,05ah,000h	; 846b  ....x.q.k.e._.Z.
	defb 055h,000h,050h,000h,04ch,000h,047h,000h,043h,000h,040h,000h,03ch,000h,039h,000h	; 847b  U.P.L.G.C.@.<.9.
	defb 035h,000h,032h,000h,030h,000h,02dh,000h,02ah,000h,028h,000h,026h,000h,024h,000h	; 848b  5.2.0.-.*.(.&.$.
	defb 022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h,018h,000h,016h,000h	; 849b  ". .............
	defb 015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h,00fh,000h,00eh,000h	; 84ab  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x84bb..0x84d9  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 002h,082h,020h,082h,082h,082h,00bh,082h,07eh,082h,050h,082h,091h,082h,0c8h,082h	; 84bb  .. .....~.P.....
	defb 06ah,082h,011h,083h,0b4h,082h,02bh,082h,068h,083h,084h,083h,095h,083h	; 84cb  j.....+.h.....

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x84d9..0x857e  (165 bytes)
DATA_estado_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 84d9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 84e9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 84f9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8509  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8519  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8529  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8539  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8549  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8559  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8569  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 8579

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0x857e..0x8587  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 857e  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Los de la musica: catorce, de quince bytes: envolventes
;   de volumen y de tono
;   0x8587..0x8659  (210 bytes)
DATA_instrumentos:
	defb 001h,00ch,000h,000h,000h,000h,0ffh,000h,000h,000h,001h,001h,000h,000h,000h,001h	; 8587  ................
	defb 001h,000h,000h,000h,002h,0fdh,000h,000h,000h,001h,001h,000h,000h,000h,00fh,000h	; 8597  ................
	defb 00fh,000h,000h,0ffh,000h,0ffh,000h,000h,002h,000h,002h,000h,000h,000h,001h,001h	; 85a7  ................
	defb 001h,000h,001h,0feh,0ffh,001h,000h,001h,006h,001h,001h,000h,001h,007h,000h,000h	; 85b7  ................
	defb 000h,00eh,0feh,000h,000h,000h,000h,001h,000h,000h,000h,001h,000h,001h,001h,001h	; 85c7  ................
	defb 0ffh,000h,001h,0ffh,000h,003h,000h,001h,001h,001h,00fh,000h,000h,000h,000h,0ffh	; 85d7  ................
	defb 000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah,000h,000h,000h,000h,0ffh,000h	; 85e7  ................
	defb 000h,000h,000h,003h,000h,000h,000h,000h,001h,00bh,032h,000h,000h,004h,0ffh,008h	; 85f7  ..........2.....
	defb 000h,000h,000h,003h,000h,000h,000h,001h,00eh,032h,000h,000h,007h,0ffh,009h,000h	; 8607  .........2......
	defb 000h,000h,002h,001h,000h,000h,001h,00ah,000h,000h,000h,003h,0ffh,000h,000h,000h	; 8617  ................
	defb 000h,002h,000h,000h,000h,000h,003h,000h,000h,000h,000h,0fch,000h,000h,000h,000h	; 8627  ................
	defb 001h,000h,000h,000h,001h,00eh,000h,000h,000h,007h,0ffh,000h,000h,000h,000h,001h	; 8637  ................
	defb 000h,000h,000h,00ah,000h,001h,006h,000h,0ffh,000h,001h,001h,000h,001h,000h,001h	; 8647  ................
	defb 001h,000h	; 8657

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Los del ruido: dos, de seis bytes
;   0x8659..0x8665  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 001h,003h,00fh,0fbh,000h,001h,020h,000h,0ffh,000h,00ah,000h	; 8659  ...... .....

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una
;   0x8665..0x868f  (42 bytes)
DATA_frases_de_la_musica:
	defb 08fh,086h,096h,086h,0a7h,086h,0b8h,086h,0c9h,086h,0e5h,086h,003h,087h,011h,087h	; 8665  ................
	defb 01ah,087h,03ah,087h,06eh,087h,077h,087h,080h,087h,0a9h,087h,0c6h,087h,0d7h,087h	; 8675  ..:.n.w.........
	defb 0e4h,087h,002h,088h,02fh,088h,042h,088h,04bh,088h	; 8685  ..../.B.K.

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Las frases
;   0x868f..0x8854  (453 bytes)
DATA_notas_de_las_frases:
	defb 024h,028h,01fh,028h,024h,028h,08dh,029h,084h,029h,084h,029h,02dh,024h,02dh,024h	; 868f  $(.($(.).).)-$-$
	defb 028h,01fh,028h,024h,028h,02bh,030h,08dh,029h,084h,029h,084h,029h,02dh,030h,035h	; 869f  (.($(+0.).).)-05
	defb 021h,084h,021h,084h,021h,024h,028h,02dh,08dh,026h,02ah,021h,02ah,026h,02ah,021h	; 86af  !.!.!$(-.&*!*&*!
	defb 02ah,01fh,02bh,021h,02bh,022h,02bh,023h,02bh,08dh,083h,002h,03fh,083h,00eh,040h	; 86bf  *.+!+"+#+...?..@
	defb 083h,010h,043h,043h,040h,083h,018h,045h,083h,010h,043h,083h,002h,03fh,083h,006h	; 86cf  ..CC@..E..C..?..
	defb 040h,083h,008h,03eh,03ch,08dh,083h,020h,041h,041h,083h,002h,044h,083h,00eh,045h	; 86df  @..><.. AA..D..E
	defb 083h,010h,048h,081h,009h,080h,00fh,087h,002h,054h,080h,00ch,081h,001h,087h,001h	; 86ef  ..H......T......
	defb 045h,08ah,001h,08dh,083h,008h,043h,084h,043h,084h,045h,084h,043h,084h,040h,03eh	; 86ff  E.....C.C.E.C.@>
	defb 084h,08dh,083h,050h,043h,083h,010h,03ch,03eh,040h,08dh,083h,010h,048h,045h,043h	; 870f  ...PC..<>@...HEC
	defb 045h,040h,03eh,03ch,040h,03eh,039h,038h,039h,083h,002h,046h,083h,01eh,047h,083h	; 871f  E@><@>989..F..G.
	defb 002h,046h,083h,01eh,047h,083h,050h,043h,083h,010h,08dh,083h,010h,035h,083h,008h	; 872f  .F..G.PC.....5..
	defb 037h,038h,083h,010h,039h,03ch,035h,083h,008h,037h,038h,039h,03ch,03eh,03ch,083h	; 873f  78..9<5..789<><.
	defb 010h,030h,083h,008h,032h,033h,083h,010h,034h,037h,030h,083h,008h,032h,033h,034h	; 874f  .0..23..470..234
	defb 037h,039h,037h,083h,010h,035h,083h,008h,037h,038h,083h,010h,039h,03ch,08dh,035h	; 875f  797..5..78..9<.5
	defb 083h,008h,037h,038h,039h,03ch,03eh,08dh,02dh,034h,030h,039h,034h,03ch,039h,040h	; 876f  ..789<>.-4094<9@
	defb 08dh,083h,010h,032h,083h,008h,034h,035h,083h,010h,036h,039h,032h,083h,008h,034h	; 877f  ...2..45..692..4
	defb 035h,036h,039h,03eh,032h,010h,037h,083h,008h,039h,03ah,083h,010h,03bh,03eh,083h	; 878f  569>2.7..9:..;>.
	defb 008h,037h,03bh,032h,03bh,037h,03bh,03eh,041h,08dh,03ch,030h,034h,037h,034h,03ch	; 879f  .7;2;7;>A.<0474<
	defb 037h,034h,030h,034h,030h,037h,034h,03ch,037h,040h,03ch,083h,010h,035h,083h,008h	; 87af  7404074<7@<..5..
	defb 037h,038h,083h,010h,039h,03ch,08dh,048h,084h,043h,045h,048h,084h,043h,045h,04bh	; 87bf  78..9<.H.CEH.CEK
	defb 04ah,048h,045h,048h,084h,045h,084h,08dh,048h,084h,043h,045h,048h,084h,043h,045h	; 87cf  JHEH.E..H.CEH.CE
	defb 03fh,03eh,03ch,039h,08dh,083h,020h,041h,041h,083h,002h,044h,083h,00eh,045h,083h	; 87df  ?><9.. AA..D..E.
	defb 010h,048h,081h,009h,080h,00fh,087h,002h,054h,080h,00ch,081h,001h,087h,003h,045h	; 87ef  .H......T......E
	defb 08ah,001h,08dh,083h,010h,048h,045h,043h,045h,040h,03eh,03ch,040h,03eh,039h,038h	; 87ff  .....HECE@><@>98
	defb 039h,083h,002h,046h,083h,01eh,047h,083h,002h,046h,083h,01eh,047h,083h,050h,043h	; 880f  9..F..G..F..G.PC
	defb 083h,010h,087h,000h,080h,00ch,043h,043h,045h,087h,003h,080h,00ch,08ah,001h,08dh	; 881f  ......CCE.......
	defb 083h,008h,043h,084h,043h,084h,045h,084h,043h,084h,040h,03eh,084h,03ch,084h,03ch	; 882f  ..C.C.E.C.@>.<.<
	defb 03eh,040h,08dh,083h,080h,084h,084h,084h,084h,084h,084h,08dh,083h,050h,043h,083h	; 883f  >@...........PC.
	defb 010h,03ch,03eh,040h,08dh	; 884f

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0x8854..0x88a3  (79 bytes)
DATA_musica_voz_1:
	defb 085h,064h,087h,000h,081h,001h,080h,00ch,083h,010h,08ch,000h,021h,01fh,01dh,021h	; 8854  .d..........!..!
	defb 024h,021h,024h,01fh,021h,023h,08ch,000h,025h,028h,01fh,02bh,01fh,02bh,01fh,02bh	; 8864  $!$.!#..%(.+.+.+
	defb 01fh,02bh,08ch,000h,022h,028h,029h,02dh,024h,02dh,029h,02bh,02dh,030h,024h,028h	; 8874  .+.."()-$-)+-0$(
	defb 01fh,024h,026h,02bh,02dh,02bh,024h,027h,028h,02bh,030h,02fh,030h,084h,08ch,001h	; 8884  .$&+-+$'(+0/0...
	defb 08ch,001h,08ch,002h,08ch,003h,08ch,001h,08ch,001h,08ch,002h,08ch,003h,082h	; 8894  ...............

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0x88a3..0x898a  (231 bytes)
DATA_musica_voz_2:
	defb 087h,001h,081h,001h,08ah,001h,080h,00ch,08ch,004h,083h,010h,039h,03ch,03ch,083h	; 88a3  ............9<<.
	defb 008h,03eh,083h,048h,03ch,08ch,004h,083h,040h,03eh,084h,08ch,004h,083h,010h,039h	; 88b3  .>.H<...@>.....9
	defb 03ch,03ch,03eh,083h,008h,03fh,084h,03fh,084h,03eh,03ch,039h,03ch,083h,002h,03fh	; 88c3  <<>..?.?.><9<..?
	defb 083h,00eh,040h,083h,010h,043h,043h,03ch,03eh,03ch,040h,03eh,083h,040h,03ch,083h	; 88d3  ..@..CC<><@>.@<.
	defb 010h,084h,087h,000h,080h,00ch,036h,037h,087h,001h,080h,00ch,08ah,001h,084h,08ch	; 88e3  ......67........
	defb 005h,08ch,006h,03ch,084h,03ch,03eh,040h,08ch,005h,08ch,007h,08ch,005h,08ch,008h	; 88f3  ...<.<>@........
	defb 087h,000h,080h,00ch,043h,043h,045h,087h,001h,080h,00ch,08ah,001h,08ch,005h,08ch	; 8903  ....CCE.........
	defb 006h,03ch,084h,03ch,03eh,040h,08ch,005h,08ch,007h,08ch,005h,08ch,008h,087h,000h	; 8913  .<.<>@..........
	defb 080h,00ch,043h,043h,045h,087h,003h,08ah,001h,083h,008h,08ch,00eh,08ch,00fh,083h	; 8923  ..CCE...........
	defb 020h,03ch,083h,008h,08ch,00eh,043h,084h,043h,084h,045h,084h,046h,083h,048h,047h	; 8933   <....C.C.E.F.HG
	defb 087h,003h,083h,008h,08ch,00eh,041h,084h,043h,041h,044h,043h,041h,084h,041h,084h	; 8943  ......A.CADCA.A.
	defb 043h,041h,044h,043h,041h,03eh,08ch,00fh,03ch,084h,03eh,084h,083h,010h,03ch,084h	; 8953  CADCA>..<.>...<.
	defb 037h,084h,03ch,042h,043h,084h,08ch,010h,08ch,012h,08ch,010h,08ch,014h,08ch,010h	; 8963  7.<BC...........
	defb 08ch,011h,08ch,010h,08ch,012h,08ch,010h,08ch,014h,08ch,010h,08ch,011h,082h,013h	; 8973  ................
	defb 08ch,013h,08ch,013h,08ch,013h,082h	; 8983

; ----------------------------------------------------------------------
; DATOS fin_de_partitura: Una orden de fin y un cero; aqui apunta el menu para
;   la tercera voz, que por eso se calla
;   0x898a..0x898c  (2 bytes)
DATA_fin_de_partitura:
	defb 08bh,000h	; 898a

; ----------------------------------------------------------------------
; DATOS voz_que_no_suena: La tercera voz de la musica: dura lo mismo que la
;   primera, pero nada apunta a ella
;   0x898c..0x8a3e  (178 bytes)
DATA_voz_que_no_suena:
	defb 081h,001h,080h,00dh,083h,010h,030h,083h,008h,032h,033h,083h,010h,034h,037h,030h	; 898c  ......0..23..470
	defb 083h,008h,032h,033h,034h,037h,039h,037h,083h,010h,035h,083h,008h,037h,038h,039h	; 899c  ..234797..5..789
	defb 035h,03ch,039h,083h,010h,037h,033h,034h,037h,030h,083h,008h,032h,033h,083h,010h	; 89ac  5<9..73470..23..
	defb 034h,037h,083h,008h,030h,037h,036h,037h,03ch,037h,033h,034h,026h,03bh,03ah,03bh	; 89bc  47..0767<734&;:;
	defb 026h,03bh,03ah,03bh,026h,032h,031h,032h,026h,032h,031h,032h,083h,010h,030h,083h	; 89cc  &;:;&212&212..0.
	defb 008h,032h,033h,083h,010h,034h,037h,083h,008h,030h,034h,02bh,034h,030h,034h,037h	; 89dc  .23..47..04+4047
	defb 03ah,035h,039h,030h,038h,035h,038h,03ch,041h,035h,038h,030h,038h,035h,038h,03ch	; 89ec  :590858<A580858<
	defb 041h,083h,010h,030h,083h,008h,032h,033h,083h,010h,034h,030h,02bh,083h,008h,02dh	; 89fc  A..0..23..40+..-
	defb 02eh,02fh,02bh,083h,010h,02dh,030h,083h,008h,032h,033h,083h,010h,034h,037h,03ch	; 8a0c  ./+..-0..23..47<
	defb 033h,034h,084h,08ch,009h,08ch,00ah,08ch,00dh,08ch,00ah,041h,08ch,00bh,08ch,00bh	; 8a1c  34.........A....
	defb 08ch,00ch,08ch,009h,08ch,00ah,08ch,00dh,08ch,00ah,041h,08ch,00bh,08ch,00bh,08ch	; 8a2c  ..........A.....
	defb 00ch,082h	; 8a3c

; ----------------------------------------------------------------------
; DATOS otra_cancion_voz_1: Una segunda musica que no se toca nunca, primera
;   voz
;   0x8a3e..0x8ab5  (119 bytes)
DATA_otra_cancion_voz_1:
	defb 085h,064h,087h,000h,081h,001h,080h,00fh,083h,010h,024h,028h,028h,01fh,028h,028h	; 8a3e  .d........$((.((
	defb 024h,028h,028h,01fh,021h,023h,024h,028h,028h,01fh,028h,028h,024h,028h,028h,01fh	; 8a4e  $((.!#$((.(($((.
	defb 028h,028h,024h,028h,028h,025h,028h,028h,026h,029h,029h,01fh,029h,029h,026h,029h	; 8a5e  (($((%((&)).))&)
	defb 029h,01fh,029h,029h,026h,029h,029h,01fh,029h,029h,026h,029h,029h,01fh,021h,023h	; 8a6e  ).))&)).))&)).!#
	defb 024h,028h,028h,01fh,028h,028h,024h,028h,028h,01fh,028h,028h,024h,028h,028h,01fh	; 8a7e  $((.(($((.(($((.
	defb 028h,028h,024h,028h,028h,01fh,028h,028h,029h,02dh,02dh,024h,02dh,02dh,029h,02ch	; 8a8e  (($((.(()--$--),
	defb 02ch,024h,02ch,02ch,024h,028h,028h,021h,025h,025h,026h,029h,029h,01fh,021h,023h	; 8a9e  ,$,,$((!%%&)).!#
	defb 024h,01fh,01ch,018h,084h,084h,082h	; 8aae

; ----------------------------------------------------------------------
; DATOS otra_cancion_voz_2: Su segunda voz
;   0x8ab5..0x8b84  (207 bytes)
DATA_otra_cancion_voz_2:
	defb 087h,005h,081h,001h,080h,00fh,08ah,003h,083h,0c0h,084h,083h,002h,043h,045h,083h	; 8ab5  .............CE.
	defb 00ch,043h,083h,008h,043h,042h,043h,045h,083h,030h,043h,083h,002h,043h,045h,083h	; 8ac5  .C..CBCE.0C..CE.
	defb 00ch,043h,083h,008h,043h,042h,043h,045h,083h,030h,043h,083h,010h,048h,047h,048h	; 8ad5  .C..CBCE.0C..HGH
	defb 083h,020h,04ah,083h,010h,046h,083h,060h,047h,083h,002h,041h,043h,083h,00ch,041h	; 8ae5  . J..F.`G..AC..A
	defb 083h,008h,041h,040h,041h,043h,083h,030h,041h,083h,002h,041h,043h,083h,00ch,041h	; 8af5  ..A@AC.0A..AC..A
	defb 083h,008h,041h,040h,041h,043h,083h,030h,041h,083h,010h,045h,047h,048h,083h,002h	; 8b05  ..A@AC.0A..EGH..
	defb 045h,047h,083h,01ch,045h,083h,010h,044h,083h,060h,043h,083h,002h,043h,045h,083h	; 8b15  EG..E..D.`C..CE.
	defb 00ch,043h,083h,008h,043h,042h,043h,045h,083h,030h,043h,083h,002h,043h,045h,083h	; 8b25  .C..CBCE.0C..CE.
	defb 00ch,043h,083h,008h,043h,042h,043h,045h,083h,030h,043h,083h,010h,048h,047h,048h	; 8b35  .C..CBCE.0C..HGH
	defb 083h,020h,046h,083h,010h,044h,083h,060h,045h,083h,010h,048h,083h,010h,048h,083h	; 8b45  . F..D.`E..H..H.
	defb 008h,04ah,048h,04bh,04ah,048h,044h,043h,044h,043h,040h,03fh,040h,043h,040h,083h	; 8b55  .JHKJHDCDC@?@C@.
	defb 010h,047h,046h,045h,083h,020h,048h,083h,010h,045h,083h,01eh,04ch,083h,002h,084h	; 8b65  .GFE. H..E..L...
	defb 083h,010h,04ch,083h,008h,048h,043h,040h,043h,03eh,040h,083h,030h,03ch,082h	; 8b75  ..L..HC@C>@.0<.

; ----------------------------------------------------------------------
; DATOS otra_cancion_voz_3: Su tercera voz, a golpe de ruido
;   0x8b84..0x8b9b  (23 bytes)
DATA_otra_cancion_voz_3:
	defb 087h,004h,080h,000h,081h,001h,083h,010h,00ch,081h,008h,089h,000h,083h,004h,054h	; 8b84  ...............T
	defb 083h,00ch,084h,083h,010h,054h,082h	; 8b94

; ----------------------------------------------------------------------
; DATOS son_enemigo_muerto: El sonido de un enemigo que cae
;   0x8b9b..0x8bae  (19 bytes)
DATA_son_enemigo_muerto:
	defb 085h,064h,081h,009h,080h,00eh,087h,00dh,083h,002h,03ch,080h,00ah,081h,001h,083h	; 8b9b  .d........<.....
	defb 00ah,03ch,08bh	; 8bab

; ----------------------------------------------------------------------
; DATOS son_disparo: El sonido de los disparos del protagonista
;   0x8bae..0x8bba  (12 bytes)
DATA_son_disparo:
	defb 085h,064h,083h,00ah,081h,001h,080h,007h,087h,008h,04bh,08bh	; 8bae  .d........K.

; ----------------------------------------------------------------------
; DATOS son_explosion: El sonido de la dinamita
;   0x8bba..0x8bcd  (19 bytes)
DATA_son_explosion:
	defb 085h,064h,083h,00ah,081h,008h,080h,00fh,089h,001h,088h,01eh,083h,01eh,087h,006h	; 8bba  .d..............
	defb 088h,01fh,08bh	; 8bca

; ----------------------------------------------------------------------
; DATOS son_bolsa: El sonido de coger la bolsa
;   0x8bcd..0x8bd9  (12 bytes)
DATA_son_bolsa:
	defb 085h,064h,083h,00ah,081h,001h,080h,007h,087h,009h,050h,08bh	; 8bcd  .d........P.

; ----------------------------------------------------------------------
; DATOS son_de_fondo: El ruido de los jinetes, en las fases 1 y 3
;   0x8bd9..0x8bf5  (28 bytes)
DATA_son_de_fondo:
	defb 085h,064h,081h,008h,080h,006h,083h,001h,088h,028h,083h,005h,084h,083h,001h,088h	; 8bd9  .d.......(......
	defb 023h,083h,005h,084h,083h,001h,088h,014h,083h,00ah,084h,082h	; 8be9  #...........

; ----------------------------------------------------------------------
; DATOS son_tiro_en_el_cartel: El sonido de cada tiro en el cartel
;   0x8bf5..0x8c08  (19 bytes)
DATA_son_tiro_en_el_cartel:
	defb 085h,064h,083h,001h,081h,008h,080h,00fh,088h,019h,083h,00ah,080h,00ah,087h,007h	; 8bf5  .d..............
	defb 088h,01fh,08bh	; 8c05

; ----------------------------------------------------------------------
; DATOS son_cobro: El sonido de cobrar la recompensa
;   0x8c08..0x8c15  (13 bytes)
DATA_son_cobro:
	defb 085h,064h,083h,003h,081h,001h,080h,00eh,087h,00bh,04bh,050h,082h	; 8c08  .d........KP.

; ----------------------------------------------------------------------
; DATOS son_vida: El sonido de ganar una vida
;   0x8c15..0x8c29  (20 bytes)
DATA_son_vida:
	defb 085h,064h,081h,001h,080h,007h,087h,00ah,083h,002h,041h,043h,045h,041h,046h,04ah	; 8c15  .d........ACEAFJ
	defb 083h,010h,04dh,08bh	; 8c25

; ----------------------------------------------------------------------
; DATOS son_muerte_voz_3: La musica de cuando muere
;   0x8c29..0x8c3f  (22 bytes)
DATA_son_muerte_voz_3:
	defb 085h,064h,081h,001h,080h,007h,087h,00ch,083h,004h,037h,039h,037h,035h,034h,035h	; 8c29  .d........797545
	defb 034h,032h,083h,010h,030h,08bh	; 8c39

; ----------------------------------------------------------------------
; DATOS son_muerte_voz_1: La musica de cuando muere, otra voz
;   0x8c3f..0x8c53  (20 bytes)
DATA_son_muerte_voz_1:
	defb 081h,001h,080h,007h,087h,00ch,083h,004h,030h,035h,034h,030h,032h,02bh,02dh,02bh	; 8c3f  ........05402+-+
	defb 083h,010h,024h,08bh	; 8c4f

; ======================================================================
; CODIGO 0x8c53..0x8cbb  (104 bytes)
; ======================================================================


carga_la_fase:		; Pinta el aviso y lee de la cinta la fase que toca
	xor a			;8c53   ; A a cero, para si ha salido el jefe
	ld (0fd68h),a		;8c54   ; guarda si ha salido el jefe
	ld (09763h),a		;8c57   ; cuantas vidas han tocado en esta fase
	ld a,(08cach)		;8c5a   ; la fase en que va
	add a,030h		;8c5d   ; la fase en que va + 0x30
	ld (08d1bh),a		;8c5f   ; guarda el numero en BUSCANDO FASE
	ld (08d2bh),a		;8c62   ; guarda el numero en CARGANDO FASE
	di			;8c65   ; sin interrupciones: va a usar la pila o el VDP
	ld a,000h		;8c66
	nop			;8c68
	and b			;8c69
	nop			;8c6a
	ld a,03fh		;8c6b
	nop			;8c6d
	nop			;8c6e
carga_la_fase_1:
	call limpia_el_bufer		;8c6f   ; dibujos a cero y colores a blanco sobre negro
	ld hl,02000h		;8c72
	ld e,0f1h		;8c75
	ld c,014h		;8c77
	ld d,0c0h		;8c79
	call rellena_un_rectangulo		;8c7b   ; D bytes por C filas con el valor E
	ld hl,00e40h		;8c7e
	ld e,000h		;8c81
	ld c,006h		;8c83
	ld d,030h		;8c85
	call rellena_un_rectangulo		;8c87   ; D bytes por C filas con el valor E
	ld ix,08d0dh		;8c8a
	ld hl,008c0h		;8c8e
	call escribe_un_texto		;8c91   ; letra a letra, con el cursor delante
busca_la_cabecera:		; Lee cabeceras de ocho bytes hasta dar con la suya
	ld a,0f9h		;8c94   ; 0xF9, para una espera de la lectura, que se cambia aqui
	ld (08d51h),a		;8c96   ; guarda una espera de la lectura, que se cambia aqui
	ld ix,08cbbh		;8c99   ; la fase que hay en la memoria
	ld de,00008h		;8c9d
	ld a,000h		;8ca0
	scf			;8ca2   ; acarreo: busca_la_cabecera dice que no
	call lee_un_bloque		;8ca3   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,busca_la_cabecera		;8ca6   ; no: lee cabeceras de ocho bytes hasta dar con la suya
	ld a,(08cbbh)		;8ca8   ; la fase que hay en la memoria
	cp 001h		;8cab   ; el numero se escribe aqui desde 0x99FF y 0xA0DC: la fase en que va
	jr nz,busca_la_cabecera		;8cad   ; no: lee cabeceras de ocho bytes hasta dar con la suya
	ld ix,08d1dh		;8caf
	ld hl,008c0h		;8cb3
	call escribe_un_texto		;8cb6   ; letra a letra, con el cursor delante
	jr $+3		;8cb9   ; las dos instrucciones que siguen vienen en la cabecera de la cinta

; ----------------------------------------------------------------------
; DATOS numero_leido: El numero de la fase que hay en la cinta; con el vienen
;   las dos instrucciones que siguen
;   0x8cbb..0x8cbc  (1 bytes)
DATA_numero_leido:
	defb 001h	; 8cbb

; ======================================================================
; CODIGO 0x8cbc..0x8cfe  (66 bytes)
; ======================================================================


lee_la_fase:		; Las dos instrucciones que siguen vienen en la cabecera de la cinta: a donde y cuanto
	ld ix,00000h		;8cbc
	ld de,00000h		;8cc0
	xor a			;8cc3   ; A a cero, para una espera de la lectura, que se cambia aqui
	ld (08d51h),a		;8cc4   ; guarda una espera de la lectura, que se cambia aqui
	ld a,0ffh		;8cc7
	scf			;8cc9   ; acarreo: lee_la_fase dice que no
	call lee_un_bloque		;8cca   ; la LD-BYTES del Spectrum, con los puertos del MSX
	jr nc,falla_la_carga		;8ccd   ; no: ERROR DE CARGA y a buscar otra vez
	dec ix		;8ccf   ; IX, al byte de antes
	ld b,(ix+000h)		;8cd1   ; el ultimo byte leido, el numero de la fase
	ld a,(08cach)		;8cd4   ; la fase en que va
	cp b			;8cd7   ; la fase en que va, contra el ultimo byte leido
	jp z,fase_cargada		;8cd8   ; si: un RET
falla_la_carga:		; ERROR DE CARGA y a buscar otra vez
	call limpia_el_bufer		;8cdb   ; dibujos a cero y colores a blanco sobre negro
	ld ix,08cfeh		;8cde   ; ERROR DE CARGA, BUSCANDO FASE y CARGANDO FASE
	ld hl,008c0h		;8ce2
	call escribe_un_texto		;8ce5   ; letra a letra, con el cursor delante
	call espera_el_error		;8ce8   ; ocho esperas largas con el aviso puesto
	jp carga_la_fase_1		;8ceb   ; atras, a 0x8C6F: dibujos a cero y colores a blanco sobre
fase_cargada:		; Un RET
	ret			;8cee   ; ya esta la fase en la memoria
espera_el_error:		; Ocho esperas largas con el aviso puesto
	ld b,008h		;8cef   ; 8 vueltas
espera_el_error_1:
	push bc			;8cf1   ; guarda BC: hace falta para otra cosa
	ld bc,00000h		;8cf2
espera_el_error_2:
	dec bc			;8cf5   ; BC, una vuelta menos
	ld a,b			;8cf6   ; queda algo en BC?
	or c			;8cf7   ; cero si los dos bytes de BC lo son
	jr nz,espera_el_error_2		;8cf8   ; no: atras, a 0x8CF5
	pop bc			;8cfa   ; BC otra vez, como en 0x8CF1
	djnz espera_el_error_1		;8cfb   ; repite desde 0x8CF1, 8 vueltas
	ret			;8cfd   ; fin de espera_el_error

; ----------------------------------------------------------------------
; DATOS avisos_de_carga: ERROR DE CARGA, BUSCANDO FASE y CARGANDO FASE
;   0x8cfe..0x8d2d  (47 bytes)
DATA_avisos_de_carga:
	defb 045h,052h,052h,04fh,052h,020h,044h,045h,020h,043h,041h,052h,047h,041h,000h,042h	; 8cfe  ERROR DE CARGA.B
	defb 055h,053h,043h,041h,04eh,044h,04fh,020h,046h,041h,053h,045h,020h,030h,000h,043h	; 8d0e  USCANDO FASE 0.C
	defb 041h,052h,047h,041h,04eh,044h,04fh,020h,046h,041h,053h,045h,020h,030h,000h	; 8d1e  ARGANDO FASE 0.

; ======================================================================
; CODIGO 0x8d2d..0x8de5  (184 bytes)
; ======================================================================


lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;8d2d   ; la rutina: apaga el motor y repone el borde
	push hl			;8d30   ; guarda HL: se saca mas adelante, en otra parte
	push af			;8d31   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;8d32
	out (0abh),a		;8d34
	ld a,00eh		;8d36
	out (0a0h),a		;8d38   ; elige el registro del PSG
	pop af			;8d3a   ; A y banderas otra vez, como en 0x8D31
	inc d			;8d3b
	ex af,af'			;8d3c   ; guarda A en el otro juego
	dec d			;8d3d
	di			;8d3e   ; sin interrupciones mientras: cuenta hasta que cambia la senial y mueve
	ld a,005h		;8d3f
	ld c,a			;8d41
	cp a			;8d42
busca_el_tono:		; Espera un cambio en la senial
	call mide_un_cambio		;8d43   ; cuenta hasta que cambia la senial y mueve el color del borde
	jr nc,busca_el_tono		;8d46   ; no: espera un cambio en la senial
	ld hl,00415h		;8d48
busca_el_tono_1:
	djnz busca_el_tono_1		;8d4b   ; repite desde 0x8D4B, B vueltas
	dec hl			;8d4d   ; HL, al byte de antes
	ld a,h			;8d4e   ; queda algo en HL?
	or l			;8d4f   ; cero si los dos bytes de HL lo son
	jr nz,busca_el_tono_1		;8d50   ; no: atras, a 0x8D4B
	call mide_dos_cambios		;8d52   ; para un bit entero
	jr nc,busca_el_tono		;8d55   ; no: espera un cambio en la senial
busca_el_tono_2:
	ld b,09ch		;8d57
	call mide_dos_cambios		;8d59   ; para un bit entero
	jr nc,busca_el_tono		;8d5c   ; no: espera un cambio en la senial
	ld a,0c6h		;8d5e
	cp b			;8d60
	jr nc,busca_el_tono		;8d61   ; no: espera un cambio en la senial
	inc h			;8d63
	jr nz,busca_el_tono_2		;8d64   ; no: atras, a 0x8D57: para un bit entero
espera_la_sincronia:		; El pulso corto que acaba el tono
	ld b,0c9h		;8d66
	call mide_un_cambio		;8d68   ; cuenta hasta que cambia la senial y mueve el color del borde
	jr nc,busca_el_tono		;8d6b   ; no: espera un cambio en la senial
	ld a,b			;8d6d
	cp 0d4h		;8d6e   ; 0xD4?
	jr nc,espera_la_sincronia		;8d70   ; no: el pulso corto que acaba el tono
	call mide_un_cambio		;8d72   ; cuenta hasta que cambia la senial y mueve el color del borde
	ret nc			;8d75   ; sale de espera_la_sincronia si mide_un_cambio vuelve con NC
	ld h,000h		;8d76
	ld b,0b0h		;8d78
	jr un_byte_leido_4		;8d7a   ; adelante, a 0x8D94: para un bit entero
un_byte_leido:		; El primero es la marca y los demas van a la memoria
	ex af,af'			;8d7c   ; guarda A en el otro juego: donde va el byte
	jr nz,un_byte_leido_1		;8d7d   ; no: adelante, a 0x8D84
	ld (ix+000h),l		;8d7f   ; guarda donde va el byte
	jr un_byte_leido_2		;8d82   ; adelante, a 0x8D8E
un_byte_leido_1:
	rr c		;8d84   ; C: a la derecha, con el acarreo
	xor l			;8d86
	ret nz			;8d87   ; sale de un_byte_leido si no es cero
	ld a,c			;8d88
	rla			;8d89   ; A: a la izquierda, con el acarreo
	ld c,a			;8d8a
	inc de			;8d8b   ; DE al byte siguiente, para la proxima
	jr un_byte_leido_3		;8d8c   ; adelante, a 0x8D90: para un bit entero
un_byte_leido_2:
	inc ix		;8d8e   ; IX al byte siguiente
un_byte_leido_3:
	dec de			;8d90   ; DE, al byte de antes
	ex af,af'			;8d91   ; recupera el A guardado: para un bit entero
	ld b,0b2h		;8d92
un_byte_leido_4:
	ld l,001h		;8d94
un_bit:		; Dos pulsos largos son un 1 y dos cortos un 0
	call mide_dos_cambios		;8d96   ; para un bit entero
	ret nc			;8d99   ; sale de un_bit si mide_dos_cambios vuelve con NC
	ld a,0cbh		;8d9a
	cp b			;8d9c
	rl l		;8d9d   ; L: a la izquierda, con el acarreo
	ld b,0b0h		;8d9f
	jp nc,un_bit		;8da1   ; no: dos pulsos largos son un 1 y dos cortos un 0
	ld a,h			;8da4
	xor l			;8da5
	ld h,a			;8da6
	ld a,d			;8da7   ; DE es cero?
	or e			;8da8   ; cero si los dos bytes de DE lo son
	jr nz,un_byte_leido		;8da9   ; no: el primero es la marca y los demas van a la memoria
	ld a,h			;8dab
	cp 001h		;8dac   ; 1?
	ret			;8dae   ; sale con las banderas de esa comparacion de un_bit
mide_dos_cambios:		; Para un bit entero
	call mide_un_cambio		;8daf   ; cuenta hasta que cambia la senial y mueve el color del borde
	ret nc			;8db2   ; sale de mide_dos_cambios si mide_un_cambio vuelve con NC
mide_un_cambio:		; Cuenta hasta que cambia la senial y mueve el color del borde
	ld a,016h		;8db3
mide_un_cambio_1:
	dec a			;8db5
	jr nz,mide_un_cambio_1		;8db6   ; no: atras, a 0x8DB5
	and a			;8db8   ; mira si A es cero
mide_un_cambio_2:
	inc b			;8db9
	nop			;8dba
	ret z			;8dbb   ; sale de mide_un_cambio si es cero
	ld a,000h		;8dbc
	in a,(0a2h)		;8dbe
	cpl			;8dc0
	xor c			;8dc1
	and 080h		;8dc2   ; A: solo los bits de 0x80
	jp z,mide_un_cambio_2		;8dc4   ; si: atras, a 0x8DB9
	ld a,c			;8dc7
	cpl			;8dc8
	ld c,a			;8dc9
	ld a,r		;8dca   ; un numero al azar: el registro R
	and 00fh		;8dcc   ; un numero al azar: solo los bits de 0x0F
	out (099h),a		;8dce   ; al VDP
	ld a,087h		;8dd0
	out (099h),a		;8dd2   ; al VDP
	scf			;8dd4   ; acarreo: mide_un_cambio dice que no
	ret			;8dd5   ; sale con acarreo de mide_un_cambio
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;8dd6
	ld a,009h		;8dd8
	out (0abh),a		;8dda
	ld a,001h		;8ddc
	out (099h),a		;8dde   ; al VDP
	ld a,087h		;8de0
	out (099h),a		;8de2   ; al VDP
	ret			;8de4   ; fin de fin_de_lectura

; ----------------------------------------------------------------------
; DATOS rotulos_de_teclas: ABAJO, ARRIBA, DERECHA, IZQUIERDA, DISPARO y PARAR
;   0x8de5..0x8e6f  (138 bytes)
DATA_rotulos_de_teclas:
	defb 020h,020h,020h,020h,041h,042h,041h,04ah,04fh,020h,020h,020h,020h,020h,000h,000h	; 8de5      ABAJO     ..
	defb 000h,000h,000h,000h,000h,00dh,00dh,020h,020h,020h,020h,041h,052h,052h,049h,042h	; 8df5  .......    ARRIB
	defb 041h,020h,020h,020h,020h,000h,000h,000h,000h,000h,000h,000h,00dh,00dh,020h,020h	; 8e05  A    .........  
	defb 020h,020h,044h,045h,052h,045h,043h,048h,041h,020h,020h,020h,000h,000h,000h,000h	; 8e15    DERECHA   ....
	defb 000h,000h,000h,00dh,00dh,020h,020h,020h,020h,049h,05ah,051h,055h,049h,045h,052h	; 8e25  .....    IZQUIER
	defb 044h,041h,020h,000h,000h,000h,000h,000h,000h,000h,00dh,00dh,020h,020h,020h,020h	; 8e35  DA .........    
	defb 044h,049h,053h,050h,041h,052h,04fh,020h,020h,020h,000h,000h,000h,000h,000h,000h	; 8e45  DISPARO   ......
	defb 000h,00dh,00dh,020h,020h,020h,020h,050h,041h,052h,041h,052h,020h,020h,020h,020h	; 8e55  ...    PARAR    
	defb 020h,000h,000h,000h,000h,000h,000h,000h,00dh,000h	; 8e65   .........

; ----------------------------------------------------------------------
; DATOS texto_del_menu: Las cuatro opciones
;   0x8e6f..0x8eaf  (64 bytes)
DATA_texto_del_menu:
	defb 031h,02eh,02dh,054h,045h,043h,04ch,041h,044h,04fh,00dh,00dh,020h,020h,032h,02eh	; 8e6f  1.-TECLADO..  2.
	defb 02dh,04ah,04fh,059h,053h,054h,049h,043h,04bh,00dh,00dh,0ffh,021h,020h,020h,033h	; 8e7f  -JOYSTICK...!  3
	defb 02eh,02dh,052h,045h,044h,045h,046h,049h,04eh,045h,020h,054h,045h,043h,04ch,041h	; 8e8f  .-REDEFINE TECLA
	defb 053h,00dh,00dh,0ffh,0a1h,020h,020h,030h,02dh,02eh,04ah,055h,047h,041h,052h,000h	; 8e9f  S....  0-.JUGAR.

; ----------------------------------------------------------------------
; DATOS texto_de_los_creditos: Programa, graficos y musica
;   0x8eaf..0x8f46  (151 bytes)
DATA_texto_de_los_creditos:
	defb 0ffh,071h,054h,04fh,050h,04fh,020h,053h,04fh,046h,054h,020h,020h,020h,031h,039h	; 8eaf  .qTOPO SOFT   19
	defb 038h,037h,000h,0ffh,021h,050h,052h,04fh,047h,052h,041h,04dh,041h,044h,04fh,020h	; 8ebf  87..!PROGRAMADO 
	defb 050h,04fh,052h,03ah,00dh,00dh,00ch,001h,0ffh,071h,043h,041h,052h,04ch,04fh,053h	; 8ecf  POR:.....qCARLOS
	defb 020h,041h,052h,049h,041h,053h,00dh,00dh,002h,0ffh,021h,047h,052h,041h,046h,049h	; 8edf   ARIAS....!GRAFI
	defb 043h,04fh,053h,020h,050h,04fh,052h,03ah,00dh,00dh,00ch,001h,0ffh,071h,04dh,049h	; 8eef  COS POR:.....qMI
	defb 047h,055h,045h,04ch,020h,042h,04ch,041h,04eh,043h,04fh,00dh,00dh,00ch,001h,04ah	; 8eff  GUEL BLANCO....J
	defb 055h,04ch,049h,04fh,020h,04dh,041h,052h,054h,049h,04eh,00dh,00dh,002h,0ffh,021h	; 8f0f  ULIO MARTIN....!
	defb 04dh,055h,053h,049h,043h,041h,020h,043h,04fh,04dh,050h,055h,045h,053h,054h,041h	; 8f1f  MUSICA COMPUESTA
	defb 020h,050h,04fh,052h,00dh,00dh,00ch,001h,0ffh,071h,047h,04fh,04dh,049h,04eh,04fh	; 8f2f   POR.....qGOMINO
	defb 04ch,041h,053h,00dh,00dh,002h,000h	; 8f3f

; ----------------------------------------------------------------------
; DATOS letras_del_teclado: La letra de cada tecla; el bit 7 dice que ya esta
;   usada
;   0x8f46..0x8f8f  (73 bytes)
DATA_letras_del_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,023h,022h,024h,026h	; 8f46  0123456789-=#"$&
	defb 027h,03bh,02ch,02eh,02fh,025h,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; 8f56  ';,./%ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; 8f66  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; 8f76  ................
	defb 011h,012h,013h,014h,020h,020h,020h,020h,020h	; 8f86  ....     

; ----------------------------------------------------------------------
; DATOS nombres_de_teclas: Las que no tienen letra
;   0x8f8f..0x8fee  (95 bytes)
DATA_nombres_de_teclas:
	defb 053h,048h,049h,046h,054h,000h,043h,054h,052h,04ch,000h,047h,052h,041h,050h,048h	; 8f8f  SHIFT.CTRL.GRAPH
	defb 000h,043h,041h,050h,053h,000h,043h,04fh,044h,045h,000h,046h,020h,031h,000h,046h	; 8f9f  .CAPS.CODE.F 1.F
	defb 020h,032h,000h,046h,020h,033h,000h,046h,020h,034h,000h,046h,020h,035h,000h,045h	; 8faf   2.F 3.F 4.F 5.E
	defb 053h,043h,000h,054h,041h,042h,000h,053h,054h,04fh,050h,000h,042h,053h,000h,053h	; 8fbf  SC.TAB.STOP.BS.S
	defb 045h,04ch,045h,043h,054h,000h,045h,04eh,054h,045h,052h,000h,053h,050h,041h,043h	; 8fcf  ELECT.ENTER.SPAC
	defb 045h,000h,048h,04fh,04dh,045h,000h,049h,04eh,053h,000h,044h,045h,04ch,000h	; 8fdf  E.HOME.INS.DEL.

; ----------------------------------------------------------------------
; DATOS teclas_elegidas: Bit y fila de las seis
;   0x8fee..0x8ffa  (12 bytes)
DATA_teclas_elegidas:
	defb 040h,0f2h,040h,0f4h,020h,0f4h,010h,0f4h,001h,0f8h,020h,0f3h	; 8fee  @.@. ..... .

; ----------------------------------------------------------------------
; DATOS tecla_de_mas: Bit y fila de una septima tecla, la G; nada la lee
;   0x8ffa..0x8ffc  (2 bytes)
DATA_tecla_de_mas:
	defb 010h,0f3h	; 8ffa

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Bit y fila del 1, el 2, el 3 y el 0
;   0x8ffc..0x9004  (8 bytes)
DATA_teclas_del_menu:
	defb 002h,0f0h,004h,0f0h,008h,0f0h,001h,0f0h	; 8ffc  ........

; ----------------------------------------------------------------------
; DATOS variables: Todas las de la partida
;   0x9004..0x90aa  (166 bytes)
DATA_variables:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9004  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9014  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh	; 9024  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9034  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9044  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9054  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9064  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9074  ................
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9084  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9094  ................
	defb 000h,000h,000h,000h,000h,000h	; 90a4

; ======================================================================
; CODIGO 0x90aa..0x915b  (177 bytes)
; ======================================================================


suma_los_puntos:		; En BCD, y si se pasa el record lo cambia
	ld a,(090a3h)		;90aa   ; los cientos de puntos que se suman
	ld hl,090a0h		;90ad   ; los puntos, cifras de en medio
	add a,(hl)			;90b0   ; los cientos de puntos que se suman + los puntos, cifras de en medio
	daa			;90b1
	ld (hl),a			;90b2   ; lo guarda en los puntos, cifras de en medio
	ld a,000h		;90b3   ; 0, para los cientos de puntos que se suman
	ld (090a3h),a		;90b5   ; guarda los cientos de puntos que se suman
	dec hl			;90b8   ; HL, al byte de antes de los puntos, cifras de en medio
	adc a,(hl)			;90b9   ; 0 + los puntos, cifras de en medio
	daa			;90ba
	ld (hl),a			;90bb   ; lo guarda en los puntos, cifras de en medio
	ld hl,0909ch		;90bc   ; el record
	sub (hl)			;90bf   ; 0 + los puntos, cifras de en medio - el record
	jp m,pinta_puntos_y_record		;90c0   ; salta: las dos cifras del marcador
	jr nz,cambia_el_record		;90c3   ; no: el de ahora es el mejor
	ld a,(090a0h)		;90c5   ; los puntos, cifras de en medio
	ld hl,0909dh		;90c8   ; el record, cifras de en medio
	sub (hl)			;90cb   ; los puntos, cifras de en medio - el record, cifras de en medio
	jp m,pinta_puntos_y_record		;90cc   ; salta: las dos cifras del marcador
cambia_el_record:		; El de ahora es el mejor
	ld hl,0909dh		;90cf   ; el record, cifras de en medio
	ld a,(090a0h)		;90d2   ; los puntos, cifras de en medio
	ld (hl),a			;90d5   ; lo guarda en el record, cifras de en medio
	dec hl			;90d6   ; HL, al byte de antes del record, cifras de en medio
	ld a,(0909fh)		;90d7   ; los puntos
	ld (hl),a			;90da   ; lo guarda en el record, cifras de en medio
pinta_puntos_y_record:		; Las dos cifras del marcador
	ld hl,048a0h		;90db
	ld (09029h),hl		;90de   ; guarda el juego de letras
	ld b,016h		;90e1
	ld c,019h		;90e3
	call casilla_a_vram		;90e5   ; fila B y columna C
	ld a,071h		;90e8   ; 0x71, para el primer color
	ld (09024h),a		;90ea   ; guarda el primer color
	ld b,003h		;90ed
	ld hl,0909ch		;90ef   ; el record
	call pinta_cifras_bcd		;90f2   ; B bytes, dos cifras cada uno
	ld b,001h		;90f5
	ld c,019h		;90f7
	call casilla_a_vram		;90f9   ; fila B y columna C
	ld a,0f1h		;90fc   ; 0xF1, para el primer color
	ld (09024h),a		;90fe   ; guarda el primer color
	ld b,003h		;9101
	ld hl,0909fh		;9103   ; los puntos
	jp pinta_cifras_bcd		;9106   ; B bytes, dos cifras cada uno
mueve_la_figura_del_menu:		; Se levanta, hace su gesto y baja
	xor a			;9109   ; A a cero, para el dibujo que toca del cuerpo
mueve_la_figura_del_menu_1:
	push af			;910a   ; guarda A y banderas mientras llama a pinta_el_cuerpo y espera_corta
	di			;910b   ; sin interrupciones mientras: el dibujo que toca del cuerpo
	call pinta_el_cuerpo		;910c   ; el dibujo que toca del cuerpo
	ei			;910f   ; vuelven las interrupciones, y con ellas la musica
	call espera_corta		;9110   ; nueve mil vueltas
	pop af			;9113   ; A y banderas otra vez, como en 0x910A
	inc a			;9114
	cp 019h		;9115   ; 0x19?
	jr nz,mueve_la_figura_del_menu_1		;9117   ; no: atras, a 0x910A: el dibujo que toca del cuerpo
	ld a,014h		;9119
mueve_la_figura_del_menu_2:
	push af			;911b   ; guarda A y banderas mientras llama a pinta_el_gesto y espera_corta
	dec a			;911c
	di			;911d   ; sin interrupciones mientras: el dibujo que toca del gesto
	call pinta_el_gesto		;911e   ; el dibujo que toca del gesto
	ei			;9121   ; vuelven las interrupciones, y con ellas la musica
	call espera_corta		;9122   ; nueve mil vueltas
	pop af			;9125   ; A y banderas otra vez, como en 0x911B
	dec a			;9126
	jr nz,mueve_la_figura_del_menu_2		;9127   ; no: atras, a 0x911B: el dibujo que toca del gesto
	ld a,019h		;9129
mueve_la_figura_del_menu_3:
	push af			;912b   ; guarda A y banderas mientras llama a pinta_el_cuerpo y espera_corta
	dec a			;912c
	di			;912d   ; sin interrupciones mientras: el dibujo que toca del cuerpo
	call pinta_el_cuerpo		;912e   ; el dibujo que toca del cuerpo
	ei			;9131   ; vuelven las interrupciones, y con ellas la musica
	call espera_corta		;9132   ; nueve mil vueltas
	pop af			;9135   ; A y banderas otra vez, como en 0x912B
	dec a			;9136
	jr nz,mueve_la_figura_del_menu_3		;9137   ; no: atras, a 0x912B: el dibujo que toca del cuerpo
	ret			;9139   ; fin de mueve_la_figura_del_menu
pinta_el_cuerpo:		; El dibujo que toca del cuerpo
	ld h,000h		;913a
	ld l,a			;913c
	ld de,0915bh		;913d   ; que dibujo va en cada paso
	add hl,de			;9140   ; HL + que dibujo va en cada paso
	ld a,(hl)			;9141   ; lee el byte que toca
	add a,a			;9142   ; que dibujo va en cada paso + que dibujo va en cada paso
	ld d,000h		;9143   ; D a cero: solo cuenta E
	ld e,a			;9145   ; que dibujo va en cada paso + que dibujo va en, a E
	ld ix,0921eh		;9146   ; donde esta cada uno
	add ix,de		;914a   ; IX + DE
	ld e,(ix+000h)		;914c   ; la direccion del dibujo
	ld d,(ix+001h)		;914f   ; la direccion, byte alto
	ld bc,03805h		;9152
	ld hl,00ec8h		;9155
	jp pinta_un_dibujo		;9158   ; B columnas y C lineas de DE, en la direccion HL de la VRAM

; ----------------------------------------------------------------------
; DATOS pasos_del_cuerpo: Que dibujo va en cada paso
;   0x915b..0x9174  (25 bytes)
DATA_pasos_del_cuerpo:
	defb 000h,000h,001h,001h,001h,001h,002h,002h,003h,003h,004h,004h,005h,005h,005h,005h	; 915b  ................
	defb 005h,005h,005h,005h,005h,005h,005h,005h,005h	; 916b  .........

; ======================================================================
; CODIGO 0x9174..0x9195  (33 bytes)
; ======================================================================


pinta_el_gesto:		; El dibujo que toca del gesto
	ld h,000h		;9174
	ld l,a			;9176
	ld de,09195h		;9177   ; que dibujo va en cada paso
	add hl,de			;917a   ; HL + que dibujo va en cada paso
	ld a,(hl)			;917b   ; lee el byte que toca
	add a,a			;917c   ; que dibujo va en cada paso + que dibujo va en cada paso
	ld d,000h		;917d   ; D a cero: solo cuenta E
	ld e,a			;917f   ; que dibujo va en cada paso + que dibujo va en, a E
	ld ix,0922ah		;9180
	add ix,de		;9184   ; IX + DE
	ld e,(ix+000h)		;9186   ; la direccion del dibujo
	ld d,(ix+001h)		;9189   ; la direccion, byte alto
	ld bc,01002h		;918c
	ld hl,00ed8h		;918f
	jp pinta_un_dibujo		;9192   ; B columnas y C lineas de DE, en la direccion HL de la VRAM

; ----------------------------------------------------------------------
; DATOS pasos_del_gesto: Que dibujo va en cada paso
;   0x9195..0x91a9  (20 bytes)
DATA_pasos_del_gesto:
	defb 000h,000h,000h,000h,001h,002h,003h,004h,000h,004h,003h,002h,001h,000h,000h,000h	; 9195  ................
	defb 000h,000h,000h,000h	; 91a5

; ======================================================================
; CODIGO 0x91a9..0x9211  (104 bytes)
; ======================================================================


interrupcion_del_menu:		; Musica, el dibujo pequenio que se mueve y el color del titulo
	call toca_la_musica		;91a9   ; las tres voces, la envolvente del ruido y al PSG
	ld a,(09214h)		;91ac   ; cuenta del dibujo pequenio
	inc a			;91af   ; cuenta del dibujo pequenio + 1
	ld (09214h),a		;91b0   ; guarda cuenta del dibujo pequenio
	srl a		;91b3   ; cuenta del dibujo pequenio: entre 2
	srl a		;91b5   ; cuenta del dibujo pequenio: entre 2
	srl a		;91b7   ; cuenta del dibujo pequenio: entre 2
	cp 00bh		;91b9   ; cuenta del dibujo pequenio: 0x0B?
	jr nz,interrupcion_del_menu_1		;91bb   ; no: adelante, a 0x91C1: dos bytes por direccion
	xor a			;91bd   ; A a cero, para cuenta del dibujo pequenio
	ld (09214h),a		;91be   ; guarda cuenta del dibujo pequenio
interrupcion_del_menu_1:
	ld d,000h		;91c1   ; D a cero: solo cuenta E
	add a,a			;91c3   ; dos bytes por direccion
	ld e,a			;91c4
	ld ix,09234h		;91c5   ; donde esta cada uno, once
	add ix,de		;91c9   ; IX + DE
	ld e,(ix+000h)		;91cb   ; la direccion del dibujo
	ld d,(ix+001h)		;91ce   ; la direccion, byte alto
	ld hl,00d90h		;91d1
	call apunta_para_escribir		;91d4   ; HL, la direccion de la VRAM
	ld b,020h		;91d7
interrupcion_del_menu_2:
	ld a,(de)			;91d9   ; lee el byte que toca: a la VRAM
	out (098h),a		;91da   ; a la VRAM
	inc de			;91dc   ; DE al byte siguiente, para la proxima
	and a			;91dd   ; mira si A es cero
	dec b			;91de
	jr nz,interrupcion_del_menu_2		;91df   ; no: atras, a 0x91D9: a la VRAM
	ld a,(09211h)		;91e1   ; cuenta del color
	inc a			;91e4   ; cuenta del color + 1
	and 007h		;91e5   ; cuenta del color: solo los bits de 7
	ld (09211h),a		;91e7   ; guarda cuenta del color
	ret nz			;91ea   ; sale de interrupcion_del_menu si no es cero: cuenta del color
	ld a,0c9h		;91eb   ; 0xC9, para el final de rellena_un_rectangulo, ei o ret
	ld (0a353h),a		;91ed   ; guarda el final de rellena_un_rectangulo, ei o ret
	ld hl,(09212h)		;91f0   ; por que color va el titulo
	ld a,(hl)			;91f3   ; lee por que color va el titulo
	inc hl			;91f4   ; HL al byte siguiente de por que color va el titulo
	cp 0ffh		;91f5   ; es 0xFF?
	jr nz,interrupcion_del_menu_3		;91f7   ; no: adelante, a 0x91FD: por que color va el titulo
	ld hl,0a9d1h		;91f9   ; los del titulo del menu
	ld a,(hl)			;91fc   ; lee los del titulo del menu
interrupcion_del_menu_3:
	ld (09212h),hl		;91fd   ; guarda por que color va el titulo
	ld e,a			;9200   ; los del titulo del menu, a E
	ld d,008h		;9201
	ld c,010h		;9203
	ld hl,03278h		;9205
	call rellena_un_rectangulo		;9208   ; D bytes por C filas con el valor E
	ld a,0fbh		;920b   ; 0xFB, para el final de rellena_un_rectangulo, ei o ret
	ld (0a353h),a		;920d   ; guarda el final de rellena_un_rectangulo, ei o ret
	ret			;9210   ; fin de interrupcion_del_menu

; ----------------------------------------------------------------------
; DATOS cuentas_del_menu: Las dos esperas y por que color va
;   0x9211..0x9215  (4 bytes)
DATA_cuentas_del_menu:
	defb 000h,000h,000h,000h	; 9211

; ======================================================================
; CODIGO 0x9215..0x921e  (9 bytes)
; ======================================================================


espera_corta:		; Nueve mil vueltas
	ld bc,02328h		;9215
espera_corta_1:
	dec bc			;9218   ; BC, una vuelta menos
	ld a,b			;9219   ; queda algo en BC?
	or c			;921a   ; cero si los dos bytes de BC lo son
	jr nz,espera_corta_1		;921b   ; no: atras, a 0x9218
	ret			;921d   ; fin de espera_corta

; ----------------------------------------------------------------------
; DATOS dibujos_del_cuerpo: Donde esta cada uno
;   0x921e..0x9234  (22 bytes)
DATA_dibujos_del_cuerpo:
	defb 020h,0d4h,038h,0d5h,050h,0d6h,068h,0d7h,080h,0d8h,098h,0d9h,0b0h,0dah,0d0h,0dah	; 921e   .8.P.h.........
	defb 0f0h,0dah,010h,0dbh,030h,0dbh	; 922e

; ----------------------------------------------------------------------
; DATOS dibujos_pequenios: Donde esta cada uno, once
;   0x9234..0x924a  (22 bytes)
DATA_dibujos_pequenios:
	defb 050h,0dbh,070h,0dbh,090h,0dbh,0b0h,0dbh,0d0h,0dbh,070h,0dbh,0d0h,0dbh,090h,0dbh	; 9234  P.p.......p.....
	defb 050h,0dbh,0b0h,0dbh,070h,0dbh	; 9244

; ======================================================================
; CODIGO 0x924a..0x945e  (532 bytes)
; ======================================================================


hacia_el_protagonista:		; D y E, el paso que acerca al enemigo
	ld de,00000h		;924a
	ld (ix+00ch),000h		;924d   ; hacia donde mira, a cero
	ld a,(ix+001h)		;9251   ; X
	cp 0ach		;9254   ; X: 0xAC?
	jr nc,hacia_el_protagonista_1		;9256   ; no: adelante, a 0x9264: Y
	ld a,(09016h)		;9258   ; la X del protagonista
	cp (ix+001h)		;925b   ; X
	jr z,hacia_el_protagonista_1		;925e   ; si: adelante, a 0x9264: Y
	jr nc,hacia_el_protagonista_2		;9260   ; no: adelante, a 0x9276
	jr c,hacia_el_protagonista_3		;9262   ; si: adelante, a 0x927A: hacia donde mira: 1
hacia_el_protagonista_1:
	ld a,(ix+002h)		;9264   ; Y
	cp 0ach		;9267   ; Y: 0xAC?
	ret nc			;9269   ; sale de hacia_el_protagonista si es mayor o igual (Y)
	ld a,(09017h)		;926a   ; la Y del protagonista
	cp (ix+002h)		;926d   ; Y
	ret z			;9270   ; sale de hacia_el_protagonista si es igual (Y)
	jr nc,hacia_el_protagonista_4		;9271   ; no: adelante, a 0x9282
	jr c,hacia_el_protagonista_5		;9273   ; si: adelante, a 0x9285: hacia donde mira
	ret			;9275   ; fin de hacia_el_protagonista
hacia_el_protagonista_2:
	ld d,002h		;9276
	jr hacia_el_protagonista_1		;9278   ; atras, a 0x9264: Y
hacia_el_protagonista_3:
	ld d,0feh		;927a
	ld (ix+00ch),001h		;927c   ; hacia donde mira: 1
	jr hacia_el_protagonista_1		;9280   ; atras, a 0x9264: Y
hacia_el_protagonista_4:
	ld e,002h		;9282
	ret			;9284   ; fin de hacia_el_protagonista
hacia_el_protagonista_5:
	ld e,0feh		;9285
	ld a,002h		;9287   ; 2, para hacia donde mira
	or (ix+00ch)		;9289   ; hacia donde mira
	ld (ix+00ch),a		;928c   ; guarda hacia donde mira
	ret			;928f   ; fin de hacia_el_protagonista
huye_del_protagonista:		; D y E, el paso que lo aleja
	ld de,00000h		;9290
	ld (ix+00ch),000h		;9293   ; hacia donde mira, a cero
	ld a,(ix+001h)		;9297   ; X
	cp 0ach		;929a   ; X: 0xAC?
	jr nc,huye_del_protagonista_1		;929c   ; no: adelante, a 0x92AA: Y
	ld a,(09016h)		;929e   ; la X del protagonista
	cp (ix+001h)		;92a1   ; X
	jr z,huye_del_protagonista_1		;92a4   ; si: adelante, a 0x92AA: Y
	jr nc,huye_del_protagonista_3		;92a6   ; no: adelante, a 0x92C0: hacia donde mira: 1
	jr c,huye_del_protagonista_2		;92a8   ; si: adelante, a 0x92BC
huye_del_protagonista_1:
	ld a,(ix+002h)		;92aa   ; Y
	cp 0ach		;92ad   ; Y: 0xAC?
	ret nc			;92af   ; sale de huye_del_protagonista si es mayor o igual (Y)
	ld a,(09017h)		;92b0   ; la Y del protagonista
	cp (ix+002h)		;92b3   ; Y
	ret z			;92b6   ; sale de huye_del_protagonista si es igual (Y)
	jr nc,huye_del_protagonista_5		;92b7   ; no: adelante, a 0x92CB: hacia donde mira
	jr c,huye_del_protagonista_4		;92b9   ; si: adelante, a 0x92C8
	ret			;92bb   ; fin de huye_del_protagonista
huye_del_protagonista_2:
	ld d,002h		;92bc
	jr huye_del_protagonista_1		;92be   ; atras, a 0x92AA: Y
huye_del_protagonista_3:
	ld d,0feh		;92c0
	ld (ix+00ch),001h		;92c2   ; hacia donde mira: 1
	jr huye_del_protagonista_1		;92c6   ; atras, a 0x92AA: Y
huye_del_protagonista_4:
	ld e,002h		;92c8
	ret			;92ca   ; fin de huye_del_protagonista
huye_del_protagonista_5:
	ld e,0feh		;92cb
	ld a,002h		;92cd   ; 2, para hacia donde mira
	or (ix+00ch)		;92cf   ; hacia donde mira
	ld (ix+00ch),a		;92d2   ; guarda hacia donde mira
	ret			;92d5   ; fin de huye_del_protagonista
no_pises_nada:		; Choca con el decorado y con los demas enemigos
	call choca_con_el_decorado		;92d6   ; prueba el sitio nuevo
	call no_pises_a_otro_enemigo		;92d9   ; si se tocaria con otro, se queda donde estaba
	ld a,(09019h)		;92dc   ; la Y nueva
	cp 0c2h		;92df   ; la Y nueva: 0xC2?
	ret nc			;92e1   ; sale de no_pises_nada si es mayor o igual (la Y nueva)
	ld hl,(09018h)		;92e2   ; la X nueva
	inc h			;92e5   ; la X nueva, byte alto + 1
	ld (0901ch),hl		;92e6   ; guarda la X de lo que se pinta
	jp no_pises_a_otro_enemigo		;92e9   ; si se tocaria con otro, se queda donde estaba
apunta_al_protagonista:		; B y C, la velocidad de un disparo hacia el
	ld a,(09087h)		;92ec   ; lo cerca que tiene que estar para tirar recto
	ld l,a			;92ef   ; lo cerca que tiene que estar para tirar recto, a L
	ld a,(09016h)		;92f0   ; la X del protagonista
	cp (ix+001h)		;92f3   ; X del disparo
	jr c,apunta_al_protagonista_1		;92f6   ; si: adelante, a 0x9306: X del disparo
	ld a,(ix+001h)		;92f8   ; X del disparo
	add a,00ah		;92fb   ; X del disparo + 0x0A
	ld b,a			;92fd   ; X del disparo, a B
	ld a,(09016h)		;92fe   ; la X del protagonista
	cp b			;9301   ; la X del protagonista, contra X del disparo
	jr nc,apunta_al_protagonista_2		;9302   ; no: adelante, a 0x9314: la velocidad del disparo
	jr apunta_al_protagonista_6		;9304   ; adelante, a 0x932A: 0 vueltas
apunta_al_protagonista_1:
	ld a,(ix+001h)		;9306   ; X del disparo
	sub 00ah		;9309   ; X del disparo - 0x0A
	ld b,a			;930b   ; X del disparo, a B
	ld a,(09016h)		;930c   ; la X del protagonista
	cp b			;930f   ; la X del protagonista, contra X del disparo
	jr c,apunta_al_protagonista_4		;9310   ; si: adelante, a 0x931F: 0 vueltas
	jr apunta_al_protagonista_6		;9312   ; adelante, a 0x932A: 0 vueltas
apunta_al_protagonista_2:
	ld b,000h		;9314
	ld a,(09021h)		;9316   ; la velocidad del disparo
apunta_al_protagonista_3:
	inc b			;9319
	dec a			;931a   ; la velocidad del disparo - 1
	jr nz,apunta_al_protagonista_3		;931b   ; no: atras, a 0x9319
	jr apunta_a_lo_alto		;931d   ; lo mismo con la Y
apunta_al_protagonista_4:
	ld b,000h		;931f   ; 0 vueltas
	ld a,(09021h)		;9321   ; la velocidad del disparo
apunta_al_protagonista_5:
	dec b			;9324   ; 0 vueltas - 1
	dec a			;9325   ; la velocidad del disparo - 1
	jr nz,apunta_al_protagonista_5		;9326   ; no: atras, a 0x9324
	jr apunta_a_lo_alto		;9328   ; lo mismo con la Y
apunta_al_protagonista_6:
	ld b,000h		;932a   ; 0 vueltas
apunta_a_lo_alto:		; Lo mismo con la Y
	ld a,(09017h)		;932c   ; la Y del protagonista
	cp (ix+002h)		;932f   ; Y del disparo
	jr c,apunta_a_lo_alto_1		;9332   ; si: adelante, a 0x9342: Y del disparo
	ld a,(ix+002h)		;9334   ; Y del disparo
	add a,00ah		;9337   ; Y del disparo + 0x0A
	ld c,a			;9339   ; Y del disparo, a C
	ld a,(09017h)		;933a   ; la Y del protagonista
	cp c			;933d   ; la Y del protagonista, contra Y del disparo
	jr nc,apunta_a_lo_alto_2		;933e   ; no: adelante, a 0x9350: la velocidad del disparo a lo alto
	jr apunta_a_lo_alto_6		;9340   ; adelante, a 0x9364
apunta_a_lo_alto_1:
	ld a,(ix+002h)		;9342   ; Y del disparo
	sub 00ah		;9345   ; Y del disparo - 0x0A
	ld c,a			;9347   ; Y del disparo, a C
	ld a,(09016h)		;9348   ; la X del protagonista
	cp c			;934b   ; la X del protagonista, contra Y del disparo
	jr c,apunta_a_lo_alto_4		;934c   ; si: adelante, a 0x935A: la velocidad del disparo a lo alto
	jr apunta_a_lo_alto_6		;934e   ; adelante, a 0x9364
apunta_a_lo_alto_2:
	ld c,000h		;9350
	ld a,(09022h)		;9352   ; la velocidad del disparo a lo alto
apunta_a_lo_alto_3:
	inc c			;9355
	dec a			;9356   ; la velocidad del disparo a lo alto - 1
	jr nz,apunta_a_lo_alto_3		;9357   ; no: atras, a 0x9355
	ret			;9359   ; fin de apunta_a_lo_alto
apunta_a_lo_alto_4:
	ld c,000h		;935a
	ld a,(09022h)		;935c   ; la velocidad del disparo a lo alto
apunta_a_lo_alto_5:
	dec c			;935f
	dec a			;9360   ; la velocidad del disparo a lo alto - 1
	jr nz,apunta_a_lo_alto_5		;9361   ; no: atras, a 0x935F
	ret			;9363   ; fin de apunta_a_lo_alto
apunta_a_lo_alto_6:
	ld c,000h		;9364
	ld a,b			;9366
	and a			;9367   ; mira si A es cero
	jr z,apunta_a_lo_alto_7		;9368   ; si: adelante, a 0x936B: la velocidad del disparo a lo alto
	ret			;936a   ; fin de apunta_a_lo_alto
apunta_a_lo_alto_7:
	ld a,(09022h)		;936b   ; la velocidad del disparo a lo alto
	ld c,a			;936e   ; la velocidad del disparo a lo alto, a C
	and a			;936f   ; es cero? (la velocidad del disparo a lo alto)
	jr z,apunta_a_lo_alto_8		;9370   ; si: adelante, a 0x9373: 1 vueltas
	ret			;9372   ; fin de apunta_a_lo_alto
apunta_a_lo_alto_8:
	ld b,001h		;9373   ; 1 vueltas
	ret			;9375   ; fin de apunta_a_lo_alto
mueve_los_disparos:		; Los veinte huecos de los disparos enemigos
	ld ix,07243h		;9376   ; los disparos enemigos
	ld b,014h		;937a   ; 20 vueltas
mueve_los_disparos_1:
	push bc			;937c   ; guarda BC mientras llama a un_disparo
	push ix		;937d   ; guarda IX mientras llama a un_disparo
	ld a,(ix+000h)		;937f   ; clase del disparo
	and a			;9382   ; es cero? (clase del disparo)
	call nz,un_disparo		;9383   ; lo mueve, mira si sale, lo cuenta, si choca con el decorado, y lo pinta
	pop ix		;9386   ; IX otra vez, como en 0x937D
	pop bc			;9388   ; BC otra vez, como en 0x937C
	ld de,00007h		;9389   ; 7: para sumarlo
	add ix,de		;938c   ; IX, 7 mas: a lo que sigue
	djnz mueve_los_disparos_1		;938e   ; repite desde 0x937C, 20 vueltas: clase del disparo
	ret			;9390   ; fin de mueve_los_disparos
un_disparo:		; Lo mueve, mira si sale, lo cuenta, si choca con el decorado, y lo pinta
	call suma_la_velocidad		;9391   ; con el de clase 7, lo hace la fase
	call sale_de_la_pantalla		;9394   ; si se sale, deja libre el hueco
	call gasta_su_cuenta		;9397   ; al acabarse, desaparece o cambia de clase
	ld a,(ix+000h)		;939a   ; clase del disparo
	cp 002h		;939d   ; clase del disparo: 2?
	call nz,mira_la_pared		;939f   ; los ocho colores de 0x7E08 paran los disparos
	ld a,(ix+000h)		;93a2   ; clase del disparo
	and a			;93a5   ; es cero? (clase del disparo)
	ret z			;93a6   ; sale de un_disparo si es cero: clase del disparo
	dec a			;93a7
	jp z,pinta_la_bala		;93a8   ; si: un punto de dos por ocho
	dec a			;93ab
	jp z,pinta_la_dinamita_que_vuela		;93ac   ; si: crece y mengua segun lo que le queda
	dec a			;93af
	jp z,pinta_la_dinamita_en_el_suelo		;93b0   ; si: baja con el decorado
	dec a			;93b3
	jp z,pinta_la_bala		;93b4   ; si: un punto de dos por ocho
	dec a			;93b7
	jp z,pinta_la_bala		;93b8   ; si: un punto de dos por ocho
	dec a			;93bb
	jp z,pinta_el_de_cuatro_dibujos		;93bc   ; si: el que toca de los cuatro
	dec a			;93bf
	jp z,pinta_el_que_gira		;93c0   ; si: de cuatro dibujos, el que toca
	dec a			;93c3
	jp z,pinta_la_explosion		;93c4   ; si: de tres tamanios, el que toca
	ret			;93c7   ; fin de un_disparo
suma_la_velocidad:		; Con el de clase 7, lo hace la fase
	ld a,(ix+000h)		;93c8   ; clase del disparo
	cp 007h		;93cb   ; clase del disparo: 7?
	jp z,0ad0dh		;93cd   ; si: en la fase 5: la curva del disparo que vuelve
	ld a,(ix+001h)		;93d0   ; X del disparo
	add a,(ix+003h)		;93d3   ; velocidad del disparo en X
	ld (ix+001h),a		;93d6   ; guarda X del disparo
	ld a,(ix+002h)		;93d9   ; Y del disparo
	add a,(ix+004h)		;93dc   ; velocidad del disparo en Y
	ld (ix+002h),a		;93df   ; guarda Y del disparo
	ret			;93e2   ; fin de suma_la_velocidad
sale_de_la_pantalla:		; Si se sale, deja libre el hueco
	ld a,08ch		;93e3
	cp (ix+001h)		;93e5   ; X del disparo
	jr c,sale_de_la_pantalla_1		;93e8   ; si: adelante, a 0x93F2: clase del disparo, a cero
	ld a,0ach		;93ea
	cp (ix+002h)		;93ec   ; Y del disparo
	jr c,sale_de_la_pantalla_1		;93ef   ; si: adelante, a 0x93F2: clase del disparo, a cero
	ret			;93f1   ; fin de sale_de_la_pantalla
sale_de_la_pantalla_1:
	ld (ix+000h),000h		;93f2   ; clase del disparo, a cero
	ret			;93f6   ; fin de sale_de_la_pantalla
pinta_la_bala:		; Un punto de dos por ocho
	ld b,002h		;93f7
	ld c,008h		;93f9
	ld hl,04730h		;93fb
	jp pinta_el_disparo		;93fe   ; con el dibujo HL
pinta_la_dinamita_que_vuela:		; Crece y mengua segun lo que le queda
	ld b,003h		;9401
	ld c,010h		;9403
	ld a,(ix+005h)		;9405   ; lo que le queda al disparo
	cp 003h		;9408   ; lo que le queda al disparo: 3?
	jr c,pinta_la_dinamita_que_vuela_2		;940a   ; si: adelante, a 0x9424
	cp 011h		;940c   ; lo que le queda al disparo: 0x11?
	jr nc,pinta_la_dinamita_que_vuela_2		;940e   ; no: adelante, a 0x9424
	cp 006h		;9410   ; lo que le queda al disparo: 6?
	jr c,pinta_la_dinamita_que_vuela_1		;9412   ; si: adelante, a 0x941E
	cp 00eh		;9414   ; lo que le queda al disparo: 0x0E?
	jr nc,pinta_la_dinamita_que_vuela_1		;9416   ; no: adelante, a 0x941E
	ld hl,046c0h		;9418
	jp pinta_el_disparo		;941b   ; con el dibujo HL
pinta_la_dinamita_que_vuela_1:
	ld hl,04680h		;941e
	jp pinta_el_disparo		;9421   ; con el dibujo HL
pinta_la_dinamita_que_vuela_2:
	ld hl,04640h		;9424
	jp pinta_el_disparo		;9427   ; con el dibujo HL
pinta_la_dinamita_en_el_suelo:		; Baja con el decorado
	ld b,003h		;942a
	ld c,010h		;942c
	ld hl,(09010h)		;942e   ; la lista de los enemigos que salen
	ld a,(hl)			;9431   ; lee la lista de los enemigos que salen
	inc a			;9432   ; la lista de los enemigos que salen + 1
	jr z,pinta_la_dinamita_en_el_suelo_1		;9433   ; si: adelante, a 0x943B: velocidad del disparo en Y, a cero
	ld hl,04640h		;9435
	jp pinta_el_disparo		;9438   ; con el dibujo HL
pinta_la_dinamita_en_el_suelo_1:
	ld (ix+004h),000h		;943b   ; velocidad del disparo en Y, a cero
	ld hl,04640h		;943f
	jp pinta_el_disparo		;9442   ; con el dibujo HL
pinta_el_de_cuatro_dibujos:		; El que toca de los cuatro
	ld b,002h		;9445
	ld c,008h		;9447
	ld de,l945ch		;9449
	ld a,(ix+005h)		;944c   ; lo que le queda al disparo
	and 003h		;944f   ; lo que le queda al disparo: solo los bits de 3
	inc a			;9451   ; lo que le queda al disparo + 1
pinta_el_de_cuatro_dibujos_1:
	inc de			;9452   ; DE al byte siguiente, para la proxima
	inc de			;9453   ; DE al byte siguiente, que es el que toca
	dec a			;9454   ; lo que le queda al disparo - 1
	jr nz,pinta_el_de_cuatro_dibujos_1		;9455   ; no: atras, a 0x9452
	ld a,(de)			;9457   ; lee el byte que toca
	ld l,a			;9458   ; lo que le queda al disparo, a L
	inc de			;9459   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;945a   ; lee el byte que toca
	ld h,a			;945b   ; lo que le queda al disparo, a H
L_945C:
	jr $+81		;945c   ; con el dibujo HL

; ----------------------------------------------------------------------
; DATOS cuatro_dibujos_1: Donde esta cada dibujo del primer disparo
;   0x945e..0x9466  (8 bytes)
DATA_cuatro_dibujos_1:
	defb 000h,047h,010h,047h,020h,047h,010h,047h	; 945e  .G.G G.G

; ======================================================================
; CODIGO 0x9466..0x947f  (25 bytes)
; ======================================================================


pinta_el_que_gira:		; De cuatro dibujos, el que toca
	ld b,003h		;9466
	ld c,010h		;9468
	ld de,l947dh		;946a
	ld a,(ix+005h)		;946d   ; lo que le queda al disparo
	and 003h		;9470   ; lo que le queda al disparo: solo los bits de 3
	inc a			;9472   ; lo que le queda al disparo + 1
pinta_el_que_gira_1:
	inc de			;9473   ; DE al byte siguiente, para la proxima
	inc de			;9474   ; DE al byte siguiente, que es el que toca
	dec a			;9475   ; lo que le queda al disparo - 1
	jr nz,pinta_el_que_gira_1		;9476   ; no: atras, a 0x9473
	ld a,(de)			;9478   ; lee el byte que toca
	ld l,a			;9479   ; lo que le queda al disparo, a L
	inc de			;947a   ; DE al byte siguiente, que es el que toca
	ld a,(de)			;947b   ; lee el byte que toca
	ld h,a			;947c   ; lo que le queda al disparo, a H
L_947D:
	jr $+48		;947d   ; con el dibujo HL

; ----------------------------------------------------------------------
; DATOS cuatro_dibujos_2: Donde esta cada dibujo del que gira
;   0x947f..0x9487  (8 bytes)
DATA_cuatro_dibujos_2:
	defb 0e0h,047h,020h,048h,060h,048h,020h,048h	; 947f  .G H`H H

; ======================================================================
; CODIGO 0x9487..0x9627  (416 bytes)
; ======================================================================


pinta_la_explosion:		; De tres tamanios, el que toca
	ld b,003h		;9487
	ld c,010h		;9489
	ld a,(ix+005h)		;948b   ; lo que le queda al disparo
	cp 001h		;948e   ; lo que le queda al disparo: 1?
	jr z,pinta_la_explosion_2		;9490   ; si: adelante, a 0x94A8
	cp 005h		;9492   ; lo que le queda al disparo: 5?
	jr z,pinta_la_explosion_2		;9494   ; si: adelante, a 0x94A8
	cp 002h		;9496   ; lo que le queda al disparo: 2?
	jr z,pinta_la_explosion_1		;9498   ; si: adelante, a 0x94A3
	cp 004h		;949a   ; lo que le queda al disparo: 4?
	jr z,pinta_la_explosion_1		;949c   ; si: adelante, a 0x94A3
	ld hl,04920h		;949e
	jr pinta_el_disparo		;94a1   ; con el dibujo HL
pinta_la_explosion_1:
	ld hl,048e0h		;94a3
	jr pinta_el_disparo		;94a6   ; con el dibujo HL
pinta_la_explosion_2:
	ld hl,048a0h		;94a8
	jr pinta_el_disparo		;94ab   ; con el dibujo HL
pinta_el_disparo:		; Con el dibujo HL
	ld (0901fh),hl		;94ad   ; guarda el dibujo que toca
	ld a,(ix+001h)		;94b0   ; X del disparo
	ld (0901ch),a		;94b3   ; guarda la X de lo que se pinta
	ld a,(ix+002h)		;94b6   ; Y del disparo
	ld (0901dh),a		;94b9   ; guarda la Y de lo que se pinta
	jp pinta_una_figura		;94bc   ; con mascara, en el bufer
gasta_su_cuenta:		; Al acabarse, desaparece o cambia de clase
	ld a,(ix+005h)		;94bf   ; lo que le queda al disparo
	dec a			;94c2   ; lo que le queda al disparo - 1
	ld (ix+005h),a		;94c3   ; guarda lo que le queda al disparo
	ret nz			;94c6   ; sale de gasta_su_cuenta si no es cero: lo que le queda al disparo
	ld a,(ix+000h)		;94c7   ; clase del disparo
	cp 002h		;94ca   ; clase del disparo: 2?
	jr z,cae_al_suelo		;94cc   ; si: la dinamita que volaba se queda diez imagenes
	cp 003h		;94ce   ; clase del disparo: 3?
	jr z,estalla_la_dinamita		;94d0   ; si: clase 8, seis imagenes y el ruido
	ld (ix+000h),000h		;94d2   ; clase del disparo, a cero
	ret			;94d6   ; fin de gasta_su_cuenta
estalla_la_dinamita:		; Clase 8, seis imagenes y el ruido
	ld (ix+000h),008h		;94d7   ; clase del disparo: 8
	ld (ix+005h),006h		;94db   ; lo que le queda al disparo: 6
	ld (ix+003h),000h		;94df   ; velocidad del disparo en X, a cero
	ld a,001h		;94e3
	ld de,08bbah		;94e5   ; el sonido de la dinamita
	jp pon_efecto_si_libre		;94e8   ; el sonido DE en la voz A, si no esta tocando otro
cae_al_suelo:		; La dinamita que volaba se queda diez imagenes
	ld (ix+000h),003h		;94eb   ; clase del disparo: 3
	ld (ix+005h),00ah		;94ef   ; lo que le queda al disparo: 0x0A
	ld (ix+003h),000h		;94f3   ; velocidad del disparo en X, a cero
	ld (ix+004h),001h		;94f7   ; velocidad del disparo en Y: 1
	ret			;94fb   ; fin de cae_al_suelo
mueve_los_enemigos:		; Los cuatro huecos, cada uno con la rutina de su tipo
	ld b,004h		;94fc   ; 4 vueltas
	ld ix,072cfh		;94fe   ; los enemigos
mueve_los_enemigos_1:
	push bc			;9502   ; guarda BC: hace falta para otra cosa (tipo)
	ld a,(ix+000h)		;9503   ; tipo
	and a			;9506   ; es cero? (tipo)
	jr z,mueve_los_enemigos_3		;9507   ; si: adelante, a 0x9519
	push ix		;9509   ; guarda IX: hace falta para otra cosa
	dec a			;950b
	jr z,enemigo_de_tipo_1		;950c   ; si: su rutina, en la fase
	dec a			;950e
	jr z,enemigo_de_tipo_2		;950f   ; si: su rutina, en la fase
	dec a			;9511
	jr z,enemigo_de_tipo_3		;9512   ; si: su rutina, en la fase
	dec a			;9514
	jr z,enemigo_de_tipo_4		;9515   ; si: no es un enemigo
mueve_los_enemigos_2:
	pop ix		;9517   ; IX otra vez, como en 0x9509
mueve_los_enemigos_3:
	ld de,0000eh		;9519   ; 14: para sumarlo
	add ix,de		;951c   ; IX, 14 mas: a lo que sigue
	pop bc			;951e   ; BC otra vez, como en 0x9502
	djnz mueve_los_enemigos_1		;951f   ; repite desde 0x9502, 4 vueltas: tipo
	ret			;9521   ; fin de mueve_los_enemigos
enemigo_de_tipo_1:		; Su rutina, en la fase
	call 0acf8h		;9522   ; el enemigo de tipo 1 de esta fase
	jr mueve_los_enemigos_2		;9525   ; atras, a 0x9517
enemigo_de_tipo_2:		; Su rutina, en la fase
	call 0acfbh		;9527   ; el enemigo de tipo 2 de esta fase
	jr mueve_los_enemigos_2		;952a   ; atras, a 0x9517
enemigo_de_tipo_3:		; Su rutina, en la fase
	call 0acfeh		;952c   ; el enemigo de tipo 3 de esta fase
	jr mueve_los_enemigos_2		;952f   ; atras, a 0x9517
enemigo_de_tipo_4:		; No es un enemigo: el objeto
	call mueve_el_objeto		;9531   ; la estrella que baja con el decorado y lo que sale de ella
	jr mueve_los_enemigos_2		;9534   ; atras, a 0x9517
dispara_un_enemigo:		; Busca un hueco y pone un disparo de la clase A
	ld c,a			;9536
	ld a,(ix+001h)		;9537   ; X del disparo
	add a,008h		;953a   ; X del disparo + 8
	ld l,a			;953c   ; X del disparo, a L
	ld a,(ix+002h)		;953d   ; Y del disparo
	add a,00eh		;9540   ; Y del disparo + 0x0E
	ld h,a			;9542   ; Y del disparo, a H
	ld ix,07243h		;9543   ; los disparos enemigos
	ld b,014h		;9547   ; 20 vueltas
dispara_un_enemigo_1:
	ld a,(ix+000h)		;9549   ; clase del disparo
	and a			;954c   ; es cero? (clase del disparo)
	jr z,dispara_un_enemigo_2		;954d   ; si: adelante, a 0x9557: clase del disparo
	ld de,00007h		;954f   ; 7: para sumarlo
	add ix,de		;9552   ; IX, 7 mas: a lo que sigue
	djnz dispara_un_enemigo_1		;9554   ; repite desde 0x9549, 20 vueltas: clase del disparo
	ret			;9556   ; fin de dispara_un_enemigo
dispara_un_enemigo_2:
	ld (ix+000h),c		;9557   ; guarda clase del disparo
	ld (ix+001h),l		;955a   ; guarda X del disparo
	ld (ix+002h),h		;955d   ; guarda Y del disparo
	push ix		;9560   ; guarda IX mientras llama a apunta_al_protagonista
	call apunta_al_protagonista		;9562   ; B y C, la velocidad de un disparo hacia el
	pop ix		;9565   ; IX otra vez: velocidad del disparo en X
	ld (ix+003h),b		;9567   ; guarda velocidad del disparo en X
	ld (ix+004h),c		;956a   ; guarda velocidad del disparo en Y
	ld (ix+005h),l		;956d   ; guarda lo que le queda al disparo
	ld (ix+006h),000h		;9570   ; un byte que nadie usa, a cero
	ret			;9574   ; fin de dispara_un_enemigo
se_tocan:		; A=1 si dos cajas se tocan: BC y HL una, DE e IX la otra
	ld a,b			;9575
	cp d			;9576
	jr c,se_tocan_1		;9577   ; si: adelante, a 0x9583
	push hl			;9579   ; guarda HL: hace falta para otra cosa
	push ix		;957a   ; IX pasa a HL
	pop hl			;957c   ; y ya esta en HL
	ld a,d			;957d
	add a,h			;957e
	pop hl			;957f   ; HL otra vez, como en 0x9579
	cp b			;9580
	jr nc,se_tocan_2		;9581   ; no: adelante, a 0x9597
se_tocan_1:
	ld a,b			;9583
	add a,h			;9584
	cp d			;9585
	jr c,no_se_tocan		;9586   ; si: A=0
	ld a,d			;9588
	push hl			;9589   ; guarda HL: hace falta para otra cosa
	push ix		;958a   ; IX pasa a HL
	pop hl			;958c   ; y ya esta en HL
	add a,h			;958d
	pop hl			;958e   ; HL otra vez, como en 0x9589
	push de			;958f   ; guarda DE: hace falta para otra cosa
	ld d,a			;9590
	ld a,b			;9591
	add a,h			;9592
	cp d			;9593
	pop de			;9594   ; DE otra vez, como en 0x958F
	jr nc,no_se_tocan		;9595   ; no: A=0
se_tocan_2:
	ld a,c			;9597
	cp e			;9598
	jr c,se_tocan_3		;9599   ; si: adelante, a 0x95A5
	push hl			;959b   ; guarda HL: hace falta para otra cosa
	push ix		;959c   ; IX pasa a HL
	pop hl			;959e   ; y ya esta en HL
	ld a,e			;959f
	add a,l			;95a0
	pop hl			;95a1   ; HL otra vez, como en 0x959B
	cp c			;95a2
	jr nc,si_se_tocan		;95a3   ; no: A=1
se_tocan_3:
	ld a,c			;95a5
	add a,l			;95a6
	cp e			;95a7
	jr c,no_se_tocan		;95a8   ; si: A=0
	ld a,e			;95aa
	push hl			;95ab   ; guarda HL: hace falta para otra cosa
	push ix		;95ac   ; IX pasa a HL
	pop hl			;95ae   ; y ya esta en HL
	add a,l			;95af
	pop hl			;95b0   ; HL otra vez, como en 0x95AB
	push de			;95b1   ; guarda DE: hace falta para otra cosa
	ld e,a			;95b2
	ld a,c			;95b3
	add a,l			;95b4
	cp e			;95b5
	pop de			;95b6   ; DE otra vez, como en 0x95B1
	jr nc,no_se_tocan		;95b7   ; no: A=0
si_se_tocan:		; A=1
	ld a,001h		;95b9
	ret			;95bb   ; fin de si_se_tocan
no_se_tocan:		; A=0
	xor a			;95bc   ; A a cero y Z
	ret			;95bd   ; sale con A a cero y Z de no_se_tocan
coge_sprites_para_el_enemigo:		; Uno de los cuatro grupos libres; si no hay, no sale
	ld b,004h		;95be   ; 4 vueltas
	ld de,00008h		;95c0   ; 8: para sumarlo
	ld hl,06908h		;95c3   ; 0x6908: a lo que se suma
coge_sprites_para_el_enemigo_1:
	ld a,(hl)			;95c6   ; lee el byte que toca
	cp 0d1h		;95c7   ; 0x6908: a lo que se suma: 0xD1?
	jr z,coge_sprites_para_el_enemigo_2		;95c9   ; si: adelante, a 0x95D3: sus sprites
	add hl,de			;95cb   ; 0x6908: a lo que se suma + 8: para sumarlo
	djnz coge_sprites_para_el_enemigo_1		;95cc   ; repite desde 0x95C6, 4 vueltas
	ld (ix+000h),000h		;95ce   ; tipo, a cero
	ret			;95d2   ; fin de coge_sprites_para_el_enemigo
coge_sprites_para_el_enemigo_2:
	ld (ix+00dh),l		;95d3   ; guarda sus sprites
	ld (hl),0d2h		;95d6   ; 0xD2, en 0x6908: a lo que se suma
	ret			;95d8   ; fin de coge_sprites_para_el_enemigo
no_pises_a_otro_enemigo:		; Si se tocaria con otro, se queda donde estaba
	ld hl,(09018h)		;95d9   ; la X nueva
	ld b,l			;95dc   ; la X nueva, byte bajo, a B
	ld c,h			;95dd   ; la X nueva, byte alto, a C
	ld a,0e6h		;95de   ; 0xE6, a comparar con la X nueva, byte alto
	cp c			;95e0   ; 0xE6, contra la X nueva, byte alto
	jr nc,no_pises_a_otro_enemigo_1		;95e1   ; no: adelante, a 0x95E5: los enemigos
	ld c,000h		;95e3
no_pises_a_otro_enemigo_1:
	push ix		;95e5   ; guarda IX mientras llama a se_tocan
	ld ix,01020h		;95e7
	ld hl,072cfh		;95eb   ; los enemigos
	ld d,004h		;95ee
no_pises_a_otro_enemigo_2:
	ld a,(hl)			;95f0   ; lee los enemigos
	push de			;95f1   ; guarda DE mientras llama a se_tocan
	and a			;95f2   ; mira si A es cero
	jr z,no_pises_a_otro_enemigo_3		;95f3   ; si: adelante, a 0x9605
	push hl			;95f5   ; guarda HL mientras llama a se_tocan
	inc hl			;95f6   ; HL al byte siguiente de los enemigos
	ld d,(hl)			;95f7   ; D, de los enemigos
	inc hl			;95f8   ; HL al byte siguiente de los enemigos
	ld e,(hl)			;95f9   ; E, de los enemigos
	push ix		;95fa   ; IX pasa a HL
	pop hl			;95fc   ; y ya esta en HL
	call se_tocan		;95fd   ; A=1 si dos cajas se tocan
	pop hl			;9600   ; HL otra vez, como en 0x95F5
	and a			;9601   ; es cero? (A=1 si dos cajas se tocan)
	call nz,no_pises_a_otro_enemigo_4		;9602   ; adelante, a 0x9610
no_pises_a_otro_enemigo_3:
	ld de,0000eh		;9605   ; 14: para sumarlo
	add hl,de			;9608   ; HL + 14: para sumarlo
	pop de			;9609   ; DE otra vez, como en 0x95F1
	dec d			;960a
	jr nz,no_pises_a_otro_enemigo_2		;960b   ; no: atras, a 0x95F0
	pop ix		;960d   ; IX otra vez, como en 0x95E5
	ret			;960f   ; fin de no_pises_a_otro_enemigo
no_pises_a_otro_enemigo_4:
	ld a,d			;9610
	cp b			;9611
	jr nz,no_pises_a_otro_enemigo_6		;9612   ; no: adelante, a 0x961E: la X de lo que se pinta
	ld a,0e6h		;9614
	cp e			;9616
	jr nc,no_pises_a_otro_enemigo_5		;9617   ; no: adelante, a 0x961B: la X de lo que se pinta
	ld e,000h		;9619
no_pises_a_otro_enemigo_5:
	ld a,e			;961b
	cp c			;961c
	ret z			;961d   ; sale de no_pises_a_otro_enemigo si es igual
no_pises_a_otro_enemigo_6:
	ld de,(0901ch)		;961e   ; la X de lo que se pinta
	ld (09018h),de		;9622   ; guarda la X nueva
	ret			;9626   ; fin de no_pises_a_otro_enemigo

; ----------------------------------------------------------------------
; DATOS suelto_9627: Tres ceros
;   0x9627..0x962a  (3 bytes)
DATA_suelto_9627:
	defb 000h,000h,000h	; 9627

; ======================================================================
; CODIGO 0x962a..0x9698  (110 bytes)
; ======================================================================


mueve_el_objeto:		; La estrella que baja con el decorado y lo que sale de ella
	ld a,(0902dh)		;962a   ; que objeto hay
	and a			;962d   ; es cero? (que objeto hay)
	ret z			;962e   ; sale de mueve_el_objeto si es cero: que objeto hay
	call toca_el_objeto		;962f   ; las balas abren la estrella
	ld a,(0902fh)		;9632   ; la Y del objeto
	inc a			;9635   ; la Y del objeto + 1
	ld (0902fh),a		;9636   ; guarda la Y del objeto
	cp 0bfh		;9639   ; la Y del objeto: 0xBF?
	jr nz,mueve_el_objeto_1		;963b   ; no: adelante, a 0x9642: que objeto hay
	xor a			;963d   ; A a cero, para que objeto hay
	ld (0902dh),a		;963e   ; guarda que objeto hay
	ret			;9641   ; fin de mueve_el_objeto
mueve_el_objeto_1:
	ld a,(0902dh)		;9642   ; que objeto hay
	cp 005h		;9645   ; que objeto hay: 5?
	jp z,pinta_la_explosion_del_objeto		;9647   ; si: de tres tamanios, el que toca
	cp 001h		;964a   ; que objeto hay: 1?
	jr nz,elige_dibujo_del_objeto		;964c   ; no: estrella, bolsa, vida o dinamita
	ld a,(09030h)		;964e   ; la cuenta del objeto
	dec a			;9651   ; la cuenta del objeto - 1
	ld (09030h),a		;9652   ; guarda la cuenta del objeto
	jp z,estalla_el_objeto		;9655   ; si: la dinamita de la estrella
	ld a,(0902dh)		;9658   ; que objeto hay
elige_dibujo_del_objeto:		; Estrella, bolsa, vida o dinamita
	ld hl,09696h		;965b
elige_dibujo_del_objeto_1:
	inc hl			;965e   ; HL al byte siguiente, para la proxima
	inc hl			;965f   ; HL al byte siguiente, que es el que toca
	dec a			;9660   ; que objeto hay - 1
	jr nz,elige_dibujo_del_objeto_1		;9661   ; no: atras, a 0x965E
	ld a,(hl)			;9663   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;9664   ; guarda el dibujo que toca
	inc hl			;9667   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;9668   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;9669   ; guarda el dibujo que toca, byte alto
	ld a,(0902eh)		;966c   ; la X del objeto
	ld (0901ch),a		;966f   ; guarda la X de lo que se pinta
	ld a,(0902fh)		;9672   ; la Y del objeto
	ld (0901dh),a		;9675   ; guarda la Y de lo que se pinta
	ld a,(0902dh)		;9678   ; que objeto hay
	cp 003h		;967b   ; que objeto hay: 3?
	jr z,elige_dibujo_del_objeto_2		;967d   ; si: adelante, a 0x968A
	cp 004h		;967f   ; que objeto hay: 4?
	jr z,elige_dibujo_del_objeto_3		;9681   ; si: adelante, a 0x9691
	ld b,003h		;9683
	ld c,008h		;9685
	jp pinta_una_figura		;9687   ; con mascara, en el bufer
elige_dibujo_del_objeto_2:
	ld b,002h		;968a
	ld c,010h		;968c
	jp pinta_una_figura		;968e   ; con mascara, en el bufer
elige_dibujo_del_objeto_3:
	ld b,003h		;9691
	ld c,010h		;9693
	jp pinta_una_figura		;9695   ; con mascara, en el bufer

; ----------------------------------------------------------------------
; DATOS dibujos_del_objeto: Donde esta cada objeto: dinamita, bolsa, vida y
;   estrella
;   0x9698..0x96a0  (8 bytes)
DATA_dibujos_del_objeto:
	defb 080h,047h,040h,047h,060h,047h,0a0h,047h	; 9698  .G@G`G.G

; ======================================================================
; CODIGO 0x96a0..0x9763  (195 bytes)
; ======================================================================


toca_el_objeto:		; Las balas abren la estrella; lo demas se coge
	ld a,(0902eh)		;96a0   ; la X del objeto
	ld d,a			;96a3   ; la X del objeto, a D
	ld a,(0902fh)		;96a4   ; la Y del objeto
	ld e,a			;96a7   ; la Y del objeto, a E
	ld a,(0902dh)		;96a8   ; que objeto hay
	cp 004h		;96ab   ; que objeto hay: 4?
	jr nz,lo_coge_el_protagonista		;96ad   ; no: si se tocan
	ld hl,09032h		;96af   ; las balas del protagonista
	ld b,00ch		;96b2   ; 12 vueltas
toca_el_objeto_1:
	push bc			;96b4   ; guarda BC mientras llama a se_tocan y abre_la_estrella
	ld a,(hl)			;96b5   ; lee las balas del protagonista
	and a			;96b6   ; mira si A es cero
	jr z,toca_el_objeto_2		;96b7   ; si: adelante, a 0x96CF
	inc hl			;96b9   ; HL al byte siguiente de las balas del protagonista
	ld b,(hl)			;96ba   ; B, de las balas del protagonista
	inc hl			;96bb   ; HL al byte siguiente de las balas del protagonista
	ld c,(hl)			;96bc   ; C, de las balas del protagonista
	push hl			;96bd   ; guarda HL mientras llama a se_tocan y abre_la_estrella
	ld hl,00204h		;96be
	ld ix,01010h		;96c1
	call se_tocan		;96c5   ; A=1 si dos cajas se tocan
	and a			;96c8   ; es cero? (A=1 si dos cajas se tocan)
	call nz,abre_la_estrella		;96c9   ; al azar
	pop hl			;96cc   ; HL otra vez, como en 0x96BD
	dec hl			;96cd   ; HL, al byte de antes
	dec hl			;96ce   ; HL, al byte de antes
toca_el_objeto_2:
	push de			;96cf   ; guarda DE: hace falta para otra cosa
	ld de,00005h		;96d0   ; 5: para sumarlo
	add hl,de			;96d3   ; HL + 5: para sumarlo
	pop de			;96d4   ; DE otra vez, como en 0x96CF
	pop bc			;96d5   ; BC otra vez, como en 0x96B4
	djnz toca_el_objeto_1		;96d6   ; repite desde 0x96B4, 12 vueltas
	jr lo_coge_el_protagonista		;96d8   ; si se tocan
abre_la_estrella:		; Al azar: dinamita, bolsa o vida, a partes iguales
	ld a,00fh		;96da   ; 0x0F, para la cuenta del objeto
	ld (09030h),a		;96dc   ; guarda la cuenta del objeto
	ld a,r		;96df   ; un numero al azar: el registro R
	ld h,a			;96e1   ; un numero al azar, a H
	ld a,r		;96e2   ; un numero al azar: el registro R
	xor h			;96e4   ; un numero al azar, comparado, bit a bit, con un numero al azar
	ld a,r		;96e5   ; un numero al azar: el registro R
	ld l,a			;96e7   ; un numero al azar, a L
	ld a,r		;96e8   ; un numero al azar: el registro R
	xor l			;96ea   ; un numero al azar, comparado, bit a bit, con un numero al azar
	ld a,r		;96eb   ; un numero al azar: el registro R
	xor (hl)			;96ed   ; un numero al azar, comparado, bit a bit, con .
	and 003h		;96ee   ; un numero al azar: solo los bits de 3
	jr z,abre_la_estrella		;96f0   ; si: al azar
	ld (0902dh),a		;96f2   ; guarda que objeto hay
	cp 003h		;96f5   ; un numero al azar: 3?
	call z,toca_vida		;96f7   ; las dos primeras de cada fase
	ret			;96fa   ; fin de abre_la_estrella
toca_vida:		; Las dos primeras de cada fase; a partir de la tercera la cambia por dinamita
	ld a,(09763h)		;96fb   ; cuantas vidas han tocado en esta fase
	inc a			;96fe   ; cuantas vidas han tocado en esta fase + 1
	ld (09763h),a		;96ff   ; cuantas vidas han tocado en esta fase
	cp 003h		;9702   ; cuantas vidas han tocado en esta fase: 3?
	ret c			;9704   ; sale de toca_vida si es menor
	ld a,004h		;9705   ; 4, para cuantas vidas han tocado en esta fase
	ld (09763h),a		;9707   ; cuantas vidas han tocado en esta fase
	ld a,001h		;970a   ; 1, para que objeto hay
	ld (0902dh),a		;970c   ; guarda que objeto hay
	ret			;970f   ; fin de toca_vida
lo_coge_el_protagonista:		; Si se tocan
	ld hl,(09016h)		;9710   ; la X del protagonista
	ld b,l			;9713   ; la X del protagonista, byte bajo, a B
	ld c,h			;9714   ; la X del protagonista, byte alto, a C
	ld h,010h		;9715
	ld l,010h		;9717
	ld ix,01010h		;9719
	call se_tocan		;971d   ; A=1 si dos cajas se tocan
	and a			;9720   ; es cero? (A=1 si dos cajas se tocan)
	ret z			;9721   ; sale de lo_coge_el_protagonista si es cero: A=1 si dos cajas se tocan
	ld a,(0902dh)		;9722   ; que objeto hay
	cp 003h		;9725   ; que objeto hay: 3?
	jr z,coge_una_vida		;9727   ; si: una mas, y la pinta si cabe
	cp 002h		;9729   ; que objeto hay: 2?
	jr z,coge_la_bolsa		;972b   ; si: doscientos puntos
	cp 005h		;972d   ; que objeto hay: 5?
	jp z,muere_por_la_explosion		;972f   ; si: vuelve al bucle despues de perder la vida
	ret			;9732   ; fin de lo_coge_el_protagonista
coge_una_vida:		; Una mas, y la pinta si cabe
	xor a			;9733   ; A a cero, para que objeto hay
	ld (0902dh),a		;9734   ; guarda que objeto hay
	ld de,08c15h		;9737   ; el sonido de ganar una vida
	call pon_efecto_si_libre		;973a   ; el sonido DE en la voz A, si no esta tocando otro
	ld a,(09015h)		;973d   ; las vidas
	inc a			;9740   ; las vidas + 1
	ld (09015h),a		;9741   ; guarda las vidas
	dec a			;9744   ; las vidas - 1
	pop bc			;9745   ; saca BC, que se guardo antes de llegar aqui
	cp 004h		;9746   ; las vidas: 4?
	ret nc			;9748   ; sale de coge_una_vida si es mayor o igual
	ld hl,04000h		;9749
	jp pinta_una_vida		;974c   ; el dibujo HL en el hueco A del marcador
coge_la_bolsa:		; Doscientos puntos
	xor a			;974f   ; A a cero, para el sonido DE en la voz A, si no esta tocando otro
	ld de,08bcdh		;9750   ; el sonido de coger la bolsa
	call pon_efecto_si_libre		;9753   ; el sonido DE en la voz A, si no esta tocando otro
	ld a,002h		;9756   ; 2, para los cientos de puntos que se suman
	ld (090a3h),a		;9758   ; guarda los cientos de puntos que se suman
	xor a			;975b   ; A a cero, para que objeto hay
	ld (0902dh),a		;975c   ; guarda que objeto hay
	pop bc			;975f   ; saca BC, que se guardo antes de llegar aqui
	jp suma_los_puntos		;9760   ; en BCD, y si se pasa el record lo cambia

; ----------------------------------------------------------------------
; DATOS vidas_que_han_salido: Cuantas vidas han tocado en esta fase; se pone a
;   cero al cargarla
;   0x9763..0x9764  (1 bytes)
DATA_vidas_que_han_salido:
	defb 000h	; 9763

; ======================================================================
; CODIGO 0x9764..0x9916  (434 bytes)
; ======================================================================


estalla_el_objeto:		; La dinamita de la estrella
	ld a,001h		;9764
	ld de,08bbah		;9766   ; el sonido de la dinamita
	call pon_efecto_si_libre		;9769   ; el sonido DE en la voz A, si no esta tocando otro
	ld a,005h		;976c   ; 5, para que objeto hay
	ld (0902dh),a		;976e   ; guarda que objeto hay
	ld a,005h		;9771   ; 5, para la cuenta del objeto
	ld (09030h),a		;9773   ; guarda la cuenta del objeto
pinta_la_explosion_del_objeto:		; De tres tamanios, el que toca
	ld a,(09030h)		;9776   ; la cuenta del objeto
	cp 005h		;9779   ; la cuenta del objeto: 5?
	jr z,pinta_la_explosion_del_objeto_2		;977b   ; si: adelante, a 0x9793: la X del objeto
	cp 001h		;977d   ; la cuenta del objeto: 1?
	jr z,pinta_la_explosion_del_objeto_2		;977f   ; si: adelante, a 0x9793: la X del objeto
	cp 002h		;9781   ; la cuenta del objeto: 2?
	jr z,pinta_la_explosion_del_objeto_1		;9783   ; si: adelante, a 0x978E
	cp 004h		;9785   ; la cuenta del objeto: 4?
	jr z,pinta_la_explosion_del_objeto_1		;9787   ; si: adelante, a 0x978E
	ld hl,048a0h		;9789
	jr pinta_la_explosion_del_objeto_3		;978c   ; adelante, a 0x9796: la X del objeto
pinta_la_explosion_del_objeto_1:
	ld hl,048e0h		;978e
	jr pinta_la_explosion_del_objeto_3		;9791   ; adelante, a 0x9796: la X del objeto
pinta_la_explosion_del_objeto_2:
	ld hl,04920h		;9793
pinta_la_explosion_del_objeto_3:
	ld de,(0902eh)		;9796   ; la X del objeto
	ld (0901ch),de		;979a   ; guarda la X de lo que se pinta
	ld (0901fh),hl		;979e   ; guarda el dibujo que toca
	ld bc,00310h		;97a1
	call pinta_una_figura		;97a4   ; con mascara, en el bufer
	ld a,(09030h)		;97a7   ; la cuenta del objeto
	dec a			;97aa   ; la cuenta del objeto - 1
	jr z,pinta_la_explosion_del_objeto_4		;97ab   ; si: adelante, a 0x97B1: que objeto hay
	ld (09030h),a		;97ad   ; guarda la cuenta del objeto
	ret			;97b0   ; fin de pinta_la_explosion_del_objeto
pinta_la_explosion_del_objeto_4:
	ld (0902dh),a		;97b1   ; guarda que objeto hay
	ret			;97b4   ; fin de pinta_la_explosion_del_objeto
muere_por_la_explosion:		; Vuelve al bucle despues de perder la vida
	pop bc			;97b5   ; saca BC, que se guardo antes de llegar aqui
	pop bc			;97b6   ; saca BC, que se guardo antes de llegar aqui
	call repone_el_fondo		;97b7   ; deshace lo pintado, de lo ultimo a lo primero
	xor a			;97ba   ; A a cero, para que objeto hay
	ld (0902dh),a		;97bb   ; guarda que objeto hay
	call pierde_una_vida		;97be   ; musica, treinta imagenes cayendo y una vida menos
	jp fin_de_la_vuelta		;97c1   ; mira los aciertos, la pausa y otra vez
mira_los_aciertos:		; Cada bala con cada enemigo
	ld ix,09032h		;97c4   ; las balas del protagonista
	ld b,00ch		;97c8   ; 12 vueltas
mira_los_aciertos_1:
	push bc			;97ca   ; guarda BC mientras llama a se_tocan y enemigo_alcanzado
	push ix		;97cb   ; guarda IX mientras llama a se_tocan y enemigo_alcanzado
	ld a,(ix+000h)		;97cd   ; tipo
	and a			;97d0   ; es cero? (tipo)
	jr z,mira_los_aciertos_6		;97d1   ; si: adelante, a 0x9816
	ld b,(ix+001h)		;97d3   ; X
	ld c,(ix+002h)		;97d6   ; Y
	ld hl,00202h		;97d9
	ld ix,072cfh		;97dc   ; los enemigos
	ld d,004h		;97e0
mira_los_aciertos_2:
	ld a,(ix+000h)		;97e2   ; tipo
	and a			;97e5   ; es cero? (tipo)
	jp z,enemigo_libre		;97e6   ; si: pasa al siguiente
	push de			;97e9   ; guarda DE mientras llama a se_tocan y enemigo_alcanzado
	push ix		;97ea   ; guarda IX mientras llama a se_tocan
	ld d,(ix+001h)		;97ec   ; X
	ld a,0a0h		;97ef   ; 0xA0, a comparar con X
	cp d			;97f1   ; 0xA0, a comparar con X, contra X
	jr nc,mira_los_aciertos_3		;97f2   ; no: adelante, a 0x97F6: Y
	ld d,000h		;97f4
mira_los_aciertos_3:
	ld e,(ix+002h)		;97f6   ; Y
	ld a,0c0h		;97f9   ; 0xC0, a comparar con Y
	cp e			;97fb   ; 0xC0, a comparar con Y, contra Y
	jr nc,mira_los_aciertos_4		;97fc   ; no: adelante, a 0x9800: A=1 si dos cajas se tocan
	ld e,000h		;97fe
mira_los_aciertos_4:
	ld ix,00a1ah		;9800
	call se_tocan		;9804   ; A=1 si dos cajas se tocan
	pop ix		;9807   ; IX otra vez: en la fase 5, el de tipo 2 no muere
	and a			;9809   ; es cero? (A=1 si dos cajas se tocan)
	call nz,enemigo_alcanzado		;980a   ; en la fase 5, el de tipo 2 no muere
	ld de,0000eh		;980d   ; 14: para sumarlo
	add ix,de		;9810   ; IX, 14 mas: a lo que sigue
	pop de			;9812   ; DE otra vez, como en 0x97E9
mira_los_aciertos_5:
	dec d			;9813
	jr nz,mira_los_aciertos_2		;9814   ; no: atras, a 0x97E2: tipo
mira_los_aciertos_6:
	pop ix		;9816   ; IX otra vez, como en 0x97CB
	pop bc			;9818   ; BC otra vez, como en 0x97CA
	ld de,00005h		;9819   ; 5: para sumarlo
	add ix,de		;981c   ; IX, 5 mas: a lo que sigue
	djnz mira_los_aciertos_1		;981e   ; repite desde 0x97CA, 12 vueltas: tipo
	ret			;9820   ; fin de mira_los_aciertos
enemigo_alcanzado:		; En la fase 5, el de tipo 2 no muere
	ld a,(08cach)		;9821   ; la fase en que va
	cp 005h		;9824   ; la fase en que va: 5?
	jr nz,enemigo_muerto		;9826   ; no: cien puntos y un muerto que pintar
	ld a,(ix+000h)		;9828   ; tipo
	cp 002h		;982b   ; tipo: 2?
	jr nz,enemigo_muerto		;982d   ; no: cien puntos y un muerto que pintar
	ld (ix+003h),00ah		;982f   ; lo que tarda en volver a bajar: 0x0A
	ld (ix+00ch),001h		;9833   ; si un tiro lo ha frenado: 1
	ret			;9837   ; fin de enemigo_alcanzado
enemigo_muerto:		; Cien puntos y un muerto que pintar
	ld a,001h		;9838   ; 1, para los cientos de puntos que se suman
	ld (090a3h),a		;983a   ; guarda los cientos de puntos que se suman
	push bc			;983d   ; guarda BC mientras llama a suma_los_puntos
	push hl			;983e   ; guarda HL mientras llama a suma_los_puntos
	call suma_los_puntos		;983f   ; en BCD, y si se pasa el record lo cambia
	pop hl			;9842   ; HL otra vez: los muertos que hay que pintar
	ld iy,07323h		;9843   ; los muertos que hay que pintar
	ld b,004h		;9847   ; 4 vueltas
enemigo_muerto_1:
	ld a,(iy+000h)		;9849   ; lo que le queda al muerto
	and a			;984c   ; es cero? (lo que le queda al muerto)
	jr z,enemigo_muerto_2		;984d   ; si: adelante, a 0x9858: tipo
	ld de,00005h		;984f   ; 5: para sumarlo
	add iy,de		;9852   ; IY, 5 mas: a lo que sigue
	djnz enemigo_muerto_1		;9854   ; repite desde 0x9849, 4 vueltas: lo que le queda al muerto
	pop bc			;9856   ; BC otra vez, como en 0x983D
	ret			;9857   ; fin de enemigo_muerto
enemigo_muerto_2:
	ld a,(ix+000h)		;9858   ; tipo
	ld (iy+003h),a		;985b   ; guarda de que tipo era
	ld a,(ix+001h)		;985e   ; X
	ld (iy+001h),a		;9861   ; guarda X del muerto
	ld a,(ix+002h)		;9864   ; Y
	ld (iy+002h),a		;9867   ; guarda Y del muerto
	ld a,006h		;986a   ; 6, para lo que le queda al muerto
	ld (iy+000h),a		;986c   ; guarda lo que le queda al muerto
	ld (ix+000h),000h		;986f   ; tipo, a cero
	ld a,(ix+00dh)		;9873   ; sus sprites
	ld (iy+004h),a		;9876   ; guarda sus sprites
	xor a			;9879   ; A a cero, para el sonido DE en la voz A, si no esta tocando otro
	ld de,08b9bh		;987a   ; el sonido de un enemigo que cae
	call pon_efecto_si_libre		;987d   ; el sonido DE en la voz A, si no esta tocando otro
	pop bc			;9880   ; saca BC, que se guardo antes de llegar aqui
	ret			;9881   ; fin de enemigo_muerto
enemigo_libre:		; Pasa al siguiente
	push de			;9882   ; guarda DE: hace falta para otra cosa
	ld de,0000eh		;9883   ; 14: para sumarlo
	add ix,de		;9886   ; IX, 14 mas: a lo que sigue
	pop de			;9888   ; DE otra vez, como en 0x9882
	jp mira_los_aciertos_5		;9889   ; atras, a 0x9813
mira_si_lo_matan:		; Enemigos y disparos contra el protagonista
	ld hl,(09016h)		;988c   ; la X del protagonista
	ld b,l			;988f   ; la X del protagonista, byte bajo, a B
	ld c,h			;9890   ; la X del protagonista, byte alto, a C
	inc b			;9891   ; la X del protagonista, byte bajo + 1
	inc b			;9892   ; la X del protagonista, byte bajo + 1
	inc b			;9893   ; la X del protagonista, byte bajo + 1
	inc c			;9894   ; la X del protagonista, byte alto + 1
	inc c			;9895   ; la X del protagonista, byte alto + 1
	inc c			;9896   ; la X del protagonista, byte alto + 1
	ld h,00ah		;9897
	ld l,01ah		;9899
	ld ix,072cfh		;989b   ; los enemigos
	ld d,004h		;989f
mira_si_lo_matan_1:
	ld a,(ix+000h)		;98a1   ; tipo
	and a			;98a4   ; es cero? (tipo)
	jr z,contra_un_disparo_4		;98a5   ; si: adelante, a 0x990D
	push de			;98a7   ; guarda DE mientras llama a se_tocan
	push ix		;98a8   ; guarda IX mientras llama a se_tocan
	ld d,(ix+001h)		;98aa   ; X
	ld e,(ix+002h)		;98ad   ; Y
	push hl			;98b0   ; HL pasa a IX
	pop ix		;98b1   ; y ya esta en IX
	call se_tocan		;98b3   ; A=1 si dos cajas se tocan
	pop ix		;98b6   ; IX otra vez, como en 0x98A8
	ld de,0000eh		;98b8   ; 14: para sumarlo
	add ix,de		;98bb   ; IX, 14 mas: a lo que sigue
	pop de			;98bd   ; DE otra vez, como en 0x98A7
	and a			;98be   ; es cero? (A=1 si dos cajas se tocan)
	jp nz,pierde_una_vida		;98bf   ; no: musica, treinta imagenes cayendo y una vida menos
mira_si_lo_matan_2:
	dec d			;98c2
	jr nz,mira_si_lo_matan_1		;98c3   ; no: atras, a 0x98A1: tipo
	push bc			;98c5   ; BC pasa a DE
	pop de			;98c6   ; y ya esta en DE
	ld ix,07243h		;98c7   ; los disparos enemigos
	ld b,014h		;98cb   ; 20 vueltas
contra_un_disparo:		; La dinamita no mata hasta que estalla
	ld a,(ix+000h)		;98cd   ; clase del disparo
	and a			;98d0   ; es cero? (clase del disparo)
	jr z,contra_un_disparo_3		;98d1   ; si: adelante, a 0x9904
	cp 002h		;98d3   ; 2?
	jr z,contra_un_disparo_3		;98d5   ; si: adelante, a 0x9904
	cp 003h		;98d7   ; 3?
	jr z,contra_un_disparo_3		;98d9   ; si: adelante, a 0x9904
	push bc			;98db   ; guarda BC mientras llama a se_tocan
	push ix		;98dc   ; guarda IX mientras llama a se_tocan
	ld b,(ix+001h)		;98de   ; X del disparo
	ld c,(ix+002h)		;98e1   ; Y del disparo
	ld ix,00a1ah		;98e4
	ld hl,00707h		;98e8
	cp 008h		;98eb   ; 8?
	jr nz,contra_un_disparo_1		;98ed   ; no: adelante, a 0x98F2: A=1 si dos cajas se tocan
	ld hl,00a10h		;98ef
contra_un_disparo_1:
	call se_tocan		;98f2   ; A=1 si dos cajas se tocan
	pop ix		;98f5   ; IX otra vez, como en 0x98DC
	ld bc,00007h		;98f7   ; 7: para sumarlo
	add ix,bc		;98fa   ; IX, 7 mas: a lo que sigue
	pop bc			;98fc   ; BC otra vez, como en 0x98DB
	and a			;98fd   ; es cero? (A=1 si dos cajas se tocan)
	jp nz,pierde_una_vida		;98fe   ; no: musica, treinta imagenes cayendo y una vida menos
contra_un_disparo_2:
	djnz contra_un_disparo		;9901   ; repite desde 0x98CD, 20 vueltas: clase del disparo
	ret			;9903   ; fin de contra_un_disparo
contra_un_disparo_3:
	push de			;9904   ; guarda DE: hace falta para otra cosa
	ld de,00007h		;9905   ; 7: para sumarlo
	add ix,de		;9908   ; IX, 7 mas: a lo que sigue
	pop de			;990a   ; DE otra vez, como en 0x9904
	jr contra_un_disparo_2		;990b   ; atras, a 0x9901
contra_un_disparo_4:
	push de			;990d   ; guarda DE: hace falta para otra cosa
	ld de,0000eh		;990e   ; 14: para sumarlo
	add ix,de		;9911   ; IX, 14 mas: a lo que sigue
	pop de			;9913   ; DE otra vez, como en 0x990D
	jr mira_si_lo_matan_2		;9914   ; atras, a 0x98C2: los disparos enemigos

; ----------------------------------------------------------------------
; DATOS guarda_9635: Con que se repone el objeto tras caer
;   0x9916..0x9917  (1 bytes)
DATA_guarda_9635:
	defb 03ch	; 9916

; ======================================================================
; CODIGO 0x9917..0x99cb  (180 bytes)
; ======================================================================


pierde_una_vida:		; Musica, treinta imagenes cayendo y una vida menos
	ld a,002h		;9917
	ld de,08c29h		;9919   ; la musica de cuando muere
	call pon_sonido		;991c   ; el sonido DE en la voz A, aunque pise a otro
	xor a			;991f   ; A a cero, para el sonido DE en la voz A, aunque pise a otro
	ld de,08c3fh		;9920   ; la musica de cuando muere, otra voz
	call pon_sonido		;9923   ; el sonido DE en la voz A, aunque pise a otro
	ld b,01eh		;9926   ; 30 vueltas
	xor a			;9928   ; A a cero, para donde desaparece el objeto
	ld (09635h),a		;9929   ; guarda donde desaparece el objeto
	ld (0901eh),a		;992c   ; guarda el paso del protagonista
pierde_una_vida_1:
	push bc			;992f   ; guarda BC mientras llama a mueve_el_objeto y dibuja_la_caida
	call mueve_el_objeto		;9930   ; la estrella que baja con el decorado y lo que sale de ella
	call dibuja_la_caida		;9933   ; el protagonista, con el dibujo que toca
	call mueve_los_enemigos		;9936   ; los cuatro huecos, cada uno con la rutina de su tipo
	call mueve_los_disparos		;9939   ; los veinte huecos de los disparos enemigos
	ld hl,(0fd69h)		;993c   ; la X del jefe
	ld (0901ch),hl		;993f   ; guarda la X de lo que se pinta
	ld a,(0fd68h)		;9942   ; si ha salido el jefe
	and a			;9945   ; es cero? (si ha salido el jefe)
	call nz,0ad0ah		;9946   ; en la fase: mueve al jefe
	call ensenia_los_puntos		;9949   ; los tres tercios del bufer, a la VRAM
	call ensenia_los_sprites		;994c   ; los 32 y sus dibujos, a la VRAM
	call repone_el_fondo		;994f   ; deshace lo pintado, de lo ultimo a lo primero
	pop bc			;9952   ; BC otra vez: con que se repone el objeto tras caer
	djnz pierde_una_vida_1		;9953   ; repite desde 0x992F, 30 vueltas: la estrella que baja con el decorado
	ld a,(09916h)		;9955   ; con que se repone el objeto tras caer
	ld (09635h),a		;9958   ; guarda donde desaparece el objeto
	call esconde_los_sprites		;995b   ; todos a la linea 209
	call vacia_las_listas		;995e   ; muertos, enemigos, disparos y el bufer de los sprites
	ld a,(09015h)		;9961   ; las vidas
	dec a			;9964   ; las vidas - 1
	ld (09015h),a		;9965   ; guarda las vidas
	jp z,fin_de_la_partida		;9968   ; si: si no era la fase 1, la vuelve a cargar de la cinta
	cp 004h		;996b   ; las vidas: 4?
	jr nc,espera_tras_caer		;996d   ; no: un momento, y el jefe a su sitio
	ld hl,04020h		;996f
	call pinta_una_vida		;9972   ; el dibujo HL en el hueco A del marcador
espera_tras_caer:		; Un momento, y el jefe a su sitio
	ld bc,00384h		;9975
espera_tras_caer_1:
	dec bc			;9978   ; BC, una vuelta menos
	ld a,b			;9979   ; queda algo en BC?
	or c			;997a   ; cero si los dos bytes de BC lo son
	jr nz,espera_tras_caer_1		;997b   ; no: atras, a 0x9978: donde sale el jefe
	ld hl,(0fd76h)		;997d   ; donde sale el jefe
	ld (0fd69h),hl		;9980   ; guarda la X del jefe
	xor a			;9983   ; A a cero, para lo que hace el jefe
	ld (0fd6eh),a		;9984   ; guarda lo que hace el jefe
	ld a,01eh		;9987   ; 0x1E, para lo que le queda de hacerlo
	ld (0fd6fh),a		;9989   ; guarda lo que le queda de hacerlo
	ret			;998c   ; fin de espera_tras_caer
dibuja_la_caida:		; El protagonista, con el dibujo que toca
	ld hl,099d3h		;998d   ; que dibujo va en cada imagen
	ld d,000h		;9990   ; D a cero: solo cuenta E
	ld a,(0901eh)		;9992   ; el paso del protagonista
	ld e,a			;9995   ; el paso del protagonista, a E
	add hl,de			;9996   ; que dibujo va en cada imagen + DE
	inc a			;9997   ; el paso del protagonista + 1
	ld (0901eh),a		;9998   ; guarda el paso del protagonista
	ld a,(hl)			;999b   ; lee que dibujo va en cada imagen
	inc a			;999c   ; que dibujo va en cada imagen + 1
	ld hl,099c9h		;999d
dibuja_la_caida_1:
	inc hl			;99a0   ; HL al byte siguiente, para la proxima
	inc hl			;99a1   ; HL al byte siguiente, que es el que toca
	dec a			;99a2   ; que dibujo va en cada imagen - 1
	jr nz,dibuja_la_caida_1		;99a3   ; no: atras, a 0x99A0
	ld a,(hl)			;99a5   ; lee el byte que toca: el dibujo que toca
	ld (0901fh),a		;99a6   ; guarda el dibujo que toca
	inc hl			;99a9   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;99aa   ; lee el byte que toca: el dibujo que toca, byte alto
	ld (09020h),a		;99ab   ; guarda el dibujo que toca, byte alto
	ld hl,(09016h)		;99ae   ; la X del protagonista
	ld (0901ch),hl		;99b1   ; guarda la X de lo que se pinta
	xor a			;99b4   ; A a cero, para el primer sprite de la figura
	ld (09023h),a		;99b5   ; guarda el primer sprite de la figura
	ld a,00eh		;99b8   ; 0x0E, para el primer color
	ld (09024h),a		;99ba   ; guarda el primer color
	ld (09025h),a		;99bd   ; guarda el segundo color
	ld a,001h		;99c0   ; 1, para el tercer color
	ld (09026h),a		;99c2   ; guarda el tercer color
	ld (09027h),a		;99c5   ; guarda el cuarto color
	jp pon_una_figura		;99c8   ; cuatro sprites de 16 por 16 y sus dibujos al bufer

; ----------------------------------------------------------------------
; DATOS dibujos_de_la_caida: Donde esta cada dibujo de la caida
;   0x99cb..0x99d3  (8 bytes)
DATA_dibujos_de_la_caida:
	defb 0c0h,043h,0c0h,044h,040h,045h,0c0h,045h	; 99cb  .C.D@E.E

; ----------------------------------------------------------------------
; DATOS pasos_de_la_caida: Que dibujo va en cada imagen
;   0x99d3..0x99f2  (31 bytes)
DATA_pasos_de_la_caida:
	defb 000h,000h,001h,001h,002h,002h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 99d3  ................
	defb 003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h,003h	; 99e3  ...............

; ======================================================================
; CODIGO 0x99f2..0x9b15  (291 bytes)
; ======================================================================


fin_de_la_partida:		; Si no era la fase 1, la vuelve a cargar de la cinta
	ld sp,07d00h		;99f2
	ld a,(08cbbh)		;99f5   ; la fase que hay en la memoria
	cp 001h		;99f8   ; la fase que hay en la memoria: 1?
	jp z,partida_nueva		;99fa   ; si: cuatro vidas y el marcador a cero
	ld a,001h		;99fd   ; 1, para la fase en que va
	ld (08cach),a		;99ff   ; guarda la fase en que va
	call carga_la_fase		;9a02   ; pinta el aviso y lee de la cinta la fase que toca
	jp partida_nueva		;9a05   ; cuatro vidas y el marcador a cero
vacia_las_listas:		; Muertos, enemigos, disparos y el bufer de los sprites
	ld hl,07323h		;9a08   ; los muertos que hay que pintar
	ld de,07324h		;9a0b
	ld (hl),000h		;9a0e   ; 0, en los muertos que hay que pintar
	ld bc,00027h		;9a10   ; 39 bytes
	ldir		;9a13   ; copia los muertos que hay que pintar
	ld hl,072cfh		;9a15   ; los enemigos
	ld de,072d0h		;9a18
	ld (hl),000h		;9a1b   ; 0, en los enemigos
	ld bc,00037h		;9a1d   ; 55 bytes
	ldir		;9a20   ; copia los enemigos
	ld hl,07243h		;9a22   ; los disparos enemigos
	ld de,07244h		;9a25
	ld (hl),000h		;9a28   ; 0, en los disparos enemigos
	ld bc,0008bh		;9a2a   ; 139 bytes
	ldir		;9a2d   ; copia los disparos enemigos
	ld hl,0746bh		;9a2f
	ld de,0746ch		;9a32
	ld bc,000ffh		;9a35   ; 255 bytes
	ld (hl),000h		;9a38
	ldir		;9a3a   ; copia BC bytes de HL a DE
	ret			;9a3c   ; fin de vacia_las_listas
maneja_al_protagonista:		; Moverse, disparar y sus balas
	call mueve_al_protagonista		;9a3d   ; lee el mando y suma tres puntos por imagen
	call dispara_el_protagonista		;9a40   ; dos balas por pulsacion
	jp mueve_mis_balas		;9a43   ; las doce
pinta_la_balsa:		; Solo en la fase 4
	ld a,(08cbbh)		;9a46   ; la fase que hay en la memoria
	cp 004h		;9a49   ; la fase que hay en la memoria: 4?
	ret nz			;9a4b   ; sale de pinta_la_balsa si no es igual (la fase que hay en la memoria)
	ld hl,(09016h)		;9a4c   ; la X del protagonista
	ld a,0fch		;9a4f
	add a,l			;9a51   ; A + la X del protagonista, byte bajo
	ld l,a			;9a52
	ld a,0f8h		;9a53
	add a,h			;9a55
	ld h,a			;9a56
	ld (0901ch),hl		;9a57   ; guarda la X de lo que se pinta
	ld hl,04c68h		;9a5a
	ld (0901fh),hl		;9a5d   ; guarda el dibujo que toca
	ld bc,00430h		;9a60
	jp pinta_una_figura		;9a63   ; con mascara, en el bufer
mueve_al_protagonista:		; Lee el mando y suma tres puntos por imagen
	ld hl,(09016h)		;9a66   ; la X del protagonista
	ld (0901ch),hl		;9a69   ; guarda la X de lo que se pinta
	call lee_el_mando		;9a6c   ; teclado o palanca
	ld (09005h),a		;9a6f   ; guarda las teclas del mando
	ld b,a			;9a72
	bit 2,b		;9a73   ; bit 2 de B?
	jr z,mueve_al_protagonista_1		;9a75   ; no: adelante, a 0x9A85: la X del protagonista
	ld a,(09016h)		;9a77   ; la X del protagonista
	inc a			;9a7a   ; la X del protagonista + 1
	inc a			;9a7b   ; la X del protagonista + 1
	inc a			;9a7c   ; la X del protagonista + 1
	ld (09016h),a		;9a7d   ; guarda la X del protagonista
	ld a,001h		;9a80   ; 1, para hacia donde mira el protagonista
	ld (09014h),a		;9a82   ; guarda hacia donde mira el protagonista
mueve_al_protagonista_1:
	bit 3,b		;9a85   ; bit 3 de B?
	jr z,mueve_al_protagonista_2		;9a87   ; no: adelante, a 0x9A97: la Y del protagonista
	ld a,(09016h)		;9a89   ; la X del protagonista
	dec a			;9a8c   ; la X del protagonista - 1
	dec a			;9a8d   ; la X del protagonista - 1
	dec a			;9a8e   ; la X del protagonista - 1
	ld (09016h),a		;9a8f   ; guarda la X del protagonista
	ld a,002h		;9a92   ; 2, para hacia donde mira el protagonista
	ld (09014h),a		;9a94   ; guarda hacia donde mira el protagonista
mueve_al_protagonista_2:
	bit 1,b		;9a97   ; bit 1 de B?
	jr z,mueve_al_protagonista_3		;9a99   ; no: adelante, a 0x9AA4: la Y del protagonista
	ld a,(09017h)		;9a9b   ; la Y del protagonista
	dec a			;9a9e   ; la Y del protagonista - 1
	dec a			;9a9f   ; la Y del protagonista - 1
	dec a			;9aa0   ; la Y del protagonista - 1
	ld (09017h),a		;9aa1   ; guarda la Y del protagonista
mueve_al_protagonista_3:
	bit 0,b		;9aa4   ; bit 0 de B?
	jr z,mueve_al_protagonista_4		;9aa6   ; no: adelante, a 0x9AB1: la X del protagonista
	ld a,(09017h)		;9aa8   ; la Y del protagonista
	inc a			;9aab   ; la Y del protagonista + 1
	inc a			;9aac   ; la Y del protagonista + 1
	inc a			;9aad   ; la Y del protagonista + 1
	ld (09017h),a		;9aae   ; guarda la Y del protagonista
mueve_al_protagonista_4:
	ld hl,(09016h)		;9ab1   ; la X del protagonista
	ld a,(0901ch)		;9ab4   ; la X de lo que se pinta
	cp l			;9ab7   ; la X de lo que se pinta, contra la X del protagonista, byte bajo
	jr nz,mueve_al_protagonista_5		;9ab8   ; no: adelante, a 0x9ABE: la X nueva
	xor a			;9aba   ; A a cero, para hacia donde mira el protagonista
	ld (09014h),a		;9abb   ; guarda hacia donde mira el protagonista
mueve_al_protagonista_5:
	ld (09018h),hl		;9abe   ; guarda la X nueva
	call no_salgas_ni_choques		;9ac1   ; los bordes y luego el decorado
	ld hl,(09018h)		;9ac4   ; la X nueva
	ld (09016h),hl		;9ac7   ; guarda la X del protagonista
	ld a,(09014h)		;9aca   ; hacia donde mira el protagonista
	and a			;9acd   ; es cero? (hacia donde mira el protagonista)
	jr z,mirando_de_frente		;9ace   ; si: sus cuatro dibujos
	cp 001h		;9ad0   ; 1?
	jr z,mirando_a_la_derecha		;9ad2   ; si: sus cuatro dibujos
	ld hl,09b15h		;9ad4   ; donde esta cada uno
	jr paso_siguiente		;9ad7   ; un dibujo cada dos imagenes
mirando_a_la_derecha:		; Sus cuatro dibujos
	ld hl,09b25h		;9ad9
	jr paso_siguiente		;9adc   ; un dibujo cada dos imagenes
mirando_de_frente:		; Sus cuatro dibujos
	ld hl,09b1dh		;9ade
paso_siguiente:		; Un dibujo cada dos imagenes
	ld a,(0901eh)		;9ae1   ; el paso del protagonista
	inc a			;9ae4   ; el paso del protagonista + 1
	and 007h		;9ae5   ; el paso del protagonista: solo los bits de 7
	ld (0901eh),a		;9ae7   ; guarda el paso del protagonista
	srl a		;9aea   ; el paso del protagonista: entre 2
	add a,a			;9aec   ; el paso del protagonista + el paso del protagonista
	jr z,paso_siguiente_2		;9aed   ; si: adelante, a 0x9AF3: el dibujo que toca
paso_siguiente_1:
	inc hl			;9aef   ; HL al byte siguiente, para la proxima
	dec a			;9af0   ; el paso del protagonista + el paso del - 1
	jr nz,paso_siguiente_1		;9af1   ; no: atras, a 0x9AEF: el dibujo que toca
paso_siguiente_2:
	ld de,0901fh		;9af3   ; el dibujo que toca
	ldi		;9af6   ; copia un byte de donde esta cada uno al dibujo que toca
	ldi		;9af8   ; copia un byte de donde esta cada uno al dibujo que toca
	ld a,002h		;9afa   ; 2, para el primer color
	ld (09024h),a		;9afc   ; guarda el primer color
	ld a,00fh		;9aff   ; 0x0F, para el segundo color
	ld (09025h),a		;9b01   ; guarda el segundo color
	ld a,001h		;9b04   ; 1, para el tercer color
	ld (09026h),a		;9b06   ; guarda el tercer color
	ld (09027h),a		;9b09   ; guarda el cuarto color
	ld a,000h		;9b0c   ; 0, para el primer sprite de la figura
	ld (09023h),a		;9b0e   ; guarda el primer sprite de la figura
	call pon_una_figura		;9b11   ; cuatro sprites de 16 por 16 y sus dibujos al bufer
	ret			;9b14   ; fin de paso_siguiente

; ----------------------------------------------------------------------
; DATOS dibujos_del_protagonista: Donde esta cada uno: cuatro a la izquierda,
;   cuatro de frente y cuatro a la derecha
;   0x9b15..0x9b2d  (24 bytes)
DATA_dibujos_del_protagonista:
	defb 040h,040h,0c0h,040h,040h,041h,0c0h,040h,0c0h,041h,040h,042h,0c0h,042h,040h,042h	; 9b15  @@.@@A.@.A@B.B@B
	defb 040h,043h,0c0h,043h,040h,044h,0c0h,043h	; 9b25  @C.C@D.C

; ======================================================================
; CODIGO 0x9b2d..0x9e79  (844 bytes)
; ======================================================================


no_salgas_ni_choques:		; Los bordes y luego el decorado
	call no_salgas_de_la_pantalla		;9b2d   ; recorta X e Y
	ld a,001h		;9b30   ; 1, para la velocidad del disparo
	ld (09021h),a		;9b32   ; guarda la velocidad del disparo
	jp choca_con_el_decorado		;9b35   ; prueba el sitio nuevo
no_salgas_de_la_pantalla:		; Recorta X e Y
	ld hl,(09018h)		;9b38   ; la X nueva
	ld a,090h		;9b3b   ; 0x90, a comparar con la X nueva, byte bajo
	cp l			;9b3d   ; 0x90, contra la X nueva, byte bajo
	jr nc,recorta_la_y		;9b3e   ; no: el limite de abajo lo cambian los jefes
	ld a,(0901ch)		;9b40   ; la X de lo que se pinta
	ld (09018h),a		;9b43   ; guarda la X nueva
recorta_la_y:		; El limite de abajo lo cambian los jefes
	ld a,0a0h		;9b46   ; 0xA0, a comparar con la X nueva, byte alto
	cp h			;9b48   ; 0xA0, contra la X nueva, byte alto
	jr nc,recorta_la_y_1		;9b49   ; no: adelante, a 0x9B4F: la Y de lo que se pinta
	ld a,0a0h		;9b4b
	jr recorta_la_y_2		;9b4d   ; adelante, a 0x9B56: la Y nueva
recorta_la_y_1:
	ld a,014h		;9b4f   ; 0x14, a comparar con la X nueva, byte alto
	cp h			;9b51   ; 0x14, contra la X nueva, byte alto
	ret c			;9b52   ; sale de recorta_la_y si es menor
	ld a,(0901dh)		;9b53   ; la Y de lo que se pinta
recorta_la_y_2:
	ld (09019h),a		;9b56   ; guarda la Y nueva
	ret			;9b59   ; fin de recorta_la_y
loseta_de_un_punto:		; HL, el color de la casilla de BC en el bufer
	ld a,b			;9b5a
	srl a		;9b5b   ; A: entre 2
	srl a		;9b5d   ; A: entre 2
	srl a		;9b5f   ; A: entre 2
	ld h,000h		;9b61   ; H a cero, para multiplicar solo L
	ld l,a			;9b63
	add hl,hl			;9b64   ; HL x 2, y quedan 1
	add hl,hl			;9b65   ; HL x 2, y ya esta
	push hl			;9b66   ; guarda HL, que saldra en DE
	add hl,hl			;9b67   ; HL x 2, y quedan 1
	add hl,hl			;9b68   ; HL x 2, y ya esta
	pop de			;9b69   ; DE, con lo que habia en HL
	add hl,de			;9b6a   ; HL + DE
	ld d,000h		;9b6b   ; D a cero: solo cuenta E
	ld a,c			;9b6d
	srl a		;9b6e   ; A: entre 2
	srl a		;9b70   ; A: entre 2
	srl a		;9b72   ; A: entre 2
	ld e,a			;9b74
	add hl,de			;9b75   ; HL + DE
	ld de,(0900eh)		;9b76   ; donde empieza el bufer de colores
	add hl,de			;9b7a   ; HL + donde empieza el bufer de colores
	ret			;9b7b   ; fin de loseta_de_un_punto
choca_con_el_decorado:		; Prueba el sitio nuevo; si no, solo de lado, solo a lo alto, o empujado
	ld bc,(09018h)		;9b7c   ; la X nueva
	call se_puede_pisar		;9b80   ; Z si las dos casillas de los pies son del color del suelo
	ret z			;9b83   ; sale de choca_con_el_decorado si se_puede_pisar vuelve con Z
	ld a,(0901ch)		;9b84   ; la X de lo que se pinta
	ld (09018h),a		;9b87   ; guarda la X nueva
	ld bc,(09018h)		;9b8a   ; la X nueva
	call se_puede_pisar		;9b8e   ; Z si las dos casillas de los pies son del color del suelo
	ret z			;9b91   ; sale de choca_con_el_decorado si se_puede_pisar vuelve con Z
	ld bc,(0901ch)		;9b92   ; la X de lo que se pinta
	ld (09018h),bc		;9b96   ; guarda la X nueva
	call se_puede_pisar		;9b9a   ; Z si las dos casillas de los pies son del color del suelo
	ret z			;9b9d   ; sale de choca_con_el_decorado si se_puede_pisar vuelve con Z
	ld bc,(09018h)		;9b9e   ; la X nueva
	inc b			;9ba2   ; la X nueva, byte alto + 1
	inc b			;9ba3   ; la X nueva, byte alto + 1
	ld (09018h),bc		;9ba4   ; guarda la X nueva
	ld (0901ch),bc		;9ba8   ; guarda la X de lo que se pinta
	ld a,0a0h		;9bac   ; 0xA0, a comparar con la X nueva, byte alto
	cp b			;9bae   ; 0xA0, contra la X nueva, byte alto
	ret nc			;9baf   ; sale de choca_con_el_decorado si es mayor o igual
	ld bc,(09018h)		;9bb0   ; la X nueva
choca_con_el_decorado_1:
	inc c			;9bb4   ; la X nueva, byte bajo + 1
	inc c			;9bb5   ; la X nueva, byte bajo + 1
	ld (09018h),bc		;9bb6   ; guarda la X nueva
	call se_puede_pisar		;9bba   ; Z si las dos casillas de los pies son del color del suelo
	ret z			;9bbd   ; sale de choca_con_el_decorado si se_puede_pisar vuelve con Z
	ld bc,(09018h)		;9bbe   ; la X nueva
	ld a,088h		;9bc2   ; 0x88, a comparar con la X nueva, byte bajo
	cp c			;9bc4   ; 0x88, contra la X nueva, byte bajo
	jr nc,choca_con_el_decorado_1		;9bc5   ; no: atras, a 0x9BB4: la X nueva
choca_con_el_decorado_2:
	dec c			;9bc7   ; la X nueva, byte bajo - 1
	ld (09018h),bc		;9bc8   ; guarda la X nueva
	call se_puede_pisar		;9bcc   ; Z si las dos casillas de los pies son del color del suelo
	ret z			;9bcf   ; sale de choca_con_el_decorado si se_puede_pisar vuelve con Z
	ld bc,(09018h)		;9bd0   ; la X nueva
	xor a			;9bd4   ; A a cero, y sin acarreo
	cp c			;9bd5   ; A, contra la X nueva, byte bajo
	jr nz,choca_con_el_decorado_2		;9bd6   ; no: atras, a 0x9BC7: la X nueva
	ret			;9bd8   ; fin de choca_con_el_decorado
se_puede_pisar:		; Z si las dos casillas de los pies son del color del suelo
	ld a,c			;9bd9
	cp 0e6h		;9bda   ; 0xE6?
	jr c,se_puede_pisar_1		;9bdc   ; si: adelante, a 0x9BE0
	ld a,001h		;9bde
se_puede_pisar_1:
	cp 09fh		;9be0   ; 0x9F?
	jr c,se_puede_pisar_2		;9be2   ; si: adelante, a 0x9BE6
	ld a,0beh		;9be4
se_puede_pisar_2:
	ld c,a			;9be6
	ld a,b			;9be7
	add a,01ah		;9be8   ; A + 0x1A
	cp 0e6h		;9bea   ; 0xE6?
	jr c,se_puede_pisar_3		;9bec   ; si: adelante, a 0x9BF0: HL, el color de la casilla de BC en el bufer
	ld a,001h		;9bee
se_puede_pisar_3:
	cp 0b7h		;9bf0   ; 0xB7?
	jr c,se_puede_pisar_4		;9bf2   ; si: adelante, a 0x9BF6: HL, el color de la casilla de BC en el bufer
	ld a,0a0h		;9bf4
se_puede_pisar_4:
	ld b,a			;9bf6
	call loseta_de_un_punto		;9bf7   ; HL, el color de la casilla de BC en el bufer
	ld a,(0fd67h)		;9bfa   ; el color del suelo
	cp (hl)			;9bfd   ; el color del suelo, contra .
	ret nz			;9bfe   ; sale de se_puede_pisar si no es igual (el color del suelo)
	inc hl			;9bff   ; HL al byte siguiente, que es el que toca
	cp (hl)			;9c00   ; el color del suelo, contra .
	ret nz			;9c01   ; sale de se_puede_pisar si no es igual
	xor a			;9c02   ; A a cero y Z
	ret			;9c03   ; sale con A a cero y Z de se_puede_pisar
pon_una_figura:		; Cuatro sprites de 16 por 16 y sus dibujos al bufer
	ld a,(0901dh)		;9c04   ; la Y de lo que se pinta
	cp 0c0h		;9c07   ; la Y de lo que se pinta: 0xC0?
	ret z			;9c09   ; sale de pon_una_figura si es igual (la Y de lo que se pinta)
	cp 0d0h		;9c0a   ; la Y de lo que se pinta: 0xD0?
	ret z			;9c0c   ; sale de pon_una_figura si es igual
	ld a,(0901ch)		;9c0d   ; la X de lo que se pinta
	cp 091h		;9c10   ; la X de lo que se pinta: 0x91?
	ld hl,06900h		;9c12   ; el bufer de los sprites
	ld a,(09023h)		;9c15   ; el primer sprite de la figura
	ld e,a			;9c18   ; el primer sprite de la figura, a E
	ld d,000h		;9c19   ; D a cero: solo cuenta E
	jr c,pon_una_figura_1		;9c1b   ; si: adelante, a 0x9C2A: el primer color
	add hl,de			;9c1d   ; el bufer de los sprites + DE
	inc hl			;9c1e   ; HL al byte siguiente de el bufer de los sprites
	inc hl			;9c1f   ; HL al byte siguiente de el bufer de los sprites
	inc hl			;9c20   ; HL al byte siguiente de el bufer de los sprites
	ld (hl),000h		;9c21   ; 0, en el bufer de los sprites
	ld de,00028h		;9c23   ; 40: para sumarlo
	add hl,de			;9c26   ; el bufer de los sprites + 40: para sumarlo
	ld (hl),000h		;9c27   ; 0, en el bufer de los sprites
	ret			;9c29   ; fin de pon_una_figura
pon_una_figura_1:
	push ix		;9c2a   ; guarda IX: el bucle lo gasta
	ld ix,09024h		;9c2c   ; el primer color
	push af			;9c30   ; guarda A y banderas: el bucle lo gasta
	ld c,002h		;9c31
pon_una_figura_2:
	add hl,de			;9c33   ; el bufer de los sprites + DE
	ld de,(0901ch)		;9c34   ; la X de lo que se pinta
	ld b,002h		;9c38   ; 2 vueltas
pon_una_figura_3:
	ld (hl),d			;9c3a   ; guarda la X de lo que se pinta, byte alto en el bufer de los sprites
	inc l			;9c3b   ; el bufer de los sprites, byte bajo + 1
	ld a,010h		;9c3c   ; 0x10, para guardarloa donde apunta HL
	add a,d			;9c3e   ; 0x10, para guardarloa donde apunta HL + la X de lo que se pinta, byte alto
	ld d,a			;9c3f   ; 0x10 + la X de lo que se pinta, a D
	ld a,e			;9c40
	add a,010h		;9c41   ; A + 0x10
	ld (hl),a			;9c43   ; lo guarda donde apunta HL
	inc l			;9c44   ; el bufer de los sprites, byte bajo + 1
	ld a,(09023h)		;9c45   ; el primer sprite de la figura
	ld (hl),a			;9c48   ; lo guarda donde apunta HL: el primer sprite de la figura
	inc l			;9c49   ; el bufer de los sprites, byte bajo + 1
	add a,004h		;9c4a   ; el primer sprite de la figura + 4
	ld (09023h),a		;9c4c   ; guarda el primer sprite de la figura
	ld a,(ix+000h)		;9c4f   ; color 1 de la figura
	ld (hl),a			;9c52   ; lo guarda donde apunta HL: color 1 de la figura
	inc ix		;9c53   ; IX al byte siguiente
	inc l			;9c55   ; el bufer de los sprites, byte bajo + 1
	djnz pon_una_figura_3		;9c56   ; repite desde 0x9C3A, 2 vueltas
	ld de,00020h		;9c58
	ld a,(09023h)		;9c5b   ; el primer sprite de la figura
	add a,020h		;9c5e   ; el primer sprite de la figura + 0x20
	ld (09023h),a		;9c60   ; guarda el primer sprite de la figura
	dec c			;9c63
	jr nz,pon_una_figura_2		;9c64   ; no: atras, a 0x9C33: la X de lo que se pinta
	ld bc,00040h		;9c66
	pop af			;9c69   ; A y banderas otra vez, como en 0x9C30
	ld l,a			;9c6a
	ld h,000h		;9c6b   ; H a cero, para multiplicar solo L
	add hl,hl			;9c6d   ; x 8: A y banderas otra vez, como
	add hl,hl			;9c6e   ; x 8: A y banderas otra vez, como
	add hl,hl			;9c6f   ; x 8: A y banderas otra vez, como
	ld de,064b0h		;9c70   ; 25776: para sumarlo
	add hl,de			;9c73   ; HL + 25776: para sumarlo
	ex de,hl			;9c74   ; HL pasa a DE, y al reves
	ld hl,(0901fh)		;9c75   ; el dibujo que toca
	ldir		;9c78   ; copia el dibujo que toca
	push hl			;9c7a   ; guarda HL: hace falta para otra cosa
	ld hl,00100h		;9c7b   ; 0x0100: a lo que se suma
	add hl,de			;9c7e   ; 0x0100: a lo que se suma + DE
	ex de,hl			;9c7f   ; HL pasa a DE, y al reves
	pop hl			;9c80   ; HL otra vez, como en 0x9C7A
	ld bc,00040h		;9c81   ; 64 bytes
	ldir		;9c84   ; copia BC bytes de HL a DE
	pop ix		;9c86   ; IX otra vez, como en 0x9C2A
	ret			;9c88   ; fin de pon_una_figura
dispara_el_protagonista:		; Dos balas por pulsacion
	ld a,(09005h)		;9c89   ; las teclas del mando
	bit 4,a		;9c8c   ; bit 4 de las teclas del mando?
	jr nz,dispara_el_protagonista_1		;9c8e   ; si: adelante, a 0x9C95: si sigue pulsado el disparo
	xor a			;9c90   ; A a cero, para si sigue pulsado el disparo
	ld (09028h),a		;9c91   ; guarda si sigue pulsado el disparo
	ret			;9c94   ; fin de dispara_el_protagonista
dispara_el_protagonista_1:
	ld a,(09028h)		;9c95   ; si sigue pulsado el disparo
	and a			;9c98   ; es cero? (si sigue pulsado el disparo)
	ret nz			;9c99   ; sale de dispara_el_protagonista si no es cero: si sigue pulsado el disparo
	xor a			;9c9a   ; A a cero, para si sigue pulsado el disparo
	inc a			;9c9b
	ld (09028h),a		;9c9c   ; guarda si sigue pulsado el disparo
	ld b,002h		;9c9f   ; 2 vueltas
dispara_el_protagonista_2:
	push bc			;9ca1   ; guarda BC: el bucle lo gasta
	ld ix,09032h		;9ca2   ; las balas del protagonista
	ld b,00ch		;9ca6   ; 12 vueltas
dispara_el_protagonista_3:
	ld a,(ix+000h)		;9ca8   ; si hay bala
	and a			;9cab   ; es cero? (si hay bala)
	jr z,pon_la_bala		;9cac   ; si: en las manos, y con la direccion a la que mira
	ld de,00005h		;9cae   ; 5: para sumarlo
	add ix,de		;9cb1   ; IX, 5 mas: a lo que sigue
	djnz dispara_el_protagonista_3		;9cb3   ; repite desde 0x9CA8, 12 vueltas: si hay bala
	pop bc			;9cb5   ; BC otra vez: la primera instruccion de los efectos
	ld a,0f3h		;9cb6   ; 0xF3, para la primera instruccion de los efectos
	ld (07faeh),a		;9cb8   ; guarda la primera instruccion de los efectos, di o ret para que no suenen
	ret			;9cbb   ; fin de dispara_el_protagonista
pon_la_bala:		; En las manos, y con la direccion a la que mira
	ld hl,(09016h)		;9cbc   ; la X del protagonista
	ld (ix+000h),001h		;9cbf   ; si hay bala: 1
	ld (ix+001h),l		;9cc3   ; guarda X de la bala
	ld (ix+002h),h		;9cc6   ; guarda Y de la bala
	ld (ix+004h),005h		;9cc9   ; lo que le queda a la bala: 5
	push hl			;9ccd   ; guarda HL mientras llama a pon_efecto_si_libre
	xor a			;9cce   ; A a cero, para el sonido DE en la voz A, si no esta tocando otro
	ld de,08baeh		;9ccf   ; el sonido de los disparos del protagonista
	call pon_efecto_si_libre		;9cd2   ; el sonido DE en la voz A, si no esta tocando otro
	ld a,0c9h		;9cd5   ; 0xC9, para la primera instruccion de los efectos
	ld (07faeh),a		;9cd7   ; guarda la primera instruccion de los efectos, di o ret para que no suenen
	pop hl			;9cda   ; HL otra vez: hacia donde mira el protagonista
	ld a,(09014h)		;9cdb   ; hacia donde mira el protagonista
	and a			;9cde   ; es cero? (hacia donde mira el protagonista)
	jr z,bala_de_frente		;9cdf   ; si: dura ocho imagenes en lugar de cinco
	dec a			;9ce1
	jr z,pon_la_bala_1		;9ce2   ; si: adelante, a 0x9CE8: velocidad de la bala en X
	ld a,0ebh		;9ce4
	jr pon_la_bala_2		;9ce6   ; adelante, a 0x9CEA: velocidad de la bala en X
pon_la_bala_1:
	ld a,015h		;9ce8   ; 0x15, para velocidad de la bala en X
pon_la_bala_2:
	ld (ix+003h),a		;9cea   ; guarda velocidad de la bala en X
	pop bc			;9ced   ; saca BC, que se guardo antes de llegar aqui
	djnz dispara_el_protagonista_2		;9cee   ; repite desde 0x9CA1, 2 vueltas: las balas del protagonista
	ld a,l			;9cf0
	add a,00ah		;9cf1   ; A + 0x0A
	ld (ix+001h),a		;9cf3   ; guarda X de la bala
	ld a,0f3h		;9cf6   ; 0xF3, para la primera instruccion de los efectos
	ld (07faeh),a		;9cf8   ; guarda la primera instruccion de los efectos, di o ret para que no suenen
	ret			;9cfb   ; fin de pon_la_bala
bala_de_frente:		; Dura ocho imagenes en lugar de cinco
	xor a			;9cfc   ; A a cero, y sin acarreo
	ld (ix+004h),008h		;9cfd   ; lo que le queda a la bala: 8
	jr pon_la_bala_2		;9d01   ; atras, a 0x9CEA: velocidad de la bala en X
mueve_mis_balas:		; Las doce
	ld ix,09032h		;9d03   ; las balas del protagonista
	ld b,00ch		;9d07   ; 12 vueltas
mueve_mis_balas_1:
	push bc			;9d09   ; guarda BC mientras llama a la_para_el_decorado y pinta_una_figura
	ld a,(ix+000h)		;9d0a   ; si hay bala
	and a			;9d0d   ; es cero? (si hay bala)
	jr z,mueve_mis_balas_2		;9d0e   ; si: adelante, a 0x9D45
	ld a,(ix+004h)		;9d10   ; lo que le queda a la bala
	dec a			;9d13   ; lo que le queda a la bala - 1
	ld (ix+004h),a		;9d14   ; guarda lo que le queda a la bala
	and a			;9d17   ; mira si A es cero
	jr z,se_acaba_la_bala		;9d18   ; si: hueco libre
	ld a,(ix+002h)		;9d1a   ; Y de la bala
	sub 010h		;9d1d   ; Y de la bala - 0x10
	ld (ix+002h),a		;9d1f   ; guarda Y de la bala
	ld (0901dh),a		;9d22   ; guarda la Y de lo que se pinta
	ld a,(ix+001h)		;9d25   ; X de la bala
	add a,(ix+003h)		;9d28   ; velocidad de la bala en X
	ld (ix+001h),a		;9d2b   ; guarda X de la bala
	ld (0901ch),a		;9d2e   ; guarda la X de lo que se pinta
	call la_para_el_decorado		;9d31   ; si sale o si da en una pared
	ld b,002h		;9d34   ; 2 vueltas
	ld c,008h		;9d36
	ld hl,04730h		;9d38
	ld (0901fh),hl		;9d3b   ; guarda el dibujo que toca
	push ix		;9d3e   ; guarda IX mientras llama a pinta_una_figura
	call pinta_una_figura		;9d40   ; con mascara, en el bufer
	pop ix		;9d43   ; IX otra vez, como en 0x9D3E
mueve_mis_balas_2:
	ld de,00005h		;9d45   ; 5: para sumarlo
	add ix,de		;9d48   ; IX, 5 mas: a lo que sigue
	pop bc			;9d4a   ; BC otra vez, como en 0x9D09
	djnz mueve_mis_balas_1		;9d4b   ; repite desde 0x9D09, 12 vueltas: si hay bala
	ret			;9d4d   ; fin de mueve_mis_balas
se_acaba_la_bala:		; Hueco libre
	ld (ix+000h),000h		;9d4e   ; si hay bala, a cero
	jr mueve_mis_balas_2		;9d52   ; atras, a 0x9D45
la_para_el_decorado:		; Si sale o si da en una pared
	ld a,(0901ch)		;9d54   ; la X de lo que se pinta
	cp 09fh		;9d57   ; la X de lo que se pinta: 0x9F?
	jr nc,fuera_de_la_pantalla		;9d59   ; no: hueco libre
	ld a,(0901dh)		;9d5b   ; la Y de lo que se pinta
	cp 0bfh		;9d5e   ; la Y de lo que se pinta: 0xBF?
	jr nc,fuera_de_la_pantalla		;9d60   ; no: hueco libre
mira_la_pared:		; Los ocho colores de 0x7E08 paran los disparos
	ld bc,(0901ch)		;9d62   ; la X de lo que se pinta
	call loseta_de_un_punto		;9d66   ; HL, el color de la casilla de BC en el bufer
	ld a,(hl)			;9d69   ; lee el byte que toca
	and 00fh		;9d6a   ; A: solo los bits de 0x0F
	ld hl,07e08h		;9d6c   ; los mismos con brillo
	ld b,008h		;9d6f   ; 8 vueltas
mira_la_pared_1:
	cp (hl)			;9d71   ; A, contra los mismos con brillo
	jr z,mira_la_pared_2		;9d72   ; si: adelante, a 0x9D78: si hay bala, a cero
	inc hl			;9d74   ; HL al byte siguiente de los mismos con brillo
	djnz mira_la_pared_1		;9d75   ; repite desde 0x9D71, 8 vueltas
	ret			;9d77   ; fin de mira_la_pared
mira_la_pared_2:
	ld (ix+000h),000h		;9d78   ; si hay bala, a cero
	ret			;9d7c   ; fin de mira_la_pared
fuera_de_la_pantalla:		; Hueco libre
	pop bc			;9d7d   ; saca BC, que se guardo antes de llegar aqui
	jp se_acaba_la_bala		;9d7e   ; hueco libre
pinta_una_figura:		; Con mascara, en el bufer: B bytes de ancho y C lineas, en cualquier punto
	ld a,(0901dh)		;9d81   ; la Y de lo que se pinta
	cp 0e9h		;9d84   ; la Y de lo que se pinta: 0xE9?
	jr c,pinta_una_figura_2		;9d86   ; si: adelante, a 0x9DA4
	add a,c			;9d88   ; la Y de lo que se pinta + C
	ld c,a			;9d89
	ld a,(0901dh)		;9d8a   ; la Y de lo que se pinta
	cpl			;9d8d
	inc a			;9d8e   ; la Y de lo que se pinta + 1
	ld d,000h		;9d8f   ; D a cero: solo cuenta E
	ld e,a			;9d91   ; la Y de lo que se pinta, a E
	ld hl,00000h		;9d92   ; 0: a lo que se suma
	ld a,b			;9d95
	dec a			;9d96
	add a,a			;9d97   ; dos bytes por columna: mascara y dibujo
pinta_una_figura_1:
	add hl,de			;9d98   ; 0: a lo que se suma + DE
	dec a			;9d99
	jr nz,pinta_una_figura_1		;9d9a   ; no: atras, a 0x9D98: el dibujo que toca
	ld de,(0901fh)		;9d9c   ; el dibujo que toca
	add hl,de			;9da0   ; 0: a lo que se suma + el dibujo que toca
	ld (0901fh),hl		;9da1   ; guarda el dibujo que toca
pinta_una_figura_2:
	ld h,000h		;9da4   ; H a cero, para multiplicar solo L
	ld l,a			;9da6
	add hl,hl			;9da7   ; HL x 2, y quedan 1
	add hl,hl			;9da8   ; HL x 2, y ya esta
	push hl			;9da9   ; guarda HL, que saldra en DE
	add hl,hl			;9daa   ; HL x 2, y quedan 1
	add hl,hl			;9dab   ; HL x 2, y ya esta
	pop de			;9dac   ; DE, con lo que habia en HL
	add hl,de			;9dad   ; HL + DE
	ld a,(0901ch)		;9dae   ; la X de lo que se pinta
	srl a		;9db1   ; entre 8: la X de lo que se pinta
	srl a		;9db3   ; entre 8: la X de lo que se pinta
	srl a		;9db5   ; entre 8: la X de lo que se pinta
	cp 014h		;9db7   ; la X de lo que se pinta: 0x14?
	jr c,guarda_el_fondo		;9db9   ; si: lo que va a tapar, a la lista de fondos
	xor a			;9dbb   ; A a cero, y sin acarreo
guarda_el_fondo:		; Lo que va a tapar, a la lista de fondos
	ld d,000h		;9dbc   ; D a cero: solo cuenta E
	ld e,a			;9dbe   ; la X de lo que se pinta, a E
	add hl,de			;9dbf   ; HL + DE
	ld de,(0900ch)		;9dc0   ; donde empieza el bufer de puntos
	add hl,de			;9dc4   ; HL + donde empieza el bufer de puntos
	exx			;9dc5   ; cambia al otro juego de registros: el final de la lista de fondos
	ld hl,(09095h)		;9dc6   ; el final de la lista de fondos
	ld de,0fffah		;9dc9   ; 6 menos, al sumarlo
	add hl,de			;9dcc   ; el final de la lista de fondos + 6 menos, al sumarlo
	ld (09095h),hl		;9dcd   ; guarda el final de la lista de fondos
	exx			;9dd0   ; vuelve a los de antes: donde se guarda el fondo
	ld de,(09098h)		;9dd1   ; donde se guarda el fondo
	ld ix,(09095h)		;9dd5   ; el final de la lista de fondos
	ld (ix+000h),l		;9dd9   ; guarda donde estaba
	ld (ix+001h),h		;9ddc   ; guarda donde estaba, byte alto
	ld (ix+002h),b		;9ddf   ; guarda su ancho
	ld (ix+003h),c		;9de2   ; guarda sus lineas
	ld (ix+004h),e		;9de5   ; guarda donde se guardo
	ld (ix+005h),d		;9de8   ; guarda donde se guardo, byte alto
	ld (09021h),hl		;9deb   ; guarda la velocidad del disparo
guarda_el_fondo_1:
	ld b,(ix+002h)		;9dee   ; su ancho
	push hl			;9df1   ; guarda HL: el bucle lo gasta
guarda_el_fondo_2:
	ldi		;9df2   ; copia un byte del final de la lista de fondos a donde se guarda el fondo
	inc bc			;9df4   ; BC, uno mas
	djnz guarda_el_fondo_2		;9df5   ; repite desde 0x9DF2, B vueltas
	pop hl			;9df7   ; HL otra vez, como en 0x9DF1
	push de			;9df8   ; guarda DE: hace falta para otra cosa
	ld de,00014h		;9df9   ; 20: para sumarlo
	add hl,de			;9dfc   ; HL + 20: para sumarlo
	pop de			;9dfd   ; DE otra vez: donde se guarda el fondo
	dec c			;9dfe
	jr nz,guarda_el_fondo_1		;9dff   ; no: atras, a 0x9DEE: su ancho
	ld (09098h),de		;9e01   ; guarda donde se guarda el fondo
	ld b,(ix+003h)		;9e05   ; sus lineas
	ld a,(0901ch)		;9e08   ; la X de lo que se pinta
	and 007h		;9e0b   ; la X de lo que se pinta: solo los bits de 7
	ld (09097h),a		;9e0d   ; guarda los puntos que hay que correr
	ld hl,(0901fh)		;9e10   ; el dibujo que toca
pinta_una_linea:		; La copia aparte y la corre los puntos que hagan falta
	push bc			;9e13   ; guarda BC: el bucle lo gasta
	ld de,09e79h		;9e14   ; mascara y dibujo mientras se corren
	ld a,(ix+002h)		;9e17   ; su ancho
	dec a			;9e1a   ; su ancho - 1
	add a,a			;9e1b   ; su ancho + su ancho
	ld c,a			;9e1c   ; su ancho + su ancho, a C
	ld b,000h		;9e1d   ; 0 vueltas
	ldir		;9e1f   ; copia el dibujo que toca en: mascara y dibujo mientras se corren
	ld a,0ffh		;9e21
	ld (de),a			;9e23   ; lo guarda en mascara y dibujo mientras se corren
	inc de			;9e24   ; DE al byte siguiente de mascara y dibujo mientras se corren
	inc a			;9e25
	ld (de),a			;9e26   ; lo guarda en mascara y dibujo mientras se corren
	push hl			;9e27   ; guarda HL: el bucle lo gasta
	ld a,(09097h)		;9e28   ; los puntos que hay que correr
	and a			;9e2b   ; es cero? (los puntos que hay que correr)
	jr z,mezcla_la_linea		;9e2c   ; si: AND de la mascara y OR del dibujo
pinta_una_linea_1:
	ld hl,09e79h		;9e2e   ; mascara y dibujo mientras se corren
	ld b,(ix+002h)		;9e31   ; su ancho
	dec b			;9e34   ; su ancho - 1
	scf			;9e35   ; acarreo: pinta_una_linea dice que no
	rr (hl)		;9e36   ; mascara y dibujo mientras se corren: a la derecha, con el acarreo
	inc hl			;9e38   ; HL al byte siguiente de mascara y dibujo mientras se corren
	ex af,af'			;9e39   ; guarda A en el otro juego
	srl (hl)		;9e3a   ; mascara y dibujo mientras se corren: entre 2
	inc hl			;9e3c   ; HL al byte siguiente de mascara y dibujo mientras se corren
	ex af,af'			;9e3d   ; recupera el A guardado
pinta_una_linea_2:
	rr (hl)		;9e3e   ; mascara y dibujo mientras se corren: a la derecha, con el acarreo
	inc hl			;9e40   ; HL al byte siguiente de mascara y dibujo mientras se corren
	ex af,af'			;9e41   ; guarda A en el otro juego
	rr (hl)		;9e42   ; mascara y dibujo mientras se corren: a la derecha, con el acarreo
	inc hl			;9e44   ; HL al byte siguiente de mascara y dibujo mientras se corren
	ex af,af'			;9e45   ; recupera el A guardado
	djnz pinta_una_linea_2		;9e46   ; repite desde 0x9E3E, B vueltas
	dec a			;9e48
	jr nz,pinta_una_linea_1		;9e49   ; no: atras, a 0x9E2E: mascara y dibujo mientras se corren
mezcla_la_linea:		; AND de la mascara y OR del dibujo
	ld de,(09021h)		;9e4b   ; la velocidad del disparo
	ld b,(ix+002h)		;9e4f   ; su ancho
	ld hl,09e79h		;9e52   ; mascara y dibujo mientras se corren
	ld a,(0901ch)		;9e55   ; la X de lo que se pinta
	ld c,a			;9e58   ; la X de lo que se pinta, a C
mezcla_la_linea_1:
	ld a,c			;9e59   ; la X de lo que se pinta, a A
	cp 0a0h		;9e5a   ; la X de lo que se pinta: 0xA0?
	jr nc,$+77		;9e5c   ; no: adelante, a 0x9EA9
	add a,008h		;9e5e   ; la X de lo que se pinta + 8
	ld c,a			;9e60   ; la X de lo que se pinta, a C
	ld a,(de)			;9e61   ; lee la velocidad del disparo
	and (hl)			;9e62   ; la X de lo que se pinta, solo lo comun con mascara y dibujo mientras se corren
	inc hl			;9e63   ; HL al byte siguiente de mascara y dibujo mientras se corren
	or (hl)			;9e64   ; la X de lo que se pinta, junto con mascara y dibujo mientras se corren
	ld (de),a			;9e65   ; lo guarda en la velocidad del disparo
	inc de			;9e66   ; DE al byte siguiente de la velocidad del disparo
mezcla_la_linea_2:
	inc hl			;9e67   ; HL al byte siguiente de mascara y dibujo mientras se corren
	djnz mezcla_la_linea_1		;9e68   ; repite desde 0x9E59, B vueltas
	ld hl,(09021h)		;9e6a   ; la velocidad del disparo
	ld de,00014h		;9e6d   ; 20: para sumarlo
	add hl,de			;9e70   ; la velocidad del disparo + 20: para sumarlo
	ld (09021h),hl		;9e71   ; guarda la velocidad del disparo
	pop hl			;9e74   ; HL otra vez, como en 0x9E27
	pop bc			;9e75   ; BC otra vez, como en 0x9E13
	djnz pinta_una_linea		;9e76   ; repite desde 0x9E13, B vueltas: mascara y dibujo mientras se corren
	ret			;9e78   ; fin de mezcla_la_linea

; ----------------------------------------------------------------------
; DATOS linea_a_medio_pintar: Mascara y dibujo mientras se corren
;   0x9e79..0x9ea9  (48 bytes)
DATA_linea_a_medio_pintar:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e79  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e99  ................

; ======================================================================
; CODIGO 0x9ea9..0x9edf  (54 bytes)
; ======================================================================


mezcla_la_linea_3:
	add a,008h		;9ea9   ; la X de lo que se pinta + 8
	ld c,a			;9eab   ; la X de lo que se pinta, a C
	inc hl			;9eac   ; HL al byte siguiente, para la proxima
	jp mezcla_la_linea_2		;9ead   ; atras, a 0x9E67: la velocidad del disparo
enemigo_fuera:		; Si ha salido de la pantalla, suelta sus sprites
	ld a,(09018h)		;9eb0   ; la X nueva
	cp 0a4h		;9eb3   ; la X nueva: 0xA4?
	jr c,enemigo_fuera_1		;9eb5   ; si: adelante, a 0x9EBB: la Y nueva
	cp 0ebh		;9eb7   ; la X nueva: 0xEB?
	jr c,suelta_los_sprites		;9eb9   ; si: los cuatro
enemigo_fuera_1:
	ld a,(09019h)		;9ebb   ; la Y nueva
	cp 0c0h		;9ebe   ; la Y nueva: 0xC0?
	ret c			;9ec0   ; sale de enemigo_fuera si es menor (la Y nueva)
	cp 0e3h		;9ec1   ; la Y nueva: 0xE3?
	ret nc			;9ec3   ; sale de enemigo_fuera si es mayor o igual
suelta_los_sprites:		; Los cuatro
	ld (ix+000h),000h		;9ec4   ; tipo, a cero
	ld a,(09019h)		;9ec8   ; la Y nueva
	ld l,(ix+00dh)		;9ecb   ; sus sprites
	ld h,069h		;9ece
	call suelta_dos_sprites		;9ed0   ; los aparta a la linea 209
	ld de,00020h		;9ed3   ; 32: para sumarlo
	add hl,de			;9ed6   ; HL + 32: para sumarlo
suelta_dos_sprites:		; Los aparta a la linea 209
	ld b,008h		;9ed7   ; 8 vueltas
suelta_dos_sprites_1:
	ld (hl),0d1h		;9ed9
	inc l			;9edb
	djnz suelta_dos_sprites_1		;9edc   ; repite desde 0x9ED9, 8 vueltas
	ret			;9ede   ; fin de suelta_dos_sprites

; ----------------------------------------------------------------------
; DATOS tramas_del_cartel: Los puntos que cambian en cada uno de los ocho
;   pasos
;   0x9edf..0x9f1f  (64 bytes)
DATA_tramas_del_cartel:
	defb 000h,000h,010h,000h,000h,000h,001h,000h,010h,010h,000h,000h,001h,001h,000h,000h	; 9edf  ................
	defb 060h,000h,000h,000h,006h,000h,000h,000h,000h,080h,080h,000h,000h,008h,008h,000h	; 9eef  `...............
	defb 000h,000h,000h,0c0h,000h,000h,000h,00ch,000h,000h,020h,020h,000h,000h,002h,002h	; 9eff  ..........  ....
	defb 000h,060h,000h,000h,000h,006h,000h,000h,000h,000h,040h,000h,000h,000h,004h,000h	; 9f0f  .`........@.....

; ======================================================================
; CODIGO 0x9f1f..0xa26d  (846 bytes)
; ======================================================================


cartel_de_la_fase:		; El cartel de Wanted se compone, espera una tecla y se deshace
	call compone_el_cartel		;9f1f   ; el del marcador y el grande, punto a punto
cartel_de_la_fase_1:
	call hay_alguna_tecla		;9f22   ; Z si no hay ninguna
	jr z,cartel_de_la_fase_1		;9f25   ; si: atras, a 0x9F22: Z si no hay ninguna
deshace_el_cartel:		; En ocho pasos de puntos
	ld a,008h		;9f27
deshace_el_cartel_1:
	push af			;9f29   ; guarda A y banderas mientras llama a ensenia_los_puntos
	dec a			;9f2a
	ld h,000h		;9f2b   ; H a cero, para multiplicar solo L
	ld l,a			;9f2d
	add hl,hl			;9f2e   ; HL x 2, y quedan 2
	add hl,hl			;9f2f   ; HL x 2, y quedan 1
	add hl,hl			;9f30   ; HL x 2, y ya esta
	ld de,09edfh		;9f31   ; los puntos que cambian en cada uno de los ocho pasos
	add hl,de			;9f34   ; HL + los puntos que cambian en cada uno de
	push hl			;9f35   ; HL pasa a IX
	pop ix		;9f36   ; y ya esta en IX
	ld bc,00030h		;9f38
	ld hl,(0900ch)		;9f3b   ; donde empieza el bufer de puntos
	ld de,0734bh		;9f3e   ; el cartel, a medio componer
deshace_el_cartel_2:
	inc de			;9f41   ; DE al byte siguiente de el cartel, a medio componer
	push bc			;9f42   ; guarda BC: el bucle lo gasta
	ld b,005h		;9f43   ; 5 vueltas
deshace_el_cartel_3:
	push bc			;9f45   ; guarda BC: el bucle lo gasta
	ld a,(de)			;9f46   ; lee el cartel, a medio componer
	push de			;9f47   ; guarda DE: el bucle lo gasta
	ld b,004h		;9f48   ; 4 vueltas
	ld de,00014h		;9f4a
deshace_el_cartel_4:
	push hl			;9f4d   ; guarda HL: hace falta para otra cosa (una linea de la trama)
	rlca			;9f4e   ; A: gira a la izquierda
	jr nc,deshace_el_cartel_5		;9f4f   ; no: adelante, a 0x9F6A
	ex af,af'			;9f51   ; guarda A en el otro juego: una linea de la trama
	ld a,(ix+000h)		;9f52   ; una linea de la trama
	xor (hl)			;9f55   ; una linea de la trama, comparado, bit a bit, con donde empieza el bufer de puntos
	ld (hl),a			;9f56   ; lo guarda en donde empieza el bufer de puntos
	add hl,de			;9f57   ; donde empieza el bufer de puntos + DE
	ld a,(ix+001h)		;9f58   ; una linea de la trama
	xor (hl)			;9f5b   ; una linea de la trama, comparado, bit a bit, con donde empieza el bufer de puntos
	ld (hl),a			;9f5c   ; lo guarda en donde empieza el bufer de puntos
	add hl,de			;9f5d   ; donde empieza el bufer de puntos + DE
	ld a,(ix+002h)		;9f5e   ; una linea de la trama
	xor (hl)			;9f61   ; una linea de la trama, comparado, bit a bit, con donde empieza el bufer de puntos
	ld (hl),a			;9f62   ; lo guarda en donde empieza el bufer de puntos
	add hl,de			;9f63   ; donde empieza el bufer de puntos + DE
	ld a,(ix+003h)		;9f64   ; una linea de la trama
	xor (hl)			;9f67   ; una linea de la trama, comparado, bit a bit, con donde empieza el bufer de puntos
	ld (hl),a			;9f68   ; lo guarda en donde empieza el bufer de puntos
	ex af,af'			;9f69   ; recupera el A guardado
deshace_el_cartel_5:
	pop hl			;9f6a   ; HL otra vez, como en 0x9F4D
	push hl			;9f6b   ; guarda HL: hace falta para otra cosa (una linea de la trama)
	rlca			;9f6c   ; A: gira a la izquierda
	jr nc,deshace_el_cartel_6		;9f6d   ; no: adelante, a 0x9F88
	ex af,af'			;9f6f   ; guarda A en el otro juego: una linea de la trama
	ld a,(ix+004h)		;9f70   ; una linea de la trama
	xor (hl)			;9f73   ; una linea de la trama, comparado, bit a bit, con .
	ld (hl),a			;9f74   ; lo guarda donde apunta HL: una linea de la trama
	add hl,de			;9f75   ; HL + DE
	ld a,(ix+005h)		;9f76   ; una linea de la trama
	xor (hl)			;9f79   ; una linea de la trama, comparado, bit a bit, con .
	ld (hl),a			;9f7a   ; lo guarda donde apunta HL: una linea de la trama
	add hl,de			;9f7b   ; HL + DE
	ld a,(ix+006h)		;9f7c   ; una linea de la trama
	xor (hl)			;9f7f   ; una linea de la trama, comparado, bit a bit, con .
	ld (hl),a			;9f80   ; lo guarda donde apunta HL: una linea de la trama
	add hl,de			;9f81   ; HL + DE
	ld a,(ix+007h)		;9f82   ; una linea de la trama
	xor (hl)			;9f85   ; una linea de la trama, comparado, bit a bit, con .
	ld (hl),a			;9f86   ; lo guarda donde apunta HL: una linea de la trama
	ex af,af'			;9f87   ; recupera el A guardado
deshace_el_cartel_6:
	pop hl			;9f88   ; HL otra vez, como en 0x9F6B
	inc hl			;9f89   ; HL al byte siguiente, para la proxima
	djnz deshace_el_cartel_4		;9f8a   ; repite desde 0x9F4D, 4 vueltas: una linea de la trama
	pop de			;9f8c   ; DE otra vez, como en 0x9F47
	inc de			;9f8d   ; DE al byte siguiente, para la proxima
	pop bc			;9f8e   ; BC otra vez, como en 0x9F45
	djnz deshace_el_cartel_3		;9f8f   ; repite desde 0x9F45, 5 vueltas: 4 vueltas
	ld bc,0003ch		;9f91   ; 60: para sumarlo
	add hl,bc			;9f94   ; HL + 60: para sumarlo
	pop bc			;9f95   ; BC otra vez, como en 0x9F42
	dec bc			;9f96   ; BC, una vuelta menos
	ld a,b			;9f97   ; queda algo en BC?
	or c			;9f98   ; cero si los dos bytes de BC lo son
	jr nz,deshace_el_cartel_2		;9f99   ; no: atras, a 0x9F41: 5 vueltas
	call ensenia_los_puntos		;9f9b   ; los tres tercios del bufer, a la VRAM
	pop af			;9f9e   ; A y banderas otra vez, como en 0x9F29
	dec a			;9f9f
	jp nz,deshace_el_cartel_1		;9fa0   ; no: atras, a 0x9F29
	ret			;9fa3   ; fin de deshace_el_cartel
limpia_el_bufer:		; Dibujos a cero y colores a blanco sobre negro
	ld hl,05000h		;9fa4
	ld de,05001h		;9fa7
	ld (hl),000h		;9faa
	ld bc,0117fh		;9fac   ; 4479 bytes
	ldir		;9faf   ; copia BC bytes de HL a DE
	ld hl,06180h		;9fb1
	ld de,06181h		;9fb4
	ld (hl),0f1h		;9fb7
	ld bc,00230h		;9fb9   ; 560 bytes
	ldir		;9fbc   ; copia BC bytes de HL a DE
	jp ensenia_los_puntos		;9fbe   ; los tres tercios del bufer, a la VRAM
compone_el_cartel:		; El del marcador y el grande, punto a punto
	ld hl,0b734h		;9fc1
	ld de,061d0h		;9fc4
	ld bc,001e0h		;9fc7   ; 480 bytes
	ldir		;9fca   ; copia BC bytes de HL a DE
	ld de,0b914h		;9fcc
	ld hl,00e40h		;9fcf
	ld bc,03006h		;9fd2
	call pinta_un_dibujo		;9fd5   ; B columnas y C lineas de DE, en la direccion HL de la VRAM
	ld hl,0b914h		;9fd8
	ld de,0734bh		;9fdb   ; el cartel, a medio componer
	ld bc,00120h		;9fde   ; 288 bytes
	ldir		;9fe1   ; copia BC bytes de HL a DE en: el cartel, a medio componer
	ld hl,0734bh		;9fe3   ; el cartel, a medio componer
	xor a			;9fe6   ; A a cero, y sin acarreo
	ld b,000h		;9fe7   ; 0 vueltas
compone_el_cartel_1:
	rrd		;9fe9
	inc hl			;9feb   ; HL al byte siguiente de el cartel, a medio componer
	djnz compone_el_cartel_1		;9fec   ; repite desde 0x9FE9, 256 vueltas: 32 vueltas
	ld b,020h		;9fee   ; 32 vueltas
compone_el_cartel_2:
	rrd		;9ff0
	inc hl			;9ff2   ; HL al byte siguiente de el cartel, a medio componer
	djnz compone_el_cartel_2		;9ff3   ; repite desde 0x9FF0, 32 vueltas: los tres tercios
	call llena_todos_los_colores		;9ff5   ; los tres tercios
	ld a,008h		;9ff8
compone_el_cartel_3:
	push af			;9ffa   ; guarda A y banderas mientras llama a ensenia_los_puntos
	dec a			;9ffb
	ld h,000h		;9ffc   ; H a cero, para multiplicar solo L
	ld l,a			;9ffe
	add hl,hl			;9fff   ; HL x 2, y quedan 2
	add hl,hl			;a000   ; HL x 2, y quedan 1
	add hl,hl			;a001   ; HL x 2, y ya esta
	ld de,09edfh		;a002   ; los puntos que cambian en cada uno de los ocho pasos
	add hl,de			;a005   ; HL + los puntos que cambian en cada uno de
	push hl			;a006   ; HL pasa a IX
	pop ix		;a007   ; y ya esta en IX
	ld bc,00030h		;a009
	ld hl,(0900ch)		;a00c   ; donde empieza el bufer de puntos
	ld de,0734bh		;a00f   ; el cartel, a medio componer
compone_el_cartel_4:
	inc de			;a012   ; DE al byte siguiente de el cartel, a medio componer
	push bc			;a013   ; guarda BC: el bucle lo gasta
	ld b,005h		;a014   ; 5 vueltas
compone_el_cartel_5:
	push bc			;a016   ; guarda BC: el bucle lo gasta
	ld a,(de)			;a017   ; lee el cartel, a medio componer
	push de			;a018   ; guarda DE: el bucle lo gasta
	ld b,004h		;a019   ; 4 vueltas
	ld de,00014h		;a01b
compone_el_cartel_6:
	push hl			;a01e   ; guarda HL: hace falta para otra cosa (una linea de la trama)
	rlca			;a01f   ; A: gira a la izquierda
	jr nc,compone_el_cartel_7		;a020   ; no: adelante, a 0xA03B
	ex af,af'			;a022   ; guarda A en el otro juego: una linea de la trama
	ld a,(ix+000h)		;a023   ; una linea de la trama
	or (hl)			;a026   ; una linea de la trama, junto con donde empieza el bufer de puntos
	ld (hl),a			;a027   ; lo guarda en donde empieza el bufer de puntos
	add hl,de			;a028   ; donde empieza el bufer de puntos + DE
	ld a,(ix+001h)		;a029   ; una linea de la trama
	or (hl)			;a02c   ; una linea de la trama, junto con donde empieza el bufer de puntos
	ld (hl),a			;a02d   ; lo guarda en donde empieza el bufer de puntos
	add hl,de			;a02e   ; donde empieza el bufer de puntos + DE
	ld a,(ix+002h)		;a02f   ; una linea de la trama
	or (hl)			;a032   ; una linea de la trama, junto con donde empieza el bufer de puntos
	ld (hl),a			;a033   ; lo guarda en donde empieza el bufer de puntos
	add hl,de			;a034   ; donde empieza el bufer de puntos + DE
	ld a,(ix+003h)		;a035   ; una linea de la trama
	or (hl)			;a038   ; una linea de la trama, junto con donde empieza el bufer de puntos
	ld (hl),a			;a039   ; lo guarda en donde empieza el bufer de puntos
	ex af,af'			;a03a   ; recupera el A guardado
compone_el_cartel_7:
	pop hl			;a03b   ; HL otra vez, como en 0xA01E
	push hl			;a03c   ; guarda HL: hace falta para otra cosa (una linea de la trama)
	rlca			;a03d   ; A: gira a la izquierda
	jr nc,compone_el_cartel_8		;a03e   ; no: adelante, a 0xA059
	ex af,af'			;a040   ; guarda A en el otro juego: una linea de la trama
	ld a,(ix+004h)		;a041   ; una linea de la trama
	or (hl)			;a044   ; una linea de la trama, junto con .
	ld (hl),a			;a045   ; lo guarda donde apunta HL: una linea de la trama
	add hl,de			;a046   ; HL + DE
	ld a,(ix+005h)		;a047   ; una linea de la trama
	or (hl)			;a04a   ; una linea de la trama, junto con .
	ld (hl),a			;a04b   ; lo guarda donde apunta HL: una linea de la trama
	add hl,de			;a04c   ; HL + DE
	ld a,(ix+006h)		;a04d   ; una linea de la trama
	or (hl)			;a050   ; una linea de la trama, junto con .
	ld (hl),a			;a051   ; lo guarda donde apunta HL: una linea de la trama
	add hl,de			;a052   ; HL + DE
	ld a,(ix+007h)		;a053   ; una linea de la trama
	or (hl)			;a056   ; una linea de la trama, junto con .
	ld (hl),a			;a057   ; lo guarda donde apunta HL: una linea de la trama
	ex af,af'			;a058   ; recupera el A guardado
compone_el_cartel_8:
	pop hl			;a059   ; HL otra vez, como en 0xA03C
	inc hl			;a05a   ; HL al byte siguiente, para la proxima
	djnz compone_el_cartel_6		;a05b   ; repite desde 0xA01E, 4 vueltas: una linea de la trama
	pop de			;a05d   ; DE otra vez, como en 0xA018
	inc de			;a05e   ; DE al byte siguiente, para la proxima
	pop bc			;a05f   ; BC otra vez, como en 0xA016
	djnz compone_el_cartel_5		;a060   ; repite desde 0xA016, 5 vueltas: 4 vueltas
	ld bc,0003ch		;a062   ; 60: para sumarlo
	add hl,bc			;a065   ; HL + 60: para sumarlo
	pop bc			;a066   ; BC otra vez, como en 0xA013
	dec bc			;a067   ; BC, una vuelta menos
	ld a,b			;a068   ; queda algo en BC?
	or c			;a069   ; cero si los dos bytes de BC lo son
	jr nz,compone_el_cartel_4		;a06a   ; no: atras, a 0xA012: 5 vueltas
	call ensenia_los_puntos		;a06c   ; los tres tercios del bufer, a la VRAM
	pop af			;a06f   ; A y banderas otra vez, como en 0x9FFA
	dec a			;a070
	jp nz,compone_el_cartel_3		;a071   ; no: atras, a 0x9FFA
	ret			;a074   ; fin de compone_el_cartel
muere_el_jefe:		; Cuarenta imagenes, el cartel con sus tiros, la recompensa y la fase siguiente
	call sonido_de_la_fase		;a075   ; pone y quita el ruido de los jinetes, en las fases 1 y 3
	ld hl,072cfh		;a078   ; los enemigos
	ld de,072d0h		;a07b
	ld (hl),000h		;a07e   ; 0, en los enemigos
	ld bc,00053h		;a080   ; 83 bytes
	ldir		;a083   ; copia los enemigos
	ld hl,07243h		;a085   ; los disparos enemigos
	ld de,07244h		;a088
	ld (hl),000h		;a08b   ; 0, en los disparos enemigos
	ld bc,0008bh		;a08d   ; 139 bytes
	ldir		;a090   ; copia los disparos enemigos
	call esconde_los_sprites		;a092   ; todos a la linea 209
	call repone_el_fondo		;a095   ; deshace lo pintado, de lo ultimo a lo primero
	ld b,028h		;a098   ; 40 vueltas
muere_el_jefe_1:
	push bc			;a09a   ; guarda BC mientras llama a pinta_una_figura y pinta_la_balsa
	ld hl,(0fd69h)		;a09b   ; la X del jefe
	ld (0901ch),hl		;a09e   ; guarda la X de lo que se pinta
	ld hl,0f765h		;a0a1
	ld (0901fh),hl		;a0a4   ; guarda el dibujo que toca
	ld b,004h		;a0a7
	ld c,020h		;a0a9
	call pinta_una_figura		;a0ab   ; con mascara, en el bufer
	call pinta_la_balsa		;a0ae   ; solo en la fase 4
	call maneja_al_protagonista		;a0b1   ; moverse, disparar y sus balas
	call ensenia_los_puntos		;a0b4   ; los tres tercios del bufer, a la VRAM
	call ensenia_los_sprites		;a0b7   ; los 32 y sus dibujos, a la VRAM
	call repone_el_fondo		;a0ba   ; deshace lo pintado, de lo ultimo a lo primero
	pop bc			;a0bd   ; BC otra vez: todos a la linea 209
	djnz muere_el_jefe_1		;a0be   ; repite desde 0xA09A, 40 vueltas: la X del jefe
	call esconde_los_sprites		;a0c0   ; todos a la linea 209
	call limpia_el_bufer		;a0c3   ; dibujos a cero y colores a blanco sobre negro
	call compone_el_cartel		;a0c6   ; el del marcador y el grande, punto a punto
	call espera_larga		;a0c9   ; copia la memoria sobre si misma veinte veces
	call agujerea_el_cartel		;a0cc   ; cuatro tiros, cada uno en su sitio
	call cobra_la_recompensa		;a0cf   ; de cien en cien, del cartel al marcador
	call espera_larga		;a0d2   ; copia la memoria sobre si misma veinte veces
	call deshace_el_cartel		;a0d5   ; en ocho pasos de puntos
	ld a,(08cach)		;a0d8   ; la fase en que va
	inc a			;a0db   ; la fase en que va + 1
	ld (08cach),a		;a0dc   ; guarda la fase en que va
	call carga_la_fase		;a0df   ; pinta el aviso y lee de la cinta la fase que toca
	jp empieza_la_fase		;a0e2   ; vacia las listas y monta el primer trozo de decorado
cobra_la_recompensa:		; De cien en cien, del cartel al marcador
	ld a,001h		;a0e5
	ld de,08c08h		;a0e7   ; el sonido de cobrar la recompensa
	call pon_sonido		;a0ea   ; el sonido DE en la voz A, aunque pise a otro
	ld hl,048a0h		;a0ed
	ld (09029h),hl		;a0f0   ; guarda el juego de letras
cobra_la_recompensa_1:
	ld a,(0fd65h)		;a0f3   ; la recompensa del cartel
	dec a			;a0f6   ; la recompensa del cartel - 1
	daa			;a0f7
	ld (0fd65h),a		;a0f8   ; guarda la recompensa del cartel
	ld hl,01688h		;a0fb
	ld (0902bh),hl		;a0fe   ; guarda donde va la letra
	ld a,01fh		;a101   ; 0x1F, para el primer color
	ld (09024h),a		;a103   ; guarda el primer color
	ld hl,0fd65h		;a106   ; la recompensa del cartel
	ld b,002h		;a109
	call pinta_cifras_bcd		;a10b   ; B bytes, dos cifras cada uno
	ld a,001h		;a10e   ; 1, para los cientos de puntos que se suman
	ld (090a3h),a		;a110   ; guarda los cientos de puntos que se suman
	call suma_los_puntos		;a113   ; en BCD, y si se pasa el record lo cambia
	ld bc,003e8h		;a116
cobra_la_recompensa_2:
	dec bc			;a119   ; BC, una vuelta menos
	ld a,b			;a11a   ; queda algo en BC?
	or c			;a11b   ; cero si los dos bytes de BC lo son
	jr nz,cobra_la_recompensa_2		;a11c   ; no: atras, a 0xA119: la recompensa del cartel
	ld a,(0fd65h)		;a11e   ; la recompensa del cartel
	and a			;a121   ; es cero? (la recompensa del cartel)
	jp z,calla_las_tres_voces		;a122   ; si: apunta las tres a una partitura vacia
	jr cobra_la_recompensa_1		;a125   ; atras, a 0xA0F3: la recompensa del cartel
agujerea_el_cartel:		; Cuatro tiros, cada uno en su sitio
	ld b,003h		;a127
	ld c,010h		;a129
	ld hl,04d88h		;a12b
	ld (0901fh),hl		;a12e   ; guarda el dibujo que toca
	ld h,032h		;a131
	ld l,022h		;a133
	ld (0901ch),hl		;a135   ; guarda la X de lo que se pinta
	push bc			;a138   ; guarda BC mientras llama a pinta_una_figura y suena_el_tiro
	call pinta_una_figura		;a139   ; con mascara, en el bufer
	call suena_el_tiro		;a13c   ; ensenia el agujero y dispara
	ld bc,0000fh		;a13f
	call espera_BC		;a142   ; BC esperas de mil vueltas
	pop bc			;a145   ; BC otra vez: la X de lo que se pinta
	ld h,05ah		;a146
	ld l,072h		;a148
	ld (0901ch),hl		;a14a   ; guarda la X de lo que se pinta
	push bc			;a14d   ; guarda BC mientras llama a pinta_una_figura y suena_el_tiro
	call pinta_una_figura		;a14e   ; con mascara, en el bufer
	call suena_el_tiro		;a151   ; ensenia el agujero y dispara
	ld bc,0000fh		;a154
	call espera_BC		;a157   ; BC esperas de mil vueltas
	pop bc			;a15a   ; BC otra vez: la X de lo que se pinta
	ld h,0a0h		;a15b
	ld l,086h		;a15d
	ld (0901ch),hl		;a15f   ; guarda la X de lo que se pinta
	push bc			;a162   ; guarda BC mientras llama a pinta_una_figura y suena_el_tiro
	call pinta_una_figura		;a163   ; con mascara, en el bufer
	call suena_el_tiro		;a166   ; ensenia el agujero y dispara
	ld bc,0000fh		;a169
	call espera_BC		;a16c   ; BC esperas de mil vueltas
	pop bc			;a16f   ; BC otra vez: la X de lo que se pinta
	ld h,096h		;a170
	ld l,046h		;a172
	ld (0901ch),hl		;a174   ; guarda la X de lo que se pinta
	call pinta_una_figura		;a177   ; con mascara, en el bufer
	call suena_el_tiro		;a17a   ; ensenia el agujero y dispara
	ld bc,00032h		;a17d
	call espera_BC		;a180   ; BC esperas de mil vueltas
	jp repone_el_fondo		;a183   ; deshace lo pintado, de lo ultimo a lo primero
suena_el_tiro:		; Ensenia el agujero y dispara
	call ensenia_los_puntos		;a186   ; los tres tercios del bufer, a la VRAM
	xor a			;a189   ; A a cero, para el sonido DE en la voz A, si no esta tocando otro
	ld de,08bf5h		;a18a   ; el sonido de cada tiro en el cartel
	jp pon_efecto_si_libre		;a18d   ; el sonido DE en la voz A, si no esta tocando otro
espera_larga:		; Copia la memoria sobre si misma veinte veces
	ld a,014h		;a190
espera_larga_1:
	ld hl,00000h		;a192
	ld de,00000h		;a195
	ld bc,04000h		;a198   ; 16384 bytes
	ldir		;a19b   ; copia BC bytes de HL a DE
	dec a			;a19d
	jr nz,espera_larga_1		;a19e   ; no: atras, a 0xA192
	ret			;a1a0   ; fin de espera_larga
gira_la_figura_del_menu:		; Al mover la palanca o pulsar las teclas
	ld a,(09005h)		;a1a1   ; las teclas del mando
	bit 2,a		;a1a4   ; bit 2 de las teclas del mando?
	jr nz,gira_la_figura_del_menu_1		;a1a6   ; si: adelante, a 0xA1B1: cuantas lineas tiene el dibujo
	bit 1,a		;a1a8   ; bit 1 de las teclas del mando?
	jr nz,prepara_la_vuelta_5		;a1aa   ; si: adelante, a 0xA1FF
	bit 0,a		;a1ac   ; bit 0 de las teclas del mando?
	jr nz,gira_la_figura_del_menu_1		;a1ae   ; si: adelante, a 0xA1B1: cuantas lineas tiene el dibujo
	ret			;a1b0   ; fin de gira_la_figura_del_menu
gira_la_figura_del_menu_1:
	ld hl,00950h		;a1b1
	ld a,007h		;a1b4   ; 7, para cuantas lineas tiene el dibujo
prepara_la_vuelta:		; Que dibujo y de cuantas lineas
	ld (09007h),a		;a1b6   ; guarda cuantas lineas tiene el dibujo
	call lee_el_dibujo_de_la_pantalla		;a1b9   ; de la VRAM a la memoria, por columnas
	ld b,007h		;a1bc   ; 7 vueltas
prepara_la_vuelta_1:
	push bc			;a1be   ; guarda BC mientras llama a compone_un_paso y pinta_un_dibujo
	ld ix,0a26dh		;a1bf   ; que columna va en cada sitio, doce pasos
prepara_la_vuelta_2:
	ld a,(ix+000h)		;a1c3   ; la columna que toca
	cp 0ffh		;a1c6   ; es 0xFF? (la columna que toca)
	jr z,prepara_la_vuelta_4		;a1c8   ; si: adelante, a 0xA1E7: la espera de cada paso
	push hl			;a1ca   ; guarda HL mientras llama a compone_un_paso
	call compone_un_paso		;a1cb   ; coloca ocho columnas
	pop hl			;a1ce   ; HL otra vez: cuantas lineas tiene el dibujo
	push hl			;a1cf   ; guarda HL mientras llama a pinta_un_dibujo
	ld de,06460h		;a1d0
	ld a,(09007h)		;a1d3   ; cuantas lineas tiene el dibujo
	ld c,a			;a1d6   ; cuantas lineas tiene el dibujo, a C
	ld b,008h		;a1d7   ; 8 vueltas
	call pinta_un_dibujo		;a1d9   ; B columnas y C lineas de DE, en la direccion HL de la VRAM
	pop hl			;a1dc   ; HL otra vez, como en 0xA1CF
	ld bc,00001h		;a1dd
prepara_la_vuelta_3:
	dec bc			;a1e0   ; BC, una vuelta menos
	ld a,b			;a1e1   ; queda algo en BC?
	or c			;a1e2   ; cero si los dos bytes de BC lo son
	jr nz,prepara_la_vuelta_3		;a1e3   ; no: atras, a 0xA1E0
	jr prepara_la_vuelta_2		;a1e5   ; atras, a 0xA1C3: la columna que toca
prepara_la_vuelta_4:
	push hl			;a1e7   ; guarda HL: hace falta para otra cosa (la espera de cada paso)
	ld hl,(0a1deh)		;a1e8   ; la espera de cada paso
	ld bc,003e8h		;a1eb   ; 1000: para sumarlo
	add hl,bc			;a1ee   ; la espera de cada paso + 1000: para sumarlo
	ld (0a1deh),hl		;a1ef   ; guarda la espera de cada paso
	pop hl			;a1f2   ; HL otra vez: la espera de cada paso
	pop bc			;a1f3   ; BC otra vez: la espera de cada paso
	djnz prepara_la_vuelta_1		;a1f4   ; repite desde 0xA1BE, 7 vueltas: que columna va en cada sitio, doce pasos
	ld hl,00001h		;a1f6
	ld (0a1deh),hl		;a1f9   ; guarda la espera de cada paso
	jp mueve_la_figura_del_menu		;a1fc   ; se levanta, hace su gesto y baja
prepara_la_vuelta_5:
	ld hl,00960h		;a1ff
	ld a,008h		;a202
	jr prepara_la_vuelta		;a204   ; que dibujo y de cuantas lineas
lee_el_dibujo_de_la_pantalla:		; De la VRAM a la memoria, por columnas
	ld de,063b0h		;a206
	ld c,008h		;a209
lee_el_dibujo_de_la_pantalla_1:
	push hl			;a20b   ; guarda HL mientras llama a apunta_para_leer
	ld a,(09007h)		;a20c   ; cuantas lineas tiene el dibujo
	ld b,a			;a20f   ; cuantas lineas tiene el dibujo, a B
lee_el_dibujo_de_la_pantalla_2:
	call apunta_para_leer		;a210   ; HL, la direccion de la VRAM
	in a,(098h)		;a213   ; a la VRAM
	ld (de),a			;a215   ; lo guarda donde apunta DE: a la VRAM
	ei			;a216   ; vuelven las interrupciones, y con ellas la musica
	inc de			;a217   ; DE al byte siguiente, para la proxima
	ld a,l			;a218
	add a,040h		;a219   ; A + 0x40
	ld l,a			;a21b
	ld a,h			;a21c
	adc a,000h		;a21d   ; A + 0, con el acarreo
	ld h,a			;a21f
	djnz lee_el_dibujo_de_la_pantalla_2		;a220   ; repite desde 0xA210, B vueltas: HL, la direccion de la VRAM
	pop hl			;a222   ; HL otra vez, como en 0xA20B
	inc l			;a223
	dec c			;a224
	jr nz,lee_el_dibujo_de_la_pantalla_1		;a225   ; no: atras, a 0xA20B: cuantas lineas tiene el dibujo
	ld a,l			;a227
	sub 008h		;a228   ; A - 8
	ld l,a			;a22a
	ret			;a22b   ; fin de lee_el_dibujo_de_la_pantalla
compone_un_paso:		; Coloca ocho columnas
	ld de,06460h		;a22c
	ld b,008h		;a22f   ; 8 vueltas
compone_un_paso_1:
	push bc			;a231   ; guarda BC: el bucle lo gasta
	ld a,(ix+000h)		;a232   ; la columna que toca
	and a			;a235   ; es cero? (la columna que toca)
	jr nz,compone_un_paso_2		;a236   ; no: adelante, a 0xA24C: cuantas lineas tiene el dibujo
	push de			;a238   ; DE pasa a HL
	pop hl			;a239   ; y ya esta en HL
	inc de			;a23a   ; DE al byte siguiente, para la proxima
	ld a,(09007h)		;a23b   ; cuantas lineas tiene el dibujo
	dec a			;a23e   ; cuantas lineas tiene el dibujo - 1
	ld c,a			;a23f   ; cuantas lineas tiene el dibujo, a C
	ld b,000h		;a240   ; 256 vueltas
	ld (hl),000h		;a242
	ldir		;a244   ; copia BC bytes de HL a DE
	inc ix		;a246   ; IX al byte siguiente
	pop bc			;a248   ; BC otra vez, como en 0xA231
	djnz compone_un_paso_1		;a249   ; repite desde 0xA231, 8 vueltas: la columna que toca
	ret			;a24b   ; fin de compone_un_paso
compone_un_paso_2:
	ld c,a			;a24c
	ld a,(09007h)		;a24d   ; cuantas lineas tiene el dibujo
	ld b,a			;a250   ; cuantas lineas tiene el dibujo, a B
	xor a			;a251   ; A a cero, y sin acarreo
compone_un_paso_3:
	dec c			;a252
	jr z,compone_un_paso_4		;a253   ; si: adelante, a 0xA258: cuantas lineas tiene el dibujo
	add a,b			;a255   ; A + cuantas lineas tiene el dibujo
	jr compone_un_paso_3		;a256   ; atras, a 0xA252
compone_un_paso_4:
	ld c,a			;a258
	ld b,000h		;a259   ; B a cero: solo cuenta C
	ld hl,063b0h		;a25b   ; 0x63B0: a lo que se suma
	add hl,bc			;a25e   ; 0x63B0: a lo que se suma + BC
	ld a,(09007h)		;a25f   ; cuantas lineas tiene el dibujo
	ld c,a			;a262   ; cuantas lineas tiene el dibujo, a C
	ld b,000h		;a263   ; 256 vueltas
	ldir		;a265   ; copia BC bytes de HL a DE
	inc ix		;a267   ; IX al byte siguiente
	pop bc			;a269   ; saca BC, que se guardo antes de llegar aqui
	djnz compone_un_paso_1		;a26a   ; repite desde 0xA231, 8 vueltas: la columna que toca
	ret			;a26c   ; fin de compone_un_paso

; ----------------------------------------------------------------------
; DATOS columnas_de_la_vuelta: Que columna va en cada sitio, doce pasos
;   0xa26d..0xa2de  (113 bytes)
DATA_columnas_de_la_vuelta:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,000h,001h,002h,003h,006h,007h,008h,000h	; a26d  ................
	defb 000h,000h,001h,002h,007h,008h,000h,000h,000h,000h,000h,001h,008h,000h,000h,000h	; a27d  ................
	defb 000h,000h,000h,008h,001h,000h,000h,000h,000h,000h,008h,007h,002h,001h,000h,000h	; a28d  ................
	defb 008h,007h,006h,005h,004h,003h,002h,001h,008h,007h,006h,005h,004h,003h,002h,001h	; a29d  ................
	defb 000h,000h,008h,007h,002h,001h,000h,000h,000h,000h,000h,008h,001h,000h,000h,000h	; a2ad  ................
	defb 000h,000h,000h,001h,008h,000h,000h,000h,000h,000h,001h,002h,007h,008h,000h,000h	; a2bd  ................
	defb 000h,001h,002h,003h,006h,007h,008h,000h,001h,002h,003h,004h,005h,006h,007h,008h	; a2cd  ................
	defb 0ffh	; a2dd

; ======================================================================
; CODIGO 0xa2de..0xa375  (151 bytes)
; ======================================================================


pinta_dibujo_y_color:		; Primero los puntos y luego los colores, que van detras
	push hl			;a2de   ; guarda HL: el bucle lo gasta
	push de			;a2df   ; guarda DE: el bucle lo gasta
	push bc			;a2e0   ; guarda BC: el bucle lo gasta
	ld e,c			;a2e1
	ld d,000h		;a2e2   ; D a cero: solo cuenta E
	ld l,d			;a2e4   ; D a cero: solo cuenta E, a L
	ld h,d			;a2e5   ; D a cero: solo cuenta E, a H
pinta_dibujo_y_color_1:
	add hl,de			;a2e6   ; HL + DE
	djnz pinta_dibujo_y_color_1		;a2e7   ; repite desde 0xA2E6, B vueltas
	pop bc			;a2e9   ; BC otra vez: donde estan los colores del dibujo
	pop de			;a2ea   ; DE otra vez: donde estan los colores del dibujo
	add hl,de			;a2eb   ; HL + DE
	ld (09008h),hl		;a2ec   ; guarda donde estan los colores del dibujo
	pop hl			;a2ef   ; HL otra vez: B columnas y C lineas de DE
	push hl			;a2f0   ; guarda HL mientras llama a pinta_un_dibujo
	push bc			;a2f1   ; guarda BC mientras llama a pinta_un_dibujo
	call pinta_un_dibujo		;a2f2   ; B columnas y C lineas de DE, en la direccion HL de la VRAM
	pop bc			;a2f5   ; BC otra vez: donde estan los colores del dibujo
	pop hl			;a2f6   ; HL otra vez: donde estan los colores del dibujo
	ld de,(09008h)		;a2f7   ; donde estan los colores del dibujo
	set 5,h		;a2fb   ; pone el bit 5 de H
pinta_un_dibujo:		; B columnas y C lineas de DE, en la direccion HL de la VRAM
	ld a,c			;a2fd
	ld (09007h),a		;a2fe   ; guarda cuantas lineas tiene el dibujo
pinta_un_dibujo_1:
	call apunta_para_escribir		;a301   ; HL, la direccion de la VRAM
	push bc			;a304   ; guarda BC mientras llama a linea_siguiente_en_la_vram
	push de			;a305   ; guarda DE mientras llama a linea_siguiente_en_la_vram
	push hl			;a306   ; guarda HL mientras llama a linea_siguiente_en_la_vram
pinta_un_dibujo_2:
	ld a,(de)			;a307   ; lee el byte que toca: a la VRAM
	out (098h),a		;a308   ; a la VRAM
	ld a,(09007h)		;a30a   ; cuantas lineas tiene el dibujo
	add a,e			;a30d   ; cuantas lineas tiene el dibujo + E
	ld e,a			;a30e
	ld a,d			;a30f
	adc a,000h		;a310   ; A + 0, con el acarreo
	ld d,a			;a312
	call linea_siguiente_en_la_vram		;a313   ; al acabar una casilla pasa a la de debajo
	djnz pinta_un_dibujo_2		;a316   ; repite desde 0xA307, B vueltas: a la VRAM
	ei			;a318   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;a319   ; HL otra vez, como en 0xA306
	ld de,00040h		;a31a   ; 64: para sumarlo
	add hl,de			;a31d   ; HL + 64: para sumarlo
	pop de			;a31e   ; DE otra vez, como en 0xA305
	inc de			;a31f   ; DE al byte siguiente, para la proxima
	pop bc			;a320   ; BC otra vez, como en 0xA304
	dec c			;a321
	jr nz,pinta_un_dibujo_1		;a322   ; no: atras, a 0xA301: HL, la direccion de la VRAM
	ret			;a324   ; fin de pinta_un_dibujo
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de debajo
	inc hl			;a325   ; HL al byte siguiente, para la proxima
	ld a,l			;a326
	and 03fh		;a327   ; A: solo los bits de 0x3F
	ret nz			;a329   ; sale de linea_siguiente_en_la_vram si no es cero
	dec hl			;a32a   ; HL, al byte de antes
	ld a,l			;a32b
	and 0c0h		;a32c   ; A: solo los bits de 0xC0
	ld l,a			;a32e
	out (099h),a		;a32f   ; al VDP
	ld a,h			;a331
	add a,008h		;a332   ; A + 8
	ld h,a			;a334
	or 040h		;a335   ; bit 6: es para escribir
	out (099h),a		;a337   ; al VDP
	ret			;a339   ; fin de linea_siguiente_en_la_vram
rellena_un_rectangulo:		; D bytes por C filas con el valor E
	push hl			;a33a   ; guarda HL mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	call apunta_para_escribir		;a33b   ; HL, la direccion de la VRAM
	ld b,d			;a33e
rellena_un_rectangulo_1:
	ld a,e			;a33f
	out (098h),a		;a340   ; a la VRAM
	call linea_siguiente_en_la_vram		;a342   ; al acabar una casilla pasa a la de debajo
	djnz rellena_un_rectangulo_1		;a345   ; repite desde 0xA33F, B vueltas: a la VRAM
	pop hl			;a347   ; HL otra vez, como en 0xA33A
	ld a,l			;a348
	add a,040h		;a349   ; A + 0x40
	ld l,a			;a34b
	ld a,h			;a34c
	adc a,000h		;a34d   ; A + 0, con el acarreo
	ld h,a			;a34f
	dec c			;a350
	jr nz,rellena_un_rectangulo		;a351   ; no: D bytes por C filas con el valor E
	ei			;a353   ; vuelven las interrupciones, y con ellas la musica
	ret			;a354   ; fin de rellena_un_rectangulo
colorea_el_menu:		; Los nueve rectangulos de la tabla
	ld ix,0a375h		;a355   ; color y sitio de los nueve
	ld b,009h		;a359   ; 9 vueltas
colorea_el_menu_1:
	push bc			;a35b   ; guarda BC mientras llama a rellena_un_rectangulo
	ld e,(ix+000h)		;a35c   ; el color del rectangulo
	ld l,(ix+001h)		;a35f   ; donde va
	ld h,(ix+002h)		;a362   ; donde va, byte alto
	ld d,008h		;a365
	ld c,016h		;a367
	call rellena_un_rectangulo		;a369   ; D bytes por C filas con el valor E
	ld bc,00003h		;a36c   ; 3: para sumarlo
	add ix,bc		;a36f   ; IX, 3 mas: a lo que sigue
	pop bc			;a371   ; BC otra vez, como en 0xA35B
	djnz colorea_el_menu_1		;a372   ; repite desde 0xA35B, 9 vueltas: el color del rectangulo
	ret			;a374   ; fin de colorea_el_menu

; ----------------------------------------------------------------------
; DATOS rectangulos_del_menu: Color y sitio de los nueve
;   0xa375..0xa390  (27 bytes)
DATA_rectangulos_del_menu:
	defb 091h,098h,020h,091h,0b8h,020h,071h,068h,023h,071h,048h,02bh,071h,058h,02bh,091h	; a375  .. .. qh#qH+qX+.
	defb 0a8h,028h,071h,078h,02bh,091h,088h,030h,071h,058h,033h	; a385  .(qx+..0qX3

; ======================================================================
; CODIGO 0xa390..0xa46b  (219 bytes)
; ======================================================================


monta_el_decorado:		; Las seis primeras filas de losetas, en el bufer
	ld c,006h		;a390
	ld hl,(0900ah)		;a392   ; por donde va el mapa
	ld de,05280h		;a395
	exx			;a398   ; cambia al otro juego de registros: 5 vueltas
	ld de,061d0h		;a399
	exx			;a39c   ; vuelve a los de antes: 5 vueltas
una_fila_de_losetas:		; Cinco de 32 por 32
	ld b,005h		;a39d   ; 5 vueltas
una_loseta:		; Dibujo y colores
	push bc			;a39f   ; guarda BC mientras llama a dibujo_de_la_loseta_A y colores_de_la_loseta
	ld a,(hl)			;a3a0   ; lee el byte que toca
	ex af,af'			;a3a1   ; guarda A en el otro juego
	ld a,(hl)			;a3a2   ; lee el byte que toca
	ex af,af'			;a3a3   ; recupera el A guardado
	inc hl			;a3a4   ; HL al byte siguiente, que es el que toca
	push af			;a3a5   ; guarda A y banderas: hace falta para otra cosa (los colores de este trozo del mapa)
	ld a,(hl)			;a3a6   ; lee el byte que toca: los colores de este trozo del mapa
	ld (0a46bh),a		;a3a7   ; guarda los colores de este trozo del mapa
	pop af			;a3aa   ; A y banderas otra vez: HL = 0xBA34 mas 128 por A
	inc hl			;a3ab   ; HL al byte siguiente, para la proxima
	push hl			;a3ac   ; guarda HL mientras llama a dibujo_de_la_loseta_A y colores_de_la_loseta
	push de			;a3ad   ; guarda DE mientras llama a dibujo_de_la_loseta_A
	call dibujo_de_la_loseta_A		;a3ae   ; HL = 0xBA34 mas 128 por A
	pop de			;a3b1   ; DE otra vez: 4 vueltas
	ld c,020h		;a3b2
una_loseta_1:
	ld b,004h		;a3b4   ; 4 vueltas
una_loseta_2:
	ld a,(hl)			;a3b6   ; lee el byte que toca
	ld (de),a			;a3b7   ; lo guarda donde apunta DE
	inc hl			;a3b8   ; HL al byte siguiente, para la proxima
	inc de			;a3b9   ; DE al byte siguiente, para la proxima
	djnz una_loseta_2		;a3ba   ; repite desde 0xA3B6, 4 vueltas
	push hl			;a3bc   ; guarda HL: hace falta para otra cosa
	ld hl,00010h		;a3bd   ; 0x0010: a lo que se suma
	add hl,de			;a3c0   ; 0x0010: a lo que se suma + DE
	ex de,hl			;a3c1   ; HL pasa a DE, y al reves
	pop hl			;a3c2   ; HL otra vez, como en 0xA3BC
	dec c			;a3c3
	jr nz,una_loseta_1		;a3c4   ; no: atras, a 0xA3B4: 4 vueltas
	ld hl,0fd84h		;a3c6   ; 0xFD84: a lo que se suma
	add hl,de			;a3c9   ; 0xFD84: a lo que se suma + 0x0010: a lo que se suma
	ex de,hl			;a3ca   ; HL pasa a DE, y al reves
	call colores_de_la_loseta		;a3cb   ; cuatro por cuatro casillas
	pop hl			;a3ce   ; HL otra vez, como en 0xA3AC
	pop bc			;a3cf   ; BC otra vez, como en 0xA39F
	dec b			;a3d0
	jp nz,una_loseta		;a3d1   ; no: dibujo y colores
	push hl			;a3d4   ; guarda HL: hace falta para otra cosa
	ld hl,0026ch		;a3d5   ; 0x026C: a lo que se suma
	add hl,de			;a3d8   ; 0x026C: a lo que se suma + DE
	ex de,hl			;a3d9   ; HL pasa a DE, y al reves
	pop hl			;a3da   ; HL otra vez, como en 0xA3D4
	exx			;a3db   ; cambia al otro juego de registros
	ld hl,0003ch		;a3dc   ; 0x003C: a lo que se suma
	add hl,de			;a3df   ; 0x003C: a lo que se suma + 0x026C: a lo que se suma
	ex de,hl			;a3e0   ; HL pasa a DE, y al reves
	exx			;a3e1   ; vuelve a los de antes: linea del decorado, de 0 a 7
	dec c			;a3e2
	jp nz,una_fila_de_losetas		;a3e3   ; no: cinco de 32 por 32
	xor a			;a3e6   ; A a cero, para linea del decorado, de 0 a 7
	ld (09012h),a		;a3e7   ; guarda linea del decorado, de 0 a 7
	jp fila_siguiente_del_mapa		;a3ea   ; prepara de donde leer las cinco losetas que entran
colores_de_la_loseta:		; Cuatro por cuatro casillas
	ex af,af'			;a3ed   ; guarda A en el otro juego: HL = 0xDA34 mas 16 por A
	exx			;a3ee   ; cambia al otro juego de registros: HL = 0xDA34 mas 16 por A
	push de			;a3ef   ; guarda DE mientras llama a colores_de_la_loseta_A
	call colores_de_la_loseta_A		;a3f0   ; HL = 0xDA34 mas 16 por A
	pop de			;a3f3   ; DE otra vez: 4 vueltas
	ld c,004h		;a3f4
colores_de_la_loseta_1:
	ld b,004h		;a3f6   ; 4 vueltas
colores_de_la_loseta_2:
	push bc			;a3f8   ; guarda BC mientras llama a convierte_el_color
	call convierte_el_color		;a3f9   ; tinta y papel del Spectrum, con su brillo, a un byte del MSX
	pop bc			;a3fc   ; BC otra vez, como en 0xA3F8
	inc hl			;a3fd   ; HL al byte siguiente, para la proxima
	inc de			;a3fe   ; DE al byte siguiente, para la proxima
	djnz colores_de_la_loseta_2		;a3ff   ; repite desde 0xA3F8, 4 vueltas: tinta y papel del Spectrum
	push hl			;a401   ; guarda HL: hace falta para otra cosa
	ld hl,00010h		;a402   ; 0x0010: a lo que se suma
	add hl,de			;a405   ; 0x0010: a lo que se suma + DE
	ex de,hl			;a406   ; HL pasa a DE, y al reves
	pop hl			;a407   ; HL otra vez, como en 0xA401
	dec c			;a408
	jr nz,colores_de_la_loseta_1		;a409   ; no: atras, a 0xA3F6: 4 vueltas
	ld hl,0ffb4h		;a40b   ; 0xFFB4: a lo que se suma
	add hl,de			;a40e   ; 0xFFB4: a lo que se suma + 0x0010: a lo que se suma
	ex de,hl			;a40f   ; HL pasa a DE, y al reves
	exx			;a410   ; vuelve a los de antes
	ex af,af'			;a411   ; recupera el A guardado
	ret			;a412   ; fin de colores_de_la_loseta
convierte_el_color:		; Tinta y papel del Spectrum, con su brillo, a un byte del MSX
	ld a,(hl)			;a413   ; lee el byte que toca
	and 007h		;a414   ; A: solo los bits de 7
	ld c,a			;a416
	ld b,07eh		;a417
	bit 6,(hl)		;a419   ; bit 6 de lo que hay en HL?
	jr z,convierte_el_color_1		;a41b   ; no: adelante, a 0xA41F: a los cuatro bits de arriba, uno a uno
	set 3,c		;a41d   ; pone el bit 3 de C
convierte_el_color_1:
	ld a,000h		;a41f
	add a,c			;a421
	ld c,a			;a422
	ld a,(bc)			;a423
	sla a		;a424   ; a los cuatro bits de arriba, uno a uno
	sla a		;a426   ; A: x 2
	sla a		;a428   ; A: x 2
	sla a		;a42a   ; A: x 2
	push af			;a42c   ; guarda A y banderas: se saca mas adelante, en otra parte
	ld a,(hl)			;a42d   ; lee el byte que toca
	and 018h		;a42e   ; A: solo los bits de 0x18
	bit 5,(hl)		;a430   ; bit 5 de lo que hay en HL?
	jr z,convierte_el_color_2		;a432   ; no: adelante, a 0xA439: los colores de este trozo del mapa
	rrca			;a434   ; A: gira a la derecha
	rrca			;a435   ; A: gira a la derecha
	rrca			;a436   ; A: gira a la derecha
	jr convierte_el_color_3		;a437   ; adelante, a 0xA440
convierte_el_color_2:
	cp 008h		;a439   ; 8?
	jr nz,colores_del_mapa		;a43b   ; no: tres colores del Spectrum se cambian por los que diga el mapa
	ld a,(0a46bh)		;a43d   ; los colores de este trozo del mapa
convierte_el_color_3:
	and 007h		;a440   ; los colores de este trozo del mapa: solo los bits de 7
	ld c,a			;a442   ; los colores de este trozo del mapa, a C
	ld b,07eh		;a443
	bit 6,(hl)		;a445   ; bit 6 de lo que hay en HL?
	jr z,convierte_el_color_4		;a447   ; no: adelante, a 0xA44B
	set 3,c		;a449   ; pone el bit 3 de los colores de este trozo del mapa
convierte_el_color_4:
	ld a,000h		;a44b
	add a,c			;a44d   ; A + los colores de este trozo del mapa
	ld c,a			;a44e
	ld a,(bc)			;a44f
	jr colores_del_mapa_2		;a450   ; adelante, a 0xA467
colores_del_mapa:		; Tres colores del Spectrum se cambian por los que diga el mapa
	cp 010h		;a452   ; 0x10?
	jr nz,colores_del_mapa_1		;a454   ; no: adelante, a 0xA45E: los colores de este trozo del mapa
	ld a,(0a46bh)		;a456   ; los colores de este trozo del mapa
	rra			;a459   ; los colores de este trozo del mapa: a la derecha: el bit 0 sale al acarreo
	rra			;a45a   ; los colores de este trozo del mapa: a la derecha: el bit 0 sale al acarreo
	rra			;a45b   ; los colores de este trozo del mapa: a la derecha: el bit 0 sale al acarreo
	jr convierte_el_color_3		;a45c   ; atras, a 0xA440
colores_del_mapa_1:
	ld a,(0a46bh)		;a45e   ; los colores de este trozo del mapa
	scf			;a461   ; acarreo: colores_del_mapa dice que no
	rla			;a462   ; los colores de este trozo del mapa: a la izquierda, con el acarreo
	rla			;a463   ; los colores de este trozo del mapa: a la izquierda, con el acarreo
	rla			;a464   ; los colores de este trozo del mapa: a la izquierda, con el acarreo
	jr convierte_el_color_3		;a465   ; atras, a 0xA440
colores_del_mapa_2:
	pop bc			;a467   ; saca BC, que se guardo antes de llegar aqui
	or b			;a468
	ld (de),a			;a469   ; lo guarda donde apunta DE
	ret			;a46a   ; fin de colores_del_mapa

; ----------------------------------------------------------------------
; DATOS colores_de_este_trozo: Lo que cambia los colores de las losetas en
;   esta parte del mapa
;   0xa46b..0xa46c  (1 bytes)
DATA_colores_de_este_trozo:
	defb 000h	; a46b

; ======================================================================
; CODIGO 0xa46c..0xa9d0  (1380 bytes)
; ======================================================================


colores_de_la_loseta_A:		; HL = 0xDA34 mas 16 por A
	ld hl,0da34h		;a46c
	ld de,00010h		;a46f
	jr cuenta_losetas		;a472   ; suma DE tantas veces como diga A
dibujo_de_la_loseta_A:		; HL = 0xBA34 mas 128 por A
	ld hl,0ba34h		;a474   ; 0xBA34: a lo que se suma
	ld de,00080h		;a477   ; 128: para sumarlo
cuenta_losetas:		; Suma DE tantas veces como diga A
	inc a			;a47a
cuenta_losetas_1:
	dec a			;a47b
	ret z			;a47c   ; sale de cuenta_losetas si es cero
	add hl,de			;a47d   ; HL + DE
	jr cuenta_losetas_1		;a47e   ; atras, a 0xA47B
avanza_el_decorado:		; Una linea hacia abajo, y cada ocho tambien los colores
	ld a,(09012h)		;a480   ; linea del decorado, de 0 a 7
	inc a			;a483   ; linea del decorado, de 0 a 7 + 1
	and 007h		;a484   ; linea del decorado, de 0 a 7: solo los bits de 7
	ld (09012h),a		;a486   ; guarda linea del decorado, de 0 a 7
	jr nz,entra_una_linea_de_puntos		;a489   ; no: por arriba, cinco losetas
	ld de,(0900eh)		;a48b   ; donde empieza el bufer de colores
	dec de			;a48f   ; DE, al byte de antes de donde empieza el bufer de colores
	ld ix,0906eh		;a490   ; de donde leer cada loseta que entra
	ld c,005h		;a494
avanza_el_decorado_1:
	ld l,(ix+002h)		;a496   ; los colores de la loseta
	ld h,(ix+003h)		;a499   ; los colores, byte alto
	ld a,(ix+004h)		;a49c   ; los colores del mapa
	ld (0a46bh),a		;a49f   ; guarda los colores de este trozo del mapa
	ld b,004h		;a4a2   ; 4 vueltas
avanza_el_decorado_2:
	push bc			;a4a4   ; guarda BC mientras llama a convierte_el_color
	call convierte_el_color		;a4a5   ; tinta y papel del Spectrum, con su brillo, a un byte del MSX
	pop bc			;a4a8   ; BC otra vez: los colores de la loseta
	dec de			;a4a9   ; DE, al byte de antes
	dec hl			;a4aa   ; HL, al byte de antes
	djnz avanza_el_decorado_2		;a4ab   ; repite desde 0xA4A4, 4 vueltas: tinta y papel del Spectrum
	ld (ix+002h),l		;a4ad   ; guarda los colores de la loseta
	ld (ix+003h),h		;a4b0   ; guarda los colores, byte alto
	ex de,hl			;a4b3   ; HL pasa a DE: los colores, byte alto
	ld de,00005h		;a4b4   ; 5: para sumarlo
	add ix,de		;a4b7   ; IX, 5 mas: a lo que sigue
	ex de,hl			;a4b9   ; HL pasa a DE, y al reves
	dec c			;a4ba
	jr nz,avanza_el_decorado_1		;a4bb   ; no: atras, a 0xA496: los colores de la loseta
	inc de			;a4bd   ; DE al byte siguiente, para la proxima
	ld (0900eh),de		;a4be   ; guarda donde empieza el bufer de colores
entra_una_linea_de_puntos:		; Por arriba, cinco losetas
	ld de,(0900ch)		;a4c2   ; donde empieza el bufer de puntos
	dec de			;a4c6   ; DE, al byte de antes de donde empieza el bufer de puntos
	ld ix,0906eh		;a4c7   ; de donde leer cada loseta que entra
	ld b,005h		;a4cb   ; 5 vueltas
entra_una_linea_de_puntos_1:
	push bc			;a4cd   ; guarda BC: hace falta para otra cosa (la linea de la loseta)
	ld l,(ix+000h)		;a4ce   ; la linea de la loseta
	ld h,(ix+001h)		;a4d1   ; la linea, byte alto
	ld bc,00004h		;a4d4   ; 4 bytes
	lddr		;a4d7
	ld (ix+000h),l		;a4d9   ; guarda la linea de la loseta
	ld (ix+001h),h		;a4dc   ; guarda la linea, byte alto
	ex de,hl			;a4df   ; HL pasa a DE: la linea, byte alto
	ld de,00005h		;a4e0   ; 5: para sumarlo
	add ix,de		;a4e3   ; IX, 5 mas: a lo que sigue
	ex de,hl			;a4e5   ; HL pasa a DE, y al reves
	pop bc			;a4e6   ; BC otra vez: donde empieza el bufer de puntos
	djnz entra_una_linea_de_puntos_1		;a4e7   ; repite desde 0xA4CD, 5 vueltas: la linea de la loseta
	inc de			;a4e9   ; DE al byte siguiente, para la proxima
	ld (0900ch),de		;a4ea   ; guarda donde empieza el bufer de puntos
	ld hl,05000h		;a4ee
	ld de,(0900ch)		;a4f1   ; donde empieza el bufer de puntos
	and a			;a4f5   ; quita el acarreo antes de restar
	sbc hl,de		;a4f6   ; HL - donde empieza el bufer de puntos
	jr z,rebobina_el_bufer		;a4f8   ; si: ha llegado al principio
	ld bc,00001h		;a4fa
entra_una_linea_de_puntos_2:
	dec bc			;a4fd   ; BC, una vuelta menos
	ld a,b			;a4fe   ; queda algo en BC?
	or c			;a4ff   ; cero si los dos bytes de BC lo son
	jr nz,entra_una_linea_de_puntos_2		;a500   ; no: atras, a 0xA4FD
	ret			;a502   ; fin de entra_una_linea_de_puntos
rebobina_el_bufer:		; Ha llegado al principio: lo copia al final, a golpe de ldd
	ld hl,05effh		;a503
	ld de,0617fh		;a506
	ld bc,00f00h		;a509
rebobina_el_bufer_1:
	ldd		;a50c   ; 48 bytes seguidos, sin gastar en cuentas: ldd es bastante mas rapido que lddr
	ldd		;a50e
	ldd		;a510
	ldd		;a512
	ldd		;a514
	ldd		;a516
	ldd		;a518
	ldd		;a51a
	ldd		;a51c   ; ocho van
	ldd		;a51e
	ldd		;a520
	ldd		;a522
	ldd		;a524
	ldd		;a526
	ldd		;a528
	ldd		;a52a
	ldd		;a52c   ; dieciseis van
	ldd		;a52e
	ldd		;a530
	ldd		;a532
	ldd		;a534
	ldd		;a536
	ldd		;a538
	ldd		;a53a
	ldd		;a53c   ; veinticuatro van
	ldd		;a53e
	ldd		;a540
	ldd		;a542
	ldd		;a544
	ldd		;a546
	ldd		;a548
	ldd		;a54a
	ldd		;a54c   ; treinta y dos van
	ldd		;a54e
	ldd		;a550
	ldd		;a552
	ldd		;a554
	ldd		;a556
	ldd		;a558
	ldd		;a55a
	ldd		;a55c   ; cuarenta van
	ldd		;a55e
	ldd		;a560
	ldd		;a562
	ldd		;a564
	ldd		;a566
	ldd		;a568
	ldd		;a56a   ; el ultimo de los 48
	jp pe,rebobina_el_bufer_1		;a56c   ; mientras BC no llegue a cero: ldd lo dice en la bandera de paridad
	ld bc,001e0h		;a56f
	ld hl,0635fh		;a572
	ld de,063afh		;a575
rebobina_el_bufer_2:
	ldd		;a578   ; diez colores seguidos, de la misma forma
	ldd		;a57a
	ldd		;a57c
	ldd		;a57e
	ldd		;a580
	ldd		;a582
	ldd		;a584
	ldd		;a586
	ldd		;a588
	ldd		;a58a
	jp pe,rebobina_el_bufer_2		;a58c   ; lo mismo, con los colores
fila_siguiente_del_mapa:		; Prepara de donde leer las cinco losetas que entran
	ld hl,05280h		;a58f
	ld (0900ch),hl		;a592   ; guarda donde empieza el bufer de puntos
	ld hl,061d0h		;a595
	ld (0900eh),hl		;a598   ; guarda donde empieza el bufer de colores
	ld de,(0900ah)		;a59b   ; por donde va el mapa
	dec de			;a59f   ; DE, al byte de antes de por donde va el mapa
	ld b,005h		;a5a0   ; 5 vueltas
	ld hl,0906eh		;a5a2   ; de donde leer cada loseta que entra
fila_siguiente_del_mapa_1:
	ex af,af'			;a5a5   ; guarda A en el otro juego
	ld a,(de)			;a5a6   ; lee por donde va el mapa
	ex af,af'			;a5a7   ; recupera el A guardado
	dec de			;a5a8   ; DE, al byte de antes de por donde va el mapa
	ld a,(de)			;a5a9   ; lee por donde va el mapa
	dec de			;a5aa   ; DE, al byte de antes de por donde va el mapa
	push de			;a5ab   ; guarda DE mientras llama a dibujo_de_la_loseta_A y colores_de_la_loseta_A
	push hl			;a5ac   ; guarda HL mientras llama a dibujo_de_la_loseta_A
	push af			;a5ad   ; guarda A y banderas mientras llama a dibujo_de_la_loseta_A
	call dibujo_de_la_loseta_A		;a5ae   ; HL = 0xBA34 mas 128 por A
	ld de,0007fh		;a5b1   ; 127: para sumarlo
	add hl,de			;a5b4   ; HL + 127: para sumarlo
	pop af			;a5b5   ; A y banderas otra vez, como en 0xA5AD
	ex de,hl			;a5b6   ; HL pasa a DE, y al reves
	pop hl			;a5b7   ; HL otra vez, como en 0xA5AC
	ld (hl),e			;a5b8   ; guarda 127: para sumarlo, byte bajo
	inc hl			;a5b9   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;a5ba   ; guarda 127: para sumarlo, byte alto
	inc hl			;a5bb   ; HL al byte siguiente, para la proxima
	push hl			;a5bc   ; guarda HL mientras llama a colores_de_la_loseta_A
	call colores_de_la_loseta_A		;a5bd   ; HL = 0xDA34 mas 16 por A
	ld de,0000fh		;a5c0   ; 15: para sumarlo
	add hl,de			;a5c3   ; HL + 15: para sumarlo
	ex de,hl			;a5c4   ; HL pasa a DE, y al reves
	pop hl			;a5c5   ; HL otra vez, como en 0xA5BC
	ld (hl),e			;a5c6   ; guarda 15: para sumarlo, byte bajo
	inc hl			;a5c7   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;a5c8   ; guarda 15: para sumarlo, byte alto
	inc hl			;a5c9   ; HL al byte siguiente, que es el que toca
	ex af,af'			;a5ca   ; guarda A en el otro juego
	ld (hl),a			;a5cb   ; lo guarda donde apunta HL
	ex af,af'			;a5cc   ; recupera el A guardado
	inc hl			;a5cd   ; HL al byte siguiente, para la proxima
	pop de			;a5ce   ; DE otra vez: por donde va el mapa
	djnz fila_siguiente_del_mapa_1		;a5cf   ; repite desde 0xA5A5, 5 vueltas
	inc de			;a5d1   ; DE al byte siguiente, para la proxima
	ld (0900ah),de		;a5d2   ; guarda por donde va el mapa
	ret			;a5d6   ; fin de fila_siguiente_del_mapa
ensenia_los_puntos:		; Los tres tercios del bufer, a la VRAM
	ld de,(0900ch)		;a5d7   ; donde empieza el bufer de puntos
	ld hl,00080h		;a5db
	call puntos_de_un_tercio		;a5de   ; sesenta y cuatro lineas
	ld hl,(0900ch)		;a5e1   ; donde empieza el bufer de puntos
	ld de,00500h		;a5e4   ; 1280: para sumarlo
	add hl,de			;a5e7   ; donde empieza el bufer de puntos + 1280: para sumarlo
	ex de,hl			;a5e8   ; HL pasa a DE: donde empieza el bufer de puntos
	ld hl,00880h		;a5e9
	call puntos_de_un_tercio		;a5ec   ; sesenta y cuatro lineas
	ld hl,(0900ch)		;a5ef   ; donde empieza el bufer de puntos
	ld de,00a00h		;a5f2   ; 2560: para sumarlo
	add hl,de			;a5f5   ; donde empieza el bufer de puntos + 2560: para sumarlo
	ex de,hl			;a5f6   ; HL pasa a DE: donde empieza el bufer de puntos
	ld hl,01080h		;a5f7
	jp puntos_de_un_tercio		;a5fa   ; sesenta y cuatro lineas
ensenia_los_colores:		; Los tres tercios, a la VRAM
	ld de,(0900eh)		;a5fd   ; donde empieza el bufer de colores
	ld hl,02080h		;a601
	call colores_de_un_tercio		;a604   ; solo una linea de cada ocho
	ld hl,(0900eh)		;a607   ; donde empieza el bufer de colores
	ld de,000a0h		;a60a   ; 160: para sumarlo
	add hl,de			;a60d   ; donde empieza el bufer de colores + 160: para sumarlo
	ex de,hl			;a60e   ; HL pasa a DE: donde empieza el bufer de colores
	ld hl,02880h		;a60f
	call colores_de_un_tercio		;a612   ; solo una linea de cada ocho
	ld hl,(0900eh)		;a615   ; donde empieza el bufer de colores
	ld de,00140h		;a618   ; 320: para sumarlo
	add hl,de			;a61b   ; donde empieza el bufer de colores + 320: para sumarlo
	ex de,hl			;a61c   ; HL pasa a DE: donde empieza el bufer de colores
	ld hl,03080h		;a61d
colores_de_un_tercio:		; Solo una linea de cada ocho: la que acaba de entrar
	ld a,(09012h)		;a620   ; linea del decorado, de 0 a 7
	add a,l			;a623   ; linea del decorado, de 0 a 7 + L
	ld l,a			;a624
	ld c,008h		;a625
colores_de_un_tercio_1:
	ld b,014h		;a627   ; 20 vueltas
	push hl			;a629   ; guarda HL mientras llama a apunta_para_escribir
colores_de_un_tercio_2:
	call apunta_para_escribir		;a62a   ; HL, la direccion de la VRAM
	ld a,(de)			;a62d   ; lee el byte que toca: a la VRAM
	out (098h),a		;a62e   ; a la VRAM
	inc de			;a630   ; DE al byte siguiente, para la proxima
	ld a,l			;a631
	add a,040h		;a632   ; A + 0x40
	ld l,a			;a634
	ld a,h			;a635
	adc a,000h		;a636   ; A + 0, con el acarreo
	ld h,a			;a638
	djnz colores_de_un_tercio_2		;a639   ; repite desde 0xA62A, 20 vueltas: HL, la direccion de la VRAM
	pop hl			;a63b   ; HL otra vez, como en 0xA629
	ld a,l			;a63c
	add a,008h		;a63d   ; A + 8
	ld l,a			;a63f
	dec c			;a640
	jr nz,colores_de_un_tercio_1		;a641   ; no: atras, a 0xA627: 20 vueltas
	ei			;a643   ; vuelven las interrupciones, y con ellas la musica
	ret			;a644   ; fin de colores_de_un_tercio
puntos_de_un_tercio:		; Sesenta y cuatro lineas
	call apunta_para_escribir		;a645   ; HL, la direccion de la VRAM
	ex de,hl			;a648   ; HL pasa a DE: HL, la direccion de la VRAM
	ld c,014h		;a649
puntos_de_un_tercio_1:
	ld b,040h		;a64b   ; 64 vueltas
	push bc			;a64d   ; guarda BC: el bucle lo gasta
	ld de,00014h		;a64e   ; 20: para sumarlo
	ld c,098h		;a651
puntos_de_un_tercio_2:
	ld a,(hl)			;a653   ; lee el byte que toca
	out (c),a		;a654
	add hl,de			;a656   ; HL + 20: para sumarlo
	djnz puntos_de_un_tercio_2		;a657   ; repite desde 0xA653, 64 vueltas
	ld de,0fb01h		;a659   ; 1279 menos, al sumarlo
	add hl,de			;a65c   ; 20: para sumarlo + 1279 menos, al sumarlo
	pop bc			;a65d   ; BC otra vez, como en 0xA64D
	dec c			;a65e
	jr nz,puntos_de_un_tercio_1		;a65f   ; no: atras, a 0xA64B: 64 vueltas
	ei			;a661   ; vuelven las interrupciones, y con ellas la musica
	ret			;a662   ; fin de puntos_de_un_tercio
llena_los_colores:		; Las ocho lineas de cada casilla, de un tercio
	call apunta_para_escribir		;a663   ; HL, la direccion de la VRAM
	ex de,hl			;a666   ; HL pasa a DE: HL, la direccion de la VRAM
	ld b,014h		;a667   ; 20 vueltas
llena_los_colores_1:
	push bc			;a669   ; guarda BC: el bucle lo gasta
	ld c,008h		;a66a
	ld de,00014h		;a66c
llena_los_colores_2:
	ld b,008h		;a66f   ; 8 vueltas
llena_los_colores_3:
	ld a,(hl)			;a671   ; lee el byte que toca: a la VRAM
	out (098h),a		;a672   ; a la VRAM
	and a			;a674   ; mira si A es cero
	and a			;a675   ; mira si A es cero
	djnz llena_los_colores_3		;a676   ; repite desde 0xA671, 8 vueltas: a la VRAM
	add hl,de			;a678   ; HL + DE
	dec c			;a679
	jr nz,llena_los_colores_2		;a67a   ; no: atras, a 0xA66F: 8 vueltas
	ld de,0ff61h		;a67c   ; 159 menos, al sumarlo
	add hl,de			;a67f   ; HL + 159 menos, al sumarlo
	pop bc			;a680   ; BC otra vez, como en 0xA669
	djnz llena_los_colores_1		;a681   ; repite desde 0xA669, 20 vueltas: 8 vueltas
	ei			;a683   ; vuelven las interrupciones, y con ellas la musica
	ret			;a684   ; fin de llena_los_colores
llena_todos_los_colores:		; Los tres tercios
	ld de,(0900eh)		;a685   ; donde empieza el bufer de colores
	ld hl,02080h		;a689
	call llena_los_colores		;a68c   ; las ocho lineas de cada casilla, de un tercio
	ld hl,(0900eh)		;a68f   ; donde empieza el bufer de colores
	ld de,000a0h		;a692   ; 160: para sumarlo
	add hl,de			;a695   ; donde empieza el bufer de colores + 160: para sumarlo
	ex de,hl			;a696   ; HL pasa a DE: donde empieza el bufer de colores
	ld hl,02880h		;a697
	call llena_los_colores		;a69a   ; las ocho lineas de cada casilla, de un tercio
	ld hl,(0900eh)		;a69d   ; donde empieza el bufer de colores
	ld de,00140h		;a6a0   ; 320: para sumarlo
	add hl,de			;a6a3   ; donde empieza el bufer de colores + 320: para sumarlo
	ex de,hl			;a6a4   ; HL pasa a DE: donde empieza el bufer de colores
	ld hl,03080h		;a6a5
	jp llena_los_colores		;a6a8   ; las ocho lineas de cada casilla, de un tercio
esconde_los_sprites:		; Todos a la linea 209
	ld hl,01b00h		;a6ab
	call apunta_para_escribir		;a6ae   ; HL, la direccion de la VRAM
	ld bc,0ff98h		;a6b1
esconde_los_sprites_1:
	ld a,0d1h		;a6b4
	out (c),a		;a6b6
	ex (sp),hl			;a6b8   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;a6b9   ; tiempo muerto: el VDP no va mas deprisa
	djnz esconde_los_sprites_1		;a6ba   ; repite desde 0xA6B4, B vueltas
	ld hl,06900h		;a6bc   ; el bufer de los sprites
	ld de,06901h		;a6bf
	ld (hl),0d1h		;a6c2   ; 0xD1, en el bufer de los sprites
	ld bc,0007fh		;a6c4   ; 127 bytes
	ldir		;a6c7   ; copia el bufer de los sprites
	ret			;a6c9   ; fin de esconde_los_sprites
pinta_el_marcador:		; Record y puntos a cero
	ld hl,048a0h		;a6ca
	ld (09029h),hl		;a6cd   ; guarda el juego de letras
	ld a,071h		;a6d0   ; 0x71, para el primer color
	ld (09024h),a		;a6d2   ; guarda el primer color
	ld b,016h		;a6d5
	ld c,019h		;a6d7
	call casilla_a_vram		;a6d9   ; fila B y columna C
	ld b,003h		;a6dc
	ld hl,0909ch		;a6de   ; el record
	call pinta_cifras_bcd		;a6e1   ; B bytes, dos cifras cada uno
	ld a,000h		;a6e4   ; 0, para los puntos
	ld (0909fh),a		;a6e6   ; guarda los puntos
	ld (090a0h),a		;a6e9   ; guarda los puntos, cifras de en medio
	ld b,001h		;a6ec
	ld c,019h		;a6ee
	call casilla_a_vram		;a6f0   ; fila B y columna C
	ld a,0f1h		;a6f3   ; 0xF1, para el primer color
	ld (09024h),a		;a6f5   ; guarda el primer color
	ld hl,0909fh		;a6f8   ; los puntos
	ld b,003h		;a6fb
	jp pinta_cifras_bcd		;a6fd   ; B bytes, dos cifras cada uno
pinta_un_letrero:		; La letra A en el sitio que toca, con su color
	ex af,af'			;a700   ; guarda A en el otro juego: donde va la letra
	ld hl,(0902bh)		;a701   ; donde va la letra
	push hl			;a704   ; guarda HL mientras llama a apunta_para_escribir
	call apunta_para_escribir		;a705   ; HL, la direccion de la VRAM
	ex af,af'			;a708   ; recupera el A guardado
	ld l,a			;a709
	ld h,000h		;a70a   ; H a cero, para multiplicar solo L
	add hl,hl			;a70c   ; x 8: HL, la direccion de la VRAM
	add hl,hl			;a70d   ; x 8: HL, la direccion de la VRAM
	add hl,hl			;a70e   ; x 8: HL, la direccion de la VRAM
	ld de,(09029h)		;a70f   ; el juego de letras
	add hl,de			;a713   ; HL + el juego de letras
	ld bc,00898h		;a714
pinta_un_letrero_1:
	ld a,(hl)			;a717   ; lee el byte que toca
	out (c),a		;a718
	inc hl			;a71a   ; HL al byte siguiente, para la proxima
	dec b			;a71b
	jr nz,pinta_un_letrero_1		;a71c   ; no: atras, a 0xA717
	ei			;a71e   ; vuelven las interrupciones, y con ellas la musica
	pop hl			;a71f   ; HL otra vez: HL, la direccion de la VRAM
	set 5,h		;a720   ; pone el bit 5 de H
	call apunta_para_escribir		;a722   ; HL, la direccion de la VRAM
	ld a,(09024h)		;a725   ; el primer color
	ld b,008h		;a728   ; 8 vueltas
pinta_un_letrero_2:
	out (c),a		;a72a
	dec b			;a72c   ; 8 vueltas - 1
	jr nz,pinta_un_letrero_2		;a72d   ; no: atras, a 0xA72A: donde va la letra
	ei			;a72f   ; vuelven las interrupciones, y con ellas la musica
	ld hl,(0902bh)		;a730   ; donde va la letra
	ld de,00040h		;a733   ; 64: para sumarlo
	add hl,de			;a736   ; donde va la letra + 64: para sumarlo
	ld (0902bh),hl		;a737   ; guarda donde va la letra
	ret			;a73a   ; fin de pinta_un_letrero
casilla_a_vram:		; Fila B y columna C
	ld l,c			;a73b
	ld h,000h		;a73c   ; H a cero, para multiplicar solo L
	ld e,006h		;a73e
casilla_a_vram_1:
	add hl,hl			;a740   ; HL x 2, y ya esta
	dec e			;a741
	jr nz,casilla_a_vram_1		;a742   ; no: atras, a 0xA740
	ld a,b			;a744
	and 007h		;a745   ; A: solo los bits de 7
	rlca			;a747   ; A: gira a la izquierda
	rlca			;a748   ; A: gira a la izquierda
	rlca			;a749   ; A: gira a la izquierda
	ld e,a			;a74a
	ld a,b			;a74b
	and 018h		;a74c   ; A: solo los bits de 0x18
	ld d,a			;a74e
	add hl,de			;a74f   ; HL + DE
	ld (0902bh),hl		;a750   ; guarda donde va la letra
	set 5,h		;a753   ; pone el bit 5 de H
	ret			;a755   ; fin de casilla_a_vram
pinta_cifras_bcd:		; B bytes, dos cifras cada uno
	push bc			;a756   ; guarda BC mientras llama a pinta_un_letrero
	ld a,030h		;a757
	rld		;a759
	push hl			;a75b   ; guarda HL mientras llama a pinta_un_letrero
	push af			;a75c   ; guarda A y banderas mientras llama a pinta_un_letrero
	call pinta_un_letrero		;a75d   ; la letra A en el sitio que toca, con su color
	pop af			;a760   ; A y banderas otra vez, como en 0xA75C
	pop hl			;a761   ; HL otra vez: la letra A en el sitio que toca
	rld		;a762
	push hl			;a764   ; guarda HL mientras llama a pinta_un_letrero
	push af			;a765   ; guarda A y banderas mientras llama a pinta_un_letrero
	call pinta_un_letrero		;a766   ; la letra A en el sitio que toca, con su color
	pop af			;a769   ; A y banderas otra vez, como en 0xA765
	pop hl			;a76a   ; HL otra vez, como en 0xA764
	rld		;a76b
	inc hl			;a76d   ; HL al byte siguiente, para la proxima
	pop bc			;a76e   ; BC otra vez, como en 0xA756
	djnz pinta_cifras_bcd		;a76f   ; repite desde 0xA756, B vueltas
	ret			;a771   ; fin de pinta_cifras_bcd
pinta_una_vida:		; El dibujo HL en el hueco A del marcador
	ld b,003h		;a772   ; 3 vueltas
	dec a			;a774   ; las vidas - 1
	add a,a			;a775   ; las vidas + las vidas
	add a,019h		;a776   ; las vidas + las vidas + 0x19
	ld c,a			;a778   ; las vidas + las vidas, a C
	push bc			;a779   ; guarda BC mientras llama a casilla_a_vram y pinta_un_letrero
	ld (09029h),hl		;a77a   ; guarda el juego de letras
	call casilla_a_vram		;a77d   ; fila B y columna C
	ld a,031h		;a780   ; 0x31, para el primer color
	ld (09024h),a		;a782   ; guarda el primer color
	xor a			;a785   ; A a cero, para la letra A en el sitio que toca, con su color
	call pinta_un_letrero		;a786   ; la letra A en el sitio que toca, con su color
	ld a,001h		;a789
	call pinta_un_letrero		;a78b   ; la letra A en el sitio que toca, con su color
	pop bc			;a78e   ; BC otra vez: fila B y columna C
	inc b			;a78f
	call casilla_a_vram		;a790   ; fila B y columna C
	ld a,002h		;a793
	call pinta_un_letrero		;a795   ; la letra A en el sitio que toca, con su color
	ld a,003h		;a798
	jp pinta_un_letrero		;a79a   ; la letra A en el sitio que toca, con su color
pinta_las_vidas:		; Tres
	ld a,003h		;a79d
pinta_las_vidas_1:
	push af			;a79f   ; guarda A y banderas mientras llama a pinta_una_vida
	ld hl,04000h		;a7a0
	call pinta_una_vida		;a7a3   ; el dibujo HL en el hueco A del marcador
	pop af			;a7a6   ; A y banderas otra vez, como en 0xA79F
	dec a			;a7a7
	jr nz,pinta_las_vidas_1		;a7a8   ; no: atras, a 0xA79F: el dibujo HL en el hueco A del marcador
	ret			;a7aa   ; fin de pinta_las_vidas
pinta_la_recompensa:		; Las cuatro cifras del cartel
	ld hl,0fd65h		;a7ab   ; la recompensa del cartel
	ld de,01688h		;a7ae
	ld (0902bh),de		;a7b1   ; guarda donde va la letra
	ld a,01fh		;a7b5   ; 0x1F, para el primer color
	ld (09024h),a		;a7b7   ; guarda el primer color
	ld b,002h		;a7ba   ; 2 vueltas
	jp pinta_cifras_bcd		;a7bc   ; B bytes, dos cifras cada uno
escribe_un_texto:		; Letra a letra, con el cursor delante
	ld a,(ix+000h)		;a7bf   ; la letra
	inc ix		;a7c2   ; IX al byte siguiente
	and a			;a7c4   ; es cero? (la letra)
	ret z			;a7c5   ; sale de escribe_un_texto si es cero
	call una_letra_del_texto		;a7c6   ; O una orden, si es menor que 32
	jr escribe_un_texto		;a7c9   ; letra a letra, con el cursor delante
una_letra_del_texto:		; O una orden, si es menor que 32
	cp 020h		;a7cb   ; 0x20?
	jr nc,pinta_la_letra		;a7cd   ; no: ocho lineas de la letra y avanza
	call apunta_para_escribir		;a7cf   ; HL, la direccion de la VRAM
	ld b,008h		;a7d2   ; 8 vueltas
	push af			;a7d4   ; guarda A y banderas: el bucle lo gasta
una_letra_del_texto_1:
	xor a			;a7d5   ; A a cero, y sin acarreo
	out (098h),a		;a7d6   ; a la VRAM
	and a			;a7d8   ; mira si A es cero
	and a			;a7d9   ; mira si A es cero
	djnz una_letra_del_texto_1		;a7da   ; repite desde 0xA7D5, 8 vueltas: a la VRAM
	ei			;a7dc   ; vuelven las interrupciones, y con ellas la musica
	pop af			;a7dd   ; A y banderas otra vez, como en 0xA7D4
	cp 001h		;a7de   ; 1?
	jr nz,una_letra_del_texto_3		;a7e0   ; no: adelante, a 0xA7FC: hasta cero
	ld a,h			;a7e2
	and 018h		;a7e3   ; A: solo los bits de 0x18
	ld h,a			;a7e5
	ld a,l			;a7e6
	and 038h		;a7e7   ; A: solo los bits de 0x38
	ld l,a			;a7e9
	ld a,(ix+000h)		;a7ea   ; la letra
	inc ix		;a7ed   ; IX al byte siguiente
	push hl			;a7ef   ; guarda HL, que saldra en BC
	ld l,a			;a7f0   ; la letra, a L
	ld h,000h		;a7f1   ; H a cero, para multiplicar solo L
	ld b,006h		;a7f3   ; 6 vueltas
una_letra_del_texto_2:
	add hl,hl			;a7f5   ; HL x 2, y ya esta
	djnz una_letra_del_texto_2		;a7f6   ; repite desde 0xA7F5, 6 vueltas
	pop bc			;a7f8   ; BC, con lo que habia en HL
	add hl,bc			;a7f9   ; HL + BC
	jr pinta_la_letra_2		;a7fa   ; adelante, a 0xA862: HL, la direccion de la VRAM
una_letra_del_texto_3:
	cp 014h		;a7fc   ; 0x14?
	jr nz,una_letra_del_texto_4		;a7fe   ; no: adelante, a 0xA809
	ld bc,00000h		;a800
	call espera_BC_vueltas		;a803   ; hasta cero
	jp espera_BC_vueltas		;a806   ; hasta cero
una_letra_del_texto_4:
	ld a,h			;a809
	and 018h		;a80a   ; A: solo los bits de 0x18
	ld h,a			;a80c
	ld a,l			;a80d
	and 038h		;a80e   ; A: solo los bits de 0x38
	ld l,a			;a810
	cp 038h		;a811   ; 0x38?
	jr nz,una_letra_del_texto_5		;a813   ; no: adelante, a 0xA81D: 7 vueltas
	ld a,h			;a815
	add a,008h		;a816   ; A + 8
	ld h,a			;a818
	ld l,000h		;a819
	jr pinta_el_cursor		;a81b   ; siete lineas y una espera
una_letra_del_texto_5:
	ld bc,00008h		;a81d   ; 8: para sumarlo
	add hl,bc			;a820   ; HL + 8: para sumarlo
pinta_el_cursor:		; Siete lineas y una espera
	ld b,007h		;a821   ; 7 vueltas
	call apunta_para_escribir		;a823   ; HL, la direccion de la VRAM
pinta_el_cursor_1:
	ld a,07fh		;a826
	out (098h),a		;a828   ; a la VRAM
	and a			;a82a   ; mira si A es cero
	and a			;a82b   ; mira si A es cero
	djnz pinta_el_cursor_1		;a82c   ; repite desde 0xA826, 7 vueltas: a la VRAM
	ei			;a82e   ; vuelven las interrupciones, y con ellas la musica
	push hl			;a82f   ; guarda HL mientras llama a espera_BC_vueltas
	ld hl,0000fh		;a830
	ld bc,01388h		;a833
	call espera_BC_vueltas		;a836   ; hasta cero
	pop hl			;a839   ; HL otra vez, como en 0xA82F
	ld bc,00fa0h		;a83a
pinta_el_cursor_2:
	dec bc			;a83d   ; BC, una vuelta menos
	ld a,b			;a83e   ; queda algo en BC?
	or c			;a83f   ; cero si los dos bytes de BC lo son
	jr nz,pinta_el_cursor_2		;a840   ; no: atras, a 0xA83D
	ret			;a842   ; fin de pinta_el_cursor
pinta_la_letra:		; Ocho lineas de la letra y avanza
	push hl			;a843   ; guarda HL: hace falta para otra cosa
	ld l,a			;a844
	ld h,000h		;a845   ; H a cero, para multiplicar solo L
	add hl,hl			;a847   ; HL x 2, y quedan 2
	add hl,hl			;a848   ; HL x 2, y quedan 1
	add hl,hl			;a849   ; HL x 2, y ya esta
	ld de,048a0h		;a84a   ; 18592: para sumarlo
	add hl,de			;a84d   ; HL + 18592: para sumarlo
	ex de,hl			;a84e   ; HL pasa a DE, y al reves
	pop hl			;a84f   ; HL otra vez: HL, la direccion de la VRAM
	call apunta_para_escribir		;a850   ; HL, la direccion de la VRAM
	ld b,008h		;a853   ; 8 vueltas
pinta_la_letra_1:
	ld a,(de)			;a855   ; lee el byte que toca: a la VRAM
	out (098h),a		;a856   ; a la VRAM
	inc de			;a858   ; DE al byte siguiente, para la proxima
	and a			;a859   ; mira si A es cero
	and a			;a85a   ; mira si A es cero
	djnz pinta_la_letra_1		;a85b   ; repite desde 0xA855, 8 vueltas: a la VRAM
	ei			;a85d   ; vuelven las interrupciones, y con ellas la musica
	ld bc,00040h		;a85e   ; 64: para sumarlo
	add hl,bc			;a861   ; HL + 64: para sumarlo
pinta_la_letra_2:
	call apunta_para_escribir		;a862   ; HL, la direccion de la VRAM
	ld b,007h		;a865   ; 7 vueltas
pinta_la_letra_3:
	ld a,07fh		;a867
	out (098h),a		;a869   ; a la VRAM
	and a			;a86b   ; mira si A es cero
	and a			;a86c   ; mira si A es cero
	djnz pinta_la_letra_3		;a86d   ; repite desde 0xA867, 7 vueltas: a la VRAM
	ei			;a86f   ; vuelven las interrupciones, y con ellas la musica
	push hl			;a870   ; guarda HL mientras llama a espera_BC_vueltas
	ld hl,0000fh		;a871
	ld bc,01388h		;a874
	call espera_BC_vueltas		;a877   ; hasta cero
	pop hl			;a87a   ; HL otra vez: 0 vueltas
	ld b,000h		;a87b   ; 0 vueltas
pinta_la_letra_4:
	djnz pinta_la_letra_4		;a87d   ; repite desde 0xA87D, 256 vueltas
	ret			;a87f   ; fin de pinta_la_letra
espera_BC_vueltas:		; Hasta cero
	dec bc			;a880   ; BC, una vuelta menos
	ld a,b			;a881   ; queda algo en BC?
	or c			;a882   ; cero si los dos bytes de BC lo son
	jr nz,espera_BC_vueltas		;a883   ; no: hasta cero
	ret			;a885   ; fin de espera_BC_vueltas
creditos_y_menu:		; Quien lo ha hecho, una tecla, y el menu
	ld a,0c3h		;a886   ; 0xC3, para lo escribe dentro de la instruccion de 0x91A9
	ld (091a9h),a		;a888   ; lo escribe dentro de la instruccion de 0x91A9
	ld hl,0a9d1h		;a88b   ; los del titulo del menu
	ld (09212h),hl		;a88e   ; guarda por que color va el titulo
	call apaga_la_pantalla		;a891   ; Y corta sus interrupciones
	ld a,0f1h		;a894
	call limpia_la_pantalla		;a896   ; dibujos a cero y todos los colores a A
	ld de,00098h		;a899
	ld ix,08ec2h		;a89c
	call escribe_en_colores		;a8a0   ; un texto con ordenes de color y de salto
	call colorea_el_menu		;a8a3   ; los nueve rectangulos de la tabla
	call enciende_la_pantalla		;a8a6   ; registro 1 del VDP
	xor a			;a8a9   ; A a cero, para borra la ficha de la voz A y le apunta
	ld de,08854h		;a8aa   ; la partitura, primera voz
	call prepara_la_voz		;a8ad   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;a8b0
	ld de,088a3h		;a8b1   ; la partitura, segunda voz
	call prepara_la_voz		;a8b4   ; borra la ficha de la voz A y le apunta la partitura DE
	inc a			;a8b7
	ld de,0898ah		;a8b8   ; dos bytes antes de la tercera voz, que empieza en 0x898C: aqui hay una orden de fin
	call prepara_la_voz		;a8bb   ; borra la ficha de la voz A y le apunta la partitura DE
creditos_y_menu_1:
	call hay_alguna_tecla		;a8be   ; Z si no hay ninguna
	jr z,creditos_y_menu_1		;a8c1   ; si: atras, a 0xA8BE: Z si no hay ninguna
	call calla_las_tres_voces		;a8c3   ; apunta las tres a una partitura vacia
	call apaga_la_pantalla		;a8c6   ; Y corta sus interrupciones
	ld a,011h		;a8c9
	call limpia_la_pantalla		;a8cb   ; dibujos a cero y todos los colores a A
	ld bc,0300ch		;a8ce
	ld de,0cfa0h		;a8d1
	ld hl,00280h		;a8d4
	call pinta_dibujo_y_color		;a8d7   ; primero los puntos y luego los colores, que van detras
	ld bc,0680ah		;a8da
	ld hl,005b0h		;a8dd
	ld de,0c780h		;a8e0
	call pinta_dibujo_y_color		;a8e3   ; primero los puntos y luego los colores, que van detras
	ld ix,08eafh		;a8e6   ; programa, graficos y musica
	ld de,01278h		;a8ea
	call escribe_en_colores		;a8ed   ; un texto con ordenes de color y de salto
	ld a,001h		;a8f0   ; 1, para las teclas del mando
	ld (09005h),a		;a8f2   ; guarda las teclas del mando
	ld (0a9d0h),a		;a8f5   ; vueltas hasta gastar la espera
	ld bc,0ffffh		;a8f8
	ld (09004h),bc		;a8fb   ; todas las de la partida
	ld a,0cdh		;a8ff   ; 0xCD, para lo escribe dentro de la instruccion de 0x91A9
	ld (091a9h),a		;a901   ; lo escribe dentro de la instruccion de 0x91A9
pinta_el_menu:		; Las cuatro opciones y la marca en la elegida
	ld ix,08e6fh		;a904   ; las cuatro opciones
	ld de,00890h		;a908
	call escribe_en_colores		;a90b   ; un texto con ordenes de color y de salto
	ld a,(09006h)		;a90e   ; si se juega con palanca
	ld de,08171h		;a911
	and a			;a914   ; es cero? (si se juega con palanca)
	jr z,pinta_el_menu_1		;a915   ; si: adelante, a 0xA91A: color de la opcion elegida y de la otra
	ld de,07181h		;a917
pinta_el_menu_1:
	call pinta_la_marca		;a91a   ; color de la opcion elegida y de la otra
	call enciende_la_pantalla		;a91d   ; registro 1 del VDP
vuelta_del_menu:		; El dibujo, la espera y las teclas
	call gira_la_figura_del_menu		;a920   ; al mover la palanca o pulsar las teclas
	ld bc,003e8h		;a923
vuelta_del_menu_1:
	dec bc			;a926   ; BC, una vuelta menos
	ld a,b			;a927   ; queda algo en BC?
	or c			;a928   ; cero si los dos bytes de BC lo son
	jr nz,vuelta_del_menu_1		;a929   ; no: atras, a 0xA926: vueltas hasta gastar la espera
	ld a,(0a9d0h)		;a92b   ; vueltas hasta gastar la espera
	inc a			;a92e   ; vueltas hasta gastar la espera + 1
	and 007h		;a92f   ; vueltas hasta gastar la espera: solo los bits de 7
	ld (0a9d0h),a		;a931   ; vueltas hasta gastar la espera
	jr nz,mira_las_opciones		;a934   ; no: del 1 al 3 y el 0
	ld bc,(09004h)		;a936   ; todas las de la partida
	dec bc			;a93a   ; BC, al byte de antes de todas las de la partida
	ld (09004h),bc		;a93b   ; todas las de la partida
	ld a,b			;a93f   ; queda algo en BC?
	or c			;a940   ; cero si los dos bytes de BC lo son
	jp z,creditos_y_menu		;a941   ; si: quien lo ha hecho, una tecla, y el menu
mira_las_opciones:		; Del 1 al 3 y el 0
	ld b,004h		;a944
	ld ix,08ffch		;a946   ; bit y fila del 1, el 2, el 3 y el 0
	call una_tecla_del_mando		;a94a   ; su bit y su fila
	rrca			;a94d   ; entre 2: su bit y su fila
	ld (09005h),a		;a94e   ; guarda las teclas del mando
	bit 3,a		;a951   ; bit 3 de A?
	jr nz,sale_del_menu		;a953   ; si: pinta el marcador de la partida
	bit 2,a		;a955   ; bit 2 de A?
	jr nz,redefine_las_teclas		;a957   ; si: borra las opciones, pregunta y vuelve
	bit 1,a		;a959   ; bit 1 de A?
	jr z,mira_las_opciones_1		;a95b   ; no: adelante, a 0xA96A: si se juega con palanca
	ld a,0ffh		;a95d   ; 0xFF, para si se juega con palanca
	ld (09006h),a		;a95f   ; guarda si se juega con palanca
	ld de,07181h		;a962
	call pinta_la_marca		;a965   ; color de la opcion elegida y de la otra
	jr mira_las_opciones_2		;a968   ; adelante, a 0xA978
mira_las_opciones_1:
	bit 0,a		;a96a   ; bit 0 de A?
	jr z,mira_las_opciones_2		;a96c   ; no: adelante, a 0xA978
	xor a			;a96e   ; A a cero, para si se juega con palanca
	ld (09006h),a		;a96f   ; guarda si se juega con palanca
	ld de,08171h		;a972
	call pinta_la_marca		;a975   ; color de la opcion elegida y de la otra
mira_las_opciones_2:
	nop			;a978
	jr vuelta_del_menu		;a979   ; el dibujo, la espera y las teclas
redefine_las_teclas:		; Borra las opciones, pregunta y vuelve
	ld hl,00800h		;a97b
	ld de,07800h		;a97e
	ld c,014h		;a981
	call rellena_un_rectangulo		;a983   ; D bytes por C filas con el valor E
	ld hl,02800h		;a986
	ld de,07881h		;a989
	ld c,014h		;a98c
	call rellena_un_rectangulo		;a98e   ; D bytes por C filas con el valor E
	call pide_las_teclas		;a991   ; las seis
	ld hl,00800h		;a994
	ld de,07800h		;a997
	ld c,014h		;a99a
	call rellena_un_rectangulo		;a99c   ; D bytes por C filas con el valor E
	jp pinta_el_menu		;a99f   ; las cuatro opciones y la marca en la elegida
pinta_la_marca:		; Color de la opcion elegida y de la otra
	push de			;a9a2   ; guarda DE mientras llama a rellena_un_rectangulo
	ld hl,02890h		;a9a3
	ld c,00ah		;a9a6
	ld d,008h		;a9a8
	call rellena_un_rectangulo		;a9aa   ; D bytes por C filas con el valor E
	pop de			;a9ad   ; DE otra vez, como en 0xA9A2
	ld e,d			;a9ae
	ld d,008h		;a9af
	ld c,00bh		;a9b1
	ld hl,028a0h		;a9b3
	jp rellena_un_rectangulo		;a9b6   ; D bytes por C filas con el valor E
sale_del_menu:		; Pinta el marcador de la partida
	call apaga_la_pantalla		;a9b9   ; Y corta sus interrupciones
	ld a,0f1h		;a9bc
	call limpia_la_pantalla		;a9be   ; dibujos a cero y todos los colores a A
	ld hl,00600h		;a9c1
	ld de,0bb80h		;a9c4
	ld bc,0c008h		;a9c7
	call pinta_dibujo_y_color		;a9ca   ; primero los puntos y luego los colores, que van detras
	jp sprites_de_16		;a9cd   ; pantalla encendida, con sprites de 16

; ----------------------------------------------------------------------
; DATOS cuenta_del_menu: Vueltas hasta gastar la espera
;   0xa9d0..0xa9d1  (1 bytes)
DATA_cuenta_del_menu:
	defb 000h	; a9d0

; ----------------------------------------------------------------------
; DATOS colores_del_titulo: Los del titulo del menu: once y el fin
;   0xa9d1..0xa9dd  (12 bytes)
DATA_colores_del_titulo:
	defb 071h,021h,031h,0c1h,041h,051h,0b1h,0a1h,091h,081h,061h,0ffh	; a9d1  q!1.AQ....a.

; ======================================================================
; CODIGO 0xa9dd..0xab6a  (397 bytes)
; ======================================================================


ensenia_los_sprites:		; Los 32 y sus dibujos, a la VRAM
	ld hl,01b00h		;a9dd
	call apunta_para_escribir		;a9e0   ; HL, la direccion de la VRAM
	ld bc,08098h		;a9e3
	ld hl,06900h		;a9e6   ; el bufer de los sprites
ensenia_los_sprites_1:
	ld a,(hl)			;a9e9   ; lee el bufer de los sprites
	out (c),a		;a9ea
	inc hl			;a9ec   ; HL al byte siguiente de el bufer de los sprites
	nop			;a9ed
	djnz ensenia_los_sprites_1		;a9ee   ; repite desde 0xA9E9, B vueltas
	ld bc,00400h		;a9f0
	ld hl,03800h		;a9f3
	call apunta_para_escribir		;a9f6   ; HL, la direccion de la VRAM
	ld hl,064b0h		;a9f9
ensenia_los_sprites_2:
	ld a,(hl)			;a9fc   ; lee el byte que toca: a la VRAM
	out (098h),a		;a9fd   ; a la VRAM
	inc hl			;a9ff   ; HL al byte siguiente, para la proxima
	dec bc			;aa00   ; BC, una vuelta menos
	ld a,b			;aa01   ; queda algo en BC?
	or c			;aa02   ; cero si los dos bytes de BC lo son
	jr nz,ensenia_los_sprites_2		;aa03   ; no: atras, a 0xA9FC: a la VRAM
	ei			;aa05   ; vuelven las interrupciones, y con ellas la musica
	ret			;aa06   ; fin de ensenia_los_sprites
escribe_en_colores:		; Un texto con ordenes de color y de salto
	ld (0902bh),de		;aa07   ; guarda donde va la letra
	ld hl,048a0h		;aa0b
	ld (09029h),hl		;aa0e   ; guarda el juego de letras
escribe_en_colores_1:
	ld a,(ix+000h)		;aa11   ; la letra
	and a			;aa14   ; es cero? (la letra)
	ret z			;aa15   ; sale de escribe_en_colores si es cero: la letra
	cp 0ffh		;aa16   ; es 0xFF?
	jr nz,escribe_en_colores_2		;aa18   ; no: adelante, a 0xAA26: donde va la letra
	inc ix		;aa1a   ; IX al byte siguiente: la letra
	ld a,(ix+000h)		;aa1c   ; la letra
	ld (09024h),a		;aa1f   ; guarda el primer color
	inc ix		;aa22   ; IX al byte siguiente
	jr escribe_en_colores_1		;aa24   ; atras, a 0xAA11: la letra
escribe_en_colores_2:
	cp 020h		;aa26   ; 0x20?
	jr nc,escribe_en_colores_4		;aa28   ; no: adelante, a 0xAA3F: la letra A en el sitio que toca
	cp 00dh		;aa2a   ; 0x0D?
	jr z,escribe_en_colores_5		;aa2c   ; si: adelante, a 0xAA47: donde va la letra
	ld hl,(0902bh)		;aa2e   ; donde va la letra
	ld de,00040h		;aa31   ; 64: para sumarlo
	ld b,a			;aa34
escribe_en_colores_3:
	add hl,de			;aa35   ; donde va la letra + 64: para sumarlo
	djnz escribe_en_colores_3		;aa36   ; repite desde 0xAA35, B vueltas: donde va la letra
	ld (0902bh),hl		;aa38   ; guarda donde va la letra
	inc ix		;aa3b   ; IX al byte siguiente
	jr escribe_en_colores_1		;aa3d   ; atras, a 0xAA11: la letra
escribe_en_colores_4:
	call pinta_un_letrero		;aa3f   ; la letra A en el sitio que toca, con su color
	inc ix		;aa42   ; IX al byte siguiente
	jp escribe_en_colores_1		;aa44   ; atras, a 0xAA11: la letra
escribe_en_colores_5:
	ld hl,(0902bh)		;aa47   ; donde va la letra
	ld a,h			;aa4a   ; donde va la letra, byte alto, a A
	and 018h		;aa4b   ; donde va la letra, byte alto: solo los bits de 0x18
	ld h,a			;aa4d   ; donde va la letra, byte alto, a H
	ld a,l			;aa4e
	and 038h		;aa4f   ; A: solo los bits de 0x38
	ld l,a			;aa51
	cp 038h		;aa52   ; 0x38?
	jr nz,escribe_en_colores_6		;aa54   ; no: adelante, a 0xAA5E: donde va la letra
	ld a,h			;aa56   ; donde va la letra, byte alto, a A
	add a,008h		;aa57   ; donde va la letra, byte alto + 8
	ld h,a			;aa59   ; donde va la letra, byte alto, a H
	ld l,000h		;aa5a
	jr escribe_en_colores_7		;aa5c   ; adelante, a 0xAA62: donde va la letra
escribe_en_colores_6:
	ld de,00008h		;aa5e   ; 8: para sumarlo
	add hl,de			;aa61   ; HL + 8: para sumarlo
escribe_en_colores_7:
	inc ix		;aa62   ; IX al byte siguiente
	ld (0902bh),hl		;aa64   ; guarda donde va la letra
	jp escribe_en_colores_1		;aa67   ; atras, a 0xAA11: la letra
pide_las_teclas:		; Las seis: abajo, arriba, derecha, izquierda, disparo y parar
	xor a			;aa6a   ; A a cero, para si se juega con palanca
	ld (09006h),a		;aa6b   ; guarda si se juega con palanca
	ld hl,08f46h		;aa6e   ; la letra de cada tecla
	ld b,048h		;aa71   ; 72 vueltas
pide_las_teclas_1:
	res 7,(hl)		;aa73   ; quita el bit 7 de la letra de cada tecla
	inc hl			;aa75   ; HL al byte siguiente de la letra de cada tecla
	djnz pide_las_teclas_1		;aa76   ; repite desde 0xAA73, 72 vueltas: ABAJO
	ld c,007h		;aa78
	ld ix,08de5h		;aa7a   ; ABAJO, ARRIBA, DERECHA, IZQUIERDA, DISPARO y PARAR
	ld iy,08feeh		;aa7e   ; bit y fila de las seis
	ld hl,00800h		;aa82
pide_las_teclas_2:
	push bc			;aa85   ; guarda BC mientras llama a escribe_un_texto
	call escribe_un_texto		;aa86   ; letra a letra, con el cursor delante
	pop bc			;aa89   ; BC otra vez, como en 0xAA85
	dec c			;aa8a
	jr nz,apunta_la_tecla		;aa8b   ; no: su bit y su fila, si no estaba usada
	ld b,c			;aa8d
pide_las_teclas_3:
	dec bc			;aa8e   ; BC, una vuelta menos
	ld a,b			;aa8f   ; queda algo en BC?
	or c			;aa90   ; cero si los dos bytes de BC lo son
	jr nz,pide_las_teclas_3		;aa91   ; no: atras, a 0xAA8E
	ret			;aa93   ; fin de pide_las_teclas
busca_tecla_pulsada:		; Recorre las nueve filas del teclado
	ld de,0f000h		;aa94
busca_tecla_pulsada_1:
	ld a,d			;aa97
	out (0aah),a		;aa98
	in a,(0a9h)		;aa9a
	ld b,008h		;aa9c   ; 8 vueltas
busca_tecla_pulsada_2:
	rrca			;aa9e   ; A: gira a la derecha
	ret nc			;aa9f   ; sale de busca_tecla_pulsada si no hay acarreo
	inc e			;aaa0
	djnz busca_tecla_pulsada_2		;aaa1   ; repite desde 0xAA9E, 8 vueltas
	inc d			;aaa3
	ld a,0f9h		;aaa4
	cp d			;aaa6
	jr z,busca_tecla_pulsada		;aaa7   ; si: recorre las nueve filas del teclado
	jr busca_tecla_pulsada_1		;aaa9   ; atras, a 0xAA97: 8 vueltas
apunta_la_tecla:		; Su bit y su fila, si no estaba usada
	call busca_tecla_pulsada		;aaab   ; recorre las nueve filas del teclado
	xor a			;aaae   ; A a cero, para el bit de la tecla
	scf			;aaaf   ; acarreo: apunta_la_tecla dice que no
apunta_la_tecla_1:
	rra			;aab0   ; A: a la derecha: el bit 0 sale al acarreo
	djnz apunta_la_tecla_1		;aab1   ; repite desde 0xAAB0, B vueltas: el bit de la tecla
	ld (iy+000h),a		;aab3   ; guarda el bit de la tecla
	inc iy		;aab6   ; IY al byte siguiente: el bit de la tecla
	ld (iy+000h),d		;aab8   ; guarda el bit de la tecla
	inc iy		;aabb   ; IY al byte siguiente
	ld d,b			;aabd
	push hl			;aabe   ; guarda HL: hace falta para otra cosa (la letra de cada tecla)
	ld hl,08f46h		;aabf   ; la letra de cada tecla
	add hl,de			;aac2   ; la letra de cada tecla + DE
	ld a,(hl)			;aac3   ; lee la letra de cada tecla
	bit 7,a		;aac4   ; bit 7 de la letra de cada tecla?
	jr z,apunta_la_tecla_2		;aac6   ; no: adelante, a 0xAACF: 6 vueltas
	dec iy		;aac8   ; IY, al byte de antes
	dec iy		;aaca   ; IY, al byte de antes
	pop hl			;aacc   ; HL otra vez, como en 0xAABE
	jr apunta_la_tecla		;aacd   ; su bit y su fila, si no estaba usada
apunta_la_tecla_2:
	set 7,(hl)		;aacf   ; pone el bit 7 de la letra de cada tecla
	push ix		;aad1   ; IX pasa a HL
	pop hl			;aad3   ; y ya esta en HL
	ld b,006h		;aad4   ; 6 vueltas
apunta_la_tecla_3:
	ld (hl),020h		;aad6
	inc hl			;aad8   ; HL al byte siguiente, para la proxima
	djnz apunta_la_tecla_3		;aad9   ; repite desde 0xAAD6, 6 vueltas
	cp 015h		;aadb   ; la letra de cada tecla: 0x15?
	jr c,tecla_con_nombre		;aadd   ; si: busca su nombre en la lista
	ld (ix+000h),a		;aadf   ; guarda tipo
	pop hl			;aae2   ; saca HL, que se guardo antes de llegar aqui
	jr pide_las_teclas_2		;aae3   ; atras, a 0xAA85: letra a letra, con el cursor delante
tecla_con_nombre:		; Busca su nombre en la lista
	ld b,a			;aae5   ; la letra de cada tecla, a B
	ld hl,08f8fh		;aae6   ; las que no tienen letra
	jr tecla_con_nombre_2		;aae9   ; adelante, a 0xAAF1
tecla_con_nombre_1:
	ld a,(hl)			;aaeb   ; lee las que no tienen letra
	cp 000h		;aaec   ; 0?
	inc hl			;aaee   ; HL al byte siguiente de las que no tienen letra
	jr nz,tecla_con_nombre_1		;aaef   ; no: atras, a 0xAAEB
tecla_con_nombre_2:
	djnz tecla_con_nombre_1		;aaf1   ; repite desde 0xAAEB, B vueltas
	push ix		;aaf3   ; IX pasa a DE
	pop de			;aaf5   ; y ya esta en DE
tecla_con_nombre_3:
	ld a,(hl)			;aaf6   ; lee las que no tienen letra
	cp 000h		;aaf7   ; 0?
	jr z,tecla_con_nombre_4		;aaf9   ; si: adelante, a 0xAB00
	ld (de),a			;aafb   ; lo guarda donde apunta DE
	inc hl			;aafc   ; HL al byte siguiente de las que no tienen letra
	inc de			;aafd   ; DE al byte siguiente, para la proxima
	jr tecla_con_nombre_3		;aafe   ; atras, a 0xAAF6
tecla_con_nombre_4:
	pop hl			;ab00   ; saca HL, que se guardo antes de llegar aqui
	jr pide_las_teclas_2		;ab01   ; atras, a 0xAA85: letra a letra, con el cursor delante
repone_el_fondo:		; Deshace lo pintado, de lo ultimo a lo primero
	ld ix,(09095h)		;ab03   ; el final de la lista de fondos
	ld a,(ix+002h)		;ab07   ; su ancho
	cp 0ffh		;ab0a   ; es 0xFF? (su ancho)
	jr z,repone_el_fondo_3		;ab0c   ; si: adelante, a 0xAB41: el final de la lista de fondos
	ld e,(ix+000h)		;ab0e   ; donde estaba
	ld d,(ix+001h)		;ab11   ; donde estaba, byte alto
	ld b,(ix+002h)		;ab14   ; su ancho
	ld c,(ix+003h)		;ab17   ; sus lineas
	ld l,(ix+004h)		;ab1a   ; donde se guardo
	ld h,(ix+005h)		;ab1d   ; donde se guardo, byte alto
repone_el_fondo_1:
	push de			;ab20   ; guarda DE: el bucle lo gasta
	ld b,(ix+002h)		;ab21   ; su ancho
repone_el_fondo_2:
	ld a,(hl)			;ab24   ; lee el byte que toca
	ld (de),a			;ab25   ; lo guarda donde apunta DE
	inc hl			;ab26   ; HL al byte siguiente, para la proxima
	inc de			;ab27   ; DE al byte siguiente, para la proxima
	djnz repone_el_fondo_2		;ab28   ; repite desde 0xAB24, B vueltas
	pop de			;ab2a   ; DE otra vez, como en 0xAB20
	push hl			;ab2b   ; guarda HL: hace falta para otra cosa
	ld hl,00014h		;ab2c   ; 0x0014: a lo que se suma
	add hl,de			;ab2f   ; 0x0014: a lo que se suma + DE
	ex de,hl			;ab30   ; HL pasa a DE, y al reves
	pop hl			;ab31   ; HL otra vez: el final de la lista de fondos
	dec c			;ab32   ; sus lineas - 1
	jr nz,repone_el_fondo_1		;ab33   ; no: atras, a 0xAB20: su ancho
	ld hl,(09095h)		;ab35   ; el final de la lista de fondos
	ld de,00006h		;ab38   ; 6: para sumarlo
	add hl,de			;ab3b   ; el final de la lista de fondos + 6: para sumarlo
	ld (09095h),hl		;ab3c   ; guarda el final de la lista de fondos
	jr repone_el_fondo		;ab3f   ; deshace lo pintado, de lo ultimo a lo primero
repone_el_fondo_3:
	ld hl,06a70h		;ab41
	ld (09095h),hl		;ab44   ; guarda el final de la lista de fondos
	ld hl,06a73h		;ab47
	ld (09098h),hl		;ab4a   ; guarda donde se guarda el fondo
	ret			;ab4d   ; fin de repone_el_fondo
hay_alguna_tecla:		; Z si no hay ninguna
	ld d,0f0h		;ab4e
hay_alguna_tecla_1:
	ld a,d			;ab50
	out (0aah),a		;ab51
	in a,(0a9h)		;ab53
	cp 0ffh		;ab55   ; es 0xFF?
	ret nz			;ab57   ; sale de hay_alguna_tecla si no es igual
	inc d			;ab58
	ld a,0f9h		;ab59
	cp d			;ab5b
	ret z			;ab5c   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;ab5d   ; atras, a 0xAB50
lee_el_mando:		; Teclado o palanca: disparo, izquierda, derecha, arriba y abajo
	ld a,(09006h)		;ab5f   ; si se juega con palanca
	and a			;ab62   ; es cero? (si se juega con palanca)
	ld c,000h		;ab63
	jr z,$+43		;ab65   ; si: las elegidas, sin la de parar
	jp lee_la_palanca		;ab67   ; por el registro 14 del PSG

; ----------------------------------------------------------------------
; DATOS palanca_antigua: Otra lectura de la palanca, casi igual a la de
;   0xAC22; ningun salto llega
;   0xab6a..0xab90  (38 bytes)
DATA_palanca_antigua:
	defb 0a0h,03eh,0ffh,0d3h,0a1h,03eh,00eh,0d3h,0a0h,0dbh,0a2h,01fh,038h,002h,0cbh,0c9h	; ab6a  .>...>......8...
	defb 01fh,038h,002h,0cbh,0c1h,01fh,038h,002h,0cbh,0d9h,01fh,038h,002h,0cbh,0d1h,01fh	; ab7a  .8....8....8....
	defb 038h,002h,0cbh,0e1h,079h,0c9h	; ab8a

; ======================================================================
; CODIGO 0xab90..0xac4e  (190 bytes)
; ======================================================================


lee_las_cinco_teclas:		; Las elegidas, sin la de parar
	ld ix,08feeh		;ab90   ; bit y fila de las seis
	ld b,005h		;ab94   ; 5 vueltas
una_tecla_del_mando:		; Su bit y su fila
	ld a,(ix+001h)		;ab96   ; la fila de la tecla
	out (0aah),a		;ab99
	in a,(0a9h)		;ab9b
	and (ix+000h)		;ab9d   ; el bit de la tecla
	jr nz,una_tecla_del_mando_1		;aba0   ; no: adelante, a 0xABA3
	scf			;aba2   ; acarreo: una_tecla_del_mando dice que no
una_tecla_del_mando_1:
	rr c		;aba3   ; C: a la derecha, con el acarreo
	inc ix		;aba5   ; IX al byte siguiente
	inc ix		;aba7   ; IX al byte siguiente
	djnz una_tecla_del_mando		;aba9   ; repite desde 0xAB96, 5 vueltas: la fila de la tecla
	ld a,c			;abab
	rrca			;abac   ; A: gira a la derecha
	rrca			;abad   ; A: gira a la derecha
	rrca			;abae   ; A: gira a la derecha
	ret			;abaf   ; fin de una_tecla_del_mando
apunta_para_escribir:		; HL, la direccion de la VRAM
	di			;abb0   ; sin interrupciones mientras: al VDP
	push af			;abb1   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;abb2   ; al VDP
	ld a,l			;abb4
	out (099h),a		;abb5   ; al VDP
	ld a,h			;abb7
	and 07fh		;abb8   ; A: solo los bits de 0x7F
	or 040h		;abba   ; bit 6: es para escribir
	out (099h),a		;abbc   ; al VDP
	pop af			;abbe   ; A y banderas otra vez, como en 0xABB1
	ret			;abbf   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	di			;abc0   ; sin interrupciones mientras: al VDP
	in a,(099h)		;abc1   ; al VDP
	ld a,l			;abc3
	out (099h),a		;abc4   ; al VDP
	ld a,h			;abc6
	and 03fh		;abc7   ; solo 14 bits de direccion
	out (099h),a		;abc9   ; al VDP
	ret			;abcb   ; fin de apunta_para_leer
llena_la_vram:		; BC veces el valor A
	ex af,af'			;abcc   ; guarda A en el otro juego: HL, la direccion de la VRAM
	call apunta_para_escribir		;abcd   ; HL, la direccion de la VRAM
llena_la_vram_1:
	ex af,af'			;abd0   ; recupera el A guardado: a la VRAM
	out (098h),a		;abd1   ; a la VRAM
	ex af,af'			;abd3   ; guarda A en el otro juego
	dec bc			;abd4   ; BC, una vuelta menos
	ld a,b			;abd5   ; queda algo en BC?
	or c			;abd6   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;abd7   ; no: atras, a 0xABD0: a la VRAM
	ex af,af'			;abd9   ; recupera el A guardado
	ei			;abda   ; vuelven las interrupciones, y con ellas la musica
	ret			;abdb   ; fin de llena_la_vram
copia_a_la_vram:		; BC bytes de DE
	call apunta_para_escribir		;abdc   ; HL, la direccion de la VRAM
copia_a_la_vram_1:
	ld a,(de)			;abdf   ; lee el byte que toca: a la VRAM
	out (098h),a		;abe0   ; a la VRAM
	inc de			;abe2   ; DE al byte siguiente, para la proxima
	dec bc			;abe3   ; BC, una vuelta menos
	ld a,b			;abe4   ; queda algo en BC?
	or c			;abe5   ; cero si los dos bytes de BC lo son
	jr nz,copia_a_la_vram_1		;abe6   ; no: atras, a 0xABDF: a la VRAM
	ei			;abe8   ; vuelven las interrupciones, y con ellas la musica
	ret			;abe9   ; fin de copia_a_la_vram
sprites_de_16:		; Pantalla encendida, con sprites de 16
	ld e,0c2h		;abea
	jr enciende_la_pantalla_1		;abec   ; adelante, a 0xABF0: al VDP
enciende_la_pantalla:		; Registro 1 del VDP
	ld e,0e2h		;abee
enciende_la_pantalla_1:
	di			;abf0   ; sin interrupciones mientras: al VDP
	ex (sp),hl			;abf1   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;abf2   ; tiempo muerto: el VDP no va mas deprisa
	ld a,e			;abf3   ; la direccion de la VRAM, byte bajo
	out (099h),a		;abf4   ; al VDP
	ex (sp),hl			;abf6   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;abf7   ; tiempo muerto: el VDP no va mas deprisa
	ld a,081h		;abf8
	out (099h),a		;abfa   ; al VDP
	ei			;abfc   ; vuelven las interrupciones, y con ellas la musica
	ret			;abfd   ; fin de enciende_la_pantalla
apaga_la_pantalla:		; Y corta sus interrupciones
	di			;abfe   ; sin interrupciones mientras: al VDP
	in a,(099h)		;abff   ; al VDP
	ex (sp),hl			;ac01   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;ac02   ; tiempo muerto: el VDP no va mas deprisa
	ld a,082h		;ac03
	out (099h),a		;ac05   ; al VDP
	ex (sp),hl			;ac07   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;ac08   ; tiempo muerto: el VDP no va mas deprisa
	ld a,081h		;ac09
	out (099h),a		;ac0b   ; al VDP
	ret			;ac0d   ; fin de apaga_la_pantalla
limpia_la_pantalla:		; Dibujos a cero y todos los colores a A
	push af			;ac0e   ; guarda A y banderas mientras llama a llena_la_vram
	ld hl,00000h		;ac0f
	ld bc,01800h		;ac12
	xor a			;ac15   ; A a cero, para BC veces el valor A
	call llena_la_vram		;ac16   ; BC veces el valor A
	ld hl,02000h		;ac19
	ld bc,01800h		;ac1c
	pop af			;ac1f   ; A y banderas otra vez, como en 0xAC0E
	jr llena_la_vram		;ac20   ; BC veces el valor A
lee_la_palanca:		; Por el registro 14 del PSG
	ld a,007h		;ac22
	out (0a0h),a		;ac24   ; elige el registro del PSG
	ld a,(084e2h)		;ac26   ; la mezcla de los canales
	or 0c0h		;ac29   ; la mezcla de los canales, con los bits de 0xC0 puestos
	out (0a1h),a		;ac2b   ; su valor
	ld a,00eh		;ac2d
	out (0a0h),a		;ac2f   ; elige el registro del PSG
	in a,(0a2h)		;ac31
	rra			;ac33   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;ac34   ; si: adelante, a 0xAC38
	set 1,c		;ac36   ; pone el bit 1 de C
lee_la_palanca_1:
	rra			;ac38   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;ac39   ; si: adelante, a 0xAC3D
	set 0,c		;ac3b   ; pone el bit 0 de C
lee_la_palanca_2:
	rra			;ac3d   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;ac3e   ; si: adelante, a 0xAC42
	set 3,c		;ac40   ; pone el bit 3 de C
lee_la_palanca_3:
	rra			;ac42   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;ac43   ; si: adelante, a 0xAC47
	set 2,c		;ac45   ; pone el bit 2 de C
lee_la_palanca_4:
	rra			;ac47   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_5		;ac48   ; si: adelante, a 0xAC4C
	set 4,c		;ac4a   ; pone el bit 4 de C
lee_la_palanca_5:
	ld a,c			;ac4c
	ret			;ac4d   ; fin de lee_la_palanca

; ----------------------------------------------------------------------
; DATOS relleno: Bytes a 255 hasta la fase
;   0xac4e..0xacf8  (170 bytes)
DATA_relleno:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac4e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac5e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac6e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac7e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac8e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac9e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acae  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acbe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acce  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acde  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acee  ..........
