# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `ca5e74c7d7a9a70d221ef1ff560408f7777589c9` |
| Bytes en los listados | 162.667 |
| Código | 21.262 bytes |
| Datos, todos con nombre | 141.405 bytes |
| Instrucciones | 10.022, comentadas 8.347: el 83,3 % |

Reensamblados, los trece listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos, y unas decenas de comentarios. El resto de los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft: el mismo fichero que en Stardust, Temptations, Ale Hop! y Colt 36 |
| `cargador.asm`, `cargador2.asm` | busca la RAM, se muda a 0x5000 y lee la cinta |
| `pantalla.asm` | la pantalla de carga |
| `figuras.asm` | el protagonista, las letras y las explosiones |
| `juego.asm` | el programa |
| `menu.asm` | los dibujos del menú. La primera fase los pisa |
| `fase1.asm` a `fase5.asm` | cada fase, con su propio código |
| `final.asm` | el final |

![la presentación](../imagenes/presentacion.gif)

## El reparto de la memoria

El juego usa **las 64 KB de RAM** menos la primera página, donde deja la ROM del MSX. El programa ocupa 12 KB y se queda siempre; cada fase entra encima de la anterior, en 0xACF8, y mide 20 KB.

Cada fase empieza con una lista de saltos fija: el enemigo 1, el 2, el 3, el siguiente de la lista, los muertos, el jefe. Así el programa no necesita saber en cuál está.

## El terreno que baja

El decorado se dibuja en un búfer de RAM, más alto que la pantalla. Para bajar una línea no mueve nada: **mira el búfer una línea antes** y dibuja solo la que entra por arriba. Al llegar al principio lo copia todo al final de un golpe, con 48 instrucciones `ldd` seguidas.

El MSX1 solo admite dos colores por cada ocho puntos. Por eso los enemigos son sprites, de dos colores cada uno, y el jefe, las bombas y las balas se pintan en el búfer con una máscara, y toman el color del suelo.

## La cinta es de Spectrum

La carátula dice MSX, pero desde el cargador los bloques están grabados **como en el Spectrum**, y la rutina que los lee es la de su ROM, adaptada. Lo mismo hizo la casa en [Stardust](https://antxiko.github.io/Stardust-MSX-disassembly/es/).

| En `juego.asm` | |
|---|---|
| `una_imagen` (0x7ED1) | una vuelta entera de la partida |
| `toca_la_musica` (0x8008) | el motor de la música |
| `lee_un_bloque` (0x8D2D) | leer un bloque de la cinta |
| `se_tocan` (0x9575) | si dos cosas se tocan |
| `abre_la_estrella` (0x96DA) | lo que sale de una estrella |
| `enemigo_alcanzado` (0x9821) | el bisonte que no muere |
| `mira_si_lo_matan` (0x988C) | si algo te mata |
| `choca_con_el_decorado` (0x9B7C) | chocar con casas y rocas |
| `pinta_una_figura` (0x9D81) | pintar con máscara en el búfer |
| `muere_el_jefe` (0xA075) | la muerte del jefe y la recompensa |
| `convierte_el_color` (0xA413) | los colores del Spectrum, al MSX |
| `avanza_el_decorado` (0xA480) | bajar el terreno una línea |
| `creditos_y_menu` (0xA886) | los créditos y el menú |


## Comprobado

- Los cinco mapas, contra lo que pinta el juego.
- Los golpes que aguanta cada jefe, los puntos, las vidas de las estrellas y el bisonte.
- El buzón de trucos, tecleándolo en el BASIC.
- Cuánto dura cada voz de las dos canciones.
- El final, hasta que vuelve a pedir la fase 1.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado las cinco fases seguidas: a cada una se ha entrado directamente. Las cosas que decimos que "no usa nadie" están buscadas en el listado, no en todas las partidas posibles. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `desperado.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
