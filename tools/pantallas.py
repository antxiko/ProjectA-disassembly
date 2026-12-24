#!/usr/bin/env python3
"""Las pantallas del juego, dibujadas con los datos de la cinta y las mismas reglas que sus rutinas (no se ejecuta nada).

Pantalla() es una pantalla de SCREEN 2 vacia; letrero, figura, figura_baja, rayas, suelo y jackie son 0xB000, 0xB300, 0xAE00, 0xB40A,
0x9463 y 0xACE0. Las columnas van en medias casillas de 4 pixeles, como en el juego.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from formatos import G, P  # noqa: E402

FIGURAS, LETRAS, PLANO, ANCHO = 0xBD00, 0xB0C0, 0xB508, 290
RAYA = {(1, 0): 0xB3F2, (2, 0): 0xB3E2, (1, 1): 0xB3FA, (2, 1): 0xB3EA}
SEMILLA = P(0xB483)


def azar(semilla, n):
    """0xB480: (numero de 0 a n-1, semilla siguiente)."""
    s = semilla * 15625 - 1 & 0xFFFF
    return (s >> 8) * n >> 8, s


class Pantalla:
    def __init__(self):
        self.pat, self.col, self.spr = bytearray(0x1800), bytearray(b"\xf0" * 0x1800), []

    def colores(self, a, n, v):
        self.col[a:a + n] = bytes([v]) * n

    def trozo(self, b, c, bytes_, casillas, color):
        """Una fila de casillas en la columna b (medias) y la fila c."""
        a = c * 256 + (b // 2 * 8 or c)                                # un fallo del juego: en la primera casilla (0xB049 sale sin
        n = casillas * 8                                               # poner BC a 0) se corre tantas lineas como diga la fila
        if b % 2 == 0:
            self.pat[a:a + n] = bytes_
        else:
            for i, v in enumerate(bytes_):
                self.pat[a + i] = self.pat[a + i] & 0xF0 | v >> 4
                self.pat[a + i + 8] = v << 4 & 0xF0
            n += 8
        self.colores(a, n, color)

    def letra(self, n, b, c, color):
        self.trozo(b, c, G(LETRAS + 8 * (n - 0x20), 8), 1, color)

    def letrero(self, a, color):
        b, c = G(a, 2)
        a += 2
        while G(a)[0] != 0xFD:
            self.letra(G(a)[0], b, c, color)
            a, b = a + 1, b + 2

    def cifras(self, v, n, b, c, color):
        for i in range(n):
            self.letra(0x30 + v // 10 ** (n - 1 - i) % 10, b + 2 * i, c, color)

    def figura(self, n, b, c, color, filas=range(5)):
        for k, f in enumerate(filas):
            self.trozo(b, c + k, G(FIGURAS + 200 * n + 40 * f, 40), 5, color)

    def figura_baja(self, n, b, c, color):
        self.figura(n, b, c + 2, color, range(2, 5))

    def rayas(self, paso):
        for f in range(7):
            v = G(PLANO + ANCHO * f + paso, 64)
            for x in range(32):
                a = (2 + f) * 256 + x * 8
                d = [G(RAYA[v[2 * x + q], q], 8) if v[2 * x + q] else bytes(8) for q in (0, 1)]
                self.pat[a:a + 8] = bytes(p | q for p, q in zip(*d))

    def suelo(self, medias):
        """64 medias casillas: None, agua; 0, llena; 1, con la junta."""
        for x in range(32):
            i, d = [{None: 0, 0: 15, 1: 14}[medias[2 * x + q]] for q in (0, 1)]
            self.pat[18 * 256 + 8 * x:18 * 256 + 8 * x + 8] = bytes([i << 4 | d]) * 8

    def barra(self, energia):
        ll, r = energia // 2 // 8, energia // 2 % 8
        for k in range(25):
            b = 0x0E + 2 * k
            self.letra(0x67 if k < ll else 0x5F + r if k == ll else 0x20, b, 0, 0x10 if k > ll else 0x60 if b < 0x18 else 0x20)

    def jackie(self, n, b=0x12, y=0x68):
        self.spr.append((n, b * 4, y))

    def indices(self):
        o = bytearray(256 * 192)
        for a in range(0x1800):
            p, c = self.pat[a], self.col[a]
            i = (a >> 8) * 2048 + (a & 7) * 256 + (a & 0xF8)
            for x in range(8):
                o[i + x] = c >> 4 if p >> (7 - x) & 1 else c & 15
        for n, x0, y0 in self.spr:
            for f in range(40):
                for x in range(40):
                    if G(FIGURAS + 200 * n + f // 8 * 40 + x // 8 * 8 + f % 8)[0] >> (7 - x % 8) & 1 and y0 + f < 192:
                        o[(y0 + f) * 256 + x0 + x] = 15
        return bytes(o)


def portada():
    s = Pantalla()
    s.colores(0, 0x700, 0x60)
    for f in range(6):
        s.pat[0x20 + 256 * f:0x20 + 256 * f + 184] = G(0x8B80 + 184 * f, 184)
    s.colores(0x800, 0xE00, 0xF0)
    for f in range(12):
        s.pat[0x810 + 256 * f:0x810 + 256 * f + 128] = G(0x8500 + 128 * f, 128)
    for a, c in ((0x974B, 0x70), (0x976C, 0x90), (0x977A, 0x50), (0x977F, 0xB0), (0x9931, 0x50)):
        s.letrero(a, c)
    return s


def instrucciones():
    s = portada()
    s.pat[0x800:0x1800] = bytes(0x1000)
    for a, c in ((0x978B, 0x70), (0x97A9, 0x70), (0x97FD, 0x70), (0x983E, 0x70), (0x9880, 0xF0)):
        s.letrero(a, c)
    return s


CONTROLES = ((0x04, 3, 0x07), (0x12, 3, 0x05), (0x20, 3, 0x0F), (0x04, 10, 0x01), (0x12, 10, 0x08), (0x20, 10, 0x01),
             (0x04, 17, 0x0D), (0x12, 17, 0x09), (0x20, 17, 0x0B), (0x2E, 17, 0x0E))


def controles():
    s = Pantalla()
    for a, c in ((0x9892, 0x70), (0x98A5, 0xA0), (0x98B9, 0xA0), (0x98CF, 0xA0), (0x98ED, 0x40), (0x98F9, 0xA0), (0x9903, 0x80), (0x990E, 0xA0),
                 (0x9918, 0x20), (0x9926, 0x20), (0x9880, 0xF0)):
        s.letrero(a, c)
    for b, c, n in CONTROLES:
        s.figura(n, b, c, 0xF0)
    return s


def pregunta():
    s = Pantalla()
    s.letrero(0x8424, 0xF0)
    return s


def marcador(s, energia=400, puntos=0, record=P(0x9044), quedan=5, fase=1, vidas=3):
    s.colores(0x200, 0x700, 0xC0)
    s.colores(0x1200, 0x100, 0x70)
    s.letrero(0x908C, 0xA0)
    s.letrero(0x90AF, 0xA0)
    s.barra(energia)
    for a, c in ((0x90D2, 0x50), (0x90DB, 0x80), (0x90E3, 0xD0), (0x90EE, 0x40), (0x90F8, 0x70), (0x9100, 0xC0), (0x910E, 0x60)):
        s.letrero(a, c)
    s.cifras(quedan, 2, 0x15, 22, 0x40)
    s.cifras(fase, 2, 0x30, 22, 0x70)
    s.cifras(vidas, 1, 0x1D, 23, 0x20)
    s.cifras(record * 10, 6, 0x32, 20, 0xA0)
    s.cifras(puntos * 10, 6, 0x10, 20, 0xA0)
    return s


def suelo_de_entrada(pasos=42, semilla=SEMILLA):
    """El suelo que entra mientras Jackie rema. Entra por la penultima media casilla; la ultima se queda siempre vacia (0x9489)."""
    o = [None] * 64
    for _ in range(pasos):
        v, semilla = azar(semilla, 2)
        o = o[1:63] + [v, None]
    return o


def orilla():
    """El primer turno de la partida: Jackie acaba de llegar."""
    s = marcador(Pantalla())
    s.rayas(0)
    s.suelo(suelo_de_entrada())
    s.figura(0, 0x0C, 14, 0x70)                                        # al borrar la barca se lleva la primera media casilla de suelo
    return s


def cueva():
    """La cueva entera, del paso -42 al 209: (ancho, indices). El suelo empieza en la media casilla 21."""
    izq, der = -42, 209 + 64
    ancho, o = (der - izq) * 4, None
    o = bytearray(ancho * 136)
    for f in range(7):
        for x in range(izq, der):
            v = G(PLANO + ANCHO * f + x)[0]
            if v:
                d = G(RAYA[v, x & 1], 8)
                for l in range(8):
                    for k in range(8):
                        if d[l] >> (7 - k) & 1:
                            o[(f * 8 + l) * ancho + ((x - (x & 1)) - izq) * 4 + k] = 12
    s = SEMILLA
    for x in range(21, der):
        v, s = azar(s, 2)
        for l in range(8):
            for k in range(4 - v):
                o[(128 + l) * ancho + (x - izq) * 4 + k] = 7
    return ancho, bytes(o)
