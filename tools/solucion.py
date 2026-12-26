#!/usr/bin/env python3
"""Juega entera la solucion de cada parte (src/solucion_*.txt) y dice, orden a orden, donde esta el jugador y que contesta el juego.

Cada linea son las opciones de los menus (vease tools/partida.py). En la segunda parte llevan delante a quien se le mandan. Ademas hay seis ordenes hechas:
  IR x y z    las coordenadas y el salto, en la nave
  ATAQUE      el combate: lleva la mira al blanco y dispara, hasta que no queda ninguno. Tambien se hace solo si atacan por el camino
  COLORES     los tres colores (o los tres olores) de este planeta. El juego los echa a suertes; aqui se leen de su memoria
  NOTAS       las cinco notas de los seres alados, igual
  CRISTAL     lo mismo, con el punto cardinal del cristal que se puede romper (segunda parte)
  PUERTAS     usa el TERMOR hasta que quedan abiertas la UA-S y la UA-HO: cada vez abre o cierra una de las dos, o ninguna, al azar (segunda parte)

Uso: solucion.py a|b [orden desde la que ensenar]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from partida import Juego  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
QUIEN = {0: "", 1: "PIRITO", 2: "XI-KA+", 3: "NIMBUS", 4: "DINUS"}
PUNTOS = {1: "NORTE", 2: "SUR", 3: "ESTE", 4: "OESTE"}


def ordenes(cara):
    with open(os.path.join(RAIZ, "src", "solucion_%s.txt" % cara), encoding="utf-8") as f:
        return [x.strip() for x in f if x.strip() and not x.startswith("# ")]


def apunta(j):
    """La tecla que acerca la mira al blanco, o disparar: marcas 137 y 138, la nave; 139 y 140, el blanco. La primera da la vuelta de 99 a 0."""
    if j.marca(137) == j.marca(139) and j.marca(138) == j.marca(140):
        return 13
    if j.marca(138) != j.marca(140):
        return ord("q") if j.marca(138) < j.marca(140) else ord("a")
    return ord("p") if (j.marca(139) - j.marca(137)) % 100 <= 50 else ord("o")


def hace(j, o):
    if ": " in o:                                                # a quien se le manda: si se estaba con otro, CORTO y su nombre
        q, o = o.split(": ")
        if j.marca(38) == 42 or QUIEN[j.marca(92)] != q:
            if j.marca(38) != 42:
                j.orden("CORTO")
            j.orden(q)
    p = o.split()
    if j.cara == "a" and j.marca(38) == 11 and j.marca(136) and p[0] != "ATAQUE":
        hace(j, "ATAQUE")                                        # han salido naves enemigas: hasta acabar con ellas no hay salto
    if p[0] == "IR":
        j.orden("#3" + "".join(n if len(n) == 3 else n + "." for n in p[1:]))
        return j.orden("#4")
    if p[0] == "ATAQUE":
        j.al_mirar = lambda j: apunta(j) if j.marca(150) < j.marca(151) else None      # los que lleva derribados, y los que hay que derribar
        t = j.orden("#5")
        j.al_mirar = None
        return t
    if o.endswith("COLORES"):
        q = [j.marca(241 + k) for k in range(3)]
        n = 163 if j.marca(38) == 13 else 172
        return j.orden(" / ".join(j.sis[n + k] for k in q))
    if o.endswith("NOTAS"):
        s = "#"
        for k in range(5):
            s += "q" * j.marca(233 + k) + "p"
        return j.orden(s + ".")
    if o == "PUERTAS":
        t = ""
        while not (j.marca(136) and j.marca(137) and j.marca(38) == 34) and len(t) < 20000:
            t += j.orden("USAR / TERMOR")
        return t
    if o == "USAR / VIBROCANTO / CRISTAL":
        return j.orden(o.replace("CRISTAL", PUNTOS[j.marca(143)]))
    return j.orden(o)


def empieza(cara, **k):
    return Juego(cara, **k)


def juega(cara, cada=None, lista=None, **k):
    """[(orden, localidad, texto)]; cada(juego, orden) se llama despues de cada una."""
    j = empieza(cara, **k)
    r = [("", j.marca(38), " ".join(j.texto.split()))]
    for o in lista or ordenes(cara):
        t = hace(j, o)
        r.append((o, j.marca(38), t.rstrip("> ")))
        if cada:
            cada(j, o)
        if j.reinicios or j.apagado:
            break
    return j, r


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    d = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    for i, (o, l, t) in enumerate(juega(sys.argv[1])[1]):
        if i >= d:
            print("%3d %-34s [%2d] %s" % (i, o, l, t))
