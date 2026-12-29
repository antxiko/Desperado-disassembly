# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `ca5e74c7d7a9a70d221ef1ff560408f7777589c9` |
| Bytes in the listings | 162,667 |
| Code | 21,262 bytes |
| Data, all of it named | 141,405 bytes |
| Instructions | 10,022, 8,347 of them commented: 83.3% |

Reassembled, the thirteen listings give **the whole tape, byte for byte**.

The names of the routines, the variables and the data were written by hand, along with a few dozen comments. The rest of the comments are written by a program of ours from those names. Names and comments are in Spanish.

## The listings

| | |
|---|---|
| `topo.asm` | the Topo Soft intro: the same file as in Stardust, Temptations, Ale Hop! and Colt 36 |
| `cargador.asm`, `cargador2.asm` | finds the RAM, moves itself to 0x5000 and reads the tape |
| `pantalla.asm` | the loading screen |
| `figuras.asm` | the hero, the letters and the explosions |
| `juego.asm` | the program |
| `menu.asm` | the menu drawings. The first level overwrites them |
| `fase1.asm` to `fase5.asm` | each level, with its own code |
| `final.asm` | the ending |

![the intro](imagenes/presentacion.gif)

## How memory is shared out

The game uses **all 64 KB of RAM** except the first page, where it leaves the MSX ROM. The program takes 12 KB and always stays; each level goes in on top of the one before, at 0xACF8, and takes 20 KB.

Each level starts with a fixed list of jumps: enemy 1, 2, 3, the next one on the list, the dead, the boss. That way the program does not need to know which one it is on.

## The ground that scrolls

The scenery is drawn in a RAM buffer, taller than the screen. To go down one line it moves nothing: **it looks at the buffer one line earlier** and draws only the one that comes in at the top. When it reaches the beginning it copies everything to the end in one go, with 48 `ldd` instructions in a row.

The MSX1 only allows two colours for every eight pixels. That is why the enemies are sprites, with two colours each, while the boss, the bombs and the bullets are painted into the buffer with a mask, and take the colour of the ground.

## The tape is a Spectrum tape

The box says MSX, but from the loader on the blocks are recorded **as on the Spectrum**, and the routine that reads them is the one in its ROM, adapted. The house did the same in [Stardust](https://antxiko.github.io/Stardust-MSX-disassembly/).

| In `juego.asm` | |
|---|---|
| `una_imagen` (0x7ED1) | one whole turn of the game |
| `toca_la_musica` (0x8008) | the music player |
| `lee_un_bloque` (0x8D2D) | reading a block from the tape |
| `se_tocan` (0x9575) | whether two things touch |
| `abre_la_estrella` (0x96DA) | what comes out of a star |
| `enemigo_alcanzado` (0x9821) | the buffalo that does not die |
| `mira_si_lo_matan` (0x988C) | whether something kills you |
| `choca_con_el_decorado` (0x9B7C) | bumping into houses and rocks |
| `pinta_una_figura` (0x9D81) | painting into the buffer with a mask |
| `muere_el_jefe` (0xA075) | the boss's death and the reward |
| `convierte_el_color` (0xA413) | Spectrum colours to MSX |
| `avanza_el_decorado` (0xA480) | scrolling the ground one line |
| `creditos_y_menu` (0xA886) | the credits and the menu |


## Checked

- The five maps, against what the game paints.
- The hits each boss takes, the points, the lives from the stars, and the buffalo.
- The cheat letterbox, typing it in BASIC.
- How long each voice of the two tunes lasts.
- The ending, until it asks for level 1 again.

**Not checked:** we have not tried it on a real MSX, nor with a joystick. We have not played the five levels in a row: each was entered directly. The things we say "nobody uses" were searched for in the listing, not in every possible game. And nobody has heard these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `desperado.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
