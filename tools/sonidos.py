#!/usr/bin/env python3
"""La musica y los efectos: se ejecuta el motor de sonido del juego (0x8008), se apunta lo que escribe en el PSG y se sintetiza a su ritmo: una vez por
interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
# nombre: [(voz, partitura)], como los pone el juego
SONIDOS = {"musica": [(0, 0x8854), (1, 0x88A3), (2, 0x898A)], "musica_con_la_tercera_voz": [(0, 0x8854), (1, 0x88A3), (2, 0x898C)], "la_voz_que_no_suena": [(2, 0x898C)], "la_otra_cancion": [(0, 0x8A3E), (1, 0x8AB5), (2, 0x8B84)], "muere": [(2, 0x8C29), (0, 0x8C3F)], "enemigo_muerto": [(0, 0x8B9B)], "disparo": [(0, 0x8BAE)], "explosion": [(1, 0x8BBA)], "bolsa": [(0, 0x8BCD)],
           "ruido_de_fondo": [(2, 0x8BD9)], "tiro_en_el_cartel": [(0, 0x8BF5)], "cobro": [(1, 0x8C08)], "vida": [(0, 0x8C15)]}
# lo que tarda en volver a empezar lo que no acaba, en pasos: el tono del ruido va a la deriva y el estado entero no se repite
VUELTA = {"musica": 6144, "musica_con_la_tercera_voz": 6144, "la_voz_que_no_suena": 3072, "la_otra_cancion": 1728, "cobro": 6}
FICHAS, INI, FIN, TOCA, PON = 0x84E6, 0x84D9, 0x8587, 0x8008, 0x7FE9


def graba(nombre, tope=50 * 900):
    """([escrituras de cada paso], por cual vuelve a empezar o None)"""
    g = P.menu()
    g.z.iff = 0
    g.z.sp = 0x7D00
    for v in range(3):
        g.llama(PON, a=v, de=0)
    g.mem[0x84DA] = 1                                         # el tempo, que lo deja asi el efecto anterior: 3000 entre 1600
    for v, a in SONIDOS[nombre]:
        g.llama(PON, a=v, de=a)
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        if k == VUELTA.get(nombre):
            return out, 0
        e = bytes(g.mem[INI:FIN])
        if e in vistos:
            n, a = k - vistos[e], vistos[e]
            while a and out[a - 1] == out[a - 1 + n]:
                a -= 1
            return out[:a + n], a
        vistos[e] = k
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if not any(g.w(FICHAS + 46 * c + 2) or g.w(FICHAS + 46 * c + 4) for c in range(3)):
            return out + [[]] * 2, None
    raise RuntimeError("no acaba: " + nombre)


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)
    for n in SONIDOS:
        cu, v = graba(n)
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, %d bytes, maximo %d" % (n, len(cu) / HZ, v, os.path.getsize(os.path.join(d, n + ".mp3")), abs(w).max()))


if __name__ == "__main__":
    main(sys.argv[1])
