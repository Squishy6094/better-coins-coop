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
    - Coin Count changed from `5` to `15`
    - Spits out a with every jump, up to 10 coins
    - Drops remaining coins on death
- Yoshi
    - Edited Dialog
- Recovery Heart
    - Coin Count changed from `0` to `5`
    - Spits out a coin after a full rotation
- Bubble Cannon
    - Coin Count changed from `0` to `10`
    - Explodes if associated Bob-omb explodes
- Whomp
    - Coin Count changed from `5+` to `10`
    - Drops all availible coins when ground pounded
- Thwomps
    - Coin Count changed from `0` to `10`
    - Can be Ground Pounded
- Small Breakable Box
    - Can be Kicked rather than only thrown
- Chuckya
    - Can be Kicked rather than only thrown
- Bowser
    - Coin Count changed from `0` to `50`
- Treasure Chest
    - Coin Count changed from `0` to `1+`
    - Will give the amount of coins corrisponding to it's order
        - ex. 3rd chest will give `3` coins
- Whomps Fortress Breakable Wall
    - Coin Count changed from `0` to `10`
    - Can be Ground Pounded with Metal Cap
- 1up
    - Coin Count changed from `0` to `5`
    - All 1ups are replaced with Blue Coins
- Purple Switch
    - Coin Count changed from `0` to `3`
- Bowser Bombs
    - Coin Count changed from `0` to `15`
    - All bombs will explode if Bowser is dead during a Master Cap Run
- Haunted Chair
    - Coin Count changed from `0` to `2`
    - Will burst into coins on wall contact if Mario isn't hit
- Snowman's Head and Body
    - Coin Count changed from `0` to `15`
- Water Pillar
    - Coin Count changed from `0` to `50` each
- 1up/Star Secrets
    - Secrets now attach themselves to nearby coins if possible
    - Secrets are now indicated with sparkles
- Tiny Huge Island Drain
    - Coin Count changed from `0` to `5`
- Bosses
    - Coin Count changed from `0` to `15`
    - Affects the following Bosses:
        - King Bobomb
        - King Whomp
        - Big Boo
        - Eyerok
        - Wiggler
        - Big Bully
- Big Goomba
    - Coin Count changed from `1+` to `5`
    - Will always give a Blue Coin on Death
- Breakable Box
    - Coin Count changed from `0+` to `3+`
- Wooden Post
    - Ground Pounding posts will give `5` coins, much like walking around it
    - Metal Cap now buries posts in 1 ground pound
- Exclamation Box
    - Coin Count changed from `1+` to `3+`
- Kickable Board
    - Coin Count changed from `0` to `5`
- Hidden Blue Coin + Switch
    - Replaced Hidden Blue Coins with Boo Coins
        - If all Boo Coins associated wth a switch are not collected, all Boo Coins will return to thier original spots
    - Boo Coin Switch Respawns unless all Boo Coins are collected
- Stars 
    - Coin Count changed from `0` to `10`
    - Collecting Transparent Stars no longer plays Star Dance or removes you from the level
    - Removed "Would you like to Save" Dialog in `Stay in Level`
    - Fixed 100 Coin Star clipping into ceiling
- Giant Fire Piranha Plant
    - Coin Count changed from `3` to `5`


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
- JerThePear
    - Cowboy Hat Model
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
