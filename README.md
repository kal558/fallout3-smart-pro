## Fallout 3 for PortMaster

*Fallout 3* running natively on Linux handhelds through [PortMaster](https://portmaster.games/). It uses [New Vitas](https://github.com/elpepi21/NVForever/tree/newvitas-source), an open-source clean-room engine, so there's no emulation or streaming.

**This is experimental.** So far it has only been run on a PC, not on a handheld. The same engine plays [New Vegas](https://github.com/kal558/newvegas-smart-pro) at about 30 FPS on a TrimUI Smart Pro (1 GB RAM, Knulli).

**You need your own copy of the game**, on a Windows PC. There are no game files here, and please don't share the ones you convert.

## Install

1. Download `fallout3.zip` from the [latest release](../../releases/latest). Put it in PortMaster's `autoinstall` folder and open PortMaster, or unpack it into `roms/ports`.
2. On the PC, download `fallout3-converter.zip` from the [converter release](../../releases/tag/converter) and unpack it somewhere with about 25 GB free, outside the game's folder.
3. Run **Convert my game.bat**. It finds the game and only reads it. It took about 30 minutes on a Ryzen 5 7500F.
4. Copy the `gamedata` folder it makes into `ports/fallout3` on the card. It's about 9 GB. Copy `gamedata`, not `cooked`: `cooked` is a half-way step whose textures many handhelds can't draw.
5. Start **Fallout 3** from Ports.

The controls are in the [port's readme](ports/fallout3/README.md).

## Textures look black or blurry, or "Old texture data" shows up

Your `gamedata` has textures in the old DXT format, which Mali graphics chips can't read (most PortMaster handhelds have one). The game still runs, but it decodes them slowly and at lower quality. `ports/fallout3/log.txt` says how many. To fix it:

1. Download the latest `fallout3-converter.zip` from the [converter release](../../releases/tag/converter) and unpack it.
2. If you still have the `cooked` folder from your last conversion, put it next to **Convert my game.bat** and run `Convert my game.bat -SkipCook` from a command prompt in that folder. That only redoes the textures, which is much quicker than a full conversion. Otherwise run **Convert my game.bat** as normal.
3. On the card, **delete** `ports/fallout3/gamedata`, then copy the new `gamedata` folder in. Copying over the old folder can leave old textures behind.

## Known gaps

- A new game starts at "Escape!", when Amata wakes you. The childhood chapters are skipped. You choose your face, S.P.E.C.I.A.L. and skills at the vault door.
- The intro film doesn't play, and the Vault Boy drawing is missing from the Pip-Boy's condition page.
- Only the GOG Game of the Year Edition, with all five add-ons, has been tried.
- Nobody has played it through, so expect quests that get stuck.

## This repository

It's laid out like [PortMaster's own](https://github.com/PortsMaster/PortMaster-New): the unzipped port is in `ports/fallout3`, and releases are built with PortMaster's tools in `tools`.

The engine and converter source is on the [source branch](../../tree/source).

## Licence

GPL-3.0-or-later, like New Vitas. PortMaster's tools in `tools` are MIT. Not affiliated with or endorsed by Bethesda, ZeniMax, Microsoft or TrimUI.
