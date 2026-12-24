#!/usr/bin/env python3
"""Project A (Pony Inc., 1984, cinta): donde esta cada cosa y como se lee.

La cinta lleva dos ficheros, los dos llamados PA: el cargador, un programa en BASIC, y el juego, un binario de 0x8400 a 0xF2FF que
arranca en 0x9000. G(a, n) da n bytes del juego por su direccion en la memoria del MSX.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import cinta  # noqa: E402

CINTA = os.path.join(RAIZ, "projecta.cas")
ORG, FIN, ARRANCA = 0x8400, 0xF2FF, 0x9000

with open(CINTA, "rb") as _f:
    TODO = _f.read()
_bas, _bin = cinta.ficheros(TODO)
assert (_bas["tipo"], _bin["tipo"], _bin["carga"], _bin["fin"], _bin["ejecuta"]) == ("basic", "binario", ORG, FIN, ARRANCA), "otra cinta"
BIN = _bin["datos"]
RELLENO = _bin["crudo"][6 + len(BIN):]


def _acaba(d):
    """Donde acaba el programa en BASIC: detras de los dos ceros."""
    a = 0
    while d[a] | d[a + 1] << 8:
        a = (d[a] | d[a + 1] << 8) - 0x8001
    return a + 2


CARGADOR = _bas["datos"][:_acaba(_bas["datos"])]
RELLENO_BASIC = _bas["datos"][len(CARGADOR):]


def G(a, n=1):
    """n bytes del juego desde la direccion a."""
    assert ORG <= a and a + n <= FIN + 1, hex(a)
    return BIN[a - ORG:a - ORG + n]


def P(a):
    """La palabra que hay en a."""
    return int.from_bytes(G(a, 2), "little")
