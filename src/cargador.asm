; ==========================================================================
; DESPERADO - MSX (Topo Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d2f0


; ======================================================================
; CODIGO 0xd2f0..0xd33a  (74 bytes)
; ======================================================================


arranque:		; Lo que llama el BASIC con DEFUSR=54000: pone RAM en las paginas 1 y 2, se copia a la 1 y salta alli
	di			;d2f0   ; Sin interrupciones de aqui en adelante
	call mapea_la_ram		;d2f1   ; Primero, RAM debajo de las paginas 1 y 2
	ld hl,0d33ah		;d2f4   ; El resto de este mismo bloque
	ld de,05000h		;d2f7   ; A la pagina 1, que acaba de quedar en RAM
	ld bc,00190h		;d2fa   ; 400 bytes; de aqui al final del bloque solo hay 341, los demas son lo que hubiera detras
	ldir		;d2fd   ; copia El resto de este mismo bloque en: A la pagina 1
	jp 05000h		;d2ff   ; Y a correr desde alli
mapea_la_ram:		; Deja RAM en las paginas 1 y 2, para tener 48 KB planos de 0x4000 a 0xFFFF
	ld hl,04000h		;d302   ; La pagina 1
	call busca_ram_en_la_pagina		;d305   ; prueba los 16 slots uno por uno y se queda con el primero que aguante una escritura en
	ld hl,08000h		;d308   ; La pagina 2
	call busca_ram_en_la_pagina		;d30b   ; prueba los 16 slots uno por uno y se queda con el primero que aguante una escritura en
	ret			;d30e   ; La pagina 0 se queda con la ROM, que es de donde sale el ENASLT que usa la busqueda
busca_ram_en_la_pagina:		; Prueba los 16 slots uno por uno y se queda con el primero que aguante una escritura en (HL)
	ld a,080h		;d30f   ; 0x80: slot primario 0, subslot 0, y el bit 7 puesto, que le dice a ENASLT que mire tambien el subslot
	ld c,004h		;d311   ; Cuatro slots primarios que recorrer
prueba_slot_primario:
	and 083h		;d313   ; Deja el bit 7 y el numero de slot primario, y pone a cero los dos bits de subslot
	ld b,004h		;d315   ; Cuatro subslots dentro de cada primario
prueba_este_slot:
	push af			;d317   ; guarda A y banderas mientras llama a la BIOS
	push bc			;d318   ; guarda BC mientras llama a la BIOS
	push hl			;d319   ; guarda HL mientras llama a la BIOS
	call 00024h		;d31a   ; BIOS ENASLT - Switches to specified slot and page definitively | Mapea el slot que dice A en la pagina donde cae HL
	pop hl			;d31d   ; HL otra vez: Escribe un valor en el primer byte
	ld (hl),020h		;d31e   ; Escribe un valor en el primer byte de la pagina...
	ld a,(hl)			;d320   ; ...y lo lee de vuelta
	cp 020h		;d321
	jr nz,no_hay_ram_aqui		;d323   ; Si no vuelve igual, ahi no hay RAM
	ld (hl),0fah		;d325   ; Y un segundo valor, distinto: con uno solo colaria una ROM que ya lo tuviera puesto
	ld a,(hl)			;d327   ; lee el byte que toca
	cp 0fah		;d328
	jr z,ram_encontrada		;d32a   ; Los dos han vuelto: es RAM, y se sale dejandola mapeada
no_hay_ram_aqui:
	pop bc			;d32c   ; BC otra vez: Siguiente subslot
	pop af			;d32d   ; A y banderas otra vez: Siguiente subslot
	add a,004h		;d32e   ; Siguiente subslot: son los bits 2 y 3 del identificador
	djnz prueba_este_slot		;d330   ; Los cuatro subslots
	inc a			;d332   ; Agotados, al siguiente slot primario
	dec c			;d333   ; Y los cuatro primarios
	jr nz,prueba_slot_primario		;d334   ; no: prueba_slot_primario
	ret			;d336   ; Si no encuentra RAM vuelve igual, con el ultimo slot que probo mapeado
ram_encontrada:
	pop bc			;d337   ; Deshace la pila de la vuelta en curso y sale sin tocar el mapeo
	pop af			;d338   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;d339   ; fin de ram_encontrada
