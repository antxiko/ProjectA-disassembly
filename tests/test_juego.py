"""Lo que solo se ve ejecutando la cinta (tools/maquina.py). Hacen falta gcc, PIL y la BIOS de un MSX1 japones; sin ella, falla."""

import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import banco as K  # noqa: E402
import coteja  # noqa: E402
import escenas as E  # noqa: E402
import partida as P  # noqa: E402
import sonidos as S  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import FASE, LEE, MUERE  # noqa: E402

RELOJ = 3579545


def en_tierra():
    p = E.nueva()
    p.m.hasta(LEE)
    return p


class Dibujo(unittest.TestCase):
    def test_pantallas_fijas(self):
        r = coteja.fijas()
        self.assertEqual(len(r), 6)
        self.assertEqual({k: v for k, v in r.items() if v}, {})

    def test_jugando(self):
        n, mal, peor, dejadas = coteja.jugando()
        self.assertGreater(n, 100)
        self.assertEqual((mal, peor), (0, 0))


class Golpes(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.b = K.Banco(en_tierra())

    def test_a_un_pirata_de_pie(self):
        """{columna: (energia que quita, puntos entre 10)}. Jackie esta en la 0x12."""
        r = {n: self.b.columnas(t) for n, t in K.GOLPES.items()}
        self.assertEqual(r, {"punetazo": {c: (20, 1) for c in (0x15, 0x16, 0x17)}, "patada": {c: (30, 2) for c in (0x16, 0x17)},
                             "patada atras": {c: (25, 2) for c in (0x0D, 0x0E)}, "codazo": {0x0E: (27, 1)}, "golpe al caido": {}})

    def test_al_caido(self):
        self.assertEqual(self.b.columnas(K.GOLPES["golpe al caido"], fig=K.CAIDO), {c: (22, 1) for c in range(0x12, 0x18)})
        self.assertEqual(self.b.columnas(K.GOLPES["golpe al caido"], fig=0x31), {})

    def test_las_guardias(self):
        for n, c, alta, baja in (("punetazo", 0x16, 0x1A, 0x1B), ("patada", 0x16, 0x1A, 0x1B), ("patada atras", 0x0E, 0x28, 0x29), ("codazo", 0x0E, 0x28, 0x29)):
            self.assertEqual(self.b.prueba(K.GOLPES[n], c, alta)[0], 5, n)
            self.assertEqual(self.b.prueba(K.GOLPES[n], c, baja)[0], 0, n)

    def test_voladora(self):
        """Solo llega si se da al bajar: en el turno 6 o el 7 del salto."""
        self.assertEqual({c: self.b.voladora(c) for c in (0x14, 0x15, 0x17, 0x18)}, {0x14: [], 0x15: [6, 7], 0x17: [6, 7], 0x18: []})
        self.assertEqual(self.b.prueba([P.SALTA] + [()] * 4 + [P.VOLADORA], 0x16), (40, 2))

    def test_a_los_murcielagos(self):
        r = {n: {h: sorted(self.b.columnas(t, altura=h)) for h in range(0, 56, 8) if self.b.columnas(t, altura=h)} for n, t in K.GOLPES.items()}
        self.assertEqual(r, {"punetazo": {24: [0x16, 0x17, 0x18, 0x19]}, "patada": {16: [0x17, 0x18, 0x19]}, "patada atras": {}, "codazo": {},
                             "golpe al caido": {0: list(range(0x12, 0x18))}})
        self.assertEqual({h: self.b.voladora(0x18, altura=h) for h in range(0, 56, 8)}, {0: [], 8: [7], 16: [], 24: [6], 32: [2, 3, 4, 5], 40: [], 48: []})


class Jugar(unittest.TestCase):
    def test_fase_1_entera(self):
        p = E.nueva()
        q = p.juega(1, cuenta=None)
        self.assertEqual([(x[1], x[2], x[3], x[4], x[5]) for x in q], [(FASE, 1, 2430, 3, 0)])
        p.m.hasta(P.REMA)
        self.assertEqual((p.puntos, p.fase, p.quedan), (3430, 2, 7))   # 1000 de premio

    def test_el_azar_no_cambia(self):
        """Con las mismas acciones, la misma partida, se pulse cuando se pulse en la portada."""
        m, r = Maquina(), []
        m.enciende()
        ini = m.guarda()
        for espera in (30, 471, 1500):
            m.recupera(ini)
            m.mando()
            p = P.Partida(m)
            p.hasta_la_partida(espera)
            m.hasta(LEE)
            o = []
            for _ in range(500):
                o.append((p.puntos, p.energia, p.enemigos()))
                p.turno(p.elige())
            r.append(o)
        self.assertTrue(r[0] == r[1] == r[2])

    def test_rematado(self):
        p = en_tierra()
        while p.b(0x9064):
            p.turno(p.elige())
        p.m.visto[0xA77F] = 0
        d = LEE
        while d == LEE:
            d = p.turno(P.QUIETO)
        self.assertEqual((d, p.m.visto[0xA77F]), (MUERE, 1))

    def test_al_agua(self):
        p = en_tierra()
        d = [p.turno(P.VUELVE) for _ in range(3)]
        self.assertEqual((d[-1], p.paso, p.vidas), (MUERE, 0, 3))      # la vida se descuenta despues
        p.m.hasta(LEE)
        self.assertEqual((p.vidas, p.energia), (2, 400))

    def test_el_murcielago_quita_100(self):
        p, v = en_tierra(), []
        for _ in range(80):
            a = p.energia
            p.turno(P.QUIETO)
            v.append(p.energia - a)
        self.assertIn(min(v), (-100, -95))

    def test_cursores(self):
        p = E.nueva()
        m = p.m
        m.mem[0x9011] = 0
        m.hasta(LEE)
        m.pulsa("derecha")
        m.cuadros(60)
        self.assertGreater(p.paso, 2)
        m.pulsa("derecha", "arriba")
        m.cuadros(30)
        self.assertIn(p.figura, (0x0F, 0x10, 0x11))
        m.pulsa()


class Fallos(unittest.TestCase):
    def sale(self, fase, jefe):
        """Lo que pasa al salir el primer pirata: 'cae' o su energia al acabar ese turno."""
        p = E.en_la_fase(fase, jefe=jefe)
        for _ in range(300):
            p.turno(P.QUIETO)
            if p.puntos:
                return "cae", p.puntos
            if p.enemigos():
                return p.enemigos()[0][5], p.enemigos()[0][4]
        self.fail("no sale nadie")

    def test_el_jefe_se_muere_solo(self):
        self.assertEqual([self.sale(f, True) for f in (4, 5, 6, 10)], [(214, 0x17), ("cae", 600), ("cae", 650), (54, 0x17)])

    def test_los_piratas_de_la_fase_10(self):
        self.assertEqual([self.sale(f, False) for f in (9, 10, 14)], [(224, 0x17), ("cae", 550), ("cae", 550)])

    def test_el_jefe_que_no_se_levanta(self):
        for f in (7, 8, 9):
            p, v = E.en_la_fase(f, jefe=True), set()
            for _ in range(150):
                p.turno(P.QUIETO)
                v |= {e[1] for e in p.enemigos() if p.m.mem[0x9082] == e[0]}
            self.assertEqual(v, {52, 53}, f)


class Ritmo(unittest.TestCase):
    def test_turnos(self):
        r = []
        for n in (1, 10):
            p = en_tierra()
            p.m.mem[0x9064], p.m.mem[0x905E] = 0, n
            p.turno(())
            p.m.mem[0x9080] = 200
            t = p.m.reloj
            for _ in range(20):
                p.turno(())
            r.append(round((p.m.reloj - t) / 20 / RELOJ, 2))
        self.assertEqual(r, [0.14, 0.1])

    def test_sonidos(self):
        r = S.todos()
        self.assertEqual({n: round(c / RELOJ, 1) for n, (_, c) in r.items()},
                         {"fx_murcielago": 0.6, "fx_golpe_al_aire": 0.1, "fx_golpe_dado": 0.1, "fx_pirata_vencido": 1.8, "fx_vida_perdida": 1.8, "fx_caida": 1.0,
                          "fx_remo": 0.2, "musica_empezar": 1.9, "musica_fase_acabada": 6.4, "musica_vida_perdida": 2.0})


if __name__ == "__main__":
    unittest.main()
