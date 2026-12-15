# BASIC Nostalgia

**GW-BASIC as it ran on a 1980s Tulip PC, as an app for the Mac.**

![The start screen: GW-BASIC 3.10 for the Tulip pc, 60300 bytes free, Ok](docs/images/start.png)

`Ok`

GW-BASIC was the BASIC that came with MS-DOS computers in the 1980s. This
app brings it back as it looked and behaved on a Tulip PC with a Hercules
monochrome card: 720 × 348 green pixels, GW-BASIC 3.10, and the pace of an
8 MHz processor. Programs written for it run again.

## Install

For macOS 13 or later, on a Mac with Apple silicon.

1. Download [GW-BASIC-2.1.dmg](../../raw/main/GW-BASIC-2.1.dmg).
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

| PAC-MAN | HELI |
|---|---|
| ![PAC-MAN.BAS: the maze with dots, ghosts and the score line](docs/images/pac-man.png) | ![HELI.BAS: the helicopter over a field with two waving people, a bird in the air](docs/images/heli.png) |
| **TULIP-JUMP** | **MUUR** |
| ![TULIP-JUMP.BAS: a garden with platforms, tulips, a snail and the gate](docs/images/tulip-jump.png) | ![MUUR.BAS: the ball between the bat and the wall of blocks](docs/images/muur.png) |

| Program | Instructions |
|---|---|
| [PAC-MAN.BAS](programs/PAC-MAN.BAS) | The classic maze game. Cursor keys to move, P to pause, Esc to stop. |
| [SLOTMACHINE.bas](programs/SLOTMACHINE.bas) | A slot machine. S to start, G to gamble, W to take the win, Esc to stop. |
| [CLOCK.bas](programs/CLOCK.bas) | An analog clock. Enter to keep the current time, any key to stop. |
| [ROULETTE.BAS](programs/ROULETTE.BAS) | A roulette table for one or two players. Choose a bet by its number, 0 when done, 16 to quit. |
| [MUUR.BAS](programs/MUUR.BAS) | A bat and ball game against a wall of blocks. Cursor keys move the bat, space serves, Esc ends. |
| [TULIP-JUMP.BAS](programs/TULIP-JUMP.BAS) | A run and jump game: pick the tulips, mind the snails. Cursor keys run and stop, space jumps, Esc ends. |
| [ONTHOUD.BAS](programs/ONTHOUD.BAS) | A memory game. Enter 1 or 2 players, watch the letters, then type them in the same order. |
| [TELEFOON.BAS](programs/TELEFOON.BAS) | A rotary telephone. Type digits to turn the dial; two seconds after the last one it rings. Any key stops the ringing, Esc ends. |
| [4OPRIJ.BAS](programs/4OPRIJ.BAS) | Four in a row for two players. Type a column number and Enter, Esc ends. |
| [BOOG.BAS](programs/BOOG.BAS) | An archery game. Space stops the wind, space draws the bow, space again lets the arrow go; Esc ends. |
| [PASCAL.BAS](programs/PASCAL.BAS) | Pascal's triangle as a demonstration of chance: balls fall through rows of pins into six bins. Esc ends. |
| [TENNIS.BAS](programs/TENNIS.BAS) | The classic bat and ball game against the computer, first to 10. Cursor up and down move the bat, space stops it and serves, Esc ends. |
| [VERDEDIG.BAS](programs/VERDEDIG.BAS) | Defend the ground: shoot the falling rocks before they land. Cursor left and right move the rocket, space fires, Esc ends. |
| [ACCIDENT.BAS](programs/ACCIDENT.BAS) | Steer a racing car past people, cones, rocks and barriers, and pick up fuel on the way. Cursor left and right steer, space goes straight on, Esc ends. |
| [BLACKJACK.BAS](programs/BLACKJACK.BAS) | Blackjack against the house on a text-mode card table, with doubling, splitting, insurance and a dealer who comments on every hand. Type the bet and Enter; H hits, Enter stands, D doubles, S splits, Esc ends. |
| [BACCARA.BAS](programs/BACCARA.BAS) | Punto banco, the casino baccarat, for one or two players: bet on the punto hand, the banco hand or a tie, the cards are drawn by the fixed rules from an eight-deck shoe. P, B or T, then the bet and Enter; Esc ends. |
| [HELI.BAS](programs/HELI.BAS) | A rescue flight: land beside the waving people, take up to three on board and set them down on the roof pad of the base before the fuel runs out. Mind the trees, the birds and the thunder. 8 2 4 6 or the cursor keys fly, 5 hovers, Esc ends. |
| [SPRINGTN.BAS](programs/SPRINGTN.BAS) | A stunt car jumps over a row of barrels. Press cursor left and right in turn as fast as you can for speed, space to jump at the end of the ramp; every jump adds a barrel. Esc ends. |

Download a program, load it with ⌘O and run it with ⌘R.

---

GW-BASIC is a name of Microsoft. This app is not affiliated with Microsoft or
with the former Tulip Computers. Its arithmetic is based on the GW-BASIC
source that Microsoft published under the MIT license; see
[THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md). The app is free to use and
comes without warranty.
