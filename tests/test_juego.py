"""El juego ejecutado (tools/maquina.py), comparado con lo que dicen los listados. Hace falta la BIOS de un MSX1. La cinta, tal cual: no hay nada que arreglar."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import imagenes  # noqa: E402
import mapa  # noqa: E402
import modulos  # noqa: E402
import solucion  # noqa: E402
import sonidos  # noqa: E402
from maquina import Maquina  # noqa: E402
from partida import Juego  # noqa: E402


def hasta(cara, cual):
    """La partida de la solucion, hasta justo antes de esa orden."""
    j, o = solucion.empieza(cara), solucion.ordenes(cara)
    for x in o[:o.index(cual)]:
        solucion.hace(j, x)
    return j


class Carga(unittest.TestCase):
    def test_las_dos_cintas(self):
        """RUN"CAS:" deja en la memoria la base de datos, los dibujos y el interprete de los listados."""
        for c in "ab":
            g = Maquina().carga(c)
            for m in ("aventura_" + c, "dibujos_" + c):
                o, n = modulos.org(m), modulos.tam(m)
                self.assertEqual(bytes(g.mem[o:o + n]), modulos.crudo(m), m)
            i = modulos.crudo("interprete")
            self.assertEqual(bytes(g.mem[0xB00A:0xB000 + len(i)]), i[10:])
            self.assertEqual(g.mem[0xE042], 11)                  # hay RAM en la direccion 0

    def test_la_pantalla_de_carga(self):
        """La que pinta tools/imagenes.py es la que deja el juego en la VRAM."""
        g = Maquina().carga("a", hasta=0xD5B0)
        self.assertTrue((g.indices() == imagenes.carga()).all())


class Solucion(unittest.TestCase):
    def test_primera_parte(self):
        """Se acaba, y da la clave de la segunda."""
        _j, r = solucion.juega("a")
        self.assertEqual(len(r) - 1, len(solucion.ordenes("a")))
        self.assertIn("CANES VENATICI", r[-1][2])

    def test_segunda_parte(self):
        _j, r = solucion.juega("b")
        self.assertEqual(len(r) - 1, len(solucion.ordenes("b")))
        self.assertIn("La galactidad está a salvo", r[-1][2])


class Clave(unittest.TestCase):
    def test_otra_clave(self):
        """Con otras palabras vuelve a preguntar; con CANES VENATICI se entra."""
        j = Juego("b", entra=False)
        j._tecla(32)
        j.sigue()
        for t in ("TAU ANTLIAE", "PI CARINAE"):
            j.escribe(t)
            self.assertEqual(j.marca(254), 0)
        j.escribe("CANES VENATICI")
        self.assertEqual((j.marca(254), j.marca(38)), (255, 42))


class Coordenadas(unittest.TestCase):
    def test_los_pitidos(self):
        """BIP es 1 y BOP es 0: 164, 14 y 76."""
        j = hasta("a", "ESCUCHAR")
        t = j.orden("ESCUCHAR").split("ESCUCHAR")[1].replace(">", "").split()
        self.assertEqual([int(x.replace("BIP", "1").replace("BOP", "0"), 2) for x in t if x.startswith(("BIP", "BOP"))], [164, 14, 76])

    def test_el_tercer_olor(self):
        """El tercer olor es siempre el mismo: el proceso 31 escribe un 3 detras de cada numero al azar."""
        j = hasta("a", "USAR / MAPUL")
        m = j.g.guarda()
        for s in range(6):
            j.g.vuelve(m)
            j.cola, j.paginas = [], 0
            j.g.mem[0xD14B] = 40 * s + 3
            j.orden("USAR / MAPUL")
            self.assertEqual(j.marca(243), 3)


class Muertes(unittest.TestCase):
    def test_quitarse_el_casco(self):
        self.assertIn("BOTIPESECS", hasta("a", "USAR / ELSON").orden("QUITARSE / UPS-CO"))

    def test_abrir_la_uvir(self):
        self.assertIn("la UVIR explota", hasta("a", "USAR / ELSON").orden("ABRIR / UVIR"))

    def test_volver_sin_nada(self):
        """Volver a la base despues de despegar acaba la partida."""
        j = hasta("a", "IR 112 85 137")
        for o in ("IR 0 0 0", "#2", "#8"):
            t = solucion.hace(j, o)
        self.assertIn("COFRATO", t)

    def test_todos_muertos(self):
        """Si se mueren los cuatro, la segunda parte no se acaba: solo queda la nieve."""
        j = solucion.empieza("b")
        for k in (162, 166, 170, 174):
            j.pon_marca(k, 255)
        for q in ("PIRITO", "XI-KA+", "NIMBUS", "DINUS", "PIRITO"):
            j.orden(q)
            self.assertEqual((j.marca(38), [o[0] for o in j.opciones()][0]), (42, "PIRITO"))


class Fallos(unittest.TestCase):
    def test_el_laberinto(self):
        """PIRITO solo sale de los conductos siempre a la 18; con NIMBUS al lado, a la 24."""
        for con, sitios in ((False, [18, 18, 18]), (True, [24, 18, 24])):
            j = solucion.empieza("b")
            j.orden("PIRITO")
            r = []
            for _k in range(3):
                j.pon_marca(162, 19), j.pon_marca(170, 19 if con else 10), j.pon_marca(38, 19)
                j.orden("USAR / INTUICION")
                r.append(j.marca(38))
            self.assertEqual(r, sitios)

    def test_meterlo_todo(self):
        """METER TODO le da al CELO tambien el laser, y sin el no se puede acabar."""
        j = hasta("b", "XI-KA+: METER EN / CUBICELO / SEMIBOM-07")
        self.assertIn("devora el Laser", j.orden("METER EN / CUBICELO / TODO"))


class Sonido(unittest.TestCase):
    def test_suenan_mal(self):
        """El 6, el de las coordenadas mal puestas: con los bytes que sobran da saltos; sin ellos, baja de tono sin parar y se apaga."""
        j = Juego("a")
        r = []
        for bien in (False, True):
            c = [dict(x) for x in sonidos.cuadros(j, 6, bien)]
            r.append([(x[4] | (x[5] & 15) << 8, x[10]) for x in c])
        self.assertEqual(len(r[0]), 10)
        self.assertNotEqual(sorted(r[0]), r[0])
        self.assertEqual(sorted(x[0] for x in r[1]), [x[0] for x in r[1]])
        self.assertEqual([x[1] for x in r[1]], [15, 15, 15, 15, 15, 15, 15, 14, 13, 12])


class Mapa(unittest.TestCase):
    def test_los_textos_son_los_del_juego(self):
        for c in "ab":
            j = imagenes.elige(c, "XI-KA+")
            m = j.g.guarda()
            for s in mapa.sitios(c):
                if (c, s["n"]) == ("a", 11):
                    continue
                imagenes.sitio(j, m, s["n"])
                self.assertTrue("".join(j.texto.split()).replace("--->", "").replace("Con-", "Con").startswith("".join(s["texto_es"].split())), (c, s["n"]))


if __name__ == "__main__":
    unittest.main()
