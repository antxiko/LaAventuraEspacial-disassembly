#!/usr/bin/env python3
"""Los sonidos: el programa de sonido que va en la base de datos, ejecutado (0x027B empieza uno y 0x013C da un paso, 50 veces por segundo), y lo que escribe
en el PSG. De cada uno salen dos: como suena en el juego y como sonaria quitando los bytes que sobran (vease src/sonido_a.asm).

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

NOMBRES = {"a": ["impacto", "explosion", "disparo", "salto", "opcion", "letrero", "error", "coordenada"], "b": ["opcion_2", "teletransporte"]}
TABLA = {"a": 0x4A9, "b": 0x34B}
FIN = {"a": 0x4A7, "b": 0x349}


def sitio(g, cara, n):
    a = g.w(TABLA[cara] + 2 * n)
    return a, (g.w(TABLA[cara] + 2 * n + 2) if n + 1 < len(NOMBRES[cara]) else FIN[cara])


def arregla(g, cara, n):
    """Uno de cada dos bytes, seguidos: como tendrian que estar."""
    a, b = sitio(g, cara, n)
    d = bytes(g.mem[a:b])[::2]
    g.pon(a, d)
    return d


def cuadros(j, n, bien=False):
    """[[(registro, valor)...]...], un cuadro detras de otro, hasta que se calla."""
    g, m = j.g, j.g.guarda()
    if bien:
        arregla(g, j.cara, n)
    g.pon(0x269, bytes([255]) * 16)
    g.z.iff = 0
    g.llama(0x27B, a=n)
    o = []
    while g.mem[0x269] != 255 or not o:
        g.al_psg()
        g.llama(0x13C)
        g.z.iff = 0
        o.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    g.vuelve(m)
    return o


def nieve():
    """El ruido de cuando se cambia de copoyo: lo hace el proceso 29 de la segunda parte con ordenes SFX."""
    j = P.Juego("b")
    j.g.al_psg()
    t0 = j.g.ciclos
    j.orden("PIRITO")
    v = [((t - t0) // 71364, r, x) for t, r, x in j.g.al_psg() if r < 14]
    o = [[] for _k in range(v[-1][0] + 1)]
    for t, r, x in v:
        o[t].append((r, x))
    while not any(r == 8 and x for r, x in o[0]):
        o.pop(0)
    return o


def main(d):
    import psg_sintesis as ps
    os.makedirs(d, exist_ok=True)

    def saca(f, c):
        ps.a_mp3(ps.sintetiza(c + [[]] * 15, 50, {7: 0xB8}), os.path.join(d, f + ".mp3"))
        print("%-22s %4d cuadros, %d bytes" % (f, len(c), os.path.getsize(os.path.join(d, f + ".mp3"))))
    for c, ns in NOMBRES.items():
        j = P.Juego(c)
        for n, f in enumerate(ns):
            if f == "opcion_2":                                  # el mismo que el 4 de la primera
                continue
            saca(f, cuadros(j, n))
            saca(f + "_bien", cuadros(j, n, True))
    saca("nieve", nieve())


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
