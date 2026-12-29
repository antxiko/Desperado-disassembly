"""El juego en el emulador: el menu, las cinco fases y el final."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import INICIO, LEE_2, VUELTA, Maquina  # noqa: E402

FASE, CARGADA, VIDAS, XY, BICHOS = 0x8CAC, 0x8CBB, 0x9015, 0x9016, 0x72CF
CARGA, SALIDAS, NIVEL, SALE_EL_JEFE = 0x8C53, 0x9010, 0x900A, 0xFD68
BLOQUE = {1: 15, 2: 17, 3: 19, 4: 21, 5: 23, 6: 25}           # bloque de la cinta con la cabecera de cada fase
BASE = {}


def cuadro(g, *pcs):
    """Un cuadro; si el programa pide cinta, se la da."""
    r = g.un_cuadro(LEE_2, *pcs)
    while r == LEE_2:
        g.cinta_dada(LEE_2)
        r = g.un_cuadro(LEE_2, *pcs)
    return r


def cuadros(g, n):
    for _ in range(n):
        cuadro(g)


def en_la_fase(g, n):
    """La cinta, puesta delante de la fase n, y el programa pidiendola: lo que hace el juego al empezar o al acabar otra."""
    orden = sorted((*range(5, 13), *range(15, 27)))
    g.bloque = orden.index(BLOQUE[n]) - 1
    g.mem[FASE] = n


def menu():
    if "menu" not in BASE:
        g = Maquina().carga()
        cuadros(g, 200)
        BASE["g"], BASE["menu"] = g, (g.guarda(), g.bloque)
    return _pon("menu")


def _pon(k):
    e, b = BASE[k]
    g = BASE["g"].vuelve(e)
    g.bloque = b
    g.pulsa()
    return g


def fase(n):
    """La fase n recien empezada: desde el menu se pulsa el 0, y se cambia el numero de fase antes de que el programa la cargue."""
    if n not in BASE:
        g = menu()
        g.pulsa("0")
        for _ in range(600):
            if cuadro(g, 0x7E53) == 0x7E53:
                break
        else:
            raise RuntimeError("no empieza: pc=%04X" % g.pc)
        g.pulsa()
        BASE[n] = None
        g.mem[CARGADA] = 0
        en_la_fase(g, n)
        g.z.pc = CARGA
        sp = g.z.sp - 2
        g.mem[sp], g.mem[sp + 1], g.z.sp = 0x53, 0x7E, sp     # vuelve a partida nueva
        for k in range(4000):
            g.pulsa(*(["espacio"] if k % 40 > 30 else []))    # el cartel de la fase espera una tecla
            if cuadro(g, VUELTA) == VUELTA:
                break
        else:
            raise RuntimeError("no carga la fase %d: pc=%04X" % (n, g.pc))
        BASE[n] = (g.guarda(), g.bloque)
    return _pon(n)
