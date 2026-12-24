# Under the hood

## Rebuilding the tape

The tape is not distributed. With yours in the root as `projecta.cas` (28,806 bytes, sha1 `90620182dad5b1805221d80ad4e6c2727cf20fe9`):

    make comprueba    # the sha256 of the dump
    make              # trace, listings, the tape rebuilt byte for byte and checks
    make test         # the tests (the game ones need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the played scenes
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what runs
    make golpes       # what each blow does, column by column
    make web          # the pages, with Jekyll

## The figures

| | |
|---|---|
| bytes of the game | 28,416 |
| of them, code | 7,535 |
| and data, named | 20,881 |
| unidentified bytes | 0 |
| instructions | 3,644 |
| commented instructions | 1,864 (51.2%) |
| routines and labels | 323 |
| lines of BASIC, all explained | 10 |

Six fixed screens and 144 screens of play, drawn from the tape's data, are the same dot by dot as those of the game running. Another 58 screens of play have not been compared, because the enemies cover one another. The timings come from counting cycles in our emulator: they have not been measured on an MSX.

## Jackie is nine sprites, and the pirates none

![Jackie](imagenes/jackie.png)

The MSX has 32 sprites, but draws only four on the same line. Jackie uses nine, three per row, and a pirate would need three more. That is probably why, though it is our guess, **the pirates, the bats and the boat are background drawing** (`pinta_figura`, 0xB300), wiped and drawn again at each step.

The background goes in tiles of 8 pixels, and moving 8 at a time would look jumpy. The game moves them 4 at a time: when half a tile is needed, the Z80's RLD instruction splits each byte into two halves as it draws it (0xB390). The floor scrolls the same way, and the letters are written like that too.

## A game without a clock

It does not use the interrupt or wait for the screen. **The pace is set by a loop that does nothing** (0x9383), and to speed up at each level it takes 400 turns off it (0xA179). By our sums, on a European MSX it would run the same as on a Japanese one, and on a sped-up one, faster. This is worked out, not tested.

## The cave is a single line

Seven rows of 290 numbers: 0, nothing; 1, a stroke going up; 2, one going down (0xB4DE). The whole ceiling is drawn with that (`pinta_rayas`, 0xB40A).

## The memory

| Area | What is there |
|---|---|
| 0x8001-0x8135 | the BASIC loader |
| 0x8400-0x8FFF | the joystick question, the portrait and the lettering |
| 0x9011-0x908B | the variables |
| 0x908C-0x9B3F | the texts, the panel, the sounds and the opening screens |
| 0x9B40-0xAC83 | the game: Jackie, the bats and the pirates |
| 0xACE0-0xB4D9 | drawing, playing, the letters and chance |
| 0xB4DE-0xBCE4 | the plan of the cave |
| 0xBD00-0xF2E7 | the 69 figures |
