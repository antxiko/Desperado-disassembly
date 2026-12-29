#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py), y unas pocas del juego ejecutado (tools/partida.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from vdp import PALETA  # noqa: E402

SUELO = {1: 10, 2: 10, 3: 10, 4: 7, 5: 12}
# de cada fase: (tabla de dibujos, cuantos distintos, los cuatro colores), como los pone su rutina
ENEMIGOS = {1: [(0xB066, 4, (2, 2, 1, 1)), (0xB22C, 4, (1, 1, 10, 10)), (0xB408, 3, (1, 1, 11, 11))], 2: [(0xADEA, 4, (2, 2, 1, 1)), (0xB21D, 4, (1, 1, 10, 10)), (0xB2AE, 3, (12, 12, 1, 1))],
            3: [(0xADFE, 4, (1, 1, 15, 15)), (0xAFA0, 4, (6, 6, 15, 15)), (0xB019, 3, (1, 1, 10, 10))], 4: [(0xADEC, 4, (6, 1, 7, 7)), (0xB455, 4, (1, 1, 7, 7)), (0xAE6F, 4, (1, 1, 7, 7))],
            5: [(0xB101, 4, (1, 1, 12, 12)), (0xB2D8, 4, (1, 1, 12, 12)), (0xADA1, 2, (1, 1, 3, 3))]}
JEFES = {1: 0xB5FF, 2: 0xB46B, 3: 0xB4F9, 4: 0xB287, 5: 0xB579}


def dibuja(i, s=1):
    return pantalla.a_imagen(i, s).convert("RGB")


def tira(figs, fondo, s=3, hueco=6):
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), fondo, np.uint8)
    x = hueco
    for f in figs:
        d = o[4 + al - f.shape[0]:4 + al, x:x + f.shape[1]]
        d[f != 255] = f[f != 255]
        x += f.shape[1] + hueco
    return dibuja(o, s)


def mapa(n, tramos=6):
    """El recorrido en columnas; se lee de abajo arriba y de izquierda a derecha"""
    m = F.pinta_mapa(n)
    h = m.shape[0] // tramos
    o = np.full((h, (160 + 8) * tramos - 8), 1, np.uint8)
    for k in range(tramos):
        o[:, k * 168:k * 168 + 160] = m[m.shape[0] - (k + 1) * h:m.shape[0] - k * h]
    return dibuja(o)


def foto(g):
    return dibuja(np.frombuffer(bytes(g.cuadro), np.uint8).reshape(192, 256), 2)


def pantalla_de_carga():
    d = np.frombuffer(F.lee("pantalla", 0x9C40, 0x3000), np.uint8)
    b = np.unpackbits(d[:0x1800].reshape(-1, 1), axis=1)
    c = d[0x1800:0x3000]
    v = np.where(b, (c >> 4)[:, None], (c & 15)[:, None])
    v = np.where(v == 0, 1, v).astype(np.uint8)
    # las casillas van por columnas dentro de cada tercio: 0, 8, 16... (0x9BDB)
    v = v.reshape(3, 32, 8, 8, 8)
    return v.transpose(0, 2, 3, 1, 4).reshape(192, 256)


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %s" % (n, im.size))
    pon("pantalla_carga", dibuja(pantalla_de_carga(), 2))
    for n in range(1, 6):
        im = mapa(n)
        pon("mapa_%d" % n, im)
        pon("mapa_%d_peq" % n, im.resize((im.width * 7 // 10, im.height * 7 // 10), Image.LANCZOS))
    # el protagonista: sus doce posturas, la caida, y los objetos
    pon("protagonista", tira([F.figura("figuras", a, 2, 15, 1, 1) for a in F.tabla("juego", 0x9B15, 12)], 10))
    pon("caida", tira([F.figura("figuras", a, 14, 14, 1, 1) for a in F.tabla("juego", 0x99CB, 4)], 10))
    def ob(a, w, h, m="figuras", suelo=10):
        x = F.con_mascara(m, a, w, h)
        o = np.full(x.shape, 255, np.uint8)
        o[x == 0], o[x == 1] = suelo, 1
        return o
    for n in range(1, 6):
        pon("enemigos_%d" % n, tira([F.figura("fase%d" % n, a, *c) for t, k, c in ENEMIGOS[n] for a in F.tabla("fase%d" % n, t, k)], SUELO[n]))
        pon("jefe_%d_dibujos" % n, tira([ob(a, 3, 32, "fase%d" % n, SUELO[n]) for a in sorted(set(F.tabla("fase%d" % n, JEFES[n], 14)))], SUELO[n]))
    pon("objetos", tira([ob(0x47A0, 2, 16), ob(0x4740, 2, 8), ob(0x4760, 1, 16), ob(0x4780, 2, 8), ob(0x4640, 2, 16), ob(0x4680, 2, 16), ob(0x46C0, 2, 16), ob(0x48A0, 2, 16), ob(0x48E0, 2, 16), ob(0x4920, 2, 16)], 10, 4))
    # el dibujo del bisonte que apunta ocho bytes mas alla, y como tendria que ser
    pon("bisonte_roto", tira([F.figura("fase5", a, 1, 1, 3, 3) for a in (0xE7ED, 0xE7E5)], 12, 5, 12))
    g = P.fase(1)
    P.en_la_fase(g, 6)
    g.z.pc = 0x8C53
    sp = g.z.sp - 2
    g.mem[sp], g.mem[sp + 1], g.z.sp = 0xF8, 0xAC, sp
    while P.cuadro(g, 0xAD50) != 0xAD50:
        pass
    P.cuadros(g, 4)
    pon("cartel_de_cine", foto(g))


if __name__ == "__main__":
    main(sys.argv[1])
