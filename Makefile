# Desperado (Topo Soft, 1987, MSX, cinta) - desensamblado
#
# Una cinta de dos caras: en la A, la presentacion, el cargador, la pantalla y el programa; en la B, las cinco fases y el final.
# Cada listado va en las direcciones donde se ejecuta.
#
# El orden: sacar los bloques -> trazar, juntar las notas y generar los listados -> reensamblar, volver a montar la cinta y comprobar
# que sale byte a byte -> lo que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz desperado.tsx.

SHA = 1df199151232a72f30896bb67c52cc8aa60d7bf2a90299eb9c251ce38165117c
CINTA = desperado.tsx
SRC  = src
W    = work
WORK = work
PY  ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= work/web
export MSX_BIOS W

MODS = topo cargador cargador2 pantalla figuras juego menu fase1 fase2 fase3 fase4 fase5 final
ANOTADOS = $(filter-out topo figuras menu,$(MODS))
ORG_topo = 0x9470
TAM_topo = 0x109E
TIT_topo = DESPERADO - MSX (Topo Soft) - la presentacion de Topo Soft
ORG_cargador = 0xD2F0
TAM_cargador = 0x004A
TIT_cargador = DESPERADO - MSX (Topo Soft) - el cargador
ORG_cargador2 = 0x5000
TAM_cargador2 = 0x0155
TIT_cargador2 = DESPERADO - MSX (Topo Soft) - el cargador, ya mudado
ORG_pantalla = 0x9B8C
TAM_pantalla = 0x30B4
TIT_pantalla = DESPERADO - MSX (Topo Soft) - la pantalla de carga
ORG_figuras = 0x4000
TAM_figuras = 0x0E88
TIT_figuras = DESPERADO - MSX (Topo Soft) - figuras y letras
ORG_juego = 0x7E00
TAM_juego = 0x2EF8
TIT_juego = DESPERADO - MSX (Topo Soft) - el programa
ORG_menu = 0xB7B0
TAM_menu = 0x2440
TIT_menu = DESPERADO - MSX (Topo Soft) - los dibujos del menu
ORG_fase1 = 0xACF8
TAM_fase1 = 0x50A1
TIT_fase1 = DESPERADO - MSX (Topo Soft) - la fase 1, el pueblo
ORG_fase2 = 0xACF8
TAM_fase2 = 0x50A1
TIT_fase2 = DESPERADO - MSX (Topo Soft) - la fase 2, el campo
ORG_fase3 = 0xACF8
TAM_fase3 = 0x50A1
TIT_fase3 = DESPERADO - MSX (Topo Soft) - la fase 3, la via del tren
ORG_fase4 = 0xACF8
TAM_fase4 = 0x50A1
TIT_fase4 = DESPERADO - MSX (Topo Soft) - la fase 4, el rio
ORG_fase5 = 0xACF8
TAM_fase5 = 0x50A1
TIT_fase5 = DESPERADO - MSX (Topo Soft) - la fase 5, la orilla
ORG_final = 0xACF8
TAM_final = 0x4395
TIT_final = DESPERADO - MSX (Topo Soft) - el final

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos

all: listado verify sanity

$(CINTA):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Desperado (Topo Soft, 1987) para MSX, la cinta entera (.tsx)."
	@echo "     sha256: $(SHA)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(CINTA) tools/monta_cinta.py tools/tsx_parse.py
	@echo "$(SHA)  $(CINTA)" | shasum -a 256 -c -
	@mkdir -p $(W)/cinta
	@$(PY) tools/tsx_parse.py $(CINTA) $(W)/cinta > $(W)/cinta/bloques.txt
	@$(PY) tools/monta_cinta.py prepara
	@touch $@

$(W)/%.trace.json: $(W)/.cinta $(SRC)/%.entries $(SRC)/%.nocode tools/z80trace.py
	$(PY) tools/z80trace.py $(W)/$*.raw $(ORG_$*) $(SRC)/$*.entries $(W)/$* $(SRC)/$*.nocode

trace: $(MODS:%=$(W)/%.trace.json)

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt $(SRC)/valores_*.json) $(MODS:%=$(W)/%.trace.json) tools/anota.py tools/contexto.py tools/valores.py
	$(PY) tools/anota.py
	@touch $@

$(ANOTADOS:%=$(SRC)/%.notes): $(W)/.notas ;

$(SRC)/%.asm: $(W)/%.trace.json $(SRC)/%.notes tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes tools/msx.sym $@ "$(TIT_$*)"

.PRECIOUS: $(W)/%.trace.json $(SRC)/%.notes

listado: $(MODS:%=$(SRC)/%.asm)

# La prueba que decide si el desensamblado es fiable: los listados dan los ficheros, y la cinta.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== la cinta, montada con lo reensamblado =="
	@$(PY) tools/monta_cinta.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@$(foreach m,$(MODS),echo "================ $(m)"; \
	  $(PY) tools/check_trace.py $(W)/$(m).trace.json $(SRC)/$(m).nocode && \
	  JUEGO=$(m) $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$(m).entries $(SRC)/$(m).notes $(SRC)/$(m).nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$(m).notes $(SRC)/$(m).asm && \
	  $(PY) tools/valida_c.py $(SRC)/$(m).asm $(SRC)/$(m).notes && \
	  JUEGO=$(m) ORG=$(ORG_$(m)) TAM=$(TAM_$(m)) $(PY) tools/presupuesto.py $(W) $(SRC) || exit 1;)

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG) y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego:
	$(PYIMG) -m unittest tests.test_juego -v

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio


JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
