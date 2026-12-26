#!/usr/bin/env python3
"""Las pantallas del juego, pintadas por el propio juego (tools/partida.py): se escribe la localidad en su marca y se vuelve a empezar el proceso 0.
Uso: imagenes.py carpeta"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import modulos  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

SITIOS = {"a": [10, 11, 12, 13, 15, 17, 19], "b": [*range(7, 15), 18, 19, *range(23, 42)]}
# la nave: que dice la marca 125, y como se llama la imagen
NAVE = {0: "nave_base", 1: "nave_en_durolitia", 2: "nave_en_tecnodia", 3: "nave_en_paradiso", 4: "nave_en_viperia", 5: "nave_anillo_dorado", 6: "nave_durolitia",
        7: "nave_tecnodia", 8: "nave_paradiso", 9: "nave_viperia", 10: "nave_oscura_amenaza", 18: "nave_vacio"}


def limpia(j):
    for v, n in ((0, 0x1800), (0x2000, 0x1800)):
        j.g.vram[v:v + n] = bytes(n)


def sitio(j, m, n, marcas=()):
    """La pantalla entera en la localidad n."""
    j.g.vuelve(m)
    j.pon_marca(60, 0)                                           # con una I pulsada no se vuelve a pintar el dibujo
    if j.cara == "b":
        j.pon_marca(162 if j.marca(92) == 1 else 166, n)         # donde esta quien mira: Pirito, o XI-KA+
    else:
        j.pon_marca(121, 17)                                     # los turnos que quedan en un planeta
    for k, v in marcas:
        j.pon_marca(k, v)
    j.a(n)
    j.sigue()
    return j.g.indices().copy()


def guarda(i, f, escala=2):
    pantalla.a_imagen(i, escala).save(f)


def carga():
    """La pantalla de carga: puntos y colores del Spectrum, con las tablas de color de src/portada.asm."""
    b, o = modulos.crudo("portada"), modulos.org("portada")
    z, at, tinta, papel = b[0x8900 - o:0xA100 - o], b[0xA100 - o:0xA400 - o], b[0x88AC - o:], b[0x88B4 - o:]
    r = np.zeros((192, 256), np.uint8)
    for y in range(192):
        for x in range(32):
            p, k = z[(y & 0xC0) << 5 | (y & 7) << 8 | (y & 0x38) << 2 | x], at[(y >> 3) * 32 + x]
            v = tinta[k & 7] | papel[k >> 3 & 7]
            for q in range(8):
                r[y, 8 * x + q] = v >> 4 if p & 0x80 >> q else v & 15
    return r


def elige(cara, quien="PIRITO"):
    j = P.Juego(cara)
    if cara == "b":
        j.orden(quien)
    return j


def main(d):
    os.makedirs(d, exist_ok=True)
    g = lambda i, f: guarda(i, os.path.join(d, f + ".png"))
    g(carga(), "carga")
    for c in "ab":
        g(P.Juego(c, entra=False).g.indices(), "titulo_" + c)
        j = elige(c)
        m = j.g.guarda()
        for n in SITIOS[c]:
            g(sitio(j, m, n), "loc_%s_%02d" % (c, n))
        if c == "a":
            for k, f in NAVE.items():
                g(sitio(j, m, 11, ((125, k), (126, 255), (136, 0), (74, 0))), f)
    j = elige("b", "XI-KA+")                                     # con el ROZUMBO delante, Pirito no puede ni leer
    g(sitio(j, j.g.guarda(), 29), "loc_b_29")
    j = P.Juego("b", entra=False)
    j._tecla(32)
    j.sigue()
    g(j.g.indices(), "clave")
    j.escribe(P.CLAVE)
    g(j.g.indices(), "a_quien")
    for q in ("PIRITO", "XI-KA+", "NIMBUS", "DINUS"):
        j = P.Juego("b")
        j.orden(q)
        i = j.g.indices()
        guarda(i[24:96, 256 - 64:], os.path.join(d, "retrato_%s.png" % q.strip("+").replace("-", "").lower()), 4)
    print(len(os.listdir(d)), "imagenes en", d)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
