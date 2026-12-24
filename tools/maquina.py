#!/usr/bin/env python3
"""La cinta ejecutada: un MSX1 (tools/maquina.c, compilado y manejado con ctypes) con la BIOS y el BASIC de un ordenador japones de
verdad, 32 KB que no se distribuyen (variable MSX_BIOS, o la de la carpeta de abajo).

    m = Maquina(); m.enciende()      escribe CLOAD y RUN y la cinta entra entera, cargador incluido; se para al ir a ejecutar 0x9000
"""
import ctypes as ct
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
import vdp  # noqa: E402

FUENTE, DLL = os.path.join(AQUI, "maquina.c"), os.path.join(RAIZ, "work", "maquina.dll")
GCC = r"C:\msys64\mingw64\bin\gcc.exe"
JAPONESA = "FERPECT/FERPECT MSX1/MSX MSX - Firmware/National Matsushita CF-3300 MSX BIOS + BASIC v1.0 (1984)(Matsushita Electric Industrial)(JP)[MSX1.rom].rom"
CICLOS_CUADRO = 228 * 262
TECLAS = {"shift": (6, 0), "stop": (7, 4), "return": (7, 7), "espacio": (8, 0), "izquierda": (8, 4), "arriba": (8, 5), "abajo": (8, 6), "derecha": (8, 7),
          "2": (0, 2), ":": (2, 0)}
TECLAS.update({c: ((22 + i) // 8, (22 + i) % 8) for i, c in enumerate("abcdefghijklmnopqrstuvwxyz")})


def bios():
    # bajo make, "~" puede ser otra carpeta: se busca tambien tres por encima del proyecto
    for r in (os.environ.get("MSX_BIOS"), os.path.join(os.path.expanduser("~/Documents"), JAPONESA), os.path.join(RAIZ, "..", "..", "..", JAPONESA)):
        if r and os.path.exists(r):
            with open(r, "rb") as f:
                return f.read()[:0x8000]
    return None


class Z(ct.Structure):
    _fields_ = [(n, ct.c_uint16) for n in ("pc", "sp", "ix", "iy")] + [(n, ct.c_uint8) for n in "a f b c d e h l a2 f2 b2 c2 d2 e2 h2 l2 iff im halt r".split()]


class Maquina:
    def __init__(self):
        if not os.path.exists(DLL) or os.path.getmtime(DLL) < os.path.getmtime(FUENTE):
            subprocess.check_call([GCC, "-O2", "-shared", "-o", DLL, FUENTE], env=dict(os.environ, PATH=os.path.dirname(GCC) + os.pathsep + os.environ["PATH"]))
        d = self.d = ct.CDLL(DLL)                                      # una maquina por proceso
        v = self._v = lambda n, t: t.in_dll(d, n)                      # noqa: E731
        self.mem, self.vram, self.vr = v("ram", ct.c_uint8 * 65536), v("vram", ct.c_uint8 * 16384), v("vr", ct.c_uint8 * 8)
        self.teclas, self.z, self.psg = v("teclas", ct.c_uint8 * 16), v("z", Z), v("psg", ct.c_uint8 * 16)
        self.visto, self.leido = v("visto", ct.c_uint8 * 65536), v("leido_de", ct.c_uint8 * 65536)
        self._son, self._sont, self._ns = v("sonido", ct.c_uint32 * (1 << 20)), v("sonido_t", ct.c_uint32 * (1 << 20)), v("n_sonido", ct.c_int)
        self._cuadro, self._reloj = v("cuadro", ct.c_int64), v("reloj", ct.c_int64)
        self._para, self._parado = v("para", ct.c_uint8 * 65536), v("parado", ct.c_int)
        self.palanca, self.azar = v("palanca", ct.c_uint8), v("azar", ct.c_int)
        b = bios()
        assert b, "hace falta la ROM de una BIOS japonesa de MSX1 con su BASIC (variable MSX_BIOS)"
        ct.memmove(v("bios", ct.c_uint8 * 0x8000), b, 0x8000)
        c = F.TODO
        ct.memmove(v("cinta", ct.c_uint8 * 65536), c, len(c))
        d.prepara()
        v("n_cinta", ct.c_int).value = len(c)
        t = v("trampa", ct.c_int * 3)
        for i, e in enumerate((0xE1, 0xE4, 0xE7)):
            assert b[e] == 0xC3
            t[i] = b[e + 1] | b[e + 2] << 8
        self.palanca.value, self.azar.value = 0x3F, -1

    cuadro = property(lambda s: s._cuadro.value)
    reloj = property(lambda s: s._reloj.value)

    def w(self, a):
        return self.mem[a] | self.mem[a + 1] << 8

    def cuadros(self, n):
        self.d.corre(n)

    def hasta(self, *dirs, tope=20000):
        """Corre hasta que toque ejecutar una de esas direcciones (si ya esta en ella, hasta la proxima vez) y devuelve cual."""
        for n in dirs:
            self._para[n] = 1
        self.d.corre(tope)
        for n in dirs:
            self._para[n] = 0
        assert self._parado.value >= 0, "no llega a %s en %d cuadros: PC = %04X" % (["%04X" % x for x in dirs], tope, self.z.pc)
        return self._parado.value

    # ------------------------------------------------------------ el teclado
    def pulsa(self, *que):
        """Esas teclas apretadas, y ninguna mas."""
        for i in range(16):
            self.teclas[i] = 0xFF
        for q in que:
            f, b = TECLAS[q]
            self.teclas[f] &= ~(1 << b) & 0xFF

    def toca(self, *que, dura=4, suelta=4):
        self.pulsa(*que)
        self.cuadros(dura)
        self.pulsa()
        self.cuadros(suelta)

    # ------------------------------------------------------------ arrancar
    def enciende(self, cinta=None):
        """Enciende, escribe CLOAD, luego RUN, y deja que entre la cinta entera. Se para en 0x9000, con el juego recien cargado."""
        if cinta:
            with open(cinta, "rb") as f:
                c = f.read()
            ct.memmove(self._v("cinta", ct.c_uint8 * 65536), c, len(c))
            self._v("n_cinta", ct.c_int).value = len(c)
        self.cuadros(400)
        for c in "cload":
            self.toca(c)
        self.toca("return")
        self.cuadros(200)
        for c in "run":
            self.toca(c)
        self.pulsa("return")
        self.cuadros(4)
        self.pulsa()
        self.hasta(F.ARRANCA)
        ct.memset(self.leido, 0, 65536)                                # el arranque del MSX lee toda la RAM: no cuenta
        ct.memset(self.visto, 0, 65536)

    def mando(self, *que):
        """La palanca del puerto 1: arriba, abajo, izquierda, derecha, boton."""
        self.palanca.value = 0x3F & ~sum(1 << ("arriba", "abajo", "izquierda", "derecha", "boton").index(q) for q in que)

    def guarda(self):
        """Todo lo que cambia, para volver a este punto."""
        b = (ct.c_uint8 * self.d.estado(None, 1))()
        self.d.estado(b, 1)
        return b

    def recupera(self, e):
        self.d.estado(e, 0)

    # ------------------------------------------------------------ lo que se ve y lo que se oye
    def indices(self, sprites=True):
        b = (ct.c_uint8 * (256 * 192))()
        self.d.pantalla(b, int(sprites))
        return bytes(b)

    def foto(self, sprites=True):
        return imagen(self.indices(sprites))

    def sonidos(self):
        """[(ciclo, registro, valor)] escritos en el PSG desde la ultima vez."""
        n = self._ns.value
        o = [(self._sont[i], self._son[i] >> 8, self._son[i] & 255) for i in range(n)]
        self._ns.value = 0
        return o


def imagen(indices, ancho=256):
    from PIL import Image
    im = Image.frombytes("P", (ancho, len(indices) // ancho), bytes(indices))
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im
