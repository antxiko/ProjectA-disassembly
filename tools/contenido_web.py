#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Project A'
EDITOR = 'Pony'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/ProjectA-disassembly'
SHA1 = '90620182dad5b1805221d80ad4e6c2727cf20fe9'
TAM = 28416
CODIGO = 7535
DATOS = 20881
RUTINAS = 323
INSTRUCCIONES = 3644
COMENTARIOS = 1864


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Project A</em> es un juego de Pony de 1984, con la marca Ponyca, para MSX. Todos los derechos sobre el juego siguen '
       'siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>Project A</em> is a 1984 Pony (Ponyca) game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Project A - desensamblado comentado',
        'claim': 'Jackie Chan contra una cueva llena de piratas. Aqu&iacute; est&aacute; entero y comentado: cu&aacute;nto quita '
                 'y cu&aacute;nto cansa cada golpe, a qu&eacute; altura se le da a cada murci&eacute;lago y c&oacute;mo deciden '
                 'los piratas. Y sus secretos: <b>el jefe de la fase 5 se muere solo nada m&aacute;s salir</b>, en la 10 <b>los '
                 'piratas caen muertos</b>, y a cualquiera se le puede <b>empujar al agua</b>.',
        'ficha': ['Pony, marca Ponyca - <b>1984</b>',
                  'por <b>T. Otsuka</b>',
                  'cinta de <b>28.806 bytes</b>',
                  '<b>MSX</b>',
                  'Volcado <b>90620182...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Project A - commented disassembly',
        'claim': 'Jackie Chan against a cave full of pirates. Here it is whole and commented: how much each blow hurts and how '
                 'much it tires, at what height each bat can be hit and how the pirates decide. And its secrets: <b>the boss of '
                 'stage 5 dies on his own as soon as he appears</b>, in stage 10 <b>the pirates drop dead</b>, and any of them '
                 'can be <b>pushed into the water</b>.',
        'ficha': ['Pony, Ponyca label - <b>1984</b>',
                  'by <b>T. Otsuka</b>',
                  '<b>28,806-byte</b> tape',
                  '<b>MSX</b>',
                  'Dump <b>90620182...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the stage in three parts, the blows, the energy and the points',
   'la fase en tres partes, los golpes, la energ&iacute;a y los puntos'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'the bats, the pirates, the boss and what changes in each stage',
   'los murci&eacute;lagos, los piratas, el jefe y lo que cambia en cada fase'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the 69 figures, the cave and the screens',
   'las 69 figuras, la cueva y las pantallas'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'three tunes and seven effects, in MP3',
   'tres melod&iacute;as y siete efectos, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and which tape this is',
   'todo lo que escribe, traducido, y qu&eacute; cinta es esta')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the boss who dies on his own and the pirates in the water',
   'el jefe que se muere solo y los piratas al agua')],
 [('THE-LOADER.html',
   'EL-CARGADOR.html',
   'The loader',
   'El cargador',
   'the ten lines of BASIC, one by one',
   'las diez l&iacute;neas de BASIC, una a una'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'rebuilding the tape, Jackie in nine sprites and the memory',
   'rehacer la cinta, Jackie en nueve sprites y la memoria')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
