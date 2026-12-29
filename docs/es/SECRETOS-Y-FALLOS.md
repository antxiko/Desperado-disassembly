# Secretos y fallos

## Vidas infinitas y elegir fase

El cargador trae **un buzón para trucos**. Antes de leer nada mira la memoria a partir de 56000: si encuentra tres veces el número 201, toma lo que sigue como una lista de cambios y la aplica al juego. Se escribe a mano en el BASIC, antes de cargar:

```
10 FOR I=0 TO 9:READ A:POKE 56000!+I,A:NEXT
20 DATA 201,201,201,2,80,195,201,81,195,3
```

Después de `RUN`, pon la cinta y escribe `RUN"CAS:"`.

- El primer cambio (`80,195,201`) da **vidas infinitas**.
- El segundo (`81,195,3`) elige **la fase en la que empiezas**: cambia el 3 final por un número del 1 al 5. Después de cargar hay que poner la cinta delante de esa fase.

*Comprobado en el emulador escribiendo los diez POKE uno a uno: arranca en la fase 3 y la resta de las vidas ha desaparecido.*

## La música va coja

El menú toca dos voces de tres por culpa de una dirección equivocada en dos bytes. Y hay otra canción entera que no suena nunca. Se oyen las dos en [El sonido](EL-SONIDO.html).

## El bisonte deshecho

![el dibujo roto y el bueno](../imagenes/bisonte_roto.png)

*A la izquierda, lo que sale; a la derecha, el dibujo que tocaba.*

Cuando le das al bisonte de la última fase, uno de sus dos dibujos apunta ocho bytes más allá de donde empieza, y sale a trozos.

**En la edición inglesa está arreglado.** Es el único byte de las cinco fases que cambia entre Desperado y GunSmoke, sin contar restos de memoria que no se usan.

## Dos vidas por fase

Lo que sale de una estrella se decide al azar, a partes iguales. Pero el juego cuenta las vidas: las dos primeras de cada fase te las da, y **a partir de la tercera las cambia por un cartucho de dinamita**.

## La cinta escribe el programa

Delante de cada fase hay un bloque de ocho bytes. El primero es el número de fase. Los otros siete **no son datos: son dos instrucciones**, "ponla aquí" y "mide tanto". Se cargan encima del propio programa, que las ejecuta acto seguido. Así cada fase dice ella misma dónde va.

## Lo que se quedó dentro

- Otra forma de leer el joystick (0xAB6A), casi igual a la que se usa.
- En la fase 5, otro ataque del jefe (0xB418), sustituido por el del bumerán.
- Una rutina que copia 15 KB de la memoria fija del MSX a la RAM (0x7F56).

*A ninguna de las tres llega el programa, que hayamos visto.*

## Desperado y GunSmoke

En el programa principal, la edición inglesa solo cambia los textos y los créditos del menú. Donde aquí pone PROGRAMADO POR CARLOS ARIAS, allí pone PROGRAMMED BY TOPO SOFT, y abajo, CAPCOM USA /1987 en lugar de TOPO SOFT 1987. También es distinto el rótulo del título.
