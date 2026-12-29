"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"topo": 0x9470, "cargador": 0xD2F0, "cargador2": 0x5000, "pantalla": 0x9B8C, "figuras": 0x4000, "juego": 0x7E00, "menu": 0xB7B0, **{"fase%d" % n: 0xACF8 for n in range(1, 6)}, "final": 0xACF8}
CODIGO = [m for m in ORG if m not in ("figuras", "menu")]


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in CODIGO:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in CODIGO[1:]:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; DESPERADO - MSX \(Topo Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_los_mapas(self):
        """Ciento veinte filas de cinco losetas, de las 64 que hay, y delante el 255 que para el avance."""
        for n in range(1, 6):
            m = F.mapa(n)
            self.assertEqual((len(m), {len(f) for f in m}), (120, {5}))
            self.assertLess(max(k for f in m for k, _c in f), 64)
            self.assertEqual(F.lee("fase%d" % n, 0xDE34, 1), b"\xFF")

    def test_las_listas_de_enemigos(self):
        self.assertEqual([len(F.salidas(n)) for n in range(1, 6)], [255, 185, 181, 192, 143])

    def test_recompensas_y_aguante(self):
        self.assertEqual([F.lee("fase%d" % n, 0xFD65, 1)[0] for n in range(1, 6)], [0x20, 0x30, 0x40, 0x70, 0x90])
        self.assertEqual([F.lee("fase%d" % n, 0xFD75, 1)[0] for n in range(1, 6)], [5, 5, 5, 5, 13])

    def test_el_dibujo_roto_del_bisonte(self):
        """Los otros van de 128 en 128; el tercero apunta ocho bytes mas alla."""
        t = F.tabla("fase5", 0xADA1, 4)
        self.assertEqual(t, [0xE6E5, 0xE765, 0xE7ED, 0xE865])

    def test_la_voz_que_no_suena(self):
        """El menu apunta a una orden de fin; la voz empieza dos bytes despues, y nadie apunta a ella ni a la otra cancion."""
        self.assertEqual(F.lee("juego", 0x898A, 1), b"\x8B")
        self.assertIn("ld de,0898ah", lee("src", "juego.asm"))
        for m in ORG:
            if m not in ("figuras", "menu", "topo"):
                self.assertNotRegex(lee("src", m + ".asm"), r"ld \w+,0(898c|8a3e|8ab5|8b84)h", m)

    def test_la_cabecera_son_instrucciones(self):
        """Delante de cada fase: su numero, ld ix,0xACF8 y ld de,largo, que el programa ejecuta en 0x8CBC."""
        b = monta_cinta.bloques()
        for k, (n, m) in enumerate(monta_cinta.FASES.items()):
            self.assertEqual(b[n - 1][1:-1], bytes([k + 1, 0xDD, 0x21, 0xF8, 0xAC, 0x11]) + len(crudo(m)).to_bytes(2, "little"))

    def test_los_creditos(self):
        self.assertTrue(any("JOHN WINE" in x for x in F.creditos()))


if __name__ == "__main__":
    unittest.main()
