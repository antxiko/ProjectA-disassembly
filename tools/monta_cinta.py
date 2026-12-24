#!/usr/bin/env python3
"""La cinta, desmontada y vuelta a montar.

    monta_cinta.py extrae CARPETA    saca los dos ficheros: cargador.bin (el BASIC, sin su relleno) y projecta.bin (0x8400-0xF2FF)
    monta_cinta.py monta CARPETA     con los dos ya REENSAMBLADOS vuelve a montar el .cas y lo compara byte a byte

Como va: marca de 8 bytes, cabecera de 16 (diez veces el tipo y seis letras de nombre), marca y contenido. El de un binario empieza
por tres direcciones: donde empieza, donde acaba y donde arranca. Detras de cada contenido, ceros de relleno.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import cinta  # noqa: E402
import formatos as F  # noqa: E402

NOMBRE = b"PA    "


def monta(bas, juego):
    o = cinta.SINCRO + b"\xd3" * 10 + NOMBRE + cinta.SINCRO + bas + bytes(len(F.RELLENO_BASIC))
    o += cinta.SINCRO + b"\xd0" * 10 + NOMBRE + cinta.SINCRO
    return o + b"".join(w.to_bytes(2, "little") for w in (F.ORG, F.FIN, F.ARRANCA)) + juego + bytes(len(F.RELLENO))


def main(orden, carpeta):
    os.makedirs(carpeta, exist_ok=True)
    rutas = [os.path.join(carpeta, n + ".bin") for n in ("cargador", "projecta")]
    if orden == "extrae":
        for r, d in zip(rutas, (F.CARGADOR, F.BIN)):
            with open(r, "wb") as g:
                g.write(d)
        return 0
    b = []
    for r in rutas:
        with open(r, "rb") as g:
            b.append(g.read())
    m = monta(*b)
    print("  %d bytes montados, %d en la cinta: %s" % (len(m), len(F.TODO), "IGUALES" if m == F.TODO else "DISTINTAS"))
    return 0 if m == F.TODO else 1


if __name__ == "__main__":
    sys.exit(main(*sys.argv[1:]))
