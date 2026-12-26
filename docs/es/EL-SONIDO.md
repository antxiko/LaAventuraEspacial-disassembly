# El sonido

**Los sonidos de este juego nunca se han oído bien.** Están estropeados en la propia cinta, y también en las otras copias en cinta, disco y cartucho que hemos comparado.

## Qué les pasa

Uno de cada dos bytes sobra. Entre cada dos valores buenos hay otro hecho con la segunda cifra del de antes y la primera del siguiente:

| | |
|---|---|
| Lo que tendría que haber | `12 34 56` |
| Lo que hay | `12 23 34 45 56` |

Es lo que sale al leer una lista de números en hexadecimal avanzando de cifra en cifra, en vez de dos en dos. Cómo ocurrió es una suposición; que los bytes siguen esa regla está comprobado, uno a uno.

El programa no lo sabe y los toca todos. Así que suena otra cosa, y además solo la primera mitad: se acaba antes de llegar al final.

## Cómo suenan, y cómo tendrían que sonar

La segunda columna es el mismo programa, con los bytes que sobran quitados. Salen notas que bajan y se apagan.

| Cuándo | En la cinta | Como tendría que ser |
|---|---|---|
| Te dan | <audio controls src="../audio/impacto.mp3"></audio> | <audio controls src="../audio/impacto_bien.mp3"></audio> |
| Derribas una nave | <audio controls src="../audio/explosion.mp3"></audio> | <audio controls src="../audio/explosion_bien.mp3"></audio> |
| Disparas | <audio controls src="../audio/disparo.mp3"></audio> | <audio controls src="../audio/disparo_bien.mp3"></audio> |
| El salto | <audio controls src="../audio/salto.mp3"></audio> | <audio controls src="../audio/salto_bien.mp3"></audio> |
| Eliges una opción | <audio controls src="../audio/opcion.mp3"></audio> | <audio controls src="../audio/opcion_bien.mp3"></audio> |
| Un aviso en la nave | <audio controls src="../audio/letrero.mp3"></audio> | <audio controls src="../audio/letrero_bien.mp3"></audio> |
| Coordenadas de más de 200 | <audio controls src="../audio/error.mp3"></audio> | <audio controls src="../audio/error_bien.mp3"></audio> |
| Un número aceptado | <audio controls src="../audio/coordenada.mp3"></audio> | <audio controls src="../audio/coordenada_bien.mp3"></audio> |
| El EMIMA, en la segunda parte | <audio controls src="../audio/teletransporte.mp3"></audio> | <audio controls src="../audio/teletransporte_bien.mp3"></audio> |

Hay uno que está bien: el ruido de nieve al cambiar de copoyo. Ese no lo hace el mismo programa.

| Al cambiar de copoyo | <audio controls src="../audio/nieve.mp3"></audio> |
|---|---|

No hay música.

El programa está en `src/sonido_a.asm`, y funciona cincuenta veces por segundo: rehace los catorce registros del chip de sonido con lo que haya sonando, hasta ocho cosas a la vez.
