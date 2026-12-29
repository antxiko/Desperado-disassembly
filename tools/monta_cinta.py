#!/usr/bin/env python3
"""La cinta (TSX, las dos caras), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              topo.raw      0x9470  la presentacion de Topo Soft
              cargador.raw  0xD2F0  lo primero del cargador: busca la RAM y se muda
              cargador2.raw 0x5000  lo que se muda: lee la cinta y arranca el programa
              pantalla.raw  0x9B8C  la pantalla de carga y lo que la pinta
              figuras.raw   0x4000  los dibujos del protagonista; vienen detras de la pantalla (0xCC40) y el cargador los baja
              juego.raw     0x7E00  el programa; viene en 0x88B8 y el cargador lo baja
              menu.raw      0xB7B0  lo que queda detras: los dibujos del menu. La primera fase los pisa
              fase1..fase5.raw, final.raw  0xACF8  un bloque cada una, en la cara B
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "1df199151232a72f30896bb67c52cc8aa60d7bf2a90299eb9c251ce38165117c"
NOMBRES = {5: b"\xEA" * 10 + b"DESPER", 7: b"\xD0" * 10 + b"TOPO  ", 9: b"\xD0" * 10 + b"ldgame"}
BINS = {8: ("topo", struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 10: ("cargador", struct.pack("<HHH", 0xD2F0, 0xD48E, 0xD2F0))}
FASES = {16: "fase1", 18: "fase2", 20: "fase3", 22: "fase4", 24: "fase5", 26: "final"}
CORTE_CARGADOR, CORTE_PANTALLA, CORTE_JUEGO = 0x4A, 0xCC40 - 0x9B8C, 0x2EF8


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in (*range(5, 13), *range(15, 27))}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (m, cab) in BINS.items():
        assert b[n][:6] == cab, m
        sale[m] = b[n][6:]
    sale["cargador"], sale["cargador2"] = sale["cargador"][:CORTE_CARGADOR], sale["cargador"][CORTE_CARGADOR:]
    for n in (11, 12, *FASES):
        assert b[n] == cierra(0xFF if n in FASES else 0, b[n][1:-1]), n
    p, j = b[11][1:-1], b[12][1:-1]
    sale.update(pantalla=p[:CORTE_PANTALLA], figuras=p[CORTE_PANTALLA:], juego=j[:CORTE_JUEGO], menu=j[CORTE_JUEGO:])
    sale.update({m: b[n][1:-1] for n, m in FASES.items()})
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)
    with open(os.path.join(W, "basic.txt"), "wb") as f:
        f.write(b[6])


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos.update({n: cab + r(m) + (r("cargador2") if m == "cargador" else b"") for n, (m, cab) in BINS.items()})
    with open(os.path.join(RAIZ, "src", "cargador.bas"), encoding="ascii") as f:
        t = f.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n"
    datos[6] = t.ljust(256, b"\x1A")
    datos[11] = cierra(0, r("pantalla") + r("figuras"))
    datos[12] = cierra(0, r("juego") + r("menu"))
    datos.update({n: cierra(0xFF, r(m)) for n, m in FASES.items()})
    for k, (n, m) in enumerate(FASES.items()):                # delante de cada fase, su numero y las dos instrucciones que la cargan
        datos[n - 1] = cierra(0, bytes([k + 1]) + b"\xDD\x21\xF8\xAC\x11" + struct.pack("<H", len(r(m))))
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
