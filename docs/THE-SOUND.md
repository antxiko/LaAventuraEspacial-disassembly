# The sound

**Nobody has ever heard this game's sounds right.** They are broken on the tape itself, and on the other copies on tape, disk and cartridge that we have compared.

## What is wrong with them

Every other byte is one too many. Between each pair of good values there is another one, made of the second digit of the one before and the first digit of the one after:

| | |
|---|---|
| What there should be | `12 34 56` |
| What there is | `12 23 34 45 56` |

That is what you get if you read a list of hexadecimal numbers moving forward one digit at a time, instead of two. How it happened is a guess; that the bytes follow that rule has been checked, one by one.

The program does not know, and plays them all. So something else comes out, and only the first half of it: it stops before reaching the end.

## What they sound like, and what they should sound like

The second column is the same program, with the extra bytes removed. Out come notes that fall and fade.

| When | On the tape | As it should be |
|---|---|---|
| You are hit | <audio controls src="audio/impacto.mp3"></audio> | <audio controls src="audio/impacto_bien.mp3"></audio> |
| You shoot a ship down | <audio controls src="audio/explosion.mp3"></audio> | <audio controls src="audio/explosion_bien.mp3"></audio> |
| You fire | <audio controls src="audio/disparo.mp3"></audio> | <audio controls src="audio/disparo_bien.mp3"></audio> |
| The jump | <audio controls src="audio/salto.mp3"></audio> | <audio controls src="audio/salto_bien.mp3"></audio> |
| You choose an option | <audio controls src="audio/opcion.mp3"></audio> | <audio controls src="audio/opcion_bien.mp3"></audio> |
| A message on the ship | <audio controls src="audio/letrero.mp3"></audio> | <audio controls src="audio/letrero_bien.mp3"></audio> |
| Coordinates above 200 | <audio controls src="audio/error.mp3"></audio> | <audio controls src="audio/error_bien.mp3"></audio> |
| A number is accepted | <audio controls src="audio/coordenada.mp3"></audio> | <audio controls src="audio/coordenada_bien.mp3"></audio> |
| The EMIMA, in part two | <audio controls src="audio/teletransporte.mp3"></audio> | <audio controls src="audio/teletransporte_bien.mp3"></audio> |

One of them is fine: the noise of snow when you switch companion. A different piece of code makes that one.

| Switching companion | <audio controls src="audio/nieve.mp3"></audio> |
|---|---|

There is no music.

The program is in `src/sonido_a.asm`, and it runs fifty times a second: it rebuilds the fourteen registers of the sound chip out of whatever is playing, up to eight things at once.
