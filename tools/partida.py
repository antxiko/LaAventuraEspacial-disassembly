#!/usr/bin/env python3
"""Las dos partes jugadas sin pulsar teclas de verdad: se le dan las opciones por su nombre, y devuelve lo que contesta el juego.

El juego va por menus. Cada vez que mira el teclado (la orden INKEY, 0xBF59) se le contesta con la cifra de la opcion que toca, o con P para pasar de pagina; a
las teclas sueltas (0xC880, 0xC88C), con un espacio. Una orden son las opciones separadas por barras: "SACAR DE / CAFU / DIPAS". Lo que empieza por # son teclas
tal cual: "#4". Uso: partida.py a|b [orden ...]
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402
from maquina import Maquina  # noqa: E402

LETRA, TECLA, TECLA_TIEMPO, PAUSA, EMPIEZA, LINEA_NUEVA, OTRA = 0xCABF, 0xC880, 0xC88C, 0xC89C, 0xB131, 0xCA5A, 0xB05C
GRABA, CARGA, APAGA = 0xCE1D, 0xCE7F, 0xB129                     # grabar y cargar una partida en la cinta, y el reset
MIRA_TECLA, HAY, NO_HAY = 0xBF59, 0xBF67, 0xB1C1                 # la orden INKEY, por donde sigue cuando hay tecla, y donde va si no la hay
DE_LINEA = (0xC0E6, 0xC0D0)                                      # a donde vuelve la tecla cuando se pide una linea
MARCAS, OBJETOS, VENTANA, PILA = 0xD167, 0xD267, 0xD14D, 0xD0A2
ESP = A.Daad.ESP
CLAVE = "CANES VENATICI"
# las marcas del menu en cada parte: donde empieza la pagina que se ve, y cuantas opciones hay en total
MENU = {"a": (88, 81), "b": (105, 98)}


def base(cara):
    return A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100), (modulos.crudo("dibujos_" + cara), modulos.org("dibujos_" + cara))]), {})


class Juego:
    """cara "a" o "b". entra=False se queda en la primera pantalla. La segunda parte pide una clave."""

    def __init__(self, cara, entra=True):
        self.cara, self.g, self.texto, self.cola = cara, Maquina().carga(cara), "", []
        self.sis = base(cara).tabla("t_sistema", base(cara).n_sis)
        self.reinicios, self.apagado, self.paginas = 0, False, 0
        self.al_mirar = None                                     # si se pone, decide la tecla cuando no hay nada en la cola; None, no hay tecla
        self.sonidos = []                                        # los sonidos que ha pedido el juego con EXTERN
        self.grabada = None
        self.sigue(sueltas=1)
        if entra:
            self._tecla(32)
            self.sigue()
            if cara == "b":
                self.escribe(CLAVE)
        self.reinicios = 0

    def marca(self, n):
        return self.g.mem[MARCAS + n]

    def pon_marca(self, n, v):
        self.g.mem[MARCAS + n] = v

    def objeto(self, n):
        return self.g.mem[OBJETOS + n]

    def pon_objeto(self, n, sitio):
        """252, en ninguna parte; 253, puesto; 254, encima. Lleva la cuenta de la marca 1."""
        self.pon_marca(1, self.marca(1) + (sitio == 254) - (self.g.mem[OBJETOS + n] == 254))
        self.g.mem[OBJETOS + n] = sitio

    def _ret(self):
        z = self.g.z
        z.pc, z.sp = self.g.w(z.sp), z.sp + 2

    def _tecla(self, c):
        z = self.g.z
        z.a, z.f = c, z.f & 0xFE | (z.pc == TECLA_TIEMPO)        # con tiempo, el acarreo dice que ha habido tecla
        self._ret()

    def opciones(self):
        """Las de la pagina que se ve: [(texto, valor)]."""
        p, n = self.marca(MENU[self.cara][0]), []
        while len(n) < 8 and self.marca(p) != 255:
            n.append((self.sis[self.marca(p)], self.marca(p + 1)))
            p += 2
        return n

    def _elige(self):
        """La tecla que toca para la cola, o None si no hay nada que contestar."""
        if not self.cola:
            return self.al_mirar(self) if self.al_mirar else None
        q = self.cola[0]
        if q[0] == "#":
            self.cola[0] = "#" + q[2:]
            if len(q) == 2:
                self.cola.pop(0)
            return 13 if q[1] == "." else ord(q[1].lower())
        o = [t for t, _v in self.opciones()]
        if q in o:
            self.cola.pop(0)
            self.paginas = 0
            return ord("1") + o.index(q)
        self.paginas += 1
        if self.marca(MENU[self.cara][1]) > 8 and self.paginas < 6:
            return ord("p")
        raise ValueError("no hay %r entre %s" % (q, o))

    def contesta(self, c):
        """Lo que hace INKEY, con la tecla c (None, ninguna)."""
        if c:
            self.pon_marca(60, c)
        self.g.z.pc = HAY if c else NO_HAY

    def sigue(self, sueltas=0, para=(), tope=400_000_000):
        """Sigue hasta que el juego mira el teclado y no queda nada en la cola. Con sueltas=n, se para en la tecla suelta numero n."""
        n = 0
        while True:
            p = self.g.hasta_pc(LETRA, TECLA, TECLA_TIEMPO, PAUSA, LINEA_NUEVA, OTRA, GRABA, CARGA, APAGA, MIRA_TECLA, 0x27B, *para, tope=tope)
            if p in para:
                return self
            if p == APAGA:                                       # se acaba de verdad: el juego hace un reset
                self.apagado = True
                return self
            if p == LETRA:
                c = self.g.z.a & 0x7F
                if self.g.mem[VENTANA] not in (3, 4):           # en la 3 van los menus y los marcos; en la 4, la nieve
                    self.texto += ESP.get(c, chr(c)) if c >= 16 else ""
            elif p == OTRA:
                self.reinicios += 1
            elif p in (GRABA, CARGA):                            # la cinta de las partidas: los 512 bytes, de golpe
                if p == GRABA:
                    self.grabada = bytes(self.g.mem[MARCAS:MARCAS + 512])
                else:
                    self.g.pon(MARCAS, self.grabada)
                self._ret()
            elif p == 0x27B:
                self.sonidos.append(self.g.z.a)
            elif p == LINEA_NUEVA:
                if self.g.mem[VENTANA] not in (3, 4):
                    self.texto += "\n"
            elif p == PAUSA:                                     # PAUSE: que no espere
                self._tecla(0)
            elif p == MIRA_TECLA:
                c = self._elige()
                if c is None:
                    return self
                self.contesta(c)
            elif self.g.w(self.g.z.sp) in DE_LINEA:
                return self
            else:
                n += 1
                if n == sueltas:
                    return self
                self.texto += " "
                self._tecla(32)

    def escribe(self, t):
        """Una linea escrita, con RETURN: solo la clave de la segunda parte."""
        for c in t:
            self._tecla(ord(c))
            self.sigue()
        self.texto = ""
        self._tecla(13)
        self.sigue()
        return " ".join(self.texto.split())

    def orden(self, t):
        """Las opciones, separadas por barras; devuelve lo que dice el juego."""
        if self.apagado:
            return ""
        self.cola, self.texto, self.paginas = [x.strip() for x in t.split(" / ")], "", 0
        self.sigue()
        return " ".join(self.texto.split())

    def a(self, localidad):
        """Lleva el juego a esa localidad y vuelve a empezar el proceso 0, como las ordenes GOTO y RESTART."""
        g = self.g
        self.pon_marca(38, localidad)
        g.z.sp, g.z.ix = g.w(PILA), MARCAS
        g.z.pc = EMPIEZA
        self.texto = ""
        return self


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    j = Juego(sys.argv[1])
    print("[%d] %s" % (j.marca(38), " ".join(j.texto.split())))
    for o in sys.argv[2:]:
        r = j.orden(o)
        print("> %s\n[%d] %s\n     %s" % (o, j.marca(38), r, [x[0] for x in j.opciones()]))
