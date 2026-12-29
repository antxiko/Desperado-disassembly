# The game

![the loading screen](imagenes/pantalla_carga.png)

You are a bounty hunter in the Old West, seen from above. The ground scrolls down on its own, enemies come from all four sides, and at the end of each level an outlaw with a price on his head is waiting. There are **five levels**.

![the first level](imagenes/fase_1.gif)

*Played with the keys. So that the scene is not cut short, the check for something touching you has been removed from memory.*

It is Topo Soft's version of *Gun.Smoke*, the Capcom arcade game. In Spain it came out as **Desperado** and in English as **GunSmoke**: the two editions are [almost the same program](SECRETS-AND-BUGS.html).

## The keys

| | |
|---|---|
| Move | **O** left, **P** right, **Q** up, **A** down |
| Shoot | **SPACE** |
| Pause | **H**, and any other key to go on |

It can also be played with a joystick. Option 3 in the menu lets you choose the six keys:

![choosing the keys](imagenes/redefine.gif)

**Beware in the menu:** it checks the keyboard only now and then. Hold the key down until it answers.

![the menu](imagenes/menu.gif)

*The gunman in the menu turns around if you press the movement keys.*

## How it plays

- You start with **four lives**. Any touch kills you.
- Each press fires **two bullets**. If you are walking sideways, they go diagonally. You have to let go of the key to fire again. Straight ahead they reach further.
- Houses and rocks block your way, and they stop bullets too.
- Every enemy is worth **100 points**.

![a death](imagenes/muere.gif)

## The stars

Sheriff's stars come down with the ground. **Shoot them** and they turn into one of these three things, at random:

| | |
|---|---|
| ![200 points](imagenes/estrella_200.gif) | **200 points**. Grab them |
| ![a life](imagenes/estrella_vida.gif) | **A life**. At most, [two per level](SECRETS-AND-BUGS.html) |
| ![a stick of dynamite](imagenes/estrella_bomba.gif) | **A stick of dynamite**. Get away: it goes off at once |

*In all three the star was placed in memory, and what comes out of it was decided by us.*

## The outlaw

When the list of enemies runs out, the boss comes out. He has to be hit **five times**; the last one, **thirteen**. He blinks when hit, and the hit counts when he stops blinking. **Do not machine-gun him**: if you hit him again before that, the blinking starts over and it all counts as a single hit.

When he falls, his poster comes up, it takes four bullets, and you collect the reward, a hundred at a time:

![the second boss falls](imagenes/cae_el_jefe.gif)

*The boss was brought out early and left one hit from falling.*

## The tape

Each level loads from side B when you finish the one before. If you lose all your lives after the first level, the game has to load it again: **side B has to be rewound**.

![loading a level](imagenes/carga_de_fase.gif)

*Here the first read was made to fail, to show the error message.* BUSCANDO FASE is "searching for level", CARGANDO FASE "loading level", and ERROR DE CARGA "loading error".
