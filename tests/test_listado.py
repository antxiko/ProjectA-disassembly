"""Lo que se afirma de la cinta, comprobado contra sus bytes y su listado. Sin numpy ni PIL."""

import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402
import programa  # noqa: E402
from formatos import G, P  # noqa: E402

INS = {}
with open(os.path.join(RAIZ, "src", "projecta.asm"), encoding="utf-8") as _f:
    TXT = _f.read()
for _ln in TXT.split("\n"):
    _g = re.match(r"^\t(\S.*?)\s*;([0-9a-f]{4})", _ln)
    if _g and not _g.group(1).startswith("def"):
        INS[int(_g.group(2), 16)] = re.sub(r"\s+", " ", _g.group(1)).strip()


def texto(a):
    """(columna, fila, letras) de un letrero, hasta el 0xFD."""
    f = a + 2
    while G(f)[0] != 0xFD:
        f += 1
    return G(a)[0], G(a + 1)[0], G(a + 2, f - a - 2).decode("latin-1")


def nivel(fase):
    n = 0
    for _ in range(fase):
        n = n + 1 if n + 1 != G(0x917C)[0] else P(0x9180)
    return n


def energia(n, jefe=False):
    return n * 16 + G(0xA5BA)[0] + jefe * G(0xA5C9)[0] & 0xFF


class Cinta(unittest.TestCase):
    def test_ficheros(self):
        self.assertEqual(hashlib.sha256(F.TODO).hexdigest()[:8], "e176d706")
        self.assertEqual((len(F.TODO), len(F.CARGADOR), len(F.BIN), len(F.RELLENO_BASIC)), (28806, 309, 28416, 11))
        self.assertEqual(monta_cinta.monta(F.CARGADOR, F.BIN), F.TODO)

    def test_cabeceras_de_los_listados(self):
        for n in ("projecta.asm", "cargador.asm"):
            with open(os.path.join(RAIZ, "src", n), encoding="utf-8") as f:
                self.assertIn("Project A", "".join(f.readlines()[:30]), n)

    def test_cargador(self):
        ls = {n: B.junta(B.texto(b)) for _, n, b in B.lineas(F.CARGADOR)[0]}
        self.assertEqual(set(ls), set(programa.NOTAS))
        self.assertIn("T.Otsuka", ls[120])
        self.assertIn("キカク  TOHO-TOWA", ls[140])
        self.assertIn("セイサク PONY INC.", ls[150])
        self.assertIn("マシンゴヲ ロードチュウデス", ls[160])
        self.assertEqual((ls[10], ls[210]), ("REM PROJECT A LODER", "SCREEN 2,2,0:DEFUSR=&H9000:A=USR(0)"))


class Textos(unittest.TestCase):
    def test_portada(self):
        self.assertEqual([texto(a)[2] for a in (0x974B, 0x976C, 0x977A, 0x977F)], ["COPYRIGHT (C)1984 BY PONY INC.", "JACKIE CHAN", "IN", "PROJECT A"])
        self.assertEqual([texto(a)[2] for a in (0x9918, 0x9926, 0x9931)], ["ARRANGED BY", "T.OTSUKA", "#$% TOHO-TOWA"])

    def test_instrucciones(self):
        t = " ".join(re.sub(r"\s+", " ", texto(a)[2]).strip() for a in (0x978B, 0x97A9, 0x97FD, 0x983E))
        self.assertEqual(t, "ANATA WA JACKIE CHAN DESU. ANATA NO SIMEI WA DOUKUTU NO NAKA NI IRU KAIZOKU WO ZENMETU SASERU KOTO DESU. "
                            "DOUKUTU NIWA KYUKETU KOMORI MO IRU NODE KIOTUKETE KUDASAI. SOSITE DOUKUTU NO OKU NI IRU OYADAMA NO ROO WO TAOSU NODESU.")

    def test_marcador_y_final(self):
        self.assertEqual([texto(a)[2] for a in (0x90D2, 0x90DB, 0x90E3, 0x90EE, 0x90F8, 0x9100, 0x910E, 0x9117, 0x9123, 0x9135, 0x8424)],
                         ["ENERGY", "SCORE", "HI-SCORE", "KAIZOKU", "STAGE", "JACKIE CHAN", "PONYCA", "GAME OVER", "CONGRATULATION!", "BONUS", "JOYSTICK OR CURSOR (J/C)?"])

    def test_el_hombrecito_no_sale(self):
        """La letra 0x5C: ningun letrero la lleva, y las que se escriben sueltas son cifras, el espacio y 0x5F a 0x67."""
        for a in (0x8424, 0x908C, 0x90AF, 0x90D2, 0x90DB, 0x90E3, 0x90EE, 0x90F8, 0x9100, 0x910E, 0x9117, 0x9123, 0x9135, 0x974B, 0x976C, 0x977A, 0x977F, 0x978B,
                  0x97A9, 0x97FD, 0x983E, 0x9880, 0x9892, 0x98A5, 0x98B9, 0x98CF, 0x98ED, 0x98F9, 0x9903, 0x990E, 0x9918, 0x9926, 0x9931):
            self.assertNotIn("\\", texto(a)[2])
        self.assertEqual(G(0xB2A0, 8).hex(), "0030307eb0304888")


class Reglas(unittest.TestCase):
    def test_sin_saltos_indirectos_ni_interrupcion(self):
        self.assertFalse([i for i in INS.values() if i in ("jp (hl)", "jp (ix)", "jp (iy)", "ei", "di", "im 1", "halt", "ld a,r")])
        self.assertFalse([i for i in INS.values() if "0fd9" in i])

    def test_niveles(self):
        self.assertEqual([nivel(f) for f in range(1, 16)], [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 7, 8, 9, 10, 7])

    def test_energia_de_los_piratas(self):
        self.assertEqual([energia(n) for n in range(1, 11)], [96, 112, 128, 144, 160, 176, 192, 208, 224, 240])
        self.assertEqual([energia(n, True) for n in range(1, 11)], [166, 182, 198, 214, 230, 246, 6, 22, 38, 54])

    def test_fallo_de_la_energia(self):
        """Desde 0xE6 se les da por muertos: el nivel 10 entero, y el jefe en el 5 y el 6. Con menos de 49, el jefe no se tiene en pie."""
        self.assertEqual((INS[0xA5E3], INS[0xA5E5][:5], INS[0xA684]), ("cp 0e6h", "jp c,", "add a,019h"))
        self.assertEqual([n for n in range(1, 11) if energia(n) >= 0xE6], [10])
        self.assertEqual([n for n in range(1, 11) if energia(n, True) >= 0xE6], [5, 6])
        self.assertEqual([n for n in range(1, 11) if energia(n, True) < 8 * 3 + 25], [7, 8, 9])

    def test_cuanto_quita_cada_cosa(self):
        """Lo que se suma a la energia de Jackie en cada llamada."""
        d = {0x9B89: 5, 0x9C11: 4, 0x9C1A: 5, 0x9C42: -30, 0x9C7A: -25, 0x9D69: -15, 0x9EC0: -3, 0x9ECE: -4, 0x9EE2: -10, 0x9F63: -5, 0xA042: -15,
             0xA2E0: -100, 0xA78D: -80, 0xA95E: -10, 0xA963: -50, 0xAA19: -5, 0xAA1E: -35, 0xA3F2: 400}
        for a, v in d.items():
            self.assertEqual(INS[a], "ld hl,0%04xh" % (v & 0xFFFF), hex(a))

    def test_vida_extra(self):
        self.assertEqual((INS[0x93A5], INS[0x93B5], P(0x9044)), ("ld de,003e8h", "jp vida_extra", 1000))

    def test_borrar_el_hueco(self):
        """La columna 0: 0xB049 vuelve sin poner BC, que aun lleva la fila."""
        self.assertEqual([INS[a] for a in (0xB049, 0xB04B)], ["cp 000h", "ret z"])
        self.assertEqual((G(0x908C, 2).hex(), G(0x90AF, 2).hex()), ("0001", "0013"))

    def test_atributos_en_la_ram(self):
        """0xADC0: el dibujo y el color de los sprites, a 0x1B02 de la memoria, que es la BIOS."""
        self.assertEqual([INS[a] for a in (0xADC0, 0xADC3, 0xADC4, 0xADC5)], ["ld hl,01b02h", "ld (hl),a", "inc hl", "ld (hl),00fh"])

    def test_melodias(self):
        def notas(a):
            f = a
            while G(f)[0] != 0xFD:
                f += 2
            return [(chr(G(x)[0]), G(x + 1)[0] - 0x30) for x in range(a, f, 2)]
        self.assertEqual([len(notas(a)) for a in (0x94CE, 0x94E9, 0x9522)], [13, 28, 9])
        self.assertEqual([P(0xAF2F + 2 * i) for i in range(7)], [5000, 10000, 15000, 20000, 30000, 40000, 60000])

    def test_no_hay_demostracion_ni_final(self):
        self.assertEqual((INS[0x9AFF], INS[0xAC81]), ("jp portada", "jp fase_nueva"))


if __name__ == "__main__":
    unittest.main()
