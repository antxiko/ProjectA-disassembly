# The enemies

## The bats

![the bat](imagenes/murcielago.png) ![the bite](imagenes/mordisco.gif)

They fly in a straight line, at one of seven heights, and each calls for something different. A bite takes 100 of energy.

| Height, in pixels | If you do nothing | How to hit it |
|---|---|---|
| 0 | bites, even if you crouch | the blow for fallen pirates (down and fire) |
| 8 | bites, even if you crouch | only with the flying kick |
| 16 | bites, even if you crouch | kick |
| 24 | bites; not if you crouch | punch |
| 32 | bites; not if you crouch | only with the flying kick |
| 40 and 48 | flies over you | out of reach |

They are worth 30 points times the level, plus those of the blow.

## The pirates

![the pirates](imagenes/piratas.gif)

- **They give a warning.** Before hitting they take up their stance for one turn.
- **They guard** when they see the blow coming, more so the higher the level. Guarding they only lose 5, and crouching, nothing.
- **The less energy they have left, the more they run away** (0xABAC).
- **If Jackie is in the red, they come closer more often** (0xAB78).
- Below 25 of energy they fall and stay on the ground recovering. There, only the blow for fallen pirates reaches them, **and only if they are on the right**: the game does not recognise one that has fallen on the left (0xA079).
- One that leaves the screen does not count: another will come.

## What changes with the stage

| Stage | Pirates, with the boss | Pirate's energy | Worth | Boss's energy | Worth |
|---|---|---|---|---|---|
| 1 | 5 | 96 | 100 | 166 | 400 |
| 2 | 7 | 112 | 150 | 182 | 450 |
| 3 | 9 | 128 | 200 | 198 | 500 |
| 4 | 11 | 144 | 250 | 214 | 550 |
| 5 | 13 | 160 | 300 | **230: drops on his own** | 600 |
| 6 | 15 | 176 | 350 | **246: drops on his own** | 650 |
| 7 | 17 | 192 | 400 | **6: cannot stay up** | 700 |
| 8 | 19 | 208 | 450 | **22: cannot stay up** | 750 |
| 9 | 21 | 224 | 500 | **38: cannot stay up** | 800 |
| 10 | 23 | **240: they drop on their own** | 550 | 54 | 850 |

From 11 on, the energies and points of 7 to 10 repeat, but the number of pirates keeps rising. What is in bold are bugs: they are in [SECRETS AND BUGS](SECRETS-AND-BUGS.html).

Finishing the stage gives 1,000 points in the first, and 500 more for each level. The game also speeds up: a turn goes from 0.14 seconds to 0.10.

The first six stages have been played through. From 7 on, only scenes have been looked at, setting the stage by hand.
