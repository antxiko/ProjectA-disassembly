#!/usr/bin/env python3
"""Banco de golpes: un enemigo quieto en cada columna, y cada golpe de Jackie contra el. Se escribe el enemigo en las tablas de 0x9014 y
siguientes y se mira que ha cambiado al llegar a 0xA169, antes de que los enemigos se muevan.

    banco.py        la tabla entera
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402
from partida import LEE  # noqa: E402

FIN_DE_JACKIE = 0xA169
GOLPES = {"punetazo": [P.PUNO], "patada": [P.PATADA, ()], "patada atras": [P.ATRAS, ()], "codazo": [P.CODAZO], "golpe al caido": [P.REMATE]}
PIE, CAIDO, GUARDIA_DER, GUARDIA_IZQ, BAJA_DER = 0x16, 0x23, 0x1A, 0x28, 0x1B


class Banco:
    def __init__(self, p):
        self.p, self.m = p, p.m
        self.m.hasta(LEE)
        self.m.mem[0x9064] = 0
        while p.paso < 30:
            self.m.mem[0x9080] = 200
            p.turno(P.ANDA)
        for _ in range(3):
            p.turno(())
        self.e = self.m.guarda()

    def prueba(self, teclas, col, fig=PIE, energia=200, altura=None, puntos=False):
        """(energia que pierde, puntos entre 10); con altura, un murcielago: (si muere, puntos)."""
        m, w = self.m, self.m.mem
        m.recupera(self.e)
        for k, q in enumerate(teclas):
            if k == len(teclas) - 1:
                for a, v in ((0x9014, col), (0x901A, 1), (0x902C, fig), (0x9032, energia), (0x9038, energia), (0x903E, 0), (0x9026, (-(altura or 0)) & 0xFF)):
                    w[a] = v
                w[0x9064] = int(altura is not None)
            else:
                w[0x9080] = 200
            m.mando(*q)
            a = m.w(0x9058)
            m.hasta(FIN_DE_JACKIE)
            if k < len(teclas) - 1:
                m.hasta(LEE)
        return (energia - w[0x9032] & 0xFF, m.w(0x9058) - a) if altura is None else (w[0x901A] == 0, m.w(0x9058) - a)

    def columnas(self, teclas, **k):
        """{columna: resultado} de las que alcanza."""
        r = {c: self.prueba(teclas, c, **k) for c in range(4, 0x24)}
        return {c: v for c, v in r.items() if v[0]}

    def voladora(self, col, **k):
        """En que turno del salto (1, el del impulso) hay que dar la patada para que llegue."""
        return [n for n in range(2, 9) if self.prueba([P.SALTA] + [()] * (n - 2) + [P.VOLADORA], col, **k)[0]]


if __name__ == "__main__":
    b = Banco(P.Partida())
    for n, t in GOLPES.items():
        f = CAIDO if n == "golpe al caido" else PIE
        print(n, {hex(c): v for c, v in b.columnas(t, fig=f).items()})
        for g in (GUARDIA_DER, GUARDIA_IZQ, BAJA_DER, 0x29):
            print("    guardia %02X" % g, {hex(c): v for c, v in b.columnas(t, fig=g).items()})
        for h in range(0, 56, 8):
            c = b.columnas(t, altura=h)
            if c:
                print("    murcielago a %d:" % h, {hex(c): v for c, v in c.items()})
    print("voladora, pirata:", {hex(c): b.voladora(c) for c in range(0x12, 0x1B)}, b.prueba([P.SALTA] + [()] * 4 + [P.VOLADORA], 0x16))
    print("voladora, murcielago en 0x18:", {h: b.voladora(0x18, altura=h) for h in range(0, 56, 8)})
