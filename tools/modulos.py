#!/usr/bin/env python3
"""Que trozo de la cinta es cada listado, y donde se ejecuta o se usa.

Cada cara son un cargador en BASIC y seis ficheros BIN. Los tres ultimos (la base de datos, el interprete y los dibujos) llevan detras el programa que los
pone en su sitio. sonido_* y calla_b son programas que van dentro de la base de datos: sus bytes estan tambien, como datos, en aventura_*.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
# listado: (cara, [(fichero, desde, cuantos bytes)...], direccion donde se usa, que es)
MODULOS = {
    "ranuras": ("a", [("07_slots", 0, 161)], 0x9000, "busca donde esta la RAM"),
    "portada": ("a", [("09_screen", 0, 7170)], 0x8800, "la pantalla de carga y el programa que la ensena, iguales en las dos caras"),
    "prueba_ram": ("a", [("11_slots1", 0, 49)], 0x9000, "comprueba que hay RAM en la direccion 0"),
    "interprete": ("a", [("15_msx1", 0, 0x2167)], 0xB000, "el interprete DAAD, igual en las dos partes"),
    "sonido_a": ("a", [("13_part11", 0x22, 0x397)], 0x0122, "el programa de sonido que va dentro de la base de datos (primera parte)"),
    "sonido_b": ("b", [("13_part21", 0x22, 0x22D)], 0x0122, "el programa de sonido que va dentro de la base de datos (segunda parte)"),
    "calla_b": ("b", [("13_part21", 0x3E51, 11)], 0x3F51, "dos rutinas para callar el sonido, dentro de la base de datos (segunda parte)"),
    "aventura_a": ("a", [("13_part11", 0, 0x50DF)], 0x0100, "la base de datos de la primera parte"),
    "aventura_b": ("b", [("13_part21", 0, 0x56D3)], 0x0100, "la base de datos de la segunda parte"),
    "dibujos_a": ("a", [("17_part12", 0, 0x33AF)], 0x7C51, "los dibujos de la primera parte"),
    "dibujos_b": ("b", [("17_part22", 0, 0x2B57)], 0x84A9, "los dibujos de la segunda parte"),
    "repetido_b": ("b", [("17_part22", 0x2B57, 0x858)], 0xB027, "un trozo que sobra en el ultimo fichero de la segunda cinta"),
    "sube_datos_a": ("a", [("13_part11", 0x50DF, 32)], 0xD5AF, "lleva la base de datos a su sitio (primera parte)"),
    "sube_datos_b": ("b", [("13_part21", 0x56D3, 33)], 0xDBA3, "lleva la base de datos a su sitio (segunda parte)"),
    "aparta_a": ("a", [("15_msx1", 0x2167, 44)], 0xA637, "aparta el interprete detras de la base de datos (primera parte)"),
    "aparta_b": ("b", [("15_msx2", 0x2167, 44)], 0xA637, "aparta el interprete detras de la base de datos (segunda parte)"),
    "arranca_a": ("a", [("17_part12", 0x33AF, 74)], 0xB87F, "lleva los dibujos y el interprete a su sitio y arranca (primera parte)"),
    "arranca_b": ("b", [("17_part22", 0x33AF, 74)], 0xB87F, "lleva los dibujos y el interprete a su sitio y arranca (segunda parte)"),
}
DATOS = [m for m in MODULOS if m.split("_")[0] in ("aventura", "dibujos", "repetido")]
CODIGO = [m for m in MODULOS if m not in DATOS]
# cada fichero de cada cara, con los listados que lo hacen (con :n, el trozo n del listado)
FICHEROS = {
    "a": [("07_slots", ["ranuras"]), ("09_screen", ["portada"]), ("11_slots1", ["prueba_ram"]), ("13_part11", ["aventura_a", "sube_datos_a"]),
          ("15_msx1", ["interprete", "aparta_a"]), ("17_part12", ["dibujos_a", "arranca_a"])],
    "b": [("07_slots", ["ranuras"]), ("09_screen", ["portada"]), ("11_slots1", ["prueba_ram"]), ("13_part21", ["aventura_b", "sube_datos_b"]),
          ("15_msx2", ["interprete", "aparta_b"]), ("17_part22", ["dibujos_b", "repetido_b", "arranca_b"])]}


def lee(*p):
    with open(os.path.join(*p), "rb") as f:
        return f.read()


def cuerpo(cara, f):
    return lee(W, "cinta_" + cara, f + ".bin")[6:]


def crudo(m):
    c, t, _o, _q = MODULOS[m]
    return b"".join(cuerpo(c, f)[d:d + n] for f, d, n in t)


def trozo(p, b):
    """De los bytes b del listado p ("nombre" o "nombre:n"), los que van en ese fichero."""
    m, _s, k = p.partition(":")
    if not k:
        return b
    ns = [n for _f, _d, n in MODULOS[m][1]]
    d = sum(ns[:int(k)])
    return b[d:d + ns[int(k)]]


def org(m):
    return MODULOS[m][2]


def tam(m):
    return sum(n for _f, _d, n in MODULOS[m][1])


if __name__ == "__main__":
    import sys
    if sys.argv[1] == "prepara":
        for c, fs in FICHEROS.items():                             # entre todos los listados, los ficheros enteros
            for f, ps in fs:
                assert b"".join(trozo(p, crudo(p.partition(":")[0])) for p in ps) == cuerpo(c, f), (c, f)
        for m in MODULOS:
            b = crudo(m)
            assert len(b) == tam(m), (m, len(b), tam(m))
            with open(os.path.join(W, m + ".raw"), "wb") as f:
                f.write(b)
    elif sys.argv[1] == "org":
        print("0x%04X" % org(sys.argv[2]))
    elif sys.argv[1] == "tam":
        print(tam(sys.argv[2]))
    elif sys.argv[1] == "titulo":
        print("LA AVENTURA ESPACIAL - MSX (Dinamic) - " + MODULOS[sys.argv[2]][3])
