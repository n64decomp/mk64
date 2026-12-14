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
This repository does not contain assets. Building requires a prior copy of the US version of Mario Kart 64.

### Using patches
The easiest way to get started with Turbo Edition is through the use of patches.

1. Locate your US edition of Mario Kart 64 on your computer. In these instruction we will call this file `baserom.us.z64`, but your file may have a different name.
2. Choose which version of Turbo Edition you want to play.
 - Turbo Edition is intended for offline / in-person play
 - Turbo Edition Netplay is intended for use with emulators / online play
3. In the below table, click the patch link for the version you've chosen. This will take you to a Github page where you can download the `.ips` patch file.

| Description        | File name (Recommended)    | Patch              | MD5 Checksum                                           |
|--------------------|----------------------------|-------------------------|--------------------------------------------------------|
| Turbo Edition (TE) | MK64 Turbo v1.8b.z64       | [mk64-TE-v1.8b.ips](patches/mk64-TE-v1.8b.ips)        | 299B6B445B6B356DB8DA05795C233BBB |
| TE Netplay         | MK64 Turbo Net v1.8b.z64   | [mk64-TE-net-v1.8b.ips](patches/mk64-TE-net-v1.8b.ips)| FC0813708698D27C24A73E0FE94EE479 |

4. Use ROM patching software to apply the patch. We use [Marc Robledo's website](https://www.marcrobledo.com/RomPatcher.js/) for this example
- Click on "ROM file" and select your base ROM to load. Note you may verify that your file is as expected by checking the MD5 checksum that appears.
It should be 3A67D9986F54EB282924FCA4CD5F6DFF
- Click "Patch file" and select the patch you downloaded in step 3.
- Click "Apply patch"
- This will create a ROM named `baserom.us (patched).z64`. If you wish to verify its accuracy, you may also refer to the table in step 3 for its MD5 checksum
5. Rename the file (Required for online play)
- If you wish to play online, most software will expect all players to have a file with the same name. Please refer to the table in step 3 for recommended file names

Your copy of Turbo Edition is now ready to play. 

### Building locally

Please view the [decomp project](https://github.com/n64decomp/mk64) for details on how to get started.

#### Netplay version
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
