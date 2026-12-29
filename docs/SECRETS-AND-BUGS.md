# Secrets and bugs

## Infinite lives and level select

The loader has **a letterbox for cheats**. Before reading anything it looks at memory from 56000 on: if it finds the number 201 three times, it takes what follows as a list of changes and applies it to the game. You type it in BASIC, before loading:

```
10 FOR I=0 TO 9:READ A:POKE 56000!+I,A:NEXT
20 DATA 201,201,201,2,80,195,201,81,195,3
```

After `RUN`, put the tape in and type `RUN"CAS:"`.

- The first change (`80,195,201`) gives **infinite lives**.
- The second one (`81,195,3`) picks **the level you start on**: change the final 3 for a number from 1 to 5. After loading, the tape has to be placed just before that level.

*Checked on the emulator by typing the ten POKEs one by one: it starts on level 3 and the instruction that takes lives away is gone.*

## The music limps

The menu plays two voices out of three because an address is two bytes off. And there is another whole tune that never plays. You can hear both in [The sound](THE-SOUND.html).

## The buffalo that falls apart

![the broken drawing and the right one](imagenes/bisonte_roto.png)

*On the left, what comes out; on the right, the drawing it should have been.*

When you hit the buffalo of the last level, one of its two drawings points eight bytes past where it starts, and comes out in pieces.

**The English edition fixes it.** It is the only byte in the five levels that differs between Desperado and GunSmoke, leaving aside unused scraps of memory.

## Two lives per level

What comes out of a star is decided at random, in equal parts. But the game counts the lives: it gives you the first two of each level, and **from the third on it swaps them for a stick of dynamite**.

## The tape writes the program

Before each level there is a block of eight bytes. The first is the level number. The other seven **are not data: they are two instructions**, "put it here" and "it is this long". They load on top of the program itself, which runs them right away. So each level says for itself where it goes.

## What was left inside

- Another way of reading the joystick (0xAB6A), almost the same as the one in use.
- In level 5, another attack for the boss (0xB418), replaced by the boomerang one.
- A routine that copies 15 KB of the MSX's fixed memory to RAM (0x7F56).

*The program reaches none of the three, as far as we have seen.*

## Desperado and GunSmoke

In the main program, the English edition only changes the texts and the menu credits. Where this one says PROGRAMADO POR CARLOS ARIAS (programmed by), that one says PROGRAMMED BY TOPO SOFT, and at the bottom, CAPCOM USA /1987 instead of TOPO SOFT 1987. The title lettering is different too.
