#!/usr/bin/env python3
"""Los datos del mapa de cada parte: los textos y las salidas salen de la cinta (tools/aventura.py); los nombres cortos, la traduccion, el sitio en el plano
y lo que hay que hacer para pasar, de aqui. Uso: mapa.py a|b"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import aventura as A  # noqa: E402
import modulos  # noqa: E402

POR = {"N": ("norte", "north"), "S": ("sur", "south"), "E": ("este", "east"), "O": ("oeste", "west"), "SUBIR": ("subir", "up"), "BAJAR": ("bajar", "down"), "ENTRA": ("entrar", "in"),
       "SALIR": ("salir", "out"), "VOLAR": ("volar", "fly"), "MAPA": ("por el holomapa", "through the holomap"), "ESPEJ": ("por el cristal", "through the crystal"), "CARLI": ("carlinga", "cockpit")}
# localidad: (x, y, nombre, name, traduccion)
A_ = {
    10: (1, 0, "La base", "The base", "Sector 0 - ZOCE. You are in the Outer Contact Zone. All missions leave from here and come back here. The UA-V closes, cutting you off. You see a gleaming VEECO."),
    11: (1, 1, "La carlinga de la nave", "The ship's cockpit", "The cockpit has no description, only its eight buttons: 1 take off, 2 land, 3 coordinates, 4 jump, 5 combat, 6 repair, 7 the store, 8 leave the ship."),
    12: (2, 1, "El depósito", "The store", "DEPO - VEECO. The Store matters a great deal in a small vehicle. It is crammed with defence panels and vital equipment. On one side there is a long, tightly sealed box."),
    13: (0, 2, "Durolitia", "Durolitia", "This planet is made of truncated stone canyons. There is no vegetation at all. Beautiful formations of extremely hard crystal stand out. Some give off faint sequences of light."),
    15: (1, 2, "Tecnodia", "Tecnodia", "You leave the ship and walk among the skyscrapers of the city. In a nearby FOCOEX you get on a RAMAUT."),
    17: (2, 2, "Paradiso", "Paradiso", "PARADISO is famous for its domes. You are in front of one of them. Out of an opening at the top come some beautiful winged beings, who stare at you."),
    19: (3, 2, "Viperia", "Viperia", "Steaming pools dug into lifeless rock are home to the beings of this civilisation. Some large saurians come out of the putrid slime to have a look at you."),
}
B_ = {
    9: (0, 0, "Superficie: los detectores", "Surface: the detectors", "I am on the surface of the Dark Threat, surrounded by an impressive display of detectors for every kind of radiation."),
    10: (0, 1, "Superficie: la maquinaria", "Surface: the machinery", "I am on the surface of the Dark Threat, next to a heap of unidentifiable machinery."),
    8: (1, 1, "Superficie: las antenas", "Surface: the aerials", "I am on the surface of the Dark Threat. A chaos of aerials for all kinds of waves points at the cosmos."),
    11: (1, 2, "La esclusa", "The airlock", "Now I am in a small room that must have been an airlock in its day. The UA-PP leads outside, and to the east there is a UA-E."),
    12: (2, 2, "El pasillo metálico", "The metal corridor", "I walk along a gloomy metal corridor that starts at the UA-E and goes even deeper into the D.T., until it opens onto what looks like a large room."),
    7: (3, 1, "El techo de la cúpula", "The top of the dome", "I am flying near the ceiling of the dome."),
    13: (3, 2, "La cúpula", "The dome", "This spacious dome must have been a meeting hall or a gym. There is a way out on the other side."),
    14: (4, 2, "El callejón sin salida", "The dead end", "The series of rooms I was following seems to end here. I see no way out. \"Oh, la, la, c'est le cul de sac!\", a native of ancient France would exclaim."),
    18: (4, 3, "La sala de los cables", "The room of the cables", "What a gloomy, dark place! The rusty walls, the dirty ventilation duct in the ceiling and the heap of broken pipes show that it was abandoned long ago. There is a UA-E at the back, but I doubt that anything works."),
    19: (5, 2, "Los conductos de ventilación", "The ventilation ducts", "Now I am inside a real maze of ventilation ducts."),
    24: (5, 3, "La sala de los agujeros", "The room with the holes", "I walk through a strange room that has a UA-E on one side, a normal way out on the other, and a hole in both the ceiling and the floor."),
    25: (5, 4, "El conducto húmedo", "The damp duct", "I am rather uncomfortable in a tiny room. I would rather call it a damp, dark duct with a hole above and another to the east, through which I can see the wall of another room."),
    26: (4, 4, "La sala del botón", "The room of the button", "Wow! This room is even damper and darker than the duct. The rusty walls are in a dreadful state, and splashing noises come from the ceiling."),
    27: (6, 3, "La sala de mapas", "The map room", "I would say that this place was originally a room for the maps and star navigation of the Dark Threat. Unknown controls are everywhere."),
    28: (7, 3, "La cámara de materia", "The matter chamber", "This mysterious room is like the old chambers for sending and receiving matter."),
    29: (6, 4, "La primera ZODE", "The first ZODE", "I appear in a comfortable room, clearly used as a ZODE before this artificial world was abandoned."),
    30: (7, 4, "La segunda ZODE", "The second ZODE", "I think I have landed in one of the old ZODES. It is just as it was left when the whole set-up collapsed."),
    31: (8, 4, "La tercera ZODE", "The third ZODE", "Let's see... the decoration, the lighting and the refined equipment make me think that this was one of the several ZODES for senior staff."),
    32: (8, 5, "La terminal de teletransporte", "The teleport terminal", "This teleport terminal has only one way out, to the west."),
    33: (7, 5, "La sala octogonal", "The octagonal room", "We are in a comfortable octagonal room, and I can see a UA-HO in its ceiling."),
    35: (6, 5, "La sala de los cristales", "The crystal room", "This must have been a theatre, or a hall for orgies. It turns out to be full of incongruous, many-coloured, polymorphous crystals. Or maybe it was the ladies' powder room, who knows..."),
    23: (5, 5, "Encima de los paneles", "Above the panels", "I am flying over the map control room."),
    34: (5, 6, "La sala de los paneles", "The panel room", "I am in a room full of panels, with a very high ceiling and a UA-S."),
    38: (4, 6, "La encrucijada", "The crossroads", "I stop at a very dark crossroads formed by two dismal, diverging corridors and a stairway lost in the very bowels of the Dark Threat."),
    37: (4, 5, "El viaducto", "The viaduct", "I am in a dark, tunnel-like viaduct, throbbing with excitement and waiting for the treacherous bite of the slimy Alien."),
    36: (3, 5, "El almacén vacío", "The empty warehouse", "This huge space, empty and with no furniture, was probably a warehouse or a store."),
    39: (3, 6, "El pasillo opresivo", "The oppressive corridor", "Gloomy atmosphere. Oppressive walls of exotic metal alloys surround me and give me the creeps."),
    40: (2, 6, "El depósito de los ecos", "The store of echoes", "Deep echoes ring from the huge, empty walls of this room. I suspect it was a store or a warehouse."),
    41: (4, 7, "La guarida del cerebelo", "The lair of the cerebellum", "Photons! I have ended up in the very lair of the terrible cerebellum. The evil monster-beast is installed in its slimy CUBICELO."),
}
TIGA = ("con la UA-E-VEECO abierta: USAR TIGA", "with the UA-E-VEECO open: USAR TIGA")
PP, E_ = ("con la UA-PP abierta", "with the UA-PP open"), ("con la UA-E abierta", "with the UA-E open")
HO = ("cuando XI-KA+ y DINUS han pisado el suelo de la 14", "once XI-KA+ and DINUS have stepped on the floor of 14")
VUELA = ("solo PIRITO y NIMBUS", "only PIRITO and NIMBUS")
AGUA = ("con la UA-E abierta: solo se abre desde la 24, después de vaciar el agua", "with the UA-E open: it only opens from 24, once the water has been let out")
UAS, UAHO = ("con la UA-S abierta, desde el TERMOR", "with the UA-S open, from the TERMOR"), ("PIRITO y NIMBUS, con la UA-HO abierta desde el TERMOR", "PIRITO and NIMBUS, with the UA-HO opened from the TERMOR")
CR = ("cuando NIMBUS rompe el cristal que toca", "once NIMBUS breaks the right crystal")
HOLO = ("cuando PIRITO usa su INTUICION", "once PIRITO uses his INTUICION")
SI = {"a": {(n, 11): TIGA for n in (10, 13, 15, 17, 19)},
      "b": {(8, 11): PP, (9, 11): PP, (10, 11): PP, (11, 8): PP, (11, 12): E_, (12, 11): E_, (13, 7): VUELA, (14, 18): HO, (18, 14): ("PIRITO y NIMBUS, antes del agua", "PIRITO and NIMBUS, before the water"), (18, 24): AGUA, (24, 18): AGUA,
            (18, 19): VUELA, (24, 19): VUELA, (25, 24): VUELA, (27, 28): HOLO, (28, 27): HOLO, (32, 33): ("sin la BALUM: hay que volarla", "without the BALUM: it must be blown up"), (33, 35): UAHO, (35, 33): UAHO,
            (35, 23): CR, (23, 35): CR, (34, 23): VUELA, (34, 38): UAS, (38, 34): UAS}}
SALE = ("botón 8", "button 8")
MAS = {"a": [(11, "salir", "out", 10, SALE[0] + ", en la base", SALE[1] + ", at the base"), (11, "depósito", "store", 12, "botón 7", "button 7"),
             (11, "salir", "out", 13, SALE[0] + ", tras IR a 145 196 006 y bajar", SALE[1] + ", after going to 145 196 006 and landing"),
             (11, "salir", "out", 15, SALE[0] + ", tras IR a 093 107 134 y bajar", SALE[1] + ", after going to 093 107 134 and landing"),
             (11, "salir", "out", 17, SALE[0] + ", tras IR a 112 085 137 y bajar", SALE[1] + ", after going to 112 085 137 and landing"),
             (11, "salir", "out", 19, SALE[0] + ", tras IR a 140 003 061 y bajar", SALE[1] + ", after going to 140 003 061 and landing")],
       "b": [(19, "PIRITO: usar INTUICION", "PIRITO: use INTUICION", 24, "si NIMBUS está con él; una vez a la 24 y otra a la 18", "if NIMBUS is with him; once to 24 and the next to 18"),
             (19, "PIRITO: usar INTUICION", "PIRITO: use INTUICION", 18, "si va solo, siempre aquí", "alone, always here"),
             (28, "usar el EMIMA", "use the EMIMA", 29, "la MATETRA encendida una vez", "MATETRA switched on once"), (28, "usar el EMIMA", "use the EMIMA", 30, "la segunda vez", "the second time"),
             (28, "usar el EMIMA", "use the EMIMA", 31, "la tercera", "the third"), (28, "usar el EMIMA", "use the EMIMA", 32, "la cuarta; a la quinta se funde", "the fourth; the fifth burns it out"),
             *[(n, "usar el EMIMA", "use the EMIMA", 28, "", "") for n in (29, 30, 31, 32)],
             (33, "abrir la UA-AB", "open the UA-AB", 34, "XI-KA+ o DINUS: es un tobogán", "XI-KA+ or DINUS: it is a slide")]}
OBJ_EN = {"a": {1: "a shiny central CAFU", 9: "a COSASU", 11: "a TIGA"},
          "b": {0: "a CUBICELO", 13: "a RIN", 14: "an ELPREPU", 15: "a PRETOTON", 16: "a ROZUMBO", 17: "a BOLOREX", 18: "a ROEMILAS", 19: "a SEMIBOM-07", 20: "a SEMIBOM-03", 21: "a MATETRA", 22: "a gleaming central EMIMA", 23: "a TERMOR",
                25: "a RAFOTON", 26: "an ASPCHUP", 27: "some ELCABS", 28: "some crystals", 29: "a broken crystal", 31: "a UA-AB", 32: "a 3D Holomap", 33: "a dazzling BALUM that hides what is behind the way out", 43: "a UA-VTD"}}
DENTRO = {"a": {12: [("dentro del CAFU: un DIPAS, un ELSON, un MAPUL y un PRILU", "inside the CAFU: a DIPAS, an ELSON, a MAPUL and a PRILU")]}, "b": {}}
NOTA = {"a": {11: ("La misma carlinga enseña la base, los planetas desde el cielo y su suelo. Con naves enemigas delante no se puede saltar.",
                   "The same cockpit shows the base, the planets from the sky and their ground. With enemy ships around you cannot jump."),
              13: ("Aquí está PIRITO: con el PRILU hay que acertar tres colores; con el DIPAS, llevárselo.", "PIRITO is here: use the PRILU to guess three colours, then the DIPAS to take him."),
              15: ("Aquí está XI-KA+. Antes, el CHAPO en ROMI y ESCUCHAR: los pitidos son unas coordenadas en binario.", "XI-KA+ is here. First put the CHAPO in ROMI and ESCUCHAR: the beeps are coordinates in binary."),
              17: ("Aquí está NIMBUS: con el ELSON hay que acertar cinco notas.", "NIMBUS is here: use the ELSON to guess five notes."),
              19: ("Aquí está DINUS: con el MAPUL hay que acertar tres olores. El tercero es siempre el sulfhídrico.", "DINUS is here: use the MAPUL to guess three smells. The third is always SULFíDRICO.")},
        "b": {13: ("Si NIMBUS llega antes de que PIRITO tapone el ASPCHUP, echa a volar y se lo traga.", "If NIMBUS gets here before PIRITO blocks the ASPCHUP, he flies up and gets sucked in."),
              18: ("Cuando los cuatro han pasado de aquí hacia dentro, se cierra y se llena de agua: a los veinte turnos mata.", "Once all four have come this far, it closes and fills with water: after twenty turns it kills."),
              41: ("El RAFOTON apunta a uno de los que haya y dispara a los tres turnos.", "The RAFOTON aims at one of those present and fires after three turns.")}}
QUITA = {"a": set(), "b": {(19, 19)}}


def baja(t):
    return t[0].lower() + t[1:].rstrip(".") if t[1:2].islower() else t


def sitios(cara):
    d = A.Daad(A.memoria([(modulos.crudo("aventura_" + cara), 0x100)]), {})
    tab, con, ob, r = d.tabla("t_localidades", d.n_loc), d.conexiones(), d.objetos(), []
    for n, (x, y, es, en, tr) in (A_ if cara == "a" else B_).items():
        t = " ".join(tab[n].split()).replace("Con- tacto", "Contacto")
        s = {"n": n, "nombre_es": es, "nombre_en": en, "texto_es": t or "La carlinga no tiene descripción, solo sus ocho botones: 1 despegar, 2 bajar, 3 coordenadas, 4 salto, 5 combate, 6 reparar, 7 el depósito, 8 salir de la nave.",
             "texto_en": tr, "x": x, "y": y, "salidas": []}
        for v, a, _c in con[n]:
            if a == n or (n, a) in QUITA[cara]:
                continue
            si = SI[cara].get((n, a), ("", ""))
            s["salidas"].append({"por_es": POR[v][0], "por_en": POR[v][1], "a": a, "si_es": si[0], "si_en": si[1]})
        for de, pes, pen, a, ses, sen in MAS[cara]:
            if de == n:
                s["salidas"].append({"por_es": pes, "por_en": pen, "a": a, "si_es": ses, "si_en": sen})
        o = [(baja(q["nombre"]), OBJ_EN[cara][q["n"]]) for q in ob if q["donde"] == n and q["nombre"]] + DENTRO[cara].get(n, [])
        s["objetos_es"], s["objetos_en"] = [q[0] for q in o], [q[1] for q in o]
        s["nota_es"], s["nota_en"] = NOTA[cara].get(n, ("", ""))
        r.append(s)
    return sorted(r, key=lambda s: s["n"])


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    print(json.dumps(sitios(sys.argv[1]), indent=1, ensure_ascii=False))
