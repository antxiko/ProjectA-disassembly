#!/usr/bin/env python3
"""El cargador, un programa en BASIC. Lo que hace cada linea, en castellano y en ingles, sale de tools/lineas.tsv; el texto, de
tools/basic.py.

    programa.py              lo imprime
    programa.py genera       escribe src/cargador.bas (el texto) y src/cargador.asm (cada linea con sus bytes y lo que hace)
    programa.py comprueba    que el texto vuelve a dar los bytes, que no hay linea sin explicar ni nota de mas, y en que se va cada byte
                             de la cinta
"""
import os
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import formatos as F  # noqa: E402

NOTAS = {}
with open(os.path.join(AQUI, "lineas.tsv"), encoding="utf-8") as _f:
    for _l in _f.read().split("\n"):
        if _l:
            _n, _es, _en = _l.split("\t")
            assert int(_n) not in NOTAS, _l
            NOTAS[int(_n)] = (_es, _en)


def llano(s):
    """Sin tildes, para el listado; los katakana se quedan."""
    return unicodedata.normalize("NFC", "".join(c for c in unicodedata.normalize("NFD", s) if not 0x300 <= ord(c) < 0x370))


def genera():
    ls, fin = B.lineas(F.CARGADOR)
    src = os.path.join(F.RAIZ, "src")
    with open(os.path.join(src, "cargador.bas"), "w", encoding="utf-8", newline="\n") as f:
        f.write(B.listado())
    o = ["; Project A (Pony Inc., 1984) para MSX, en cinta: el cargador, programa en BASIC PA, %d lineas" % len(ls),
         "; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0.",
         "; El mismo programa, solo en texto: src/cargador.bas. El juego: src/projecta.asm", "; Generado por tools/programa.py", "", "\torg 0%04xh" % B.INICIO]
    for a, n, b in ls:
        o += ["", "; %s" % llano(NOTAS[n][0]), "l%d:\tdefw l%d_fin,%d\t\t;%04x   %d" % (n, n, n, a, n)]
        for i, f, t in B.ordenes(b):
            for k in range(i, f, 24):
                o.append("\tdefb %s\t;%04x%s" % (",".join("0%02xh" % x for x in b[k:min(f, k + 24)]), a + 4 + k, "   " + B.junta(t) if k == i else ""))
        o += ["\tdefb 000h", "l%d_fin:" % n]
    o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % fin, ""]
    with open(os.path.join(src, "cargador.asm"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(o))
    print("  src/cargador.bas: %d lineas; src/cargador.asm: %d renglones" % (len(ls), len(o)))


def comprueba():
    mal, hay = [], {n for _, n, _ in B.lineas(F.CARGADOR)[0]}
    with open(os.path.join(F.RAIZ, "src", "cargador.bas"), encoding="utf-8") as f:
        t = B.programa(f.read())
    if t != F.CARGADOR:
        mal.append("el texto no da los bytes del cargador")
    mal += ["linea sin explicar: %d" % n for n in sorted(hay - set(NOTAS))] + ["nota de una linea que no existe: %d" % n for n in sorted(set(NOTAS) - hay)]
    mal += ["nota vacia: %d" % n for n, v in NOTAS.items() if not all(v)]
    print("  cargador: %d lineas, todas explicadas; el texto da los mismos %d bytes" % (len(hay), len(t)) if not mal else "  cargador: con fallos")
    s = {"marcas, cabeceras y direcciones": 4 * 8 + 2 * 16 + 6, "el cargador": len(F.CARGADOR), "el juego": len(F.BIN),
         "ceros de relleno": len(F.RELLENO_BASIC) + len(F.RELLENO)}
    for q, v in s.items():
        print("    %-34s %6d" % (q, v))
    print("    %-34s %6d de %d" % ("total", sum(s.values()), len(F.TODO)))
    if sum(s.values()) != len(F.TODO) or any(F.RELLENO_BASIC + F.RELLENO):
        mal.append("no cuadran las cuentas de la cinta")
    for m in mal:
        print("  MAL: " + m)
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:] == ["genera"]:
        genera()
    elif sys.argv[1:] == ["comprueba"]:
        sys.exit(comprueba())
    else:
        sys.stdout.write(B.listado())
