#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Desperado'
EDITOR = 'Topo Soft'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/Desperado-disassembly'
SHA1 = 'ca5e74c7d7a9a70d221ef1ff560408f7777589c9'
TAM = 162667
CODIGO = 21262
DATOS = 141405
RUTINAS = 1204
INSTRUCCIONES = 10022
COMENTARIOS = 8347


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Desperado</em> es un juego de Topo Soft de 1987 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Desperado</em> is a 1987 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Desperado - desensamblado comentado',
        'claim': 'Cazarrecompensas en el Oeste, cinco fases y cinco carteles de <b>Wanted</b>. Dentro de la cinta hay <b>una '
                 'canci&oacute;n entera que no suena nunca</b>, a la del men&uacute; <b>le falta una voz</b> y el cargador trae '
                 '<b>un buz&oacute;n para trucos</b>.',
        'ficha': ['Topo Soft - <b>1987</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>, dos caras',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>ca5e74c7...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Desperado - commented disassembly',
        'claim': 'Bounty hunting in the Old West, five levels and five <b>Wanted</b> posters. Inside the tape there is <b>a '
                 'whole tune that never plays</b>, the menu music is <b>missing a voice</b>, and the loader has <b>a letterbox '
                 'for cheats</b>.',
        'ficha': ['Topo Soft - <b>1987</b>',
                  '<b>one</b> player',
                  '<b>tape</b>, two sides',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>ca5e74c7...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, stars and rewards', 'teclas, estrellas y recompensas'),
  ('THE-LEVELS.html', 'LAS-FASES.html', 'The levels', 'Las fases', 'the five routes, whole', 'los cinco recorridos, enteros'),
  ('THE-ENEMIES.html',
   'LOS-ENEMIGOS.html',
   'The enemies',
   'Los enemigos',
   'bandits, buffalo and five bosses',
   'bandidos, bisontes y cinco jefes'),
  ('THE-ENDING.html',
   'EL-FINAL.html',
   'The ending',
   'El final',
   'film credits full of jokes',
   'cr&eacute;ditos de pel&iacute;cula llenos de chistes'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'with a lost voice and a tune never heard',
   'con una voz perdida y una canci&oacute;n que no suena'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'infinite lives and level select',
   'vidas infinitas y elegir fase')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
