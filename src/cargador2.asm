; ==========================================================================
; DESPERADO - MSX (Topo Soft) - el cargador, ya mudado
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x05000


; ======================================================================
; CODIGO 0x5000..0x5154  (340 bytes)
; ======================================================================


lee_la_cinta:		; Guarda el buzon de cambios, y pantalla, figuras y programa
	ld hl,0dac0h		;5000
	ld de,0fde8h		;5003
	ld bc,0005eh		;5006
	ldir		;5009   ; copia BC bytes de HL a DE
	ld sp,07d00h		;500b
	ld ix,09b8ch		;500e
	ld de,03f3ch		;5012
	ld a,000h		;5015
	scf			;5017   ; acarreo: lee_la_cinta dice que no
	call lee_un_bloque		;5018   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,0cc40h		;501b
	ld de,04000h		;501e
	ld bc,00e88h		;5021
	ldir		;5024   ; copia BC bytes de HL a DE
	ld a,082h		;5026
	out (099h),a		;5028   ; al VDP
	and a			;502a   ; mira si A es cero
	and a			;502b   ; mira si A es cero
	ld a,081h		;502c
	out (099h),a		;502e   ; al VDP
	call 09b8ch		;5030
	ld a,0c2h		;5033
	out (099h),a		;5035   ; al VDP
	and a			;5037   ; mira si A es cero
	and a			;5038   ; mira si A es cero
	ld a,081h		;5039
	out (099h),a		;503b   ; al VDP
	di			;503d   ; sin interrupciones mientras: la LD-BYTES del Spectrum
	ld ix,088b8h		;503e
	ld de,05338h		;5042
	ld a,000h		;5045
	scf			;5047   ; acarreo: lee_la_cinta dice que no
aplica_los_cambios:		; Si en 0xFDE8 hay tres 0xC9, cambia los bytes que se le digan
	call lee_un_bloque		;5048   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,088b8h		;504b
	ld de,07e00h		;504e
	ld bc,02ef8h		;5051
	ldir		;5054   ; copia BC bytes de HL a DE
	ld bc,(0c350h)		;5056
	push bc			;505a   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;505b
	ld (0c350h),hl		;505e
	ld hl,0fde8h		;5061
	ld b,003h		;5064   ; 3 vueltas
aplica_los_cambios_1:
	ld a,(hl)			;5066   ; lee el byte que toca
	cp 0c9h		;5067
	jp nz,mira_el_otro_buzon		;5069   ; no: vidas y fase, por 0xC350
	inc hl			;506c   ; HL al byte siguiente, que es el que toca
	djnz aplica_los_cambios_1		;506d   ; repite desde 0x5066, 3 vueltas
	ld b,(hl)			;506f
	inc hl			;5070   ; HL al byte siguiente, que es el que toca
aplica_los_cambios_2:
	ld e,(hl)			;5071   ; E, byte bajo de la direccion leida
	inc hl			;5072   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;5073   ; D, byte alto de la direccion leida
	inc hl			;5074   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;5075   ; lee el byte que toca
	inc hl			;5076   ; HL al byte siguiente, para la proxima
	ld (de),a			;5077   ; lo guarda donde apunta DE
	djnz aplica_los_cambios_2		;5078   ; repite desde 0x5071, B vueltas
mira_el_otro_buzon:		; Vidas y fase, por 0xC350
	ld a,(0c350h)		;507a
	cp 0c9h		;507d
	jr nz,mira_el_otro_buzon_1		;507f   ; no: adelante, a 0x5086
	ld a,0a7h		;5081
	ld (09964h),a		;5083
mira_el_otro_buzon_1:
	ld a,(0c351h)		;5086
	cp 006h		;5089
	jr nc,mira_el_otro_buzon_2		;508b   ; no: adelante, a 0x5094
	cp 000h		;508d
	jr z,mira_el_otro_buzon_2		;508f   ; si: adelante, a 0x5094
	ld (08cach),a		;5091
mira_el_otro_buzon_2:
	pop bc			;5094   ; BC otra vez, como en 0x505A
	ld (0c350h),bc		;5095
	jp 07e10h		;5099
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;509c   ; la rutina: apaga el motor y repone el borde
	push hl			;509f   ; guarda HL: se saca mas adelante, en otra parte
	push af			;50a0   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;50a1
	out (0abh),a		;50a3
	ld a,00eh		;50a5
	out (0a0h),a		;50a7   ; elige el registro del PSG
	pop af			;50a9   ; A y banderas otra vez, como en 0x50A0
	inc d			;50aa
	ex af,af'			;50ab   ; guarda A en el otro juego
	dec d			;50ac
	di			;50ad   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;50ae
	ld c,a			;50b0
	cp a			;50b1
lee_un_bloque_1:
	call lee_un_bloque_12		;50b2   ; adelante, a 0x5122
	jr nc,lee_un_bloque_1		;50b5   ; no: atras, a 0x50B2
	ld hl,00415h		;50b7
lee_un_bloque_2:
	djnz lee_un_bloque_2		;50ba   ; repite desde 0x50BA, B vueltas
	dec hl			;50bc
	ld a,h			;50bd   ; queda algo en HL?
	or l			;50be   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;50bf   ; no: atras, a 0x50BA
	call lee_un_bloque_11		;50c1   ; adelante, a 0x511E
	jr nc,lee_un_bloque_1		;50c4   ; no: atras, a 0x50B2
lee_un_bloque_3:
	ld b,09ch		;50c6
	call lee_un_bloque_11		;50c8   ; adelante, a 0x511E
	jr nc,lee_un_bloque_1		;50cb   ; no: atras, a 0x50B2
	ld a,0c6h		;50cd
	cp b			;50cf
	jr nc,lee_un_bloque_1		;50d0   ; no: atras, a 0x50B2
	inc h			;50d2
	jr nz,lee_un_bloque_3		;50d3   ; no: atras, a 0x50C6
lee_un_bloque_4:
	ld b,0c9h		;50d5
	call lee_un_bloque_12		;50d7   ; adelante, a 0x5122
	jr nc,lee_un_bloque_1		;50da   ; no: atras, a 0x50B2
	ld a,b			;50dc
	cp 0d4h		;50dd
	jr nc,lee_un_bloque_4		;50df   ; no: atras, a 0x50D5
	call lee_un_bloque_12		;50e1   ; adelante, a 0x5122
	ret nc			;50e4   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld h,000h		;50e5
	ld b,0b0h		;50e7
	jr lee_un_bloque_9		;50e9   ; adelante, a 0x5103
lee_un_bloque_5:
	ex af,af'			;50eb   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;50ec   ; no: adelante, a 0x50F3
	ld (ix+000h),l		;50ee
	jr lee_un_bloque_7		;50f1   ; adelante, a 0x50FD
lee_un_bloque_6:
	rr c		;50f3
	xor l			;50f5
	ret nz			;50f6   ; sale de lee_un_bloque si no es cero
	ld a,c			;50f7
	rla			;50f8
	ld c,a			;50f9
	inc de			;50fa   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;50fb   ; adelante, a 0x50FF
lee_un_bloque_7:
	inc ix		;50fd   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;50ff
	ex af,af'			;5100   ; guarda A en el otro juego
	ld b,0b2h		;5101
lee_un_bloque_9:
	ld l,001h		;5103
lee_un_bloque_10:
	call lee_un_bloque_11		;5105   ; adelante, a 0x511E
	ret nc			;5108   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld a,0cbh		;5109
	cp b			;510b
	rl l		;510c
	ld b,0b0h		;510e
	jp nc,lee_un_bloque_10		;5110   ; no: atras, a 0x5105
	ld a,h			;5113
	xor l			;5114
	ld h,a			;5115
	ld a,d			;5116   ; DE es cero?
	or e			;5117   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;5118   ; no: atras, a 0x50EB
	ld a,h			;511a
	cp 001h		;511b
	ret			;511d   ; sale con las banderas de esa comparacion de lee_un_bloque
lee_un_bloque_11:
	call lee_un_bloque_12		;511e   ; adelante, a 0x5122
	ret nc			;5121   ; sale de lee_un_bloque si la llamada vuelve con NC
lee_un_bloque_12:
	ld a,016h		;5122
lee_un_bloque_13:
	dec a			;5124
	jr nz,lee_un_bloque_13		;5125   ; no: atras, a 0x5124
	and a			;5127   ; mira si A es cero
lee_un_bloque_14:
	inc b			;5128
	nop			;5129
	ret z			;512a   ; sale de lee_un_bloque si es cero
	ld a,000h		;512b
	in a,(0a2h)		;512d
	cpl			;512f
	xor c			;5130
	and 080h		;5131
	jp z,lee_un_bloque_14		;5133   ; si: atras, a 0x5128
	ld a,c			;5136
	cpl			;5137
	ld c,a			;5138
	ld a,r		;5139
	and 00fh		;513b
	out (099h),a		;513d   ; al VDP
	ld a,087h		;513f
	out (099h),a		;5141   ; al VDP
	scf			;5143   ; acarreo: lee_un_bloque dice que no
	ret			;5144   ; sale con acarreo de lee_un_bloque
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;5145
	ld a,009h		;5147
	out (0abh),a		;5149
	ld a,001h		;514b
	out (099h),a		;514d   ; al VDP
	ld a,087h		;514f
	out (099h),a		;5151   ; al VDP
	ret			;5153   ; fin de fin_de_lectura

; ----------------------------------------------------------------------
; DATOS suelto_5154: Un cero al final del bloque
;   0x5154..0x5155  (1 bytes)
DATA_suelto_5154:
	defb 000h	; 5154
