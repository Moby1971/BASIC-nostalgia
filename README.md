# BASIC Nostalgia

**GW-BASIC as it ran on a 1980s Tulip PC, as an app for the Mac.**

![The start screen: GW-BASIC 3.10 for the Tulip pc, 60300 bytes free, Ok](docs/images/start.png)

`Ok`

GW-BASIC was the BASIC that came with MS-DOS computers in the 1980s. This
app brings it back as it looked and behaved on a Tulip PC with a Hercules
monochrome card: 720 × 348 green pixels, GW-BASIC 3.10, and the pace of an
8 MHz processor. Programs written for it run again.

With a CGA or EGA card (menu GW-BASIC > Display adapter) it is GW-BASIC 3.23
in color.

![The start screen with the EGA card: GW-BASIC 3.23, 60300 bytes free, Ok](docs/images/start-ega.png)

## Install

For macOS 13 or later, on a Mac with Apple silicon.

1. Download [GW-BASIC-2.5.dmg](../../raw/main/GW-BASIC-2.5.dmg).
2. Open it and drag **GW-BASIC** onto **Applications**.
3. The first time, macOS may refuse to open the app. Go to System Settings,
   Privacy & Security, and click **Open Anyway**.

## Keys

| Action | Key |
|---|---|
| Load a program | ⌘O |
| Save a program | ⌘S |
| Run | ⌘R or F2 |
| Stop | ⌘. |
| Slower, faster | ⌘[ and ⌘] |

## Demo BASIC programs

| Program | &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Instructions |
|---|---|---|
| [PAC-MAN.BAS](programs/PAC-MAN.BAS) | [<img src="docs/images/pac-man.png" width="120" alt="PAC-MAN.BAS: the maze with dots and ghosts">](docs/images/pac-man.png)<br>[<img src="docs/images/pac-ega.png" width="120" alt="PAC-MAN.BAS with the EGA card: the maze in color, brick walls and four ghosts">](docs/images/pac-ega.png) | The classic maze game. Cursor keys to move, P to pause, Esc to stop. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [SLOTMACHINE.bas](programs/SLOTMACHINE.bas) | [<img src="docs/images/slotmachine.png" width="120" alt="SLOTMACHINE.bas: the reels turning">](docs/images/slotmachine.png) | A slot machine. S to start, G to gamble, W to take the win, Esc to stop. |
| [CLOCK.bas](programs/CLOCK.bas) | [<img src="docs/images/clock.png" width="120" alt="CLOCK.bas: the clock face">](docs/images/clock.png) | An analog clock. Enter to keep the current time, any key to stop. |
| [ROULETTE.BAS](programs/ROULETTE.BAS) | [<img src="docs/images/roulette.png" width="120" alt="ROULETTE.BAS: the table after a spin">](docs/images/roulette.png) | A roulette table for one or two players. Choose a bet by its number, 0 when done, 16 to quit. |
| [MUUR.BAS](programs/MUUR.BAS) | [<img src="docs/images/muur.png" width="120" alt="MUUR.BAS: the ball between the bat and the wall">](docs/images/muur.png) | A bat and ball game against a wall of blocks. Cursor keys move the bat, space serves, Esc ends. |
| [TULIP-JUMP.BAS](programs/TULIP-JUMP.BAS) | [<img src="docs/images/tulip-jump.png" width="120" alt="TULIP-JUMP.BAS: a garden with platforms, tulips and a snail">](docs/images/tulip-jump.png)<br>[<img src="docs/images/tulip-ega.png" width="120" alt="TULIP-JUMP.BAS with the EGA card: the garden in color, tulips, a snail and a strawberry">](docs/images/tulip-ega.png) | A run and jump game: pick the tulips, mind the snails. Cursor keys run and stop, space jumps, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [ONTHOUD.BAS](programs/ONTHOUD.BAS) | [<img src="docs/images/onthoud.png" width="120" alt="ONTHOUD.BAS: a large letter on the board">](docs/images/onthoud.png) | A memory game. Enter 1 or 2 players, watch the letters, then type them in the same order. |
| [TELEFOON.BAS](programs/TELEFOON.BAS) | [<img src="docs/images/telefoon.png" width="120" alt="TELEFOON.BAS: the telephone with its dial">](docs/images/telefoon.png) | A rotary telephone. Type digits to turn the dial; two seconds after the last one it rings. Any key stops the ringing, Esc ends. |
| [4OPRIJ.BAS](programs/4OPRIJ.BAS) | [<img src="docs/images/4oprij.png" width="120" alt="4OPRIJ.BAS: the board with four pieces">](docs/images/4oprij.png) | Four in a row for two players. Type a column number and Enter, Esc ends. |
| [BOOG.BAS](programs/BOOG.BAS) | [<img src="docs/images/boog.png" width="120" alt="BOOG.BAS: the archer draws the bow, the target moves at the right">](docs/images/boog.png)<br>[<img src="docs/images/boog-ega.png" width="120" alt="BOOG.BAS with the EGA card: the arrow on its way to the target, in color">](docs/images/boog-ega.png) | An archery game. Space stops the wind, space draws the bow, space again lets the arrow go; Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [PASCAL.BAS](programs/PASCAL.BAS) | [<img src="docs/images/pascal.png" width="120" alt="PASCAL.BAS: a ball falling through the pins">](docs/images/pascal.png) | Pascal's triangle as a demonstration of chance: balls fall through rows of pins into six bins. Esc ends. |
| [TENNIS.BAS](programs/TENNIS.BAS) | [<img src="docs/images/tennis.png" width="120" alt="TENNIS.BAS: the ball in play">](docs/images/tennis.png) | The classic bat and ball game against the computer, first to 10. Cursor up and down move the bat, space stops it and serves, Esc ends. |
| [VERDEDIG.BAS](programs/VERDEDIG.BAS) | [<img src="docs/images/verdedig.png" width="120" alt="VERDEDIG.BAS: rocks falling toward the rocket">](docs/images/verdedig.png)<br>[<img src="docs/images/verdedig-ega.png" width="120" alt="VERDEDIG.BAS with the EGA card: a brown rock and a red fast rock fall toward the rocket, a green saucer above">](docs/images/verdedig-ega.png) | Defend the ground: shoot the falling rocks before they land. Cursor left and right move the rocket, space fires, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [ACCIDENT.BAS](programs/ACCIDENT.BAS) | [<img src="docs/images/accident.png" width="120" alt="ACCIDENT.BAS: the racing car and two people on the road">](docs/images/accident.png)<br>[<img src="docs/images/accident-ega.png" width="120" alt="ACCIDENT.BAS with the EGA card: the red racing car and two people on the road, in color">](docs/images/accident-ega.png) | Steer a racing car past people, cones, rocks and barriers, and pick up fuel and stars on the way. Now and then somebody crosses the road. Every 500 points bring an extra car. Cursor left and right steer, space goes straight on, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [BLACKJACK.BAS](programs/BLACKJACK.BAS) | [<img src="docs/images/blackjack.png" width="120" alt="BLACKJACK.BAS: the cards on the table">](docs/images/blackjack.png) | Blackjack against the house on a text-mode card table, with doubling, splitting, insurance and a dealer who comments on every hand. Type the bet and Enter; H hits, Enter stands, D doubles, S splits, Esc ends. |
| [BACCARA.BAS](programs/BACCARA.BAS) | [<img src="docs/images/baccara.png" width="120" alt="BACCARA.BAS: the two hands turned up">](docs/images/baccara.png) | Punto banco, the casino baccarat, for one or two players: bet on the punto hand, the banco hand or a tie, the cards are drawn by the fixed rules from an eight-deck shoe. P, B or T, then the bet and Enter; Esc ends. |
| [HELI.BAS](programs/HELI.BAS) | [<img src="docs/images/heli.png" width="120" alt="HELI.BAS: the helicopter over a field with waving people">](docs/images/heli.png)<br>[<img src="docs/images/heli-ega.png" width="120" alt="HELI.BAS with the EGA card: the red helicopter over the base, a bird and a waving person">](docs/images/heli-ega.png) | A rescue flight: land beside the waving people, take up to three on board and set them down on the roof pad of the base before the fuel runs out. Mind the trees, the birds and the thunder. 8 2 4 6 or the cursor keys fly, 5 hovers, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [SPRINGTN.BAS](programs/SPRINGTN.BAS) | [<img src="docs/images/springtn.png" width="120" alt="SPRINGTN.BAS: the car in the air over a barrel">](docs/images/springtn.png)<br>[<img src="docs/images/springtn-ega.png" width="120" alt="SPRINGTN.BAS with the EGA card: the red car in the air over thirteen barrels, the speed bar red and green">](docs/images/springtn-ega.png) | A stunt car jumps over a row of barrels. Press cursor left and right in turn as fast as you can for speed, space to jump at the end of the ramp; every jump adds a barrel. Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [SPEER.BAS](programs/SPEER.BAS) | [<img src="docs/images/speer.png" width="120" alt="SPEER.BAS: the athlete draws the javelin back at the end of the run">](docs/images/speer.png)<br>[<img src="docs/images/speer-ega.png" width="120" alt="SPEER.BAS with the EGA card: the athlete draws the javelin back, in color">](docs/images/speer-ega.png) | Javelin throw for one or two players, three throws each. Press cursor left and right in turn as fast as you can to run, space to lift the javelin and space again to throw before the arc; speed and angle set the distance. Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [SUPER.BAS](programs/SUPER.BAS) | [<img src="docs/images/super.png" width="120" alt="SUPER.BAS: the runner passes the 50 M board in the stadium">](docs/images/super.png)<br>[<img src="docs/images/super-ega.png" width="120" alt="SUPER.BAS with the EGA card: the woman runs to the finish line, in color">](docs/images/super-ega.png) | The 100 meters for one or two players, three runs each. On the title page M picks the man and W the woman; with two players the second one gets the other runner. Press space, wait for GO (a key too early is a false start), then press cursor left and right in turn as fast as you can. The light on the rail runs the record; beat it and the crowd cheers. Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [STAIR.BAS](programs/STAIR.BAS) | [<img src="docs/images/stair.png" width="120" alt="STAIR.BAS: the man jumps a barrel on the stairs, the shadow runner below">](docs/images/stair.png)<br>[<img src="docs/images/stair-ega.png" width="120" alt="STAIR.BAS with the EGA card: the stairs in color, the man jumps a barrel">](docs/images/stair-ega.png) | Race up the stairs to the flag before the shadow runner gets there. Cursor left and right run, cursor up and down take a ladder (down elsewhere stands still), space jumps a barrel. Blocks and jumped barrels give points; each level has more barrels. Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [KOGEL.BAS](programs/KOGEL.BAS) | [<img src="docs/images/kogel.png" width="120" alt="KOGEL.BAS: the athlete puts the shot">](docs/images/kogel.png)<br>[<img src="docs/images/kogel-ega.png" width="120" alt="KOGEL.BAS with the EGA card: the athlete puts the shot, in color">](docs/images/kogel-ega.png) | Shot put for one or two players, three puts each. Press cursor left and right in turn as fast as you can to run up, space to stop and aim, and space again when the needle is on the mark to put the shot. Stay behind the board; the best put counts. Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [SWARM.BAS](programs/SWARM.BAS) | [<img src="docs/images/swarm.png" width="120" alt="SWARM.BAS: a swarm of saucers, darts and orbs, one dives at the ship">](docs/images/swarm.png)<br>[<img src="docs/images/swarm-ega.png" width="120" alt="SWARM.BAS with the EGA card: a swarm of saucers, darts and orbs in color, two dive at the ship and a bomb falls">](docs/images/swarm-ega.png) | Star Swarm, a space shooter. Shoot the swarm; some dive at your ship and drop bombs. Cursor left and right fly, cursor down stops, space fires, P pauses, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [RACCOON.BAS](programs/RACCOON.BAS) | [<img src="docs/images/raccoon.png" width="120" alt="RACCOON.BAS: a house with five floors, a raccoon bouncing in a shaft, a dog in the cellar">](docs/images/raccoon.png)<br>[<img src="docs/images/raccoon-ega.png" width="120" alt="RACCOON.BAS with the EGA card: a house with five floors in color, a raccoon next to a goblet, a dog jumping in a shaft">](docs/images/raccoon-ega.png) | Raccoon Raid, a chase game. Take all the loot, then the diamond, and keep away from the guard dogs. In a shaft you bounce on a trampoline: step out on the way up; the fourth bounce in a row tears it. A door that flies open knocks out the dog behind it. Cursor left and right walk, cursor down stops, space opens or shuts a door, P pauses, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [TOWER.BAS](programs/TOWER.BAS) | [<img src="docs/images/tower.png" width="120" alt="TOWER.BAS: a tower with five floors, the clockmaker below, two cogs rolling, a gremlin and a key at the top">](docs/images/tower.png)<br>[<img src="docs/images/tower-ega.png" width="120" alt="TOWER.BAS with the EGA card: a tower with five floors in color, the clockmaker at a ladder, three cogs rolling, a gremlin and a key at the top">](docs/images/tower-ega.png) | Tower Clock, a climbing game. A gremlin has stopped the tower clock: climb to the top and turn the key. Jump over the cogs it rolls at you and over the gaps in the floors, or drop through a gap to get away. Jump to ring a bell or to pull the chain: it stops the cogs for a while and you can kick them away. Cursor left and right walk, cursor up climbs a ladder, cursor down climbs down or stops, space jumps, P pauses, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |
| [HEDGEHOG.BAS](programs/HEDGEHOG.BAS) | [<img src="docs/images/hedgehog.png" width="120" alt="HEDGEHOG.BAS: the hedgehog on the grass, cars and trucks on the road, rafts on the river, four burrows in the hedge">](docs/images/hedgehog.png)<br>[<img src="docs/images/hedgehog-ega.png" width="120" alt="HEDGEHOG.BAS with the EGA card: the road, the river and the hedge in color">](docs/images/hedgehog-ega.png) | Hedgehog Home, a crossing game: bring four hedgehogs over the road and the river into their burrows in the hedge. Rafts and logs carry you, an apple on the way gives points. Cursor keys hop, P pauses, Esc ends. In color with the EGA card: choose GW-BASIC > Display adapter > EGA in the menu. |

Download a program, load it with ⌘O and run it with ⌘R.

---

GW-BASIC is a name of Microsoft. This app is not affiliated with Microsoft or
with the former Tulip Computers. Its arithmetic is based on the GW-BASIC
source that Microsoft published under the MIT license; see
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). The app is free to use and
comes without warranty.
