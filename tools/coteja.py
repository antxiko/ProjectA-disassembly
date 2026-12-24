#!/usr/bin/env python3
"""Lo que dibuja tools/pantallas.py con los datos de la cinta, contra la pantalla del juego ejecutado (tools/maquina.py)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantallas as Q  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import LEE, Partida  # noqa: E402

PINTADO = 0xA182                                                       # Jackie y la cueva, pintados; los enemigos, del turno anterior


def distintos(m, s):
    return sum(a != b for a, b in zip(m.indices(), s.indices()))


def fijas():
    """{pantalla: pixeles distintos}"""
    m, r = Maquina(), {}
    m.enciende()
    m.hasta(0x99CC)
    r["portada"] = distintos(m, Q.portada())
    m.hasta(0x9A12)
    r["instrucciones"] = distintos(m, Q.instrucciones())
    m.hasta(0x9AEE)
    r["controles"] = distintos(m, Q.controles())
    m.pulsa("espacio")
    m.hasta(0x840B)
    r["la pregunta"] = distintos(m, Q.pregunta())
    m.pulsa()
    m.cuadros(10)
    m.pulsa("j")
    m.hasta(0x919E)
    m.pulsa()
    s = Q.marcador(Q.Pantalla())
    r["el marcador"] = distintos(m, s)
    m.hasta(0x9B40)
    r["la orilla"] = distintos(m, Q.orilla())
    return r


def de_la_partida(p):
    """La pantalla, dibujada con lo que dicen las variables."""
    w = p.m.mem
    s = Q.marcador(Q.Pantalla(), p.energia, p.m.w(0x9058), p.m.w(0x9044), p.quedan, p.fase, p.vidas)
    s.rayas(p.paso)
    s.pat[0x1200:0x1300] = bytes(w[0x8300:0x8400])
    for i, col, _, alt, fig, _, _ in p.enemigos():
        if w[0x9064]:                                                  # se pinta y luego se cambia de ala: en pantalla esta la otra
            s.figura_baja(fig ^ 1, col, ((alt + 0x68) & 0xFF) // 8, 0xD0)
        else:
            j = w[0x9082] == i
            s.figura(fig + 0x1C * j, col, 13, 0x50 if j else 0xD0)
    s.jackie(w[0x907A], y=0x68 + w[0x9076] - (256 if w[0x9076] else 0))
    return s


def jugando(turnos=1500, cada=7):
    """(pantallas miradas, con algo distinto, pixeles distintos en la peor, cuantas se dejan por haber enemigos encimados)"""
    p, n, mal, peor, dejadas = Partida(), 0, 0, 0, 0
    d = p.sigue()
    for t in range(turnos):
        p.m.mando(*(p.elige() if d == LEE else ()))
        if t % cada == 0 and 0 < p.paso < 200:                           # en el paso 0 aun falta el trozo que borro la barca
            p.m.hasta(PINTADO)
            c = sorted(e[1] for e in p.enemigos())
            if any(b - a < 11 for a, b in zip(c, c[1:])) or any(x > 0x35 for x in c):
                dejadas += 1
            else:
                k = distintos(p.m, de_la_partida(p))
                n, mal, peor = n + 1, mal + (k > 0), max(peor, k)
        d = p.sigue()
    return n, mal, peor, dejadas


if __name__ == "__main__":
    for k, v in fijas().items():
        print("  %-16s %d pixeles distintos" % (k, v))
    print("  jugando: %d pantallas, %d con algo distinto (la peor, %d pixeles); %d no miradas por ir enemigos encimados" % jugando())
