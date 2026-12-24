# Secrets and bugs

## The boss who dies on his own

![the boss of stage 5](imagenes/jefe_fase_5.gif)

*Stage 5: he appears, drops and gives his 600 points.*

Each enemy's energy is kept in one byte, which goes up to 255. To know whether it has dropped below zero, the game checks whether it is **230 or more** (0xA5E3). But the enemies start with more energy in each stage, and the boss of the fifth starts with exactly 230. **The game takes him for dead as soon as he appears.** The same happens in stage 6.

## The boss who cannot stay on his feet

![the boss of stage 7](imagenes/jefe_fase_7.gif)

In stage 7 the energy no longer fits in the byte, goes round and ends up at 6. In 8, at 22, and in 9, at 38. He needs 49 to stand, so **he gets up, falls down, and so on for ever**, at the edge of the screen. You have to go to him.

## The pirates who drop dead

![the pirates of stage 10](imagenes/piratas_fase_10.gif)

In stage 10 it is the turn of the pirates, who start with 240. There are 22, and **they drop as they appear**, at 550 points each. The boss, on the other hand, does fight.

What happens in stages 7 to 10 repeats every four from 11 on; what happens in 5 and 6 does not. To record these three scenes the stage has been set by hand.

## Pirates into the water

![a pirate into the water](imagenes/pirata_al_agua.gif)

Jackie and a pirate cannot be in the same place, so if you walk towards the shore with one on your left, **you push him along** (0xAB1C). When the ground ends, he falls. It counts as a win, but gives no points. Here the bats have been removed to get there sooner.

## Chance is not chance

The random number count always starts at the same value (`azar`, 0xB480) and nothing changes it. With the game freshly loaded, if you do the same things **you get exactly the same game**.

## The flying kick only lands on the way down

Pirates can only be hit at two moments of the jump, when Jackie is already less than 20 pixels off the ground (0x9CC2). Before that, the kick goes over them.

## Smaller things

- **The two yellow lines are missing eight pixels** on the left: the routine that writes them does not set up the first column properly (0xB049). It can be seen in every screen of the game.
- **A colour written to ROM**: that of Jackie's sprites goes to an address in ordinary memory, not video memory (0xADC0). The computer's ROM is there and nothing happens, because they were already white. This has been read, not provoked.
- **KAIZOKU 00 and not over**: on beating the boss the counter reaches zero, but the stage goes on until the pirates left on the screen fall (0xAC2B).
- **LODER**: that is what the loader calls itself in its first line, without the A in LOADER.
