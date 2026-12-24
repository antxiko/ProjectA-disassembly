#!/usr/bin/env python3
"""Project A jugado solo, con lo que dice el listado: cada turno se para en 0x9B9F, justo antes de leer el mando, mira las tablas de los
enemigos y elige un movimiento de la palanca. No toca la memoria.

    partida.py [FASES]      juega desde la portada y cuenta lo que pasa, fase a fase
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import maquina as M  # noqa: E402

LEE, MUERE, FASE, FIN, REMA, TUMBADO = 0x9B9F, 0xA3C6, 0xAC43, 0xA40D, 0x919E, 0x9B62
PUNO, PATADA, ATRAS, CODAZO, REMATE, AGACHA, SALTA, ANDA, VUELVE, GUARDIA, QUIETO, VOLADORA = (
    ("arriba", "derecha"), ("abajo", "derecha"), ("abajo", "izquierda"), ("arriba", "izquierda"), ("abajo", "boton"), ("abajo",), ("arriba",),
    ("derecha",), ("izquierda",), ("boton",), (), ("abajo", "derecha"))


class Partida:
    def __init__(self, m=None, espera=30):
        self.m = m or M.Maquina()
        if m is None:
            self.m.enciende()
            self.hasta_la_partida(espera)
        self.que = []

    def hasta_la_partida(self, espera=30):
        """La portada, ESPACIO y la J de JOYSTICK."""
        self.m.cuadros(espera)
        self.m.pulsa("espacio")
        self.m.hasta(0x840B)
        self.m.pulsa()
        self.m.cuadros(10)
        self.m.pulsa("j")
        self.m.hasta(REMA)
        self.m.pulsa()

    # ------------------------------------------------------------ lo que hay en la memoria
    def b(self, a):
        return self.m.mem[a]

    energia = property(lambda s: s.m.w(0x906A))
    puntos = property(lambda s: s.m.w(0x9058) * 10)
    vidas = property(lambda s: s.m.mem[0x905A])
    fase = property(lambda s: s.m.w(0x905C))
    nivel = property(lambda s: s.m.w(0x905E))
    quedan = property(lambda s: s.m.w(0x9068))
    figura = property(lambda s: s.m.mem[0x907A])
    altura = property(lambda s: -s.m.mem[0x9076] & 0xFF)

    @property
    def paso(self):
        w = self.m.w(0x9066)
        return w - 65536 if w & 0x8000 else w

    def enemigos(self):
        """[(numero, columna, rumbo, altura, figura, energia, accion)] de los que hay."""
        w = self.m.mem
        return [(i,) + tuple(w[t + 2 * i] for t in (0x9014, 0x901A, 0x9026, 0x902C, 0x9032, 0x903E)) for i in range(3) if w[0x901A + 2 * i]]

    # ------------------------------------------------------------ que hacer
    def murcielagos(self):
        e = sorted(x for x in self.enemigos() if x[1] >= 0x12)
        e.sort(key=lambda x: x[1])
        pie = self.figura == 0x10
        for _, col, _, alt, *_ in e:
            h = -alt & 0xFF
            if h >= 40:
                continue                                              # pasan por encima
            if h == 24 and 0x16 <= col - 0 <= 0x19:
                return PUNO
            if h == 16 and 0x18 <= col <= 0x1C:                       # la pierna sale un turno despues: dos columnas menos
                return PATADA if pie and col in (0x19, 0x1A, 0x1B) else QUIETO
            if h == 0 and 0x12 <= col <= 0x19:
                return REMATE if pie and col <= 0x17 else QUIETO
            if h in (24, 32) and 0x13 <= col <= 0x18:
                return AGACHA
            if h == 8 and 0x15 <= col <= 0x1B:                        # solo se puede saltar
                return SALTA if pie and col <= 0x18 else QUIETO
        return ANDA

    def piratas(self, hasta_el_paso=60):
        e, pie, jefe = self.enemigos(), self.figura == 0x10, self.m.mem[0x9082]
        cerca = [x for x in e if 0x0C <= x[1] <= 0x18]
        for i, col, _, _, fig, _, _ in e:
            if fig == 0x23 and 0x12 <= col <= 0x17:
                return REMATE if pie else QUIETO
        if any(x[6] for x in cerca):
            return AGACHA                                             # va a pegar: agachado no da nada
        for i, col, _, _, fig, ene, _ in cerca:
            if fig in (0x1A, 0x1B, 0x28, 0x29) or 0x21 <= fig <= 0x23 or 0x2F <= fig:
                continue
            if 0x15 <= col <= 0x17 and (self.energia > 60 or i == jefe):
                return PUNO
            if col in (0x0D, 0x0E) and self.energia > 60:
                return ATRAS if pie else QUIETO
        if not cerca and self.paso < hasta_el_paso and self.energia > 200:
            return ANDA
        return QUIETO

    def elige(self):
        return self.murcielagos() if self.b(0x9064) else self.piratas()

    # ------------------------------------------------------------ jugar
    def sigue(self, tope=4000):
        """Hasta la proxima vez que se lea el mando, o lo que pase antes."""
        return self.m.hasta(LEE, MUERE, FASE, FIN, REMA, tope=tope)

    def turno(self, que):
        self.m.mando(*que)
        return self.sigue()

    def juega(self, fases=1, tope=6000, cuenta=print, elige=None):
        """Hasta acabar esas fases o las vidas. Devuelve la lista de lo que ha pasado."""
        for n in range(tope):
            d = self.sigue() if not n else self.turno((elige or self.elige)() if d == LEE else ())
            if d == REMA and self.paso != -42:
                continue
            if d != LEE:
                self.que.append((self.m.cuadro, d, self.fase, self.puntos, self.vidas, self.quedan, self.paso))
                if cuenta:
                    cuenta("  cuadro %d: %s, fase %d, %d puntos, %d vidas, quedan %d, paso %d" % (
                        self.m.cuadro, {MUERE: "pierde una vida", FASE: "fase acabada", FIN: "fin de la partida", REMA: "entra remando"}[d], *self.que[-1][2:]))
                if d == FASE and sum(q[1] == FASE for q in self.que) >= fases or d == FIN:
                    return self.que
        return self.que


if __name__ == "__main__":
    p = Partida()
    p.juega(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
