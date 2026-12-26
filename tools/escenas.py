#!/usr/bin/env python3
"""Los GIF: el juego ejecutado y las imagenes que pinta el haz, a su ritmo (50 por segundo). Las teclas las pone el guion, con una espera.

Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
import solucion as S  # noqa: E402


class Camara:
    """Hace de Juego para tools/solucion.py: sus ordenes son las mismas, pero cada cuadro se guarda."""

    def __init__(self, j):
        self.j, self.im, self.t, self.k = j, [], [], 0
        j.orden, j.camara = self.orden, self
        self.espera = 30

    def foto(self, n=1):
        i = np.frombuffer(bytes(self.j.g.cuadro), np.uint8).reshape(192, 256)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += n

    def orden(self, t, lee=70):
        j = self.j
        j.cola, j.texto, j.paginas = [x.strip() for x in t.split(" / ")], "", 0
        self.sigue()
        self.foto(lee)
        return j.texto

    def sigue(self, sueltas=0):
        j, n = self.j, 0
        while True:
            p = j.g.un_cuadro(P.TECLA, P.TECLA_TIEMPO, P.MIRA_TECLA, P.APAGA)
            if p is None:
                self.foto()
            elif p == P.MIRA_TECLA:
                solo = j.al_mirar and not j.cola
                c = j._elige()
                if c is None:
                    return
                if c and not solo:
                    self.foto(self.espera)
                j.contesta(c)
                j.g.un_cuadro()                                  # que se aparte de ahi
                self.foto()
            elif p == P.APAGA or n + 1 == sueltas:
                for _k in range(2):                              # lo ultimo que ha escrito, en la pantalla
                    j.g.un_cuadro()
                    self.foto()
                return
            else:
                n += 1
                self.foto(110)
                j._tecla(32)

    def guarda(self, ruta, escala=2, cola=2):
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * max(2, b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-20s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def hasta(cara, cual, veces=1):
    """La partida, jugada con la solucion hasta justo antes de esa orden."""
    j, o = S.empieza(cara), S.ordenes(cara)
    k = [i for i, x in enumerate(o) if x == cual][veces - 1]
    for x in o[:k]:
        S.hace(j, x)
    return j, o[k:]


def viaje():
    """Del Anillo Dorado a Paradiso: despegar, las coordenadas, el salto, bajar y salir. Jugado con la solucion."""
    j, o = hasta("a", "#1")
    c = Camara(j)
    c.foto(50)
    for x in o[:4]:
        S.hace(j, x)
    return c


def batalla():
    """Una batalla. Se pone en la memoria que se esta en Viperia (marca 125 a 9), donde sale una sola nave, y que ataca (marca 136)."""
    j, _o = hasta("a", "#1")
    j.pon_marca(125, 9), j.pon_marca(136, 255), j.pon_marca(148, 16)
    j.a(11)
    j.sigue()
    c = Camara(j)
    c.foto(50)
    S.hace(j, "ATAQUE")
    return c


def cambio():
    """De Pirito a XI-KA+: CORTO, la nieve en la pantallita y el retrato. Jugado."""
    j = S.empieza("b")
    S.hace(j, "PIRITO")
    c = Camara(j)
    c.foto(60)
    for x in ("CORTO", "XI-KA+", "CORTO", "DINUS"):
        c.orden(x)
    return c


def el_final():
    """El laser, y lo que pasa despues. Se llega jugando la solucion entera."""
    j, o = hasta("b", "XI-KA+: USAR / LASER")
    c = Camara(j)
    c.foto(50)
    S.hace(j, o[0])
    j.cola = ["DINUS"]
    c.sigue(sueltas=9)
    return c


ESCENAS = [viaje, batalla, cambio, el_final]


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for f in ESCENAS:
        if not cuales or f.__name__ in cuales:
            f().guarda(os.path.join(d, f.__name__ + ".gif"))


if __name__ == "__main__":
    main(*(sys.argv[1:] or ["work/web/gif"]))
