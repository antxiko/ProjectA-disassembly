#!/usr/bin/env python3
"""Las imagenes que no se juegan, hechas con los datos de la cinta (tools/pantallas.py): pantallas, retrato, rotulo, figuras, letras y
la cueva entera.

Uso: imagenes.py <carpeta>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantallas as Q  # noqa: E402
from formatos import G  # noqa: E402
from maquina import imagen  # noqa: E402

JACKIE = tuple(range(0x01, 0x16))
PIRATA_IZQ, PIRATA_DER, JEFE = tuple(range(0x16, 0x24)), tuple(range(0x24, 0x32)), tuple(range(0x32, 0x40))


def por(im, e):
    from PIL import Image
    return im.resize((im.width * e, im.height * e), Image.NEAREST)


def casillas(d, ancho, color, e, sep=0):
    """Bytes de dibujo en filas de `ancho` casillas."""
    alto = len(d) // 8 // ancho
    w, o = ancho * (8 + sep) + sep, bytearray((ancho * (8 + sep) + sep) * (alto * (8 + sep) + sep))
    for i, v in enumerate(d):
        n = i // 8
        for x in range(8):
            if v >> (7 - x) & 1:
                o[(n // ancho * (8 + sep) + sep + i % 8) * w + n % ancho * (8 + sep) + sep + x] = color
    return por(imagen(bytes(o), w), e)


def figuras(cuales, color, por_fila=7, e=2, filas=(0, 5), hueco=8):
    """Las figuras de 40 x 40 en el orden en que van en la memoria."""
    w, h = 40 + hueco, (filas[1] - filas[0]) * 8 + hueco
    W, H = w * min(por_fila, len(cuales)) + hueco, h * -(-len(cuales) // por_fila) + hueco
    o = bytearray(W * H)
    for i, n in enumerate(cuales):
        d = G(Q.FIGURAS + 200 * n + 40 * filas[0], 40 * (filas[1] - filas[0]))
        for k, v in enumerate(d):
            y, x = k // 40 * 8 + k % 8 + hueco + i // por_fila * h, k % 40 // 8 * 8 + hueco + i % por_fila * w
            for b in range(8):
                if v >> (7 - b) & 1:
                    o[y * W + x + b] = color
    return por(imagen(bytes(o), W), e)


def barca():
    """La entrada: la popa y las dos figuras de Jackie remando, como las junta 0x919E."""
    from PIL import Image
    im = Image.new("P", (2 * 88 + 8, 40))
    for k, n in enumerate((0x43, 0x44)):
        s = Q.Pantalla()
        s.figura(0x42, 0x02, 14, 0xF0)
        s.figura(n, 0x0C, 14, 0xF0)
        im.putpalette(imagen(s.indices()).getpalette())
        im.paste(imagen(s.indices()).crop((8, 112, 88, 152)), (4 + 88 * k, 0))
    return por(im, 3)


def todas():
    r = {n: por(imagen(f().indices()), 2) for n, f in (("portada", Q.portada), ("instrucciones", Q.instrucciones), ("controles", Q.controles),
                                                       ("pregunta", Q.pregunta), ("orilla", lambda: _con_jackie(Q.orilla())))}
    r["retrato"] = casillas(G(0x8500, 12 * 128), 16, 15, 3)
    r["rotulo"] = casillas(G(0x8B80, 6 * 184), 23, 6, 3)
    r["jackie"] = figuras(JACKIE, 15)
    r["piratas"] = figuras(PIRATA_IZQ, 13)
    r["piratas_a_la_derecha"] = figuras(PIRATA_DER, 13)
    r["jefe"] = figuras(JEFE, 5)
    r["murcielago"] = figuras((0x40, 0x41), 13, e=4, filas=(2, 5))
    r["barca"] = barca()
    r["letras"] = casillas(G(Q.LETRAS, 72 * 8), 24, 15, 3, 1)
    r["hombrecito"] = casillas(G(Q.LETRAS + 8 * 0x3C, 8), 1, 15, 8)
    a, o = Q.cueva()
    r["cueva"] = imagen(o, a)
    r["cueva_partida"] = _partida(r["cueva"])
    return r


def _con_jackie(s):
    s.jackie(0x10)
    return s


def _partida(im):
    """La cueva en tres trozos, uno debajo de otro, al doble."""
    from PIL import Image
    w = im.width // 3
    o = Image.new("P", (w, im.height * 3 + 16))
    o.putpalette(im.getpalette())
    for k in range(3):
        o.paste(im.crop((k * w, 0, (k + 1) * w, im.height)), (0, k * (im.height + 8)))
    return por(o, 2)


if __name__ == "__main__":
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes"
    os.makedirs(d, exist_ok=True)
    for n, im in todas().items():
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("  %-22s %d x %d" % ((n,) + im.size))
