# La solución

Sacada de las tablas del programa y **jugada entera, orden a orden, en el propio juego**: las dos partes se acaban. Las listas completas están en `src/solucion_a.txt` y `src/solucion_b.txt`, y `tools/solucion.py` las juega.

## Primera parte

| Dónde | Qué elegir | Para qué |
|---|---|---|
| La base | USAR TIGA. SUBIR | abre la nave. Hay que repetirlo en cada planeta para volver a subir |
| El depósito | ABRIR CAFU. SACAR DE CAFU: DIPAS y ELSON. SACAR DE UPM-CO: CHAPO | ELSON, MAPUL y PRILU pesan mucho: no caben todos |
| La carlinga | 1. 3: **112 085 137**. 4. 2. 8 | a Paradiso |
| Paradiso | USAR ELSON: cinco notas. USAR DIPAS | NIMBUS. El juego dice si la primera nota mala es alta o baja |
| La nave | dejar el ELSON y coger el PRILU. 1. 3: **145 196 006**. 4. 2. 8 | a Durolitia |
| Durolitia | USAR PRILU: tres colores. USAR DIPAS | PIRITO. Dice cuántos fallan |
| La nave | dejar el PRILU y coger el MAPUL. **140 003 061** | a Viperia |
| Viperia | USAR MAPUL: tres olores. USAR DIPAS | DINUS. El tercer olor es siempre SULFÍDRICO |
| La nave | **093 107 134** | a Tecnodia |
| Tecnodia | METER EN SERPO: CHAPO, ROMI. ESCUCHAR | los pitidos son números en binario, BIP es 1 y BOP es 0: 164, 14 y 76 |
| | SACAR DE SERPO: CHAPO. METER EN SERPO: CHAPO, XI-KA+. USAR DIPAS | XI-KA+. **Con MZ-5 en vez de ella, mueres** |
| La nave | 1. **164 014 076** | con los cuatro a bordo, la base da nuevas órdenes |
| | **170 193 184**. 5: tres naves. 2 | la Oscura Amenaza, y la clave: CANES VENATICI |

En cada planeta tienes **16 turnos**: avisa a los 8 y a los 12, y a los 16 mata.

El juego da las coordenadas en letras: el documento de la misión dice, por ejemplo, "LNM UFD UUY". Qué número es cada letra **no está en la cinta**. Supongo que venía impreso con el juego. Los números de la tabla están sacados del programa.

## Segunda parte

| Quién | Qué hace | Para qué |
|---|---|---|
| PIRITO | USAR INTUICION. ABRIR UA-PP. BAJAR. ABRIR UA-E. ENTRAR. ESTE | todos le siguen |
| PIRITO | VOLAR. CERRAR ASPCHUP. BAJAR. ESTE | NIMBUS ha echado a volar, y el aspirador se lo traga en 8 turnos |
| PIRITO | BAJAR. VOLAR. USAR INTUICION. ESTE. USAR INTUICION. ESPERAR | con los cuatro abajo, la sala de los cables se cierra y se llena de agua. A los 20 turnos mata a XI-KA+ y a DINUS |
| NIMBUS | COGER ELPREPU. OESTE. BAJAR. USAR ELPREPU. VOLAR. ABRIR UA-E. ESTE. ESPERAR | aprieta el botón de lejos. El agua cae donde está: hay que salir al momento |
| XI-KA+ | ESTE. ESTE | con DINUS detrás |
| DINUS | USAR MATETRA. ESPERAR | la primera de cuatro veces: cada una lleva a un sitio |
| XI-KA+ | los tres robots a la terminal de teletransporte, y salir de allí | la explosión quita la BALUM |
| XI-KA+ y DINUS | EMIMA. OESTE. ABRIR UA-AB | un tobogán a la sala de los paneles |
| XI-KA+ | EXAMINAR TERMOR. USAR INTEPROTER | desprotege el terminal |
| DINUS | USAR TERMOR, varias veces | hasta que queden abiertas la UA-S y la UA-HO: va al azar |
| PIRITO | VOLAR, desde la sala octogonal. USAR INTUICION | dice qué cristal da a una salida |
| NIMBUS | USAR VIBROCANTO y ese punto cardinal. SALIDAS: CRISTAL. BAJAR | romper otro mata a los que están en la sala |
| XI-KA+ | COGER SEMIBOM-07 y SEMIBOM-03 | en el almacén vacío y en el depósito de los ecos |
| PIRITO | BAJAR a la guarida. USAR INTUICION. SUBIR. BAJAR | encuentra los circuitos, y luego hace de blanco del RAFOTON |
| NIMBUS | BAJAR. USAR SUDOR, cinco veces seguidas | cinco circuitos, y cada uno revive a los seis turnos. PIRITO y NIMBUS mueren |
| DINUS y XI-KA+ | USAR TERMOR. BAJAR. METER EN CUBICELO: SEMIBOM-07. SUBIR. Y otra vez con la SEMIBOM-03 | la tapa queda abierta cuatro turnos |
| DINUS y XI-KA+ | USAR TERMOR. BAJAR. USAR LASER | muere el cerebelo |
| DINUS | elegirlo | el final |

![el final](../imagenes/el_final.gif)

## Los tres robots

Es el acertijo del lobo, la cabra y la col. XI-KA+ solo puede con uno cada vez, y:

- el BOLOREX, a solas con el ROZUMBO, se deshace;
- con el ROEMILAS, explota;
- los tres juntos, si ella se ha ido, estallan y se llevan todo lo que haya. Eso es lo que se busca.

Y la MATETRA solo da cuatro destinos, uno detrás de otro. Los números son los del [mapa](SEGUNDA-PARTE.html):

1. El ROZUMBO, de la 29 a la 28.
2. Segundo uso de la MATETRA. El BOLOREX, de la 30, en la mano.
3. Tercer uso. En la 31 se cambia por el ROEMILAS, que va a la 28. Se vuelve a por el BOLOREX.
4. Cuarto uso. El BOLOREX, a la 32.
5. El ROZUMBO, a la 32, y se trae el BOLOREX a la 28.
6. El ROEMILAS, a la 32. Y al final, el BOLOREX.
