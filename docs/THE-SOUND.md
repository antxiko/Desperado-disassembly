# The sound

There is no music while you play: only shots, hits and a background noise while there are riders on screen. The music is the menu's, and it also plays in the ending.

## The menu music

<audio controls src="audio/musica.mp3"></audio>

*Just as it comes out of the game. One voice is missing.*

## The voice that is never heard

The MSX sound chip has three voices, and the music is written for three. But **the third goes quiet as soon as it starts**: the program looks for it two bytes before where it is, and right there sits an "end" command. It fits: it lasts exactly as long as the first.

| | |
|---|---|
| The lost voice, on its own | <audio controls src="audio/la_voz_que_no_suena.mp3"></audio> |
| The music with all three voices | <audio controls src="audio/musica_con_la_tercera_voz.mp3"></audio> |

*The second one was put together by us: it is the game's own player, with the address put right.*

## The tune that never plays

Behind it there is **another whole tune**, in three voices, that no part of the program plays:

<audio controls src="audio/la_otra_cancion.mp3"></audio>

*Its three voices last the same, so they belong together. What it was for, we do not know.*

## The effects

| | |
|---|---|
| Your shot | <audio controls src="audio/disparo.mp3"></audio> |
| An enemy falls | <audio controls src="audio/enemigo_muerto.mp3"></audio> |
| An explosion | <audio controls src="audio/explosion.mp3"></audio> |
| Grabbing the 200 points | <audio controls src="audio/bolsa.mp3"></audio> |
| Winning a life | <audio controls src="audio/vida.mp3"></audio> |
| Losing a life | <audio controls src="audio/muere.mp3"></audio> |
| The noise of the riders, in levels 1 and 3 | <audio controls src="audio/ruido_de_fondo.mp3"></audio> |
| Each shot on the poster | <audio controls src="audio/tiro_en_el_cartel.mp3"></audio> |
| Counting the reward | <audio controls src="audio/cobro.mp3"></audio> |

*They come from running the game's sound player and listening to what it writes to the chip, at 50 steps per second.*
