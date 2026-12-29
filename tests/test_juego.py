"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest

import numpy as np

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import sonidos as S  # noqa: E402
from maquina import INICIO, Maquina, bloques  # noqa: E402


def vueltas(g, n, *t):
    g.pulsa(*t)
    for _ in range(n):
        while P.cuadro(g, P.VUELTA) != P.VUELTA:
            pass


def quita_enemigos(g):
    g.pon(P.BICHOS, bytes(56))
    g.pon(0x7243, bytes(140))


class Decorado(unittest.TestCase):
    def test_mapas_contra_la_vram(self):
        """Sin nada que tape el decorado, la ventana es un trozo del mapa dibujado desde la cinta; en la fase 4 tapan la balsa."""
        for n in range(1, 6):
            g, m = P.fase(n), F.pinta_mapa(n)
            for k in range(4):
                g.mem[P.VIDAS] = 9
                vueltas(g, 25)
                i = pantalla.indices(g.vram, g.vr)[:, 16:176]
                d = min(int((i != m[z:z + 192]).sum()) for z in range(3840 - 192 - 700, 3840 - 192 + 1))
                self.assertLess(d, 1000 if n == 4 else 260, (n, k))


class Reglas(unittest.TestCase):
    def dispara_a(self, n, tipo):
        g = P.fase(n)
        quita_enemigos(g)
        g.pon(P.BICHOS, [tipo, g.mem[0x9016], g.mem[0x9017] - 40, *[0] * 10, 0x20])
        g.pon(0x9032, [1, g.mem[0x9016] + 2, g.mem[0x9017] - 30, 0, 5])
        g.llama(0x97C4)
        return g

    def test_cada_enemigo_cien_puntos(self):
        for n in range(1, 6):
            g = self.dispara_a(n, 1)
            self.assertEqual((g.mem[P.BICHOS], bytes(g.mem[0x909F:0x90A2])), (0, bytes([0, 1, 0])), n)

    def test_el_bisonte_no_muere(self):
        g = self.dispara_a(5, 2)
        self.assertEqual((g.mem[P.BICHOS], g.mem[P.BICHOS + 3], g.mem[P.BICHOS + 12]), (2, 10, 1))
        self.assertEqual(self.dispara_a(1, 2).mem[P.BICHOS], 0)

    def objeto(self, que):
        g = P.fase(1)
        g.pon(0x902D, [que, g.mem[0x9016], g.mem[0x9017] - 3, 0x0F])
        g.z.sp = 0x7D00
        g.mem[0x7CFE], g.mem[0x7CFF], g.z.sp = 0xF6, 0xFF, 0x7CFE
        g.z.pc = 0x962A
        g.hasta_pc(0xFFF6)
        return g

    def test_lo_que_dan_las_estrellas(self):
        g = self.objeto(2)
        self.assertEqual(bytes(g.mem[0x909F:0x90A2]), bytes([0, 2, 0]))
        self.assertEqual(self.objeto(3).mem[P.VIDAS], 5)

    def test_dos_vidas_por_fase(self):
        """Las dos primeras veces que toca vida, la da; despues la cambia siempre por el cartucho."""
        g = P.fase(1)
        g.mem[0x9763] = 0
        r = []
        for _ in range(6):
            g.mem[0x902D] = 3
            g.llama(0x96FB)
            r.append(g.mem[0x902D])
        self.assertEqual(r, [3, 3, 1, 1, 1, 1])

    def test_se_empieza_con_cuatro_vidas(self):
        self.assertEqual(P.fase(1).mem[P.VIDAS], 4)

    def test_lo_que_aguantan_los_jefes(self):
        """Tiros que hay que darles, contados: cinco, y trece el ultimo."""
        for n in range(1, 6):
            g = P.fase(n)
            g.mem[0x988C] = 0xC9
            quita_enemigos(g)
            g.mem[P.SALE_EL_JEFE] = 1
            vueltas(g, 30)
            k = 0
            while k < 40:
                k += 1
                g.pon(0x9032, bytes(60))
                g.pon(0x9032, [1, g.mem[0xFD69] + 8 & 255, g.mem[0xFD6A] + 4 & 255, 0, 9])
                g.mem[0xFD73] = 1                             # sin esperar a que deje de parpadear
                if self.cae(g):
                    break
            self.assertEqual(k, [5, 5, 5, 5, 13][n - 1], n)

    def test_ametrallarlo_no_sirve(self):
        """Con una bala siempre encima, el parpadeo no acaba y no se descuenta ningun golpe."""
        g = P.fase(1)
        g.mem[0x988C] = 0xC9
        quita_enemigos(g)
        g.mem[P.SALE_EL_JEFE] = 1
        vueltas(g, 30)
        for _ in range(40):
            g.pon(0x9032, [1, g.mem[0xFD69] + 8 & 255, g.mem[0xFD6A] + 4 & 255, 0, 9])
            vueltas(g, 1)
        self.assertEqual(g.mem[0xFD75], 5)

    def cae(self, g):
        for _ in range(60):
            r = P.cuadro(g, P.VUELTA, 0xA075)
            if r == 0xA075:
                return True
            if r == P.VUELTA:
                return False
        raise RuntimeError("se ha parado")


class Trucos(unittest.TestCase):
    def arranca(self, lineas):
        g = Maquina()
        P.BASE.clear()
        g._a8.value, g.z.pc, g.z.sp = 0, 0, 0
        g.para[0xFDC2] = 1
        g._corre(400_000_000)
        g.para[0xFDC2] = 0
        for x in [*lineas, 'RUN"CAS:"']:
            o = x.encode() + b"\r"
            g.pon(0xFBF0, o)
            g.pon(0xF3FA, [0xF0, 0xFB])
            g.pon(0xF3F8, [0xF0 + len(o) & 255, 0xFB + (0xF0 + len(o) >> 8)])
            if x != 'RUN"CAS:"':
                for _ in range(40):
                    g.un_cuadro()
        g.cinta = [x for _n, x in sorted(bloques().items())]
        g.leidos, g.bloque, g.pos = 0, -1, 0
        return g.sigue(INICIO)

    def test_el_buzon_del_cargador(self):
        """POKE en 56000 antes de cargar: vidas infinitas (el dec a de 0x9964 pasa a and a) y empezar en la fase 3."""
        g = self.arranca(["POKE%d!,%d" % (56000 + k, v) for k, v in enumerate((201, 201, 201, 2, 80, 195, 201, 81, 195, 3))])
        self.assertEqual((g.mem[0x9964], g.mem[P.FASE]), (0xA7, 3))
        g = self.arranca([])
        self.assertEqual((g.mem[0x9964], g.mem[P.FASE]), (0x3D, 1))


class Musica(unittest.TestCase):
    def principios(self, voces, pasos):
        g = P.menu()
        g.z.iff, g.z.sp = 0, 0x7D00
        for v in range(3):
            g.llama(S.PON, a=v, de=0)
        g.mem[0x84DA] = 1
        for v, a in voces:
            g.llama(S.PON, a=v, de=a)
        o = {0: [], 1: [], 2: []}
        for k in range(pasos):
            g.z.sp -= 2
            g.pon(g.z.sp, [0xF6, 0xFF])
            g.z.pc = S.TOCA
            while True:
                p = g.hasta_pc(0xFFF6, 0x8282, 0x822B)
                if p == 0xFFF6:
                    break
                o[g.mem[S.INI]].append((k, "vuelve" if p == 0x8282 else "fin"))
        return o

    def test_la_del_menu(self):
        """La tercera voz se acaba en el primer paso; desde dos bytes despues duraria lo mismo que la primera."""
        o = self.principios(S.SONIDOS["musica"], 6200)
        self.assertEqual((o[0][:2], o[1][:1], o[2]), ([(3072, "vuelve"), (6144, "vuelve")], [(6144, "vuelve")], [(0, "fin")]))
        self.assertEqual(self.principios([(0, 0x898C)], 3100)[0], [(3072, "vuelve")])

    def test_la_otra(self):
        o = self.principios(S.SONIDOS["la_otra_cancion"], 1800)
        self.assertEqual((o[0], o[1], o[2][35]), ([(1728, "vuelve")], [(1728, "vuelve")], (1728, "vuelve")))


class Final(unittest.TestCase):
    def test_acaba_y_vuelve_a_la_primera(self):
        g = P.fase(1)
        P.en_la_fase(g, 6)
        g.z.pc = 0x8C53
        sp = g.z.sp - 2
        g.pon(sp, [0xF8, 0xAC])
        g.z.sp = sp
        P.cuadro(g)
        for _ in range(9000):
            if P.cuadro(g, 0x8C53) == 0x8C53:
                break
        self.assertEqual((g.pc, g.mem[P.FASE]), (0x8C53, 1))


if __name__ == "__main__":
    unittest.main()
