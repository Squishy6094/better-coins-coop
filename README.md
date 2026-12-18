# Better Coins
Overhauls coin collecting in Super Mario 64 to make it satisfying and rewarding rather than a chore, along with post-game content and a shop to act as extra goals!

## Coin Modifications

Coins now magnitize to Mario, with the distance being dependant on multiple cases and stacking if multiple apply:

| Case | Distance / Effect |
| --- | --- |
| Base | 400 + Mario's Speed |
| Riding Shell | x1.25 |
| Swimming | x1.25 |
| Wing Cap Flying | x1.25 |
| Vanish Cap | Attracts coins through walls |
| Metal Cap | x2 |
###### In-Game units used for measurements

## Vanilla Modifications / Quality of Life

A lot of mechanic changed were made to improve the coins collecting expireince! But one of the main goals is to make every modification feel as vanilla as possible while preventing detrimental interactions. You can see the full list of Modified Behaviors below.
<details>
<summary>Behavior Modifications</summary>
- Moneybag
    - Has a total of 15 coins rather than 5
    - Spits out a with every jump, up to 10 coins
    - Drops remaining coins on death 
</details>

## Master Cap Challenge
After collecting all the castle stars and defeating Bowser, you're able to access Master Cap in Paradise! This introdujces the Master Cap, An arcade styled high-score mode that combines all three caps with the goal to collect as many coins as you can while your cap still lasts, putting your knowlage of new and existing levels and mechanics to the test!

## Compatibility
Better Coins aims to be compatible with every single other Romhack/Gamemode*, so you never have to worry about turning off the mod and missing out on coin collection progress!

### Romhacks
If Better Coins detects a Romhack, it will count how many stars are avalible in each level. This check is shown on the Star Tracker and used as a check for the Master Cap Stage to appear.

In a majority of Romhacks, both Total Star Count and Better Coins Objects Spawns are automated. Please report any unusual object spawns and incorrect romhack star counts via the Issues tab!

### Gamemodes
If Better Coins detects a Gamemode, it will remove all post-game content to prevent unintended access to certain areas. 

It is encouraged that gamemode developers make use of `betterCoins.reward_user_coins` to reward players for winning matches, and to either manually spawn or use Better Coins' romhack info system to add a Shopkeeper to thier lobbies!

## Credits
- Squishy6094
    - Lead Developer
- Shell_x33 
    - Design Concepting
    - Boo Coin Textures
- OneCalledRPG
    - Shop Item Sprites
- Denpakai32
    - Scarecrow Model
    - Shopkeeper Model
- Blocky.cmd 
    - Modeling
    - Level Script Parsing Base
    - [Master Cap Composistion](https://youtu.be/QHXUoT8KMVM)
- ItsMamaMoon
    - Master Cap Skybox
- PancakesSM64
    - Boo Coin Switch Jingle
- Andrea / Cube6
    - JP Red Coin Audio Design/Editing
- Squishy Workshop Community
    - Active Playtesting and Feedback

## Tools

**Compiling Skybox:**
In `/textures` run
```
./venv/bin/python ./convert_skybox.py
```

## Sources
- [Render96 Texture Pack](https://github.com/pokeheadroom/RENDER96-HD-TEXTURE-PACK)
- [RetroUrban](https://binbun3d.itch.io/retrourban-free)
