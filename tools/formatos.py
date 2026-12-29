"""Los formatos del juego, leidos de los binarios de work/: losetas, mapas, figuras y textos."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
ORG = dict(juego=0x7E00, figuras=0x4000, menu=0xB7B0, pantalla=0x9B8C, **{m: 0xACF8 for m in ("fase1", "fase2", "fase3", "fase4", "fase5", "final")})
LOSETAS, COLORES, MAPA, FILAS, LISTA = 0xBA34, 0xDA34, 0xDE35, 120, 0xE2E5
_D = {}


def lee(m, a, n):
    if m not in _D:
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            _D[m] = f.read()
    return _D[m][a - ORG[m]:a - ORG[m] + n]


def color(a, mapa):
    """Un atributo del Spectrum al byte de color del MSX, como convierte_el_color (0xA413)."""
    t = lee("juego", 0x7E00, 16)
    b = 8 if a & 0x40 else 0
    tinta, p = t[a & 7 | b], a & 0x18
    if a & 0x20:
        p >>= 3
    elif p == 8:
        p = mapa
    elif p == 0x10:
        p = mapa >> 3
    else:
        p = 4 | mapa >> 6
    return (tinta & 15) << 4 | t[p & 7 | b]


def mapa(n):
    """[[(loseta, colores)] * 5] * 120, de arriba abajo: la partida empieza por la ultima fila."""
    d = lee("fase%d" % n, MAPA, FILAS * 10)
    return [[(d[f * 10 + 2 * c], d[f * 10 + 2 * c + 1]) for c in range(5)] for f in range(FILAS)]


def loseta(n, k, m):
    """32 por 32 puntos, en colores del VDP"""
    f = "fase%d" % n
    p = np.unpackbits(np.frombuffer(lee(f, LOSETAS + 128 * k, 128), np.uint8).reshape(32, 4), axis=1)
    c = np.array([color(x, m) for x in lee(f, COLORES + 16 * k, 16)], np.uint8).reshape(4, 4).repeat(8, 0).repeat(8, 1)
    return np.where(p, c >> 4, c & 15).astype(np.uint8)


def pinta_mapa(n):
    """El recorrido entero de una fase: 160 por 3840 puntos"""
    return np.vstack([np.hstack([loseta(n, k, m) for k, m in fila]) for fila in mapa(n)])


def salidas(n):
    """[(imagenes de espera, que sale, donde)] de la lista de enemigos"""
    d, out, k = lee("fase%d" % n, LISTA, 0x300), [], 0
    while d[k] != 0xFF:
        out.append(tuple(d[k:k + 3]))
        k += 3
    return out


def figura(m, a, c1, c2, c3, c4):
    """Una de 16 por 32, de cuatro sprites: el relleno (arriba y abajo) y, detras, el contorno (arriba y abajo). 255, lo que no se pinta"""
    d = np.frombuffer(lee(m, a, 128), np.uint8)
    o = np.full((32, 16), 255, np.uint8)
    for k, (y, c) in reversed(list(enumerate(((0, c1), (16, c2), (0, c3), (16, c4))))):
        s = np.unpackbits(d[32 * k:32 * k + 32].reshape(2, 16).T.copy(), axis=1)
        o[y:y + 16][s == 1] = c
    return o


def tabla(m, a, n):
    d = lee(m, a, 2 * n)
    return [d[2 * k] | d[2 * k + 1] << 8 for k in range(n)]


def con_mascara(m, a, ancho, alto):
    """Una de las del bufer: por cada byte, su mascara y su dibujo. 0 papel, 1 tinta, 255 transparente"""
    d = np.frombuffer(lee(m, a, ancho * alto * 2), np.uint8).reshape(alto, ancho, 2)
    s, p = np.unpackbits(d[:, :, 0], axis=1), np.unpackbits(d[:, :, 1], axis=1)
    return np.where(p, 1, np.where(s, 255, 0)).astype(np.uint8)


def creditos():
    """Las lineas de los creditos del final, de 32 letras"""
    d = lee("final", 0xE233, 0xB24)
    return [d[k:k + 32].decode("latin1") for k in range(0, d.index(0xFF), 32)]
