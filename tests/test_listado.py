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
import aventura as A  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import monta_cintas  # noqa: E402

BD = {c: A.Daad(A.memoria([(modulos.crudo("aventura_" + c), 0x100), (modulos.crudo("dibujos_" + c), modulos.org("dibujos_" + c))]), {}) for c in "ab"}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_cintas_se_montan(self):
        """Con los listados salen las dos cintas. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in modulos.MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(modulos.crudo(m))
            for c, h in monta_cintas.sumas().items():
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), h)
        finally:
            shutil.rmtree(d)

    def test_iguales_en_las_dos_caras(self):
        """La pantalla de carga, los dos buscadores de RAM y el interprete son iguales en las dos caras, byte a byte."""
        for f in ("07_slots", "09_screen", "11_slots1"):
            self.assertEqual(modulos.cuerpo("a", f), modulos.cuerpo("b", f))
        self.assertEqual(modulos.cuerpo("a", "15_msx1")[:0x2167], modulos.cuerpo("b", "15_msx2")[:0x2167])

    def test_los_trozos_hacen_los_ficheros(self):
        for c, fs in modulos.FICHEROS.items():
            for f, ps in fs:
                self.assertEqual(b"".join(modulos.trozo(p, modulos.crudo(p.partition(":")[0])) for p in ps), modulos.cuerpo(c, f))

    def test_los_traslados_estan_enteros(self):
        """Lo que se copia de la base de datos llega justo al final que dice su cabecera, y los dibujos, justo a 0xAFFF."""
        for c in "ab":
            b = modulos.crudo("sube_datos_" + c)
            i = b.index(b"\x21\xd0\x84")
            self.assertEqual(int.from_bytes(b[i + 4:i + 6], "little") + int.from_bytes(b[i + 7:i + 9], "little"), BD[c].p["fin"])
            self.assertEqual(modulos.org("dibujos_" + c) + modulos.tam("dibujos_" + c), 0xB000)

    def test_el_trozo_repetido(self):
        """Lo que sobra en el ultimo fichero de la segunda cinta es la base de datos de la primera, desde 0x2C57."""
        self.assertEqual(modulos.crudo("repetido_b"), modulos.crudo("aventura_a")[0x2C57 - 0x100:][:0x858])


class Sonido(unittest.TestCase):
    INICIOS = {"a": [0x29D, 0x2DD, 0x363, 0x38D, 0x41F, 0x439, 0x453, 0x47D, 0x4A7], "b": [0x29D, 0x2B7, 0x349]}

    def test_uno_de_cada_dos_bytes_sobra(self):
        """Cada sonido ocupa el doble de lo que dice su primer byte (el 0, dos bytes menos), y cada byte de los que sobran son la cifra baja del de antes y la alta
        del siguiente. Solo falla cada 64 bytes: ahi acababa una linea de 32."""
        for c, v in self.INICIOS.items():
            d = modulos.crudo("aventura_" + c)
            for a, b in zip(v, v[1:]):
                x = d[a - 0x100:b - 0x100]
                self.assertEqual(len(x), 64 if (c, a) == ("a", 0x29D) else 2 * (1 + 2 * (x[0] & 127)))
                y = x[::2]
                self.assertEqual([k for k in range(len(y) - 1) if x[2 * k + 1] != (y[k] & 15) << 4 | y[k + 1] >> 4], [31, 63][:(len(y) - 1) // 32])

    def test_los_dos_de_la_segunda(self):
        """Los dos sonidos de la segunda parte son el 4 y el 3 de la primera."""
        a, b = modulos.crudo("aventura_a"), modulos.crudo("aventura_b")
        self.assertEqual(b[0x19D:0x1B7], a[0x31F:0x339])
        self.assertEqual(b[0x1B7:0x249], a[0x28D:0x31F])


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m in modulos.CODIGO:
            org, hecho = modulos.org(m), bytearray(modulos.tam(m))
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[a - org:b - org] = b"\1" * (b - a)
            self.assertEqual(hecho.count(0), 0, m)

    def test_los_datos_con_nombre(self):
        """En la base de datos no queda ni un byte sin saber que es; en los dibujos, cinco sueltos en cada una."""
        for c in "ab":
            self.assertNotIn("DATA_resto", lee("src", "aventura_%s.asm" % c))
            self.assertEqual(len(re.findall("DATA_resto", lee("src", "dibujos_%s.asm" % c))), 3)

    def test_rutinas_con_nombre(self):
        for m in modulos.CODIGO:
            self.assertEqual(re.findall(r"\tcall (L_[0-9A-Fa-f]{4})", lee("src", m + ".asm")), [], m)

    def test_comentarios(self):
        t = lee("src", "interprete.asm")
        n = [x for x in t.splitlines() if re.match(r"^\t.*;[0-9a-f]{4}", x)]
        self.assertGreater(len(n), 3700)
        self.assertGreater(sum(x.count(";") > 1 for x in n) / len(n), 0.38)

    def test_segunda_linea(self):
        for m in modulos.MODULOS:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; LA AVENTURA ESPACIAL - MSX \(Dinamic\) - ")


class Aventura(unittest.TestCase):
    def test_cifras(self):
        self.assertEqual([(d.v, d.n_loc, d.n_obj, d.n_men, d.n_sis, d.n_pro) for d in BD.values()], [(2, 21, 22, 149, 187, 46), (2, 47, 44, 164, 176, 39)])
        self.assertEqual([len(d.dibujos()) for d in BD.values()], [43, 54])
        for d in BD.values():
            d.ordenes()
            self.assertEqual(d.mal, [])

    def test_la_tabla_de_la_version_2(self):
        """128 rutinas en 0xB78C; las tres ordenes que no existen van a la misma. MOUSE y GFX van a otra que se salta sus dos parametros."""
        i = modulos.crudo("interprete")
        w = [i[0x78C + 2 * k] | i[0x78D + 2 * k] << 8 for k in range(128)]
        self.assertEqual([k for k in range(128) if w[k] == 0xB787], [120, 122, 124])
        self.assertEqual((w[86], w[87]), (0xB5A7, 0xB5A7))
        d = BD["a"]
        self.assertEqual([(d.nom[k], d.par[k]) for k in (18, 61, 64, 86, 87, 101)], [("SFX", 2), ("EXTERN", 2), ("BEEP", 2), ("MOUSE", 2), ("GFX", 2), ("CALL", 2)])

    def test_ninguna_orden_que_no_existe(self):
        for d in BD.values():
            self.assertFalse([x for x in d.ordenes() for q, _a in x["que"] if q in ("BEEP", "MOUSE", "GFX", "c120", "c122", "c124")])

    def test_cosas_que_no_se_usan(self):
        """Los tres avisos de la batalla que no pide nadie, y la MAGOLLA y el RIN, que no nombra ninguna orden."""
        a, b = BD["a"].ordenes(), BD["b"].ordenes()
        pone = {y[1] for x in a for q, y in x["que"] if q == "LET" and y[0] in (122, 123)}
        self.assertFalse(pone & {21, 22, 23})
        self.assertFalse([1 for x in a for q, y in x["que"] if q in ("MES", "MESSAGE") and y[0] in (21, 22, 23, 36, 134)])
        self.assertFalse([x for x in a if "LLAVE" in (x["verbo"], x["nombre"]) or x["verbo"] in ("TAU", "PI", "PSI")])
        self.assertFalse([1 for x in a for q, y in x["que"] if q in ("CREATE", "PLACE") and y[0] == 15])
        self.assertFalse([x for x in b if "REMOV" in (x["verbo"], x["nombre"]) or "GASES" in (x["verbo"], x["nombre"])])


class Mapa(unittest.TestCase):
    def test_estan_todas(self):
        """En el mapa estan todas las localidades donde se puede estar."""
        self.assertEqual({s["n"] for s in mapa.sitios("a")}, {10, 11, 12, 13, 15, 17, 19})
        self.assertEqual({s["n"] for s in mapa.sitios("b")}, set(range(7, 15)) | {18, 19} | set(range(23, 42)))

    def test_todo_traducido_y_con_pantalla(self):
        for c in "ab":
            p = [(s["x"], s["y"]) for s in mapa.sitios(c)]
            self.assertEqual(len(p), len(set(p)))
            for s in mapa.sitios(c):
                self.assertTrue(s["texto_es"] and s["texto_en"] and s["nombre_en"], (c, s["n"]))

    def test_las_salidas(self):
        """Las salidas del mapa llevan a localidades que estan en el."""
        for c in "ab":
            ns = {s["n"] for s in mapa.sitios(c)}
            self.assertTrue(all(x["a"] in ns for s in mapa.sitios(c) for x in s["salidas"]))


class Entrega(unittest.TestCase):
    def test_sin_restos_de_otros_juegos(self):
        malo = re.compile("jabato|cozumel|fideo|oburrix|phoenix|west ?bank|buggy|quijote|hardest|\\bconsol(a|e)\\b", re.I)
        for f in glob.glob(os.path.join(RAIZ, "tools", "*.py")) + glob.glob(os.path.join(RAIZ, "tools", "*.c")) + glob.glob(os.path.join(RAIZ, "src", "*")) + \
                [os.path.join(RAIZ, "Makefile")]:
            with open(f, encoding="utf-8") as h:
                self.assertIsNone(malo.search(h.read()), f)


if __name__ == "__main__":
    unittest.main()
