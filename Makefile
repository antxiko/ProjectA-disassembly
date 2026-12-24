# Project A (Pony Inc., 1984) - desensamblado
#
# Una cinta con dos ficheros, los dos llamados PA: el cargador en BASIC y el juego, un binario de 0x8400 a 0xF2FF que
# arranca en 0x9000.
#
# El orden: sacar los ficheros de la cinta -> trazar y generar los listados -> reensamblar los dos, volver a montar la cinta
# y comprobar que sale byte a byte -> las comprobaciones que el reensamblado NO cubre.
# La cinta no se distribuye: hace falta en la raiz projecta.cas, y `make comprueba` verifica su sha256.

JUEGO  = projecta
CAS    = projecta.cas
SHA    = e176d7060b8eda370a3640239fb64592cdc790eecfe9c6f3fa1b1703572a31b1
SRC    = src
WORK   = work
W      = $(WORK)
ORG    = 0x8400
TAM    = 0x6F00
ESPEJO = 0
CINTA  = $(W)/cinta
MONTA  = $(W)/monta
export JUEGO TAM ESPEJO W ORG

all: listado verify sanity

$(CAS):
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es la cinta de Project A (Pony Inc., 1984) para"
	@echo " MSX, 28806 bytes en formato .cas."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(CAS)
	@echo "$(SHA)  $(CAS)" | shasum -a 256 -c -

$(CINTA)/$(JUEGO).bin: $(CAS) tools/monta_cinta.py tools/cinta.py
	@echo "$(SHA)  $(CAS)" | shasum -a 256 -c -
	@python3 tools/monta_cinta.py extrae $(CINTA)

# El trazado sigue el flujo desde los puntos de entrada. Los que no se pueden
# deducir estaticamente -destinos de saltos indirectos- estan declarados en el
# .entries, cada uno con su justificacion.
$(W)/$(JUEGO).trace.json: $(CINTA)/$(JUEGO).bin $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).nocode
	python3 tools/z80trace.py $(CINTA)/$(JUEGO).bin $(ORG) $(SRC)/$(JUEGO).entries \
	        $(W)/$(JUEGO) $(SRC)/$(JUEGO).nocode

trace: $(W)/$(JUEGO).trace.json

listado: $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).notes
	python3 tools/mkasm.py $(CINTA)/$(JUEGO).bin $(ORG) $(W)/$(JUEGO).trace.json \
	        $(SRC)/$(JUEGO).notes $(WORK)/msx.sym $(SRC)/$(JUEGO).asm "Project A (Pony Inc., 1984)"
	python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: los dos listados dan los dos ficheros, y la cinta entera.
verify: comprueba $(CINTA)/$(JUEGO).bin
	@mkdir -p $(MONTA)
	@sh tools/verify_build.sh $(SRC)/$(JUEGO).asm $(CINTA)/$(JUEGO).bin $(ORG) sin $(MONTA)
	@sh tools/verify_build.sh $(SRC)/cargador.asm $(CINTA)/cargador.bin 0x8001 sin $(MONTA)
	@echo "== la cinta, montada con lo reensamblado =="
	@python3 tools/monta_cinta.py monta $(MONTA)

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como
# codigo. El binario sale identico igual, porque los bytes no cambian.
sanity: $(W)/$(JUEGO).trace.json
	@echo "=================================================================="
	@echo " ningun byte declarado como datos puede salir como codigo"
	@echo "=================================================================="
	@python3 tools/check_trace.py $(W)/$(JUEGO).trace.json $(SRC)/$(JUEGO).nocode
	@python3 tools/check_datos_como_codigo.py $(W) $(SRC)
	@echo "=================================================================="
	@echo " ningun punto de entrada puede caer dentro de una zona de datos"
	@echo "=================================================================="
	@python3 tools/check_entradas.py $(SRC)/$(JUEGO).entries $(SRC)/$(JUEGO).notes \
	        $(SRC)/$(JUEGO).nocode
	@python3 tools/check_notas.py $(SRC)/$(JUEGO).notes $(SRC)/$(JUEGO).asm
	@echo "=================================================================="
	@echo " ni un byte del juego sin asignar"
	@echo "=================================================================="
	@python3 tools/presupuesto.py $(W) $(SRC)
	@echo "=================================================================="
	@echo " ni una linea de BASIC sin explicar, ni un byte de la cinta"
	@echo "=================================================================="
	@python3 tools/programa.py comprueba

densidad:
	@python3 tools/densidad.py $(SRC)/$(JUEGO).asm

test:
	@python3 -m unittest tests.test_listado -v
	@$(PYIMG) -m unittest tests.test_juego -v

.PHONY: all comprueba trace listado verify sanity densidad test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (el python de Programs) y, menos las imagenes, la BIOS
# de un MSX1 japones (MSX_BIOS) y gcc.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
SALIDA ?= $(W)/web

imagenes:
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes

gif:
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja:
	$(PYIMG) tools/coteja.py

golpes:
	$(PYIMG) tools/banco.py

.PHONY: imagenes gif sonidos coteja golpes

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
