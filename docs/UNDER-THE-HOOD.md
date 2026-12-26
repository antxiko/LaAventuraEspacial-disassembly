# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `avespacial_a.tsx` (50,925 bytes, sha1 `9a71e714543f88e6a9b05956fe21bf629538376f`) and `avespacial_b.tsx` (52,450 bytes, sha1 `45a997756669fc5fa0e5bb482334364081b42275`):

    make              # trace, listings, the tapes assembled byte for byte, and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game, with both solutions (they need gcc and an MSX BIOS)
    make imagenes     # the screens (needs PIL)
    make gif          # the scenes
    make web          # the pages, with Jekyll

`make verify` reassembles the eighteen listings, builds both sides from them and compares them in full with the originals.

## The figures

| | |
|---|---|
| bytes in the eighteen listings | 87,111 |
| of which, code | 8,924 |
| and data | 78,187 |
| instructions | 4,581 |
| commented instructions | 1,938 (42.3%) |
| routines and labels | 696 |

It has not been tested on a real MSX. The comments in the listings are in Spanish.

## The listings

| | What it is |
|---|---|
| `interprete.asm` | the program: the DAAD interpreter, the same on both sides |
| `aventura_a.asm`, `aventura_b.asm` | each part: vocabulary, texts, connections, objects and orders, **with everything written alongside** |
| `sonido_a.asm`, `sonido_b.asm`, `calla_b.asm` | the sound program, which travels inside the database |
| `dibujos_a.asm`, `dibujos_b.asm` | the pictures, order by order |
| `portada.asm` | the loading screen, which comes from the Spectrum |
| `ranuras.asm`, `prueba_ram.asm` | find where the RAM is |
| `sube_datos_a.asm`, `aparta_a.asm`, `arranca_a.asm` and the three of the second side | take each file to its place and start the game |
| `repetido_b.asm` | 2,136 bytes of part one that were left in the last file of part two |

| In `interprete.asm` | |
|---|---|
| `proceso_0` (0xB12D) | running process 0, which is the whole game |
| `fila_siguiente` (0xB140) | the next row of a process |
| `orden_siguiente` (0xB17C) | running an order |
| `o_extern` (0xB2BA) | calling the sound program |
| `peso_de_objeto` (0xB8CF) | what an object weighs, with its contents |
| `busca_palabra` (0xBC88) | looking up a word |
| `pinta_dibujo` (0xC2B8) | painting a picture |
| `recorre_dibujo` (0xC31E) | going through its orders |
| `lee_tecla` (0xC880) | waiting for a key |
| `pon_ventana` (0xC8D8) | changing window |
| `escribe_letra` (0xC99A) | writing a letter |
| `interrupcion` (0xCF9A) | the interrupt: the sound, then the BIOS |

## How it is made

- **The program knows nothing about space.** It is DAAD, the system Aventuras AD used to make its text games for several computers. It reads a database and obeys it.
- **The menus, the ship, the combat and the snow are made with the same orders as a typed adventure.** There is not a single separate routine for them. The menus are processes 5 to 15 of `aventura_a.asm`, and the combat, 37 to 42.
- **The only thing from outside is the sound.** DAAD lets a database bring its own routines along, and this one brings the sound.
- **The texts are compressed**, with their bits inverted: nothing on the tape can be read.
- **The pictures are instructions**, not images: point, line, fill, colour, and calling another picture. There are 43 in part one and 54 in part two, twelve of them empty.
- **The interpreter is moved twice.** While the last file arrives it waits behind the database, and a little 35-byte piece takes it back to 0xB000 and starts it.
