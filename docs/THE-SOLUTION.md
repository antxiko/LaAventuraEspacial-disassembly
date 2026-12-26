# The solution

Taken from the program's tables and **played in full, order by order, in the game itself**: both parts can be finished. The complete lists are in `src/solucion_a.txt` and `src/solucion_b.txt`, and `tools/solucion.py` plays them. The options are in Spanish, as they appear on screen.

## Part one

| Where | What to choose | What for |
|---|---|---|
| The base | USAR TIGA. SUBIR | use the TIGA card and go up: it opens the ship. Do it again on every planet to get back in |
| The store | ABRIR CAFU. SACAR DE CAFU: DIPAS and ELSON. SACAR DE UPM-CO: CHAPO | open the CAFU and take things out. ELSON, MAPUL and PRILU are heavy: you cannot carry them all |
| The cockpit | 1. 3: **112 085 137**. 4. 2. 8 | to Paradiso |
| Paradiso | USAR ELSON: five notes. USAR DIPAS | NIMBUS. The game says if the first wrong note is too high or too low |
| The ship | leave the ELSON, take the PRILU. 1. 3: **145 196 006**. 4. 2. 8 | to Durolitia |
| Durolitia | USAR PRILU: three colours. USAR DIPAS | PIRITO. It says how many are wrong |
| The ship | leave the PRILU, take the MAPUL. **140 003 061** | to Viperia |
| Viperia | USAR MAPUL: three smells. USAR DIPAS | DINUS. The third smell is always SULFÍDRICO |
| The ship | **093 107 134** | to Tecnodia |
| Tecnodia | METER EN SERPO: CHAPO, ROMI. ESCUCHAR | put the chip in ROMI and listen: the beeps are binary numbers, BIP is 1 and BOP is 0: 164, 14 and 76 |
| | SACAR DE SERPO: CHAPO. METER EN SERPO: CHAPO, XI-KA+. USAR DIPAS | XI-KA+. **Choose MZ-5 instead and you die** |
| The ship | 1. **164 014 076** | with all four on board, the base sends new orders |
| | **170 193 184**. 5: three ships. 2 | the Dark Threat, and the password: CANES VENATICI |

Each planet gives you **16 turns**: warnings at 8 and 12, death at 16.

The game gives the coordinates in letters: the mission document says, for example, "LNM UFD UUY". Which number each letter stands for **is not on the tape**. My guess is that it came printed with the game. The numbers in the table are taken from the program.

## Part two

| Who | What to do | What for |
|---|---|---|
| PIRITO | USAR INTUICION. ABRIR UA-PP. BAJAR. ABRIR UA-E. ENTRAR. ESTE | use intuition, open, down, open, in, east: everybody follows him |
| PIRITO | VOLAR. CERRAR ASPCHUP. BAJAR. ESTE | fly and close the extractor: NIMBUS has flown up and it swallows him in 8 turns |
| PIRITO | BAJAR. VOLAR. USAR INTUICION. ESTE. USAR INTUICION. ESPERAR | with all four down there, the room of the cables closes and floods. After 20 turns it kills XI-KA+ and DINUS |
| NIMBUS | COGER ELPREPU. OESTE. BAJAR. USAR ELPREPU. VOLAR. ABRIR UA-E. ESTE. ESPERAR | he presses the button from afar. The water falls where he is: leave at once |
| XI-KA+ | ESTE. ESTE | with DINUS behind her |
| DINUS | USAR MATETRA. ESPERAR | the first of four times: each one leads to a new place |
| XI-KA+ | the three robots to the teleport terminal, and out of there | the explosion removes the BALUM |
| XI-KA+ and DINUS | EMIMA. OESTE. ABRIR UA-AB | a slide to the panel room |
| XI-KA+ | EXAMINAR TERMOR. USAR INTEPROTER | unlocks the terminal |
| DINUS | USAR TERMOR, several times | until UA-S and UA-HO are both open: it is random |
| PIRITO | VOLAR, from the octagonal room. USAR INTUICION | he says which crystal hides a way out |
| NIMBUS | USAR VIBROCANTO and that compass point. SALIDAS: CRISTAL. BAJAR | breaking another one kills those in the room |
| XI-KA+ | COGER SEMIBOM-07 and SEMIBOM-03 | in the empty warehouse and in the store of echoes |
| PIRITO | BAJAR to the lair. USAR INTUICION. SUBIR. BAJAR | he finds the circuits, then acts as the RAFOTON's target |
| NIMBUS | BAJAR. USAR SUDOR, five times in a row | five circuits, and each one comes back after six turns. PIRITO and NIMBUS die |
| DINUS and XI-KA+ | USAR TERMOR. BAJAR. METER EN CUBICELO: SEMIBOM-07. SUBIR. And again with SEMIBOM-03 | the lid stays open for four turns |
| DINUS and XI-KA+ | USAR TERMOR. BAJAR. USAR LASER | the cerebellum dies |
| DINUS | choose him | the ending |

![the ending](imagenes/el_final.gif)

## The three robots

It is the riddle of the wolf, the goat and the cabbage. XI-KA+ can only carry one at a time, and:

- BOLOREX, alone with ROZUMBO, falls apart;
- with ROEMILAS, it blows up;
- all three together, once she has gone, explode and take everything with them. That is what you are after.

And the MATETRA only gives four destinations, one after another. The numbers are those of [the map](PART-TWO.html):

1. ROZUMBO, from 29 to 28.
2. Second use of the MATETRA. BOLOREX, from 30, in hand.
3. Third use. In 31, swap it for ROEMILAS, which goes to 28. Go back for BOLOREX.
4. Fourth use. BOLOREX to 32.
5. ROZUMBO to 32, and bring BOLOREX back to 28.
6. ROEMILAS to 32. And finally, BOLOREX.
