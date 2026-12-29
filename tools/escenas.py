#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

JUEGO, TODO = (16, 0, 176, 192), (0, 0, 256, 192)
NO_MUERE = "no se comprueba si algo toca al protagonista (un ret en 0x988C)"
SALE = "se da por acabada la lista de enemigos (0xFD68 a 1)"
TOCADO = {}


class Camara:
    def __init__(self, g, caja=TODO, cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = P.cuadro(self.g, *pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def no_muere(g):
    g.mem[0x988C] = 0xC9


def pasea(g, c, seg, guion=None):
    """Anda, gira y dispara: O, P, Q, A y el espacio"""
    guion = guion or [("P",), ("Q", "P"), ("O",), ("O",), ("A",), ("P",), (), ("Q",), ("O",), ("P", "A")]
    for k in range(int(seg * 50 / 10)):
        g.pulsa(*guion[k // 4 % len(guion)], *(("espacio",) if k % 2 else ()))
        c.cuadros(10)
    g.pulsa()


def presentacion(r):
    g = P.Maquina()
    P.BASE.clear()
    g.carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xD2F0, 0xE1)
    c.guarda(r)


def menu(r):
    g = P.menu()
    c = Camara(g)
    c.cuadros(60)
    g.pulsa("espacio")
    c.cuadros(8)
    g.pulsa()
    c.cuadros(260)
    for t in ("P", "O"):
        g.pulsa(t)
        c.cuadros(20)
        g.pulsa()
        c.cuadros(230)
    c.guarda(r)


def redefine(r):
    g = P.menu()
    P.cuadros(g, 20)
    g.pulsa("espacio")
    P.cuadros(g, 8)
    g.pulsa()
    P.cuadros(g, 60)
    c = Camara(g)
    g.pulsa("3")                                              # el menu mira las teclas muy de vez en cuando
    c.cuadros(600, 0xA97B)
    g.pulsa()
    c.cuadros(170)
    for t in ("Z", "W", "SHIFT", "X", "RETURN", "H"):
        g.pulsa(t)
        c.cuadros(10)
        g.pulsa()
        c.cuadros(110)
    c.guarda(r)


def cartel(n):
    def f(r):
        P.fase(n)
        g = P._pon(n)
        g.z.pc = 0x7E61                                       # el principio de la fase, con ella ya cargada
        c = Camara(g)
        c.cuadros(330)
        g.pulsa("espacio")
        c.cuadros(12)
        g.pulsa()
        c.cuadros(160)
        c.guarda(r)
    TOCADO["cartel_%d" % n] = "se entra en la fase sin pasar por las anteriores"
    return f


def juega(n, seg=14):
    def f(r):
        g = P.fase(n)
        no_muere(g)
        c = Camara(g)
        pasea(g, c, seg)
        c.guarda(r)
    TOCADO["fase_%d" % n] = NO_MUERE
    return f


def jefe(n, seg=12):
    def f(r):
        g = P.fase(n)
        no_muere(g)
        P.cuadros(g, 300)
        for a in range(0x72CF, 0x72CF + 56):
            g.mem[a] = 0
        g.mem[P.SALE_EL_JEFE] = 1
        c = Camara(g, JUEGO)
        pasea(g, c, seg, [(), ("P",), (), ("O",), ("O",), (), ("P",)])
        c.guarda(r)
    TOCADO["jefe_%d" % n] = SALE + "; " + NO_MUERE
    return f


def cae_el_jefe(r):
    g = P.fase(2)
    no_muere(g)
    P.cuadros(g, 200)
    g.mem[P.SALE_EL_JEFE] = 1
    P.cuadros(g, 90)
    g.mem[0xFD75] = g.mem[0xFD73] = 1                         # el ultimo golpe
    P.en_la_fase(g, 2)
    c = Camara(g)
    c.cuadros(2600, 0x8C53)
    c.guarda(r)


def muere(r):
    g = P.fase(1)
    c = Camara(g, JUEGO)
    for _ in range(40):
        if c.cuadros(50, 0x9917) == 0x9917:
            break
    c.im, c.t = c.im[-25:], c.t[-25:]
    k0 = c.t[0]
    c.t = [t - k0 for t in c.t]
    c.k -= k0
    c.cuadros(330)
    c.guarda(r)


def estrella(que, nombre):
    def f(r):
        g = P.fase(1)
        no_muere(g)
        P.cuadros(g, 40)
        c = Camara(g, JUEGO)
        g.mem[0x902D], g.mem[0x902E], g.mem[0x902F] = 4, g.mem[0x9016], 40
        c.cuadros(60)
        g.mem[0x902D], g.mem[0x9030] = que, 0x0F              # lo que haria una bala, sin esperar al azar
        c.cuadros(420)
        c.guarda(r)
    TOCADO[nombre] = "se pone una estrella encima del protagonista y se decide lo que sale de ella; " + NO_MUERE
    return f


def bisonte(r):
    g = P.fase(5)
    no_muere(g)
    P.cuadros(g, 60)
    for a in range(0x72CF, 0x72CF + 56):
        g.mem[a] = 0
    f = 0x72CF
    g.z.ix = f
    g.pon(f, [2, g.mem[0x9016], 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x20])
    for a in range(0x6920, 0x6940):                           # sus ocho sprites, ocupados
        g.mem[a] = 0xD2
    c = Camara(g, JUEGO)
    for _ in range(22):
        g.pulsa("espacio")
        c.cuadros(10)
        g.pulsa()
        c.cuadros(10)
    c.guarda(r)


def cinta(r):
    """Lo que se ve al pedir una fase: la busca, un error y otra vez"""
    g = P.fase(1)
    g.mem[P.FASE] = 2
    P.en_la_fase(g, 2)
    g.z.pc = 0x8C53
    sp = g.z.sp - 2
    g.mem[sp], g.mem[sp + 1], g.z.sp = 0x61, 0x7E, sp
    c = Camara(g)
    fallo = [0]
    da = g.cinta_dada

    def mal(p):                                               # la primera vez, el bloque de la fase llega con un byte cambiado
        if p == P.LEE_2 and g.z.d and not fallo[0]:
            fallo[0] = 1
            g.bloque += 1
            c.cuadros(0)
            g._vuelve()
            g.z.f &= 0xFE
            P.en_la_fase(g, 2)
            return True
        return da(p)
    g.cinta_dada = mal
    try:
        c.cuadros(1500, 0x7E61)
    finally:
        g.cinta_dada = da
    c.guarda(r)


def el_final(r, desde=0, seg=150, cada=2):
    g = P.fase(1)
    P.en_la_fase(g, 6)
    g.z.pc = 0x8C53
    sp = g.z.sp - 2
    g.mem[sp], g.mem[sp + 1], g.z.sp = 0xF8, 0xAC, sp
    P.cuadros(g, 1)
    while P.cuadro(g, 0xACF8) != 0xACF8:
        pass
    c = Camara(g, cada=cada)
    c.cuadros(desde)
    c.im, c.t, c.k = [], [], 0
    c.cuadros(seg * 50, 0x8C53)
    print("   acaba en pc=%04X tras %.1f s" % (g.pc, c.k / 50))
    c.guarda(r)


ESCENAS = {"presentacion": presentacion, "menu": menu, "redefine": redefine, **{"cartel_%d" % n: cartel(n) for n in range(1, 6)}, **{"fase_%d" % n: juega(n) for n in range(1, 6)},
           **{"jefe_%d" % n: jefe(n) for n in range(1, 6)}, "cae_el_jefe": cae_el_jefe, "muere": muere, "estrella_bomba": estrella(1, "estrella_bomba"), "estrella_200": estrella(2, "estrella_200"), "estrella_vida": estrella(3, "estrella_vida"),
           "bisonte": bisonte, "carga_de_fase": cinta, "final": el_final}
TOCADO.update(cae_el_jefe=SALE + "; se le deja a un golpe de caer; " + NO_MUERE, bisonte="se pone un bisonte encima del protagonista; " + NO_MUERE, carga_de_fase="se le pide la fase 2 desde la 1 y se hace fallar la primera lectura", final="se entra en el bloque final desde la fase 1")

if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        try:
            ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
        except Exception as x:
            print(e, "MAL", repr(x), flush=True)
            raise
