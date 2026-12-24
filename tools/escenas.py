#!/usr/bin/env python3
"""Los GIF: la cinta ejecutada (tools/maquina.py) y jugada con la palanca, al ritmo que sale de contar los ciclos. Donde se cambia algo
en la memoria para que una escena salga antes o sola, lo dice su descripcion.

Uso: escenas.py <carpeta> [escena ...]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import partida as P  # noqa: E402
from partida import FASE, FIN, LEE, MUERE, REMA, Partida  # noqa: E402
from vdp import Gif  # noqa: E402

MS = 1000 / 3579545
# con todo pintado: tras Jackie, al acabar el turno, y al ir a sonar o a esperar
FOTOS = (0xA179, 0x9B40, 0x9535, 0x9569, 0x95B8, 0x960B, 0x9653, 0x96B7, 0x970C, 0xAF3D, 0x9383, 0x9388, 0x94CA)


class Camara:
    def __init__(self, p, recorte=None, escala=1):
        self.p, self.gif, self.ant, self.recorte, self.escala = p, Gif(), None, recorte, escala

    def foto(self):
        m = self.p.m
        if self.ant:
            self.gif.pon(self.ant[0], (m.reloj - self.ant[1]) * MS / self.gif.ms)
        im = m.foto()
        if self.recorte:
            im = im.crop(self.recorte)
        if self.escala > 1:
            im = im.resize((im.width * self.escala, im.height * self.escala), 0)
        self.ant = (im, m.reloj)

    def hasta(self, *dirs, tope=4000):
        """Corre hasta una de esas direcciones, con una imagen en cada sitio de FOTOS."""
        while True:
            d = self.p.m.hasta(*set(FOTOS + dirs), tope=tope)
            if d in FOTOS:
                self.foto()
            if d in dirs:
                return d

    def turno(self, que):
        self.p.m.mando(*que)
        return self.hasta(LEE, MUERE, FASE, FIN, REMA)

    def guarda(self, ruta, cola=30):
        self.foto()
        self.gif.pon(self.ant[0], cola)
        self.gif.guarda(ruta)
        print("  %-26s %4d imagenes, %5.1f s, %d KB" % (os.path.basename(ruta), len(self.gif), sum(self.gif.durs) / 1000, os.path.getsize(ruta) // 1024), flush=True)


_M = None


def nueva():
    """Una partida recien empezada, en el primer turno (una maquina por proceso)."""
    global _M
    if _M is None:
        p = Partida()
        p.m.hasta(REMA)
        _M = (p.m, p.m.guarda())
        p.m.recupera(_M[1])
    _M[0].recupera(_M[1])
    _M[0].mando()
    _M[0].pulsa()
    return Partida(_M[0])


def en_la_fase(n, jefe=False, sin_murcielagos=True):
    """Principio de la fase n: la fase y el nivel se ponen al volver a entrar en 0x915D."""
    p = nueva()
    m = p.m
    niv = 0
    for _ in range(n - 1):
        niv = niv + 1 if niv < 10 else 7
    m.z.pc = 0x915D
    m.mem[0x905C], m.mem[0x905E] = n - 1, niv
    m.hasta(LEE)
    if sin_murcielagos:
        a_los_piratas(p)
    if jefe:
        m.mem[0x9068] = 1
    return p


def a_los_piratas(p):
    """Anda 40 pasos sin que salga nadie: ni murcielagos (0x9064 a 0) ni, de momento, piratas (0x9080, los turnos que faltan)."""
    p.m.mem[0x9064] = 0
    while p.paso < 40:
        p.m.mem[0x9080] = 200
        p.turno(P.ANDA)
    p.m.mem[0x9080] = 5


# ---------------------------------------------------------------- las escenas
def entrada():
    p = nueva()
    c = Camara(p)
    c.foto()
    c.hasta(LEE)
    for _ in range(4):
        c.turno(P.QUIETO)
    c.guarda(RUTA % "entrada")


def movimiento(nombre, turnos):
    """Jackie solo: al enemigo siguiente se le ponen siempre 200 turnos de espera (0x9080)."""
    p = nueva()
    p.m.hasta(LEE)
    a_los_piratas(p)
    p.m.mem[0x9080] = 200
    for _ in range(3):
        p.turno(P.QUIETO)
    c = Camara(p, (24, 72, 176, 160), 2)
    c.foto()
    for q in turnos:
        p.m.mem[0x9080] = 200
        c.turno(q)
    c.guarda(RUTA % nombre, 0)


def movimientos():
    q = P.QUIETO
    for n, t in (("anda", [P.ANDA] * 12), ("retrocede", [P.VUELVE] * 12), ("salta", [P.SALTA] + [q] * 9), ("patada_voladora", [P.SALTA, P.PATADA] + [q] * 8),
                 ("punetazos", [P.PUNO] * 8 + [q]), ("patada", [P.PATADA, P.PATADA, q, q]), ("patada_atras", [P.ATRAS, P.ATRAS, q, q]),
                 ("codazo", [P.CODAZO, q, q]), ("golpe_al_caido", [P.REMATE, q, q]), ("se_agacha", [P.AGACHA] * 4 + [q] * 3), ("guardia_alta", [P.GUARDIA] * 4 + [q] * 3)):
        movimiento(n, t)


def murcielagos():
    """La primera parte de la fase 1, jugada."""
    p = nueva()
    p.m.hasta(LEE)
    c, d = Camara(p), LEE
    c.foto()
    while p.b(0x9064):
        d = c.turno(p.elige())
        assert d == LEE
    c.guarda(RUTA % "murcielagos")


def mordisco():
    p = nueva()
    p.m.hasta(LEE)
    while not [e for e in p.enemigos() if 0x15 < e[1] < 0x1C and e[3] in (0xE0, 0xE8, 0xF0, 0xF8, 0)]:
        p.turno(P.QUIETO)
    c, e = Camara(p), p.energia
    c.foto()
    while p.energia > e - 50:
        c.turno(P.QUIETO)
    for _ in range(12):
        c.turno(P.QUIETO)
    c.guarda(RUTA % "mordisco")


def piratas():
    """La segunda parte de la fase 1, desde que se van los murcielagos hasta que cae el primer pirata."""
    p = nueva()
    p.m.hasta(LEE)
    while p.b(0x9064):
        p.turno(p.elige())
    c, q = Camara(p), p.quedan
    c.foto()
    while p.quedan > q - 1:
        c.turno(p.elige())
    for _ in range(5):
        c.turno(P.QUIETO)
    c.guarda(RUTA % "piratas")


def jefe():
    """El jefe de la fase 1, jugado desde que sale, y el final de la fase."""
    p = nueva()
    p.m.hasta(LEE)
    while p.m.mem[0x9082] == 0xFF:
        p.turno(p.elige())
    c = Camara(p)
    c.foto()
    while c.turno(p.elige()) != FASE:
        pass
    c.hasta(REMA)
    c.guarda(RUTA % "jefe", 0)


def golpes_del_pirata():
    """Jackie quieto, sin defenderse, hasta que lo tumban y lo rematan. Sin tocar la memoria."""
    p = nueva()
    p.m.hasta(LEE)
    while p.b(0x9064):
        p.turno(p.elige())
    while p.energia > 170:
        p.turno(P.QUIETO)
    c = Camara(p)
    c.foto()
    while c.turno(P.QUIETO) != MUERE:
        pass
    c.hasta(LEE)
    c.guarda(RUTA % "tumbado_y_rematado")


def al_agua():
    p = nueva()
    p.m.hasta(LEE)
    for _ in range(3):
        p.turno(P.ANDA)
    c = Camara(p)
    c.foto()
    while c.turno(P.VUELVE) != MUERE:
        pass
    c.hasta(LEE)
    for _ in range(3):
        c.turno(P.QUIETO)
    c.guarda(RUTA % "al_agua")


def fin():
    """La ultima vida: las otras dos se quitan en la memoria (0x905A)."""
    p = nueva()
    p.m.hasta(LEE)
    p.m.mem[0x905A] = 1
    c = Camara(p)
    c.foto()
    while c.turno(P.VUELVE) != MUERE:
        pass
    c.hasta(0xA41D)
    c.foto()
    c.guarda(RUTA % "game_over", 180)


def jefe_que_se_muere(n, nombre, turnos=14, pirata=False):
    p = en_la_fase(n, jefe=not pirata)
    while not p.enemigos() and not p.puntos:
        e = p.m.guarda()
        d = p.turno(P.QUIETO)
    p.m.recupera(e)
    c = Camara(p)
    c.foto()
    for _ in range(turnos):
        d = c.turno(P.QUIETO)
        if d == FASE:
            c.hasta(REMA)
            break
    c.guarda(RUTA % nombre)


def jefe_fase_5():
    """Fase 5 puesta en la memoria, sin murcielagos y con un solo pirata por salir."""
    jefe_que_se_muere(5, "jefe_fase_5")


def jefe_fase_7():
    jefe_que_se_muere(7, "jefe_fase_7", 60)


def piratas_fase_10():
    """Fase 10 puesta en la memoria y sin murcielagos: los piratas caen solos."""
    jefe_que_se_muere(10, "piratas_fase_10", 110, True)


def pirata_al_agua():
    """Un pirata a la izquierda de Jackie, que anda hacia la orilla: como no caben los dos en el mismo sitio (0xAB1C), lo empuja al agua.
    Sin murcielagos (0x9064)."""
    p = nueva()
    p.m.hasta(LEE)
    p.m.mem[0x9064] = 0
    while p.paso < 24:
        p.turno(P.ANDA)
    q = p.quedan
    for _ in range(4000):
        if p.quedan < q:
            q = p.quedan
        if p.energia > 250 and any(0x0C <= x[1] <= 0x0E and x[4] < 0x2F for x in p.enemigos()) and not any(0x12 < x[1] < 0x24 for x in p.enemigos()):
            e = p.m.guarda()
            d = LEE
            while d == LEE and p.paso > -1:
                d = p.turno(P.VUELVE)
            for _ in range(6):
                d = p.turno(P.AGACHA) if d == LEE else d
            bien = d == LEE and p.quedan < q
            p.m.recupera(e)
            if bien:
                break
        p.turno(p.piratas(0))
    c = Camara(p)
    c.foto()
    while p.paso > -1:
        c.turno(P.VUELVE)
    for _ in range(8):
        c.turno(P.AGACHA)
    c.guarda(RUTA % "pirata_al_agua")


ESCENAS = (entrada, movimientos, murcielagos, mordisco, piratas, jefe, golpes_del_pirata, al_agua, fin, jefe_fase_5, jefe_fase_7, piratas_fase_10, pirata_al_agua)

if __name__ == "__main__":
    RUTA = os.path.join(sys.argv[1], "%s.gif")
    os.makedirs(sys.argv[1], exist_ok=True)
    for f in ESCENAS:
        if len(sys.argv) < 3 or f.__name__ in sys.argv[2:]:
            f()
