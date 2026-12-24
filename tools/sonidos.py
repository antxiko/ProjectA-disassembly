#!/usr/bin/env python3
"""Todos los sonidos, sacados ejecutando sus rutinas en tools/maquina.py. Lo que escriben en el PSG, con el momento exacto, va a
tools/psg_sintesis.py en tandas de 1/4410 de segundo: nada va con la interrupcion.

Uso: sonidos.py <carpeta_mp3>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina  # noqa: E402

HZ, RELOJ = 4410, 3579545
RUTINAS = {"fx_murcielago": (0x9535, 0), "fx_golpe_al_aire": (0x9569, 0), "fx_golpe_dado": (0x95B8, 0), "fx_pirata_vencido": (0x960B, 0),
           "fx_vida_perdida": (0x9653, 0), "fx_caida": (0x96B7, 0), "fx_remo": (0x970C, 0),
           "musica_empezar": (0xAF00, 0x94CE), "musica_fase_acabada": (0xAF00, 0x94E9), "musica_vida_perdida": (0xAF00, 0x9522)}
VUELVE = 0x9B21                                                        # un hueco de ceros: donde se para al volver


def graba(m, pc, de):
    m.sonidos()
    m.z.sp = m.z.sp - 2 & 0xFFFF
    m.mem[m.z.sp], m.mem[m.z.sp + 1] = VUELVE & 255, VUELVE >> 8
    m.z.pc, m.z.d, m.z.e = pc, de >> 8, de & 255
    t = m.reloj
    m.hasta(VUELVE)
    return [((x - t) & 0xFFFFFFFF, r, v) for x, r, v in m.sonidos()], m.reloj - t


def tandas(s, largo):
    n = largo * HZ // RELOJ + 1
    o = [[] for _ in range(n)]
    for t, r, v in s:
        o[min(n - 1, t * HZ // RELOJ)].append((r, v))
    return o


def todos():
    """{nombre: (escrituras, ciclos)}"""
    m = Maquina()
    m.enciende()
    e, r = m.guarda(), {}
    for n, x in RUTINAS.items():
        m.recupera(e)
        r[n] = graba(m, *x)
    return r


if __name__ == "__main__":
    import psg_sintesis as ps
    d = sys.argv[1] if len(sys.argv) > 1 else "work/web/audio"
    os.makedirs(d, exist_ok=True)
    for n, (s, largo) in todos().items():
        c = tandas(s, largo)
        assert not ps.sonido_mudo(c), n
        ps.a_mp3(ps.sintetiza(c + [[]] * 500, HZ, {7: 0xBF}), os.path.join(d, n + ".mp3"))
        print("%-22s %5.2f s  %4d escrituras" % (n, largo / RELOJ, len(s)))
