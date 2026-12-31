#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'La Aventura Espacial'
EDITOR = 'Dinamic'
ANIO = 1990
REPOSITORIO = 'https://github.com/antxiko/LaAventuraEspacial-disassembly'
SHA1 = '9a71e714543f88e6a9b05956fe21bf629538376f'
TAM = 87111
CODIGO = 8924
DATOS = 78187
RUTINAS = 696
INSTRUCCIONES = 4581
COMENTARIOS = 1938


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>La Aventura Espacial</em> es un juego de Aventuras AD y Dinamic de 1990 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>La Aventura Espacial</em> is a 1990 Aventuras AD / Dinamic game for the MSX. All rights in the game remain with '
       'their holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'La Aventura Espacial - desensamblado comentado',
        'claim': 'Cuatro planetas, cuatro voluntarios y un cerebelo loco. Una aventura de texto que se juega con men&uacute;s, '
                 'sin escribir. Aqu&iacute; est&aacute; <b>el mapa de las dos partes para moverse por &eacute;l</b>, con sus 36 '
                 'pantallas y sus textos, <b>la soluci&oacute;n entera</b> y qu&eacute; quieren decir las siglas. Y un hallazgo: '
                 '<b>el sonido est&aacute; mal desde el principio</b>. Puedes o&iacute;r c&oacute;mo tendr&iacute;a que ser.',
        'ficha': ['Aventuras AD / Dinamic - <b>1990</b>',
                  'direcci&oacute;n de <b>Andr&eacute;s Samudio</b>',
                  'programa de <b>Juan Manuel Medina</b>',
                  'gr&aacute;ficos de <b>Carlos Marqu&eacute;s</b> y <b>Juan A. Darder</b>',
                  'dibujos de <b>Vicente Misas</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 partes</b>, con clave',
                  'Volcado <b>9a71e714...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada pantalla la dibuja <b>el propio juego</b>, ejecutado '
                 'en un emulador nuestro, llev&aacute;ndolo a cada localidad.'},
 'en': {'titulo': 'La Aventura Espacial - commented disassembly',
        'claim': 'Four planets, four volunteers and a mad cerebellum. A text adventure played with menus, with no typing. Here '
                 'is <b>a map of both parts to move around</b>, with its 36 screens and their texts translated, <b>the whole '
                 'solution</b> and what the acronyms mean. And a discovery: <b>the sound was wrong from the start</b>. You can '
                 'hear what it should have been.',
        'ficha': ['Aventuras AD / Dinamic - <b>1990</b>',
                  'directed by <b>Andr&eacute;s Samudio</b>',
                  'program by <b>Juan Manuel Medina</b>',
                  'graphics by <b>Carlos Marqu&eacute;s</b> and <b>Juan A. Darder</b>',
                  'drawings by <b>Vicente Misas</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  '<b>2 parts</b>, with a password',
                  'Dump <b>9a71e714...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every screen is drawn by <b>the game itself</b>, '
                 'run on an emulator of ours and taken to each place.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the menus, the ship and the four companions',
   'los men&uacute;s, la nave y los cuatro copoyos'),
  ('PART-ONE.html',
   'PRIMERA-PARTE.html',
   'Part one',
   'Primera parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('PART-TWO.html',
   'SEGUNDA-PARTE.html',
   'Part two',
   'Segunda parte',
   'the map to move around, with all its screens',
   'el mapa para moverse, con todas sus pantallas'),
  ('THE-SOLUTION.html',
   'LA-SOLUCION.html',
   'The solution',
   'La soluci&oacute;n',
   'both parts, step by step, with the coordinates',
   'las dos partes, paso a paso, con las coordenadas'),
  ('THE-ACRONYMS.html', 'LAS-SIGLAS.html', 'The acronyms', 'Las siglas', 'from UA-E to MOCAGALRA', 'de UA-E a MOCAGALRA')],
 [('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'what it sounds like, and what it should sound like',
   'c&oacute;mo suena, y c&oacute;mo tendr&iacute;a que sonar'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'how to be left without an ending, and a key nobody has',
   'c&oacute;mo quedarse sin final, y una llave que no tiene nadie')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'menus and space battles made with a text adventure system',
   'men&uacute;s y batallas hechos con un sistema de aventuras de texto')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
