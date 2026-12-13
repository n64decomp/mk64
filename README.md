# Mario Kart 64 Multiplayer ROM Hack (Tournament Edition)
Mario Kart 64 ROM hack with additional settings and enhancements, with a focus on tournament/competitive play.

## Features
### TITLE MENU Options
- **Tracks:** The order tracks are played in a versus match
  - *VA* - Mushroom, Special, Star, Flower 
  - *Kaillera* - Mushroom, Flower, Star, Special
  - *Random* - All tracks in a random order
- **Stats:** Modifies characters so all characters act identically
- **Scaling:**
   - *Default/original* (15-30fps)
   - *30fps* (emulator)
   - *60fps*
- **Widescreen:** 
  - *default* - 4:3 
  - *enabled* - 16:9
- **MP Music:** Whether 3 & 4 player modes have music
- **MP Train Boat:**
  * *Boat*: Makes the boat appear in D.K.'s Jungle Parkway in Vs mode
  * *Train*: Makes the full train appear in Kalimari Desert in Vs mode
- **AA:** Anti-aliasing
- **Force Minimap:** Controls behavior of map / progress view
- **Extra:** Enables extra (mirrored) mode. Not available in time trials
- **Practice mode:**
  - Enables bots in Vs. mode
  - Player 1 can save and load states with left/right d-pad
  - In time trials, toggle input display with down d-pad
  - In time trials, toggle kart metrics with up d-pad
- **200CC:** Increases top speed
- **4P strategic items:** Removes stars, lightning and golden shrooms from the item pool

### NON-MENU FEATURES
- **Character Selection:** Players may select the same character
- **Tie-logic:** Same-frame finishes now determined by in-game timer, which is floating point precise, instead of player port
- **Lightning:** Now a single white flash instead of many alterating blue and white flashes
- **VS timer:** Players' finish times are displayed on the VS points screen
- **Sounds:** No c-up or c-right sounds during VS races
- **Slow pause:** players must hold pause for roughly .5 sec to mitigate accidental pauses
- **Field of view:** FOV settings saved between different cups in VS mode
- **VS results screen:**
  - Include total score by player as 2/1/0 (3P) or 3/2/1/0 (4P)
  - Include ability to adjust VS scores if all players hold L + R bumpers and use C-UP and C-DOWN to adjust scores

## Getting Started
This repository does not contain assets. Compiling requires asset extraction from a prior copy of the game.
Please view the [decomp project](https://github.com/n64decomp/mk64) for details on how to get started.

### Netplay version
By default, this project builds the non-netplay version of the ROM.
If you previously built the non-netplay version and wish to switch to the netplay version (or vice-versa) you'll first need to make
a clean build with `make clean`.
The netplay version of the ROM can be built by including the `NETPLAY` flag (i.e. `make -j NETPLAY=1`).

## Ideas/Suggestions
Planned enhancements and fixes can be found on the [issues page](https://github.com/LukeDischiave/mk64-tournament-edition-decomp/issues).  
If you have ideas or suggestions, please open an issue or reach out to Climatee or zserf to discuss.

## CREDITS
- **Active developers:** 
  - Climatee (Project owner)
  - zserf
- **Contributors:** 
  - Deadhamster35
- **Special Thanks:**
  - Abney, dntn31 & Weatherton for early consulting
  - Abitalive, Weatherton, Abney & Sully for their work on the original tournament edition
  - Megamech and the entire mk64 decomp team