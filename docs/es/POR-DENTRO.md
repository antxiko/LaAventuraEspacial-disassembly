# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `avespacial_a.tsx` (50.925 bytes, sha1 `9a71e714543f88e6a9b05956fe21bf629538376f`) y `avespacial_b.tsx` (52.450 bytes, sha1 `45a997756669fc5fa0e5bb482334364081b42275`):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego, con las dos soluciones (necesitan gcc y una BIOS de MSX)
    make imagenes     # las pantallas (necesita PIL)
    make gif          # las escenas
    make web          # las páginas, con Jekyll

`make verify` reensambla los dieciocho listados, monta con ellos las dos caras y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los dieciocho listados | 87.111 |
| de ellos, código | 8.924 |
| y datos | 78.187 |
| instrucciones | 4.581 |
| instrucciones comentadas | 1.938 (42,3 %) |
| rutinas y etiquetas | 696 |

No se ha probado en un MSX de verdad.

## Los listados

| | Qué es |
|---|---|
| `interprete.asm` | el programa: el intérprete DAAD, igual en las dos caras |
| `aventura_a.asm`, `aventura_b.asm` | cada parte: vocabulario, textos, conexiones, objetos y órdenes, **con todo escrito al lado** |
| `sonido_a.asm`, `sonido_b.asm`, `calla_b.asm` | el programa de sonido, que va dentro de la base de datos |
| `dibujos_a.asm`, `dibujos_b.asm` | los dibujos, orden a orden |
| `portada.asm` | la pantalla de carga, que viene del Spectrum |
| `ranuras.asm`, `prueba_ram.asm` | buscan dónde está la RAM |
| `sube_datos_a.asm`, `aparta_a.asm`, `arranca_a.asm` y los tres de la segunda cara | llevan cada fichero a su sitio y arrancan |
| `repetido_b.asm` | 2.136 bytes de la primera parte que se quedaron en el último fichero de la segunda |

| En `interprete.asm` | |
|---|---|
| `proceso_0` (0xB12D) | ejecutar el proceso 0, que es el juego entero |
| `fila_siguiente` (0xB140) | la fila siguiente de un proceso |
| `orden_siguiente` (0xB17C) | ejecutar una orden |
| `o_extern` (0xB2BA) | llamar al programa de sonido |
| `peso_de_objeto` (0xB8CF) | lo que pesa un objeto, con lo de dentro |
| `busca_palabra` (0xBC88) | buscar una palabra |
| `pinta_dibujo` (0xC2B8) | pintar un dibujo |
| `recorre_dibujo` (0xC31E) | recorrer sus órdenes |
| `lee_tecla` (0xC880) | esperar una tecla |
| `pon_ventana` (0xC8D8) | cambiar de ventana |
| `escribe_letra` (0xC99A) | escribir una letra |
| `interrupcion` (0xCF9A) | la interrupción: el sonido y luego la BIOS |

## Cómo está hecho

- **El programa no sabe nada del espacio.** Es DAAD, el sistema con que Aventuras AD hacía sus juegos de texto para varios ordenadores. Lee una base de datos y la obedece.
- **Los menús, la nave, el combate y la nieve están hechos con las mismas órdenes que una aventura de escribir.** No hay ni una rutina aparte para ellos. Los menús son los procesos 5 a 15 de `aventura_a.asm`, y el combate, del 37 al 42.
- **Lo único de fuera es el sonido.** DAAD deja que una base de datos traiga sus propias rutinas, y esta trae la del sonido.
- **Los textos van comprimidos**, con los bits al revés: en la cinta no se lee nada.
- **Los dibujos son instrucciones**, no imágenes: punto, línea, rellenar, color, y llamar a otro dibujo. Hay 43 en la primera parte y 54 en la segunda, doce de ellos vacíos.
- **El intérprete se carga dos veces de sitio.** Mientras llega el último fichero espera detrás de la base de datos, y un trocito de 35 bytes lo devuelve a 0xB000 y arranca.
